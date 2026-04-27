package com.example.dao;

import com.example.model.Product;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.jdbc.core.RowMapper;
import org.springframework.jdbc.support.GeneratedKeyHolder;
import org.springframework.jdbc.support.KeyHolder;
import org.springframework.stereotype.Repository;

import java.sql.PreparedStatement;
import java.sql.Statement;
import java.util.List;

@Repository
public class ProductDAOImpl implements ProductDAO {

    @Autowired
    private JdbcTemplate jdbcTemplate;

    private final RowMapper<Product> rowMapper = (rs, rowNum) -> {
        Product p = new Product();
        p.setId(rs.getLong("id"));
        p.setName(rs.getString("name"));
        p.setTitle(rs.getString("title"));
        p.setPrice(rs.getDouble("price"));
        p.setNotes(rs.getString("notes"));
        p.setImageUrl(rs.getString("image_url"));
        return p;
    };

    @Autowired
    public void initTable(JdbcTemplate jdbcTemplate) {
        jdbcTemplate.execute(
            "CREATE TABLE IF NOT EXISTS products (" +
            "id BIGINT AUTO_INCREMENT PRIMARY KEY," +
            "name VARCHAR(255) NOT NULL," +
            "title VARCHAR(255) NOT NULL," +
            "price DOUBLE NOT NULL," +
            "notes TEXT," +
            "image_url VARCHAR(500)" +
            ")"
        );
    }

    @Override
    public Product save(Product product) {
        String sql = "INSERT INTO products (name, title, price, notes, image_url) VALUES (?, ?, ?, ?, ?)";
        KeyHolder keyHolder = new GeneratedKeyHolder();
        jdbcTemplate.update(conn -> {
            PreparedStatement ps = conn.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS);
            ps.setString(1, product.getName());
            ps.setString(2, product.getTitle());
            ps.setDouble(3, product.getPrice());
            ps.setString(4, product.getNotes());
            ps.setString(5, product.getImageUrl());
            return ps;
        }, keyHolder);
        product.setId(keyHolder.getKey().longValue());
        return product;
    }

    @Override
    public List<Product> findAll() {
        return jdbcTemplate.query("SELECT * FROM products", rowMapper);
    }

    @Override
    public Product findById(Long id) {
        List<Product> results = jdbcTemplate.query(
            "SELECT * FROM products WHERE id = ?", rowMapper, id);
        return results.isEmpty() ? null : results.get(0);
    }

    @Override
    public Product update(Long id, Product product) {
        int rows = jdbcTemplate.update(
            "UPDATE products SET name=?, title=?, price=?, notes=?, image_url=? WHERE id=?",
            product.getName(), product.getTitle(), product.getPrice(),
            product.getNotes(), product.getImageUrl(), id);
        if (rows == 0) return null;
        product.setId(id);
        return product;
    }

    @Override
    public boolean delete(Long id) {
        return jdbcTemplate.update("DELETE FROM products WHERE id=?", id) > 0;
    }
}