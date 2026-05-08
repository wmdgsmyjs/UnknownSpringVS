package com.buzhichun.service;

import com.buzhichun.dao.CartDAO;
import com.buzhichun.model.CartItem;
import java.util.List;

public class CartService {
    private CartDAO cartDao = new CartDAO();

    public boolean addToCart(CartItem cartItem) {
        return cartDao.addToCart(cartItem);
    }

    public List<CartItem> getCartItems(int userId) {
        return cartDao.findByUserId(userId);
    }
}
