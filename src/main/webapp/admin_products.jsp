<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>商品管理 - 不知春</title>
    <link rel="shortcut icon" href="${pageContext.request.contextPath}/img/logo1.jpg" type="image/x-icon">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/admin.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
</head>
<body>
    <div class="admin-container">
        <!-- 侧边栏导航 -->
        <div class="sidebar">
            <div class="logo">不知春后台</div>
            <ul class="menu">
                <li class="active"><a href="${pageContext.request.contextPath}/admin/products"><i class="fas fa-box"></i> 商品管理</a></li>
                <li><a href="#"><i class="fas fa-users"></i> 用户管理</a></li>
                <li><a href="#"><i class="fas fa-shopping-cart"></i> 订单管理</a></li>
                <li><a href="${pageContext.request.contextPath}/index.jsp"><i class="fas fa-home"></i> 返回前台</a></li>
                <li><a href="${pageContext.request.contextPath}/admin/logout"><i class="fas fa-sign-out-alt"></i> 退出</a></li>
            </ul>
        </div>
        
        <!-- 主内容区 -->
        <div class="main-content">
            <div class="header">
                <h2>商品管理</h2>
                <div class="admin-info">
                    <i class="fas fa-user-circle"></i>
                    <span>${sessionScope.admin.username}</span>
                </div>
            </div>
            
            <div class="content">
                <div class="card">
                    <div class="card-header">
                        <h3>商品列表</h3>
                        <button class="btn btn-primary" onclick="openAddModal()">
                            <i class="fas fa-plus"></i> 添加商品
                        </button>
                    </div>
                    
                    <div class="card-body">
                        <table>
                            <thead>
                                <tr>
                                    <th>ID</th>
                                    <th>商品名称</th>
                                    <th>价格</th>
                                    <th>库存</th>
                                    <th>分类</th>
                                    <th>操作</th>
                                </tr>
                            </thead>
                            <tbody>
                                <c:forEach items="${products}" var="product">
                                    <tr>
                                        <td>${product.id}</td>
                                        <td>${product.name}</td>
                                        <td>¥${product.price}</td>
                                        <td>${product.stock}</td>
                                        <td>${product.category}</td>
                                        <td>
                                            <button class="btn btn-sm btn-edit" onclick="openEditModal(${product.id}, '${product.name}', ${product.price}, ${product.stock}, '${product.category}', '${product.description}', '${product.imageUrl}')">
                                                <i class="fas fa-edit"></i> 编辑
                                            </button>
                                            <form action="${pageContext.request.contextPath}/admin/products" method="post" style="display:inline;">
                                                <input type="hidden" name="action" value="delete">
                                                <input type="hidden" name="id" value="${product.id}">
                                                <button type="submit" class="btn btn-sm btn-danger" onclick="return confirm('确定要删除这个商品吗？')">
                                                    <i class="fas fa-trash"></i> 删除
                                                </button>
                                            </form>
                                        </td>
                                    </tr>
                                </c:forEach>
                            </tbody>
                        </table>
                    </div>
                </div>
            </div>
        </div>
    </div>
    
    <!-- 添加商品模态框 -->
    <div class="modal" id="addModal">
        <div class="modal-content">
            <span class="close" onclick="closeAddModal()">&times;</span>
            <h3>添加新商品</h3>
            <form action="${pageContext.request.contextPath}/admin/products" method="post">
                <input type="hidden" name="action" value="add">
                <div class="form-group">
                    <label for="addName">商品名称</label>
                    <input type="text" id="addName" name="name" required>
                </div>
                <div class="form-group">
                    <label for="addDescription">描述</label>
                    <textarea id="addDescription" name="description" rows="3" required></textarea>
                </div>
                <div class="form-group">
                    <label for="addPrice">价格</label>
                    <input type="number" id="addPrice" name="price" step="0.01" min="0" required>
                </div>
                <div class="form-group">
                    <label for="addStock">库存</label>
                    <input type="number" id="addStock" name="stock" min="0" required>
                </div>
                <div class="form-group">
                    <label for="addCategory">分类</label>
                    <input type="text" id="addCategory" name="category" required>
                </div>
                <div class="form-group">
                    <label for="addImageUrl">图片URL</label>
                    <input type="text" id="addImageUrl" name="imageUrl" required>
                </div>
                <div class="form-actions">
                    <button type="button" class="btn btn-secondary" onclick="closeAddModal()">取消</button>
                    <button type="submit" class="btn btn-primary">添加</button>
                </div>
            </form>
        </div>
    </div>
    
    <!-- 编辑商品模态框 -->
    <div class="modal" id="editModal">
        <div class="modal-content">
            <span class="close" onclick="closeEditModal()">&times;</span>
            <h3>编辑商品</h3>
            <form action="${pageContext.request.contextPath}/admin/products" method="post">
                <input type="hidden" name="action" value="update">
                <input type="hidden" id="editId" name="id">
                <div class="form-group">
                    <label for="editName">商品名称</label>
                    <input type="text" id="editName" name="name" required>
                </div>
                <div class="form-group">
                    <label for="editDescription">描述</label>
                    <textarea id="editDescription" name="description" rows="3" required></textarea>
                </div>
                <div class="form-group">
                    <label for="editPrice">价格</label>
                    <input type="number" id="editPrice" name="price" step="0.01" min="0" required>
                </div>
                <div class="form-group">
                    <label for="editStock">库存</label>
                    <input type="number" id="editStock" name="stock" min="0" required>
                </div>
                <div class="form-group">
                    <label for="editCategory">分类</label>
                    <input type="text" id="editCategory" name="category" required>
                </div>
                <div class="form-group">
                    <label for="editImageUrl">图片URL</label>
                    <input type="text" id="editImageUrl" name="imageUrl" required>
                </div>
                <div class="form-actions">
                    <button type="button" class="btn btn-secondary" onclick="closeEditModal()">取消</button>
                    <button type="submit" class="btn btn-primary">保存</button>
                </div>
            </form>
        </div>
    </div>
    
    <script>
        // 添加商品模态框控制
        function openAddModal() {
            document.getElementById('addModal').style.display = 'block';
        }
        
        function closeAddModal() {
            document.getElementById('addModal').style.display = 'none';
        }
        
        // 编辑商品模态框控制
        function openEditModal(id, name, price, stock, category, description, imageUrl) {
            document.getElementById('editId').value = id;
            document.getElementById('editName').value = name;
            document.getElementById('editPrice').value = price;
            document.getElementById('editStock').value = stock;
            document.getElementById('editCategory').value = category;
            document.getElementById('editDescription').value = description;
            document.getElementById('editImageUrl').value = imageUrl;
            document.getElementById('editModal').style.display = 'block';
        }
        
        function closeEditModal() {
            document.getElementById('editModal').style.display = 'none';
        }
        
        // 点击模态框外部关闭模态框
        window.onclick = function(event) {
            const addModal = document.getElementById('addModal');
            const editModal = document.getElementById('editModal');
            
            if (event.target === addModal) {
                addModal.style.display = "none";
            }
            if (event.target === editModal) {
                editModal.style.display = "none";
            }
        }
    </script>
</body>
</html>
