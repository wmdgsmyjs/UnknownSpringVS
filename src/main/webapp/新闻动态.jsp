<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta http-equiv="X-UA-Compatible" content="IE=edge">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>新闻动态 - 不知春</title>
    <link rel="shortcut icon" href="${pageContext.request.contextPath}/img/logo1.jpg" type="image/x-icon">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style1.css?v=news20260508">
    <style>
        .navbar-menu > li > a.active {
            color: #fff;
            background: rgba(255, 255, 255, 0.13);
        }

        .news-page {
            min-height: 100vh;
            background: #f5f1e8;
        }

        .news-hero {
            min-height: 340px;
            padding: 124px 24px 58px;
            display: flex;
            align-items: flex-end;
            background:
                linear-gradient(90deg, rgba(21, 30, 19, 0.78), rgba(21, 30, 19, 0.42), rgba(21, 30, 19, 0.08)),
                url("${pageContext.request.contextPath}/img/banner.jpg") center / cover no-repeat;
            color: #fff;
        }

        .news-hero__content,
        .news-main {
            width: min(1180px, calc(100% - 40px));
            margin: 0 auto;
        }

        .news-hero__content span,
        .section-heading span,
        .news-tag {
            display: inline-flex;
            align-items: center;
            min-height: 30px;
            padding: 6px 12px;
            border-radius: 999px;
            font-size: 14px;
        }

        .news-hero__content span {
            background: rgba(255, 255, 255, 0.18);
            color: #fff;
        }

        .news-hero h1 {
            margin: 18px 0 12px;
            font-size: 46px;
            line-height: 1.15;
            letter-spacing: 0;
        }

        .news-hero p {
            max-width: 620px;
            margin: 0;
            color: rgba(255, 255, 255, 0.9);
            font-size: 18px;
            line-height: 1.8;
        }

        .news-main {
            padding: 50px 0 70px;
        }

        .section-heading {
            margin-bottom: 26px;
            text-align: center;
        }

        .section-heading span,
        .news-tag {
            background: #e7f0df;
            color: #52663f;
            font-weight: 700;
        }

        .section-heading h2 {
            margin: 14px 0 10px;
            color: #263521;
            font-size: 34px;
            line-height: 1.25;
            letter-spacing: 0;
        }

        .section-heading p {
            max-width: 680px;
            margin: 0 auto;
            color: #6f6a60;
            line-height: 1.8;
        }

        .news-feature {
            display: grid;
            grid-template-columns: 42% minmax(0, 1fr);
            overflow: hidden;
            margin-bottom: 24px;
            border: 1px solid rgba(92, 112, 72, 0.18);
            border-radius: 8px;
            background: #fff;
            box-shadow: 0 18px 42px rgba(40, 50, 34, 0.1);
        }

        .news-feature__image {
            min-height: 300px;
            background: #eee8dc;
        }

        .news-feature__image img {
            width: 100%;
            height: 100%;
            display: block;
            object-fit: cover;
        }

        .news-feature__body {
            padding: 32px;
        }

        .news-feature h2,
        .news-card h3 {
            margin: 16px 0 12px;
            color: #263521;
            line-height: 1.35;
            letter-spacing: 0;
        }

        .news-feature h2 {
            font-size: 30px;
        }

        .news-feature p,
        .news-card p {
            margin: 0 0 18px;
            color: #6e675d;
            line-height: 1.8;
        }

        .news-meta {
            display: flex;
            align-items: center;
            justify-content: space-between;
            gap: 14px;
            color: #8a806f;
            font-size: 14px;
        }

        .news-list {
            display: grid;
            grid-template-columns: repeat(3, minmax(0, 1fr));
            gap: 22px;
        }

        .news-card {
            min-width: 0;
            padding: 24px;
            border: 1px solid rgba(92, 112, 72, 0.18);
            border-radius: 8px;
            background: #fff;
            box-shadow: 0 14px 34px rgba(40, 50, 34, 0.08);
        }

        .news-card h3 {
            font-size: 22px;
        }

        @media (max-width: 900px) {
            .news-feature,
            .news-list {
                grid-template-columns: 1fr;
            }

            .news-feature__image {
                min-height: 240px;
            }
        }

        @media (max-width: 768px) {
            .news-hero {
                min-height: 320px;
                padding: 48px 20px 42px;
            }

            .news-hero__content,
            .news-main {
                width: min(100% - 28px, 1180px);
            }

            .news-hero h1 {
                font-size: 36px;
            }

            .news-hero p {
                font-size: 16px;
            }

            .news-feature__body,
            .news-card {
                padding: 22px;
            }
        }
    </style>
</head>
<body class="news-page">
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
                <li><a class="active" href="${pageContext.request.contextPath}/新闻动态.jsp">新闻动态</a></li>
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

    <header class="news-hero">
        <div class="news-hero__content">
            <span>News</span>
            <h1>新闻动态</h1>
            <p>记录茶园采摘、门店活动、茶艺课堂与新品上市，把不知春的新鲜消息送到你面前。</p>
        </div>
    </header>

    <main class="news-main">
        <section class="section-heading">
            <span>Latest</span>
            <h2>近期动态</h2>
            <p>围绕春茶上新、茶文化体验和门店服务整理的最新资讯。</p>
        </section>

        <section class="news-feature">
            <div class="news-feature__image">
                <img src="${pageContext.request.contextPath}/img/茶室.png" alt="茶室活动现场">
            </div>
            <div class="news-feature__body">
                <span class="news-tag">品牌活动</span>
                <h2>不知春茶艺体验周开启，邀您共品一盏春意</h2>
                <p>本周门店将安排茶艺展示、闻香识茶和冲泡体验，顾客可现场了解岩茶、红茶与白茶的风味差异，感受传统茶文化的温度。</p>
                <div class="news-meta">
                    <span>2026-05-08</span>
                    <span>不知春门店</span>
                </div>
            </div>
        </section>

        <section class="news-list">
            <article class="news-card">
                <span class="news-tag">新品上市</span>
                <h3>春季精选茶礼上新，适合自饮与赠礼</h3>
                <p>新茶礼盒采用清雅包装，搭配多款人气茶品，满足家庭待客、商务伴手礼等不同场景。</p>
                <div class="news-meta">
                    <span>2026-05-05</span>
                    <span>新品中心</span>
                </div>
            </article>

            <article class="news-card">
                <span class="news-tag">茶园纪实</span>
                <h3>高山茶园完成春茶采摘，鲜叶品质稳定</h3>
                <p>采摘团队坚持标准化选叶，从源头保证茶汤香气与口感，让每一杯茶都保留自然清香。</p>
                <div class="news-meta">
                    <span>2026-04-28</span>
                    <span>茶园基地</span>
                </div>
            </article>

            <article class="news-card">
                <span class="news-tag">茶学课堂</span>
                <h3>家庭泡茶小课上线，掌握水温与出汤时间</h3>
                <p>围绕绿茶、乌龙茶、普洱等常见茶类，整理简单易学的冲泡技巧，帮助新手轻松入门。</p>
                <div class="news-meta">
                    <span>2026-04-20</span>
                    <span>茶文化课堂</span>
                </div>
            </article>
        </section>
    </main>

    <footer class="product-footer">
        <p>Copyright &copy; 不知春茶叶系统</p>
    </footer>
</body>
</html>
