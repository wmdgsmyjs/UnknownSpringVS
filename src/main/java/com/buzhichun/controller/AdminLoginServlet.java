package com.buzhichun.controller;

import com.buzhichun.model.Admin;
import com.buzhichun.service.AdminService;
import javax.servlet.*;
import javax.servlet.http.*;
import javax.servlet.annotation.*;
import java.io.IOException;

@WebServlet("/admin/login")
public class AdminLoginServlet extends HttpServlet {
    private AdminService adminService = new AdminService();

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String username = request.getParameter("username");
        String password = request.getParameter("password");
        
        Admin admin = adminService.authenticate(username, password);
        
        if (admin != null) {
            HttpSession session = request.getSession();
            session.setAttribute("admin", admin);
            // 更新：登录成功后直接重定向到商品管理页面
            response.sendRedirect(request.getContextPath() + "/admin/products");
        } else {
            request.setAttribute("error", "管理员用户名或密码错误");
            request.getRequestDispatcher("/admin_login.jsp").forward(request, response);
        }
    }
}