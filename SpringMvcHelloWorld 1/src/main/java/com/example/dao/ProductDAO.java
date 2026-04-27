package com.example.dao;

import com.example.model.Product;
import java.util.List;

public interface ProductDAO {
    Product save(Product product);
    List<Product> findAll();
    Product findById(Long id);
    Product update(Long id, Product product);
    boolean delete(Long id);
}