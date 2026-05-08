<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>不知春官网</title>
    <link rel="shortcut icon" href="${pageContext.request.contextPath}/img/logo1.jpg" type="image/x-icon">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style1.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/index.css">
    <style>
        .navbar-menu > li > a.active {
            color: #fff;
            background: rgba(255, 255, 255, 0.13);
        }

        .join-hero {
            min-height: 360px;
            padding: 124px 24px 58px;
            display: flex;
            align-items: flex-end;
            background:
                linear-gradient(90deg, rgba(21, 30, 19, 0.8), rgba(21, 30, 19, 0.45), rgba(21, 30, 19, 0.1)),
                url("${pageContext.request.contextPath}/img/banner.jpg") center / cover no-repeat;
            color: #fff;
        }

        .join-hero__content,
        .join-main {
            width: min(1180px, calc(100% - 40px));
            margin: 0 auto;
        }

        .join-hero span,
        .join-tag,
        .join-section-title span {
            display: inline-flex;
            align-items: center;
            min-height: 30px;
            padding: 6px 12px;
            border-radius: 999px;
            font-size: 14px;
        }

        .join-hero span {
            background: rgba(255, 255, 255, 0.18);
            color: #fff;
        }

        .join-hero h1 {
            margin: 18px 0 12px;
            font-size: 46px;
            line-height: 1.15;
            letter-spacing: 0;
        }

        .join-hero p {
            max-width: 640px;
            margin: 0;
            color: rgba(255, 255, 255, 0.9);
            font-size: 18px;
            line-height: 1.8;
        }

        .join-main {
            padding: 50px 0 70px;
        }

        .join-section-title {
            margin-bottom: 26px;
            text-align: center;
        }

        .join-section-title span,
        .join-tag {
            background: #e7f0df;
            color: #52663f;
            font-weight: 700;
        }

        .join-section-title h2 {
            margin: 14px 0 10px;
            color: #263521;
            font-size: 34px;
            line-height: 1.25;
            letter-spacing: 0;
        }

        .join-section-title p,
        .join-intro p,
        .join-card p,
        .join-contact p {
            color: #6e675d;
            line-height: 1.8;
        }

        .join-intro {
            display: grid;
            grid-template-columns: minmax(0, 1fr) 38%;
            overflow: hidden;
            margin-bottom: 24px;
            border: 1px solid rgba(92, 112, 72, 0.18);
            border-radius: 8px;
            background: #fff;
            box-shadow: 0 18px 42px rgba(40, 50, 34, 0.1);
        }

        .join-intro__body,
        .join-card,
        .join-contact {
            padding: 24px;
        }

        .join-intro__body {
            padding: 34px;
        }

        .join-intro h2,
        .join-card h3,
        .join-contact h2 {
            margin: 16px 0 10px;
            color: #263521;
            line-height: 1.35;
            letter-spacing: 0;
        }

        .join-intro h2 {
            font-size: 30px;
        }

        .join-intro__image {
            min-height: 320px;
            background: #eee8dc;
        }

        .join-intro__image img {
            width: 100%;
            height: 100%;
            display: block;
            object-fit: cover;
        }

        .join-grid {
            display: grid;
            grid-template-columns: repeat(3, minmax(0, 1fr));
            gap: 22px;
            margin-bottom: 24px;
        }

        .join-card,
        .join-contact {
            border: 1px solid rgba(92, 112, 72, 0.18);
            border-radius: 8px;
            background: #fff;
            box-shadow: 0 14px 34px rgba(40, 50, 34, 0.08);
        }

        .join-contact {
            display: grid;
            grid-template-columns: 1fr auto;
            gap: 20px;
            align-items: center;
        }

        .join-contact a {
            display: inline-flex;
            align-items: center;
            justify-content: center;
            min-height: 44px;
            padding: 0 20px;
            border-radius: 6px;
            background: #52663f;
            color: #fff;
            font-weight: 700;
        }

        @media (max-width: 900px) {
            .join-intro,
            .join-grid,
            .join-contact {
                grid-template-columns: 1fr;
            }
        }
    </style>
</head>
<body>
    <nav class="navbar">
        <div class="navbar-container">
            <a href="${pageContext.request.contextPath}/index.jsp" class="logo">不知春</a>
            <ul class="navbar-menu">
                <li><a href="${pageContext.request.contextPath}/index.jsp">首页</a></li>
                <li>
                    <a href="${pageContext.request.contextPath}#">关于我们</a>
                    <ul class="submenu">
                        <li><a href="${pageContext.request.contextPath}#">公司简介</a></li>
                        <li><a href="${pageContext.request.contextPath}/产品介绍.jsp">产品介绍</a></li>
                    </ul>
                </li>
                <li><a href="${pageContext.request.contextPath}/产品介绍.jsp">明星产品</a></li>
                <li><a href="${pageContext.request.contextPath}/新闻动态.jsp">新闻动态</a></li>
                <li><a <c:if test="${param.view == 'join'}">class="active"</c:if> href="${pageContext.request.contextPath}/index.jsp?view=join">加盟</a></li>
                <li><a href="${pageContext.request.contextPath}/产品介绍.jsp?view=cart">查看购物车</a></li>
                <li><a href="${pageContext.request.contextPath}/admin_login.jsp">管理员登录</a></li>
                <c:choose>
                    <c:when test="${not empty sessionScope.user}">
                        <li><a href="#">欢迎, ${sessionScope.user.username}</a></li>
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
    <c:choose>
        <c:when test="${param.view == 'join'}">
            <header class="join-hero">
                <div class="join-hero__content">
                    <span>Join Us</span>
                    <h1>加盟不知春</h1>
                    <p>以一杯好茶连接更多城市，为合作伙伴提供产品、运营、培训与门店支持。</p>
                </div>
            </header>

            <main class="join-main">
                <section class="join-section-title">
                    <span>Cooperation</span>
                    <h2>携手开一家有茶香的店</h2>
                    <p>不知春围绕优质茶品、稳定供应和茶文化体验打造加盟体系，帮助门店更从容地服务本地顾客。</p>
                </section>

                <section class="join-intro">
                    <div class="join-intro__body">
                        <span class="join-tag">加盟支持</span>
                        <h2>从选品到开业，提供完整门店支持</h2>
                        <p>我们会根据门店位置、客群需求和经营面积，协助规划产品组合、陈列动线、活动节奏和人员培训，让新店更快进入稳定经营状态。</p>
                    </div>
                    <div class="join-intro__image">
                        <img src="${pageContext.request.contextPath}/img/茶室.png" alt="不知春茶室">
                    </div>
                </section>

                <section class="join-grid">
                    <article class="join-card">
                        <span class="join-tag">产品体系</span>
                        <h3>精选茶品供应</h3>
                        <p>提供岩茶、白茶、红茶、普洱等多品类茶品，满足日常零售、礼盒销售和茶席体验。</p>
                    </article>

                    <article class="join-card">
                        <span class="join-tag">运营培训</span>
                        <h3>茶艺与服务指导</h3>
                        <p>围绕冲泡标准、顾客接待、门店陈列和会员维护提供培训，帮助团队保持稳定服务质量。</p>
                    </article>

                    <article class="join-card">
                        <span class="join-tag">活动赋能</span>
                        <h3>节令营销方案</h3>
                        <p>结合春茶上市、节日礼赠和茶文化课堂，提供门店活动主题与宣传内容参考。</p>
                    </article>
                </section>

                <section class="join-contact">
                    <div>
                        <span class="join-tag">申请咨询</span>
                        <h2>欢迎了解加盟合作</h2>
                        <p>如果你认可不知春的茶品与服务理念，可以先通过注册或登录留下信息，后续由工作人员继续沟通合作细节。</p>
                    </div>
                    <a href="${pageContext.request.contextPath}/register.jsp">提交意向</a>
                </section>
            </main>
        </c:when>
        <c:otherwise>
            <section class="banner">
                <div class="container"></div>
            </section>

    <main>
        <section class="hero">
            <div class="hero-text">
                <h1>欢迎来到茶叶之家</h1>
                <p>品味经典茶文化，享受健康生活。</p>
                <a href="${pageContext.request.contextPath}/产品介绍.jsp" class="btn">查看我们的茶叶</a>
            </div>
        </section>

        <section class="about">
            <h2>我们的茶叶</h2>
            <p>我们提供多种精选茶叶，包括绿茶、红茶、乌龙茶等，每一片茶叶都来自优质的茶园，经过精心挑选和加工。</p>
            <div class="image-gallery">
                <img src="${pageContext.request.contextPath}/img/岩茶.png" alt="岩茶" class="gallery-item">
                <img src="${pageContext.request.contextPath}/img/铁观音.png" alt="红茶" class="gallery-item">
                <img src="${pageContext.request.contextPath}/img/白茶.png" alt="乌龙茶" class="gallery-item">
            </div>
        </section>

        <section class="services">
            <h2>我们的服务</h2>
            <ul>
                <li><h3>优质茶叶</h3><p>提供来自世界各地的精选茶叶。</p></li>
                <li><h3>快速配送</h3><p>享受便捷的茶叶配送服务，快速送达。</p></li>
                <li><h3>茶文化体验</h3><p>深入了解茶叶文化，参与我们的茶艺活动。</p></li>
            </ul>
        </section>
    </main>
        </c:otherwise>
    </c:choose>

    <footer>
        <ul align="center">
            <li>Copyright &copy; 不知春</li>
        </ul>
    </footer>
    
    <script src="${pageContext.request.contextPath}/js/index1.js"></script> 
</body>
</html>
