<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>注册 - 不知春</title>
    <link rel="shortcut icon" href="${pageContext.request.contextPath}/img/logo1.jpg" type="image/x-icon">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/login.css">
    <script src="${pageContext.request.contextPath}/js/register.js" defer></script>
</head>
<body>
    <header>
        <nav class="navbar">
            <div class="navbar-container">
                <a href="${pageContext.request.contextPath}/index.jsp" class="logo">不知春</a>
                <ul class="navbar-menu">
                    <li><a href="${pageContext.request.contextPath}/index.jsp">首页</a></li>
                    <li><a href="${pageContext.request.contextPath}/products">产品介绍</a></li>
                    <li><a href="${pageContext.request.contextPath}/login.jsp">登录用户</a></li>
                     <li><a href="${pageContext.request.contextPath}/admin_login.jsp">管理员登录</a></li>
                </ul>
            </div>
        </nav>
    </header>

    <main>
        <section class="login-form">
            <h1>用户注册</h1>
            <form action="${pageContext.request.contextPath}/register" method="post">
                <div class="form-group">
                    <label for="username">用户名</label>
                    <input type="text" id="username" name="username" required>
                </div>
                <div class="form-group">
                    <label for="password">密码</label>
                    <input type="password" id="password" name="password" required>
                </div>
                <div class="form-group">
                    <label for="email">邮箱</label>
                    <input type="email" id="email" name="email" required>
                </div>
                <div class="form-group">
                    <label for="phone">手机号</label>
                    <input type="tel" id="phone" name="phone">
                </div>
                <button type="submit">注册</button>
            </form>
            
            <c:if test="${not empty error}">
                <div class="error-message" style="color:red; margin-top:10px;">
                    ${error}
                </div>
            </c:if>
        </section>
    </main>

    <footer>
        <p>Copyright &copy; 不知春  </p>
    </footer>
</body>
</html>