<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.buzhichun.model.User" %>
<%@ page import="com.buzhichun.model.CartItem" %>
<%@ page import="com.buzhichun.service.CartService" %>
<%
    request.setCharacterEncoding("UTF-8");

    User user = (User) session.getAttribute("user");
    if (user == null) {
        response.sendRedirect(request.getContextPath() + "/login.jsp");
        return;
    }

    int productId = Integer.parseInt(request.getParameter("productId"));
    int quantity = 1;
    try {
        quantity = Math.max(Integer.parseInt(request.getParameter("quantity")), 1);
    } catch (Exception ignored) {
        quantity = 1;
    }

    CartItem item = new CartItem();
    item.setUserId(user.getId());
    item.setProductId(productId);
    item.setQuantity(quantity);

    boolean success = new CartService().addToCart(item);
    if (success) {
        response.sendRedirect(request.getContextPath() + "/产品介绍.jsp?view=cart");
    } else {
        response.sendRedirect(request.getContextPath() + "/产品介绍.jsp?error=1");
    }
%>
