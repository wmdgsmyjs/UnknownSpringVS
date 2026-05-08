<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ page import="java.util.List" %>
<%@ page import="com.buzhichun.model.User" %>
<%@ page import="com.buzhichun.model.CartItem" %>
<%@ page import="com.buzhichun.service.CartService" %>
<%
    User user = (User) session.getAttribute("user");
    if (user == null) {
        response.sendRedirect(request.getContextPath() + "/login.jsp");
        return;
    }

    List<CartItem> cartItems = new CartService().getCartItems(user.getId());
    double totalAmount = 0;
    int totalQuantity = 0;
    for (CartItem item : cartItems) {
        totalAmount += item.getSubtotal();
        totalQuantity += item.getQuantity();
    }

    request.setAttribute("cartItems", cartItems);
    request.setAttribute("totalAmount", totalAmount);
    request.setAttribute("totalQuantity", totalQuantity);
%>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>查看购物车 - 不知春</title>
    <link rel="shortcut icon" href="${pageContext.request.contextPath}/img/logo1.jpg" type="image/x-icon">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style1.css">
</head>
<body class="cart-page">
    <nav class="navbar">
        <div class="navbar-container">
            <a href="${pageContext.request.contextPath}/index.jsp" class="logo">不知春</a>
            <ul class="navbar-menu">
                <li><a href="${pageContext.request.contextPath}/index.jsp">首页</a></li>
                <li><a href="${pageContext.request.contextPath}/产品介绍.jsp">商品页</a></li>
                <li><a href="${pageContext.request.contextPath}/cart_view.jsp">查看购物车</a></li>
                <li><a href="${pageContext.request.contextPath}/logout">退出</a></li>
            </ul>
        </div>
    </nav>

    <main class="cart-main">
        <section class="cart-header">
            <span>Cart</span>
            <h1>我的购物车</h1>
            <p>这里显示你加入购物车的商品，数据来自 MySQL 的 cart 表。</p>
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
                        <h2>购物车汇总</h2>
                        <div>
                            <span>商品总数</span>
                            <strong>${totalQuantity}</strong>
                        </div>
                        <div>
                            <span>商品金额</span>
                            <strong>￥<fmt:formatNumber value="${totalAmount}" pattern="0.00"/></strong>
                        </div>
                        <a href="${pageContext.request.contextPath}/产品介绍.jsp">继续选购</a>
                    </aside>
                </section>
            </c:when>
            <c:otherwise>
                <section class="cart-empty">
                    <h2>购物车还是空的</h2>
                    <p>去商品页选择商品，点击加入购物车后这里就会显示。</p>
                    <a href="${pageContext.request.contextPath}/产品介绍.jsp">去选商品</a>
                </section>
            </c:otherwise>
        </c:choose>
    </main>
</body>
</html>
