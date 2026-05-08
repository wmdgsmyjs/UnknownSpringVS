package com.buzhichun.service;

import com.buzhichun.dao.AdminDAO;
import com.buzhichun.model.Admin;

public class AdminService {
    private AdminDAO adminDao = new AdminDAO();

    public Admin authenticate(String username, String password) {
        Admin admin = adminDao.findByUsername(username);
        if (admin != null && admin.getPassword().equals(password)) {
            return admin;
        }
        return null;
    }
}