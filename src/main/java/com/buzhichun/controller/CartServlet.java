package com.buzhichun.controller;

import com.buzhichun.model.CartItem;
import com.buzhichun.model.User;
import com.buzhichun.service.CartService;
import javax.servlet.*;
import javax.servlet.http.*;
import java.io.IOException;
import java.util.List;

public class CartServlet extends HttpServlet {
    private CartService cartService = new CartService();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");

        if (user == null) {
            response.sendRedirect(request.getContextPath() + "/login.jsp");
            return;
        }

        List<CartItem> cartItems = cartService.getCartItems(user.getId());
        double totalAmount = 0;
        int totalQuantity = 0;

        for (CartItem item : cartItems) {
            totalAmount += item.getSubtotal();
            totalQuantity += item.getQuantity();
        }

        request.setAttribute("cartItems", cartItems);
        request.setAttribute("totalAmount", totalAmount);
        request.setAttribute("totalQuantity", totalQuantity);
        request.getRequestDispatcher("/cart.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");

        if (user == null) {
            response.sendRedirect(request.getContextPath() + "/login.jsp");
            return;
        }

        int productId = Integer.parseInt(request.getParameter("productId"));
        int quantity = parseQuantity(request.getParameter("quantity"));

        CartItem cartItem = new CartItem();
        cartItem.setUserId(user.getId());
        cartItem.setProductId(productId);
        cartItem.setQuantity(quantity);

        if (cartService.addToCart(cartItem)) {
            response.sendRedirect(request.getContextPath() + "/products?added=1");
        } else {
            request.setAttribute("error", "加入购物车失败，请稍后再试。");
            request.getRequestDispatcher("/产品介绍.jsp").forward(request, response);
        }
    }

    private int parseQuantity(String value) {
        try {
            int quantity = Integer.parseInt(value);
            return Math.max(quantity, 1);
        } catch (NumberFormatException e) {
            return 1;
        }
    }
}
