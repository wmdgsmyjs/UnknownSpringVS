package com.buzhichun.service;

import com.buzhichun.dao.UserDAO;
import com.buzhichun.model.User;

public class UserService {
    private UserDAO userDao = new UserDAO();

    public User authenticate(String username, String password) {
        User user = userDao.findByUsername(username);
        if (user != null && user.getPassword().equals(password)) {
            return user;
        }
        return null;
    }

    public boolean register(User user) {
        if (userDao.findByUsername(user.getUsername()) != null) {
            return false;
        }
        return userDao.createUser(user);
    }
}