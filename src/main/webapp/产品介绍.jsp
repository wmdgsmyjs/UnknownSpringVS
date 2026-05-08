<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<%@ page import="java.util.List" %>
<%@ page import="com.buzhichun.dao.ProductDAO" %>
<%@ page import="com.buzhichun.model.CartItem" %>
<%@ page import="com.buzhichun.model.User" %>
<%@ page import="com.buzhichun.service.CartService" %>
<%
    request.setCharacterEncoding("UTF-8");

    String view = request.getParameter("view");
    boolean cartView = "cart".equals(view);
    request.setAttribute("cartView", cartView);

    if (cartView) {
        User user = (User) session.getAttribute("user");
        if (user != null) {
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
        }
    } else {
        request.setAttribute("products", new ProductDAO().getAllProducts());
    }
%>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta http-equiv="X-UA-Compatible" content="IE=edge">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title><c:choose><c:when test="${cartView}">查看购物车</c:when><c:otherwise>产品介绍</c:otherwise></c:choose> - 不知春</title>
    <link rel="shortcut icon" href="${pageContext.request.contextPath}/img/logo1.jpg" type="image/x-icon">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style1.css">
    <script src="${pageContext.request.contextPath}/js/product.js" defer></script>
</head>
<body class="product-page">
    <nav class="navbar">
        <div class="navbar-container">
            <a href="${pageContext.request.contextPath}/index.jsp" class="logo">不知春</a>
            <ul class="navbar-menu">
                <li><a href="${pageContext.request.contextPath}/index.jsp">首页</a></li>
                <li>
                    <a href="#">关于我们</a>
                    <ul class="submenu">
                        <li><a href="#">公司简介</a></li>
                        <li><a href="${pageContext.request.contextPath}/产品介绍.jsp">产品介绍</a></li>
                    </ul>
                </li>
                <li><a href="${pageContext.request.contextPath}/产品介绍.jsp">明星产品</a></li>
                <li><a href="${pageContext.request.contextPath}/新闻动态.jsp">新闻动态</a></li>
                <li><a href="${pageContext.request.contextPath}/index.jsp?view=join">加盟</a></li>
                <li><a href="${pageContext.request.contextPath}/产品介绍.jsp?view=cart">查看购物车</a></li>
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

    <audio id="background-audio" preload="metadata">
        <source src="${pageContext.request.contextPath}/img/古风温馨的纯音乐com.mp3" type="audio/mpeg">
    </audio>

    <header class="product-hero">
        <div class="product-hero__content">
            <span class="product-hero__eyebrow"><c:choose><c:when test="${cartView}">我的茶单</c:when><c:otherwise>春茶上新</c:otherwise></c:choose></span>
            <h1><c:choose><c:when test="${cartView}">查看购物车</c:when><c:otherwise>把一杯春意，带回日常</c:otherwise></c:choose></h1>
            <p>
                <c:choose>
                    <c:when test="${cartView}">这里展示当前登录用户加入购物车的商品，数量、小计和总价都来自数据库。</c:when>
                    <c:otherwise>精选岩茶、普洱、铁观音、红茶与白茶，适合自饮、待客和礼赠。登录后即可把喜欢的茶品加入购物车。</c:otherwise>
                </c:choose>
            </p>
            <div class="product-hero__actions">
                <a class="product-hero__button" href="${pageContext.request.contextPath}/产品介绍.jsp">浏览商品</a>
                <a class="product-hero__link" href="${pageContext.request.contextPath}/产品介绍.jsp?view=cart">查看购物车</a>
            </div>
        </div>
    </header>

    <main class="product-main" id="product-list">
        <c:choose>
            <c:when test="${cartView}">
                <section class="section-heading">
                    <span>Cart</span>
                    <h2>我的购物车</h2>
                    <p>加入购物车后的商品会在这里显示，方便继续选购和核对数量。</p>
                </section>

                <c:choose>
                    <c:when test="${empty sessionScope.user}">
                        <section class="cart-empty">
                            <h2>请先登录</h2>
                            <p>登录后才能查看属于你的购物车。</p>
                            <a href="${pageContext.request.contextPath}/login.jsp">去登录</a>
                        </section>
                    </c:when>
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
                            <p>去商品页选择喜欢的茶品，点击加入购物车后这里就会显示。</p>
                            <a href="${pageContext.request.contextPath}/产品介绍.jsp">去选商品</a>
                        </section>
                    </c:otherwise>
                </c:choose>
            </c:when>
            <c:otherwise>
                <section class="section-heading">
                    <span>Products</span>
                    <h2>明星茶品</h2>
                    <p>所有商品来自数据库，后台新增或修改后这里会同步展示。选择数量后加入购物车，记录会保存到 MySQL 的 cart 表中。</p>
                </section>

                <c:if test="${param.added == '1'}">
                    <div class="product-message product-message--success">已加入购物车，数据库已保存。</div>
                </c:if>
                <c:if test="${param.error == '1'}">
                    <div class="product-message">加入购物车失败，请稍后再试。</div>
                </c:if>

                <div class="product-toolbar">
                    <div>
                        <strong>${fn:length(products)}</strong>
                        <span>款在售茶品</span>
                    </div>
                    <a href="${pageContext.request.contextPath}/admin_login.jsp">后台管理商品</a>
                </div>

                <div class="product-grid">
                    <c:choose>
                        <c:when test="${not empty products}">
                            <c:forEach items="${products}" var="product">
                                <article class="product-card">
                                    <div class="product-card__image">
                                        <img src="${pageContext.request.contextPath}/${product.imageUrl}" alt="${product.name}">
                                        <span class="product-card__badge">${product.category}</span>
                                    </div>
                                    <div class="product-card__body">
                                        <div class="product-card__meta">
                                            <span>库存 ${product.stock}</span>
                                            <span>编号 ${product.id}</span>
                                        </div>
                                        <h3>${product.name}</h3>
                                        <p>${product.description}</p>
                                        <div class="product-card__footer">
                                            <strong>￥<fmt:formatNumber value="${product.price}" pattern="0.00"/></strong>
                                            <form class="cart-form" action="${pageContext.request.contextPath}/add_cart.jsp" method="post">
                                                <input type="hidden" name="productId" value="${product.id}">
                                                <label>
                                                    <span>数量</span>
                                                    <input type="number" name="quantity" value="1" min="1" max="${product.stock}">
                                                </label>
                                                <button type="submit" class="add-to-cart-btn" <c:if test="${product.stock <= 0}">disabled</c:if>>
                                                    <c:choose>
                                                        <c:when test="${product.stock <= 0}">暂时缺货</c:when>
                                                        <c:otherwise>加入购物车</c:otherwise>
                                                    </c:choose>
                                                </button>
                                            </form>
                                        </div>
                                    </div>
                                </article>
                            </c:forEach>
                        </c:when>
                        <c:otherwise>
                            <div class="empty-products">
                                <h3>暂无商品</h3>
                                <p>请先登录后台添加商品，或执行项目里的数据库初始化脚本。</p>
                            </div>
                        </c:otherwise>
                    </c:choose>
                </div>
            </c:otherwise>
        </c:choose>
    </main>

    <footer class="product-footer">
        <p>Copyright &copy; 不知春茶叶系统</p>
    </footer>
</body>
</html>
