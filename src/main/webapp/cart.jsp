<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>我的购物车 - 不知春</title>
    <link rel="shortcut icon" href="${pageContext.request.contextPath}/img/logo1.jpg" type="image/x-icon">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style1.css">
</head>
<body class="cart-page">
    <nav class="navbar">
        <div class="navbar-container">
            <a href="${pageContext.request.contextPath}/index.jsp" class="logo">不知春</a>
            <ul class="navbar-menu">
                <li><a href="${pageContext.request.contextPath}/index.jsp">首页</a></li>
                <li><a href="${pageContext.request.contextPath}/products">商品页</a></li>
                <li><a href="${pageContext.request.contextPath}/cart">查看购物车</a></li>
                <li><a href="${pageContext.request.contextPath}/admin_login.jsp">管理员登录</a></li>
                <c:choose>
                    <c:when test="${not empty sessionScope.user}">
                        <li><a href="#">欢迎，${sessionScope.user.username}</a></li>
                        <li><a href="${pageContext.request.contextPath}/logout">退出</a></li>
                    </c:when>
                    <c:otherwise>
                        <li><a href="${pageContext.request.contextPath}/login.jsp">登录</a></li>
                        <li><a href="${pageContext.request.contextPath}/register.jsp">注册</a></li>
                    </c:otherwise>
                </c:choose>
            </ul>
        </div>
    </nav>

    <main class="cart-main">
        <section class="cart-header">
            <span>Cart</span>
            <h1>我的购物车</h1>
            <p>这里展示当前登录用户已经加入购物车的商品，数据来自 MySQL 的 cart 表。</p>
        </section>

        <c:choose>
            <c:when test="${not empty cartItems}">
                <section class="cart-layout">
                    <div class="cart-list">
                        <c:forEach items="${cartItems}" var="item">
                            <article class="cart-item">
                                <div class="cart-item__image">
                                    <img src="${pageContext.request.contextPath}/${item.productImageUrl}" alt="${item.productName}">
                                </div>
                                <div class="cart-item__body">
                                    <div class="cart-item__meta">
                                        <span>${item.productCategory}</span>
                                        <span>数量 ${item.quantity}</span>
                                    </div>
                                    <h2>${item.productName}</h2>
                                    <p>${item.productDescription}</p>
                                    <div class="cart-item__price">
                                        <span>单价 ￥<fmt:formatNumber value="${item.productPrice}" pattern="0.00"/></span>
                                        <strong>小计 ￥<fmt:formatNumber value="${item.subtotal}" pattern="0.00"/></strong>
                                    </div>
                                </div>
                            </article>
                        </c:forEach>
                    </div>

                    <aside class="cart-summary">
                        <h2>订单汇总</h2>
                        <div>
                            <span>商品总数</span>
                            <strong>${totalQuantity}</strong>
                        </div>
                        <div>
                            <span>商品金额</span>
                            <strong>￥<fmt:formatNumber value="${totalAmount}" pattern="0.00"/></strong>
                        </div>
                        <a href="${pageContext.request.contextPath}/products">继续选购</a>
                    </aside>
                </section>
            </c:when>
            <c:otherwise>
                <section class="cart-empty">
                    <h2>购物车还是空的</h2>
                    <p>去商品页挑几款喜欢的茶品吧，加入后这里会立即显示。</p>
                    <a href="${pageContext.request.contextPath}/products">去选商品</a>
                </section>
            </c:otherwise>
        </c:choose>
    </main>
</body>
</html>
