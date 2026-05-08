package com.buzhichun.service;

import com.buzhichun.dao.ProductDAO;
import com.buzhichun.model.Product;
import java.util.List;

public class ProductService {
    private ProductDAO productDao = new ProductDAO();

    public List<Product> getAllProducts() {
        return productDao.getAllProducts();
    }

    public Product getProductById(int id) {
        return productDao.findById(id);
    }
 // 添加商品
    public boolean addProduct(Product product) {
        return productDao.addProduct(product);
    }

    // 更新商品
    public boolean updateProduct(Product product) {
        return productDao.updateProduct(product);
    }

    // 删除商品
    public boolean deleteProduct(int id) {
        return productDao.deleteProduct(id);
    }
}