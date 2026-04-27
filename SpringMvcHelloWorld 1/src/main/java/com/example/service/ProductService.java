package com.example.service;

import com.example.dao.ProductDAO;
import com.example.model.Product;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
public class ProductService {

    @Autowired
    private ProductDAO productDAO;

    public Product createProduct(Product product) {
        return productDAO.save(product);
    }

    public List<Product> getAllProducts() {
        return productDAO.findAll();
    }

    public Product getProductById(Long id) {
        return productDAO.findById(id);
    }

    public Product updateProduct(Long id, Product product) {
        return productDAO.update(id, product);
    }

    public boolean deleteProduct(Long id) {
        return productDAO.delete(id);
    }
}