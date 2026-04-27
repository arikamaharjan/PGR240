package com.example.controller;

import com.example.model.Product;
import com.example.service.ProductService;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.validation.Valid;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.validation.BindingResult;
import org.springframework.validation.FieldError;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.multipart.MultipartFile;

import java.io.File;
import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.UUID;

@Controller
public class ProductController {

    private static final Logger logger = LoggerFactory.getLogger(ProductController.class);

    // Permanent folder outside Tomcat - survives redeploys and restarts
    private static final String UPLOAD_DIR = "C:/Users/Arika/AppData/Local/hissi-uploads";

    @Autowired
    private ProductService productService;

    @GetMapping("/products/new")
    public String showProductForm() {
        return "productForm";
    }

    @GetMapping("/products")
    public String showProducts(Model model) {
        model.addAttribute("products", productService.getAllProducts());
        return "productList";
    }

    @PostMapping("/api/products/upload-image")
    @ResponseBody
    public ResponseEntity<?> uploadImage(
            @RequestParam("image") MultipartFile file,
            HttpServletRequest request) {

        if (file.isEmpty()) {
            Map<String, Object> res = new HashMap<>();
            res.put("status", "error");
            res.put("message", "No file selected");
            return ResponseEntity.badRequest().body(res);
        }

        String contentType = file.getContentType();
        if (contentType == null || !contentType.startsWith("image/")) {
            Map<String, Object> res = new HashMap<>();
            res.put("status", "error");
            res.put("message", "Only image files allowed");
            return ResponseEntity.badRequest().body(res);
        }

        try {
            File dir = new File(UPLOAD_DIR);
            if (!dir.exists()) {
                dir.mkdirs();
            }

            String originalName = file.getOriginalFilename();
            String extension = ".jpg";

            if (originalName != null && originalName.contains(".")) {
                extension = originalName.substring(originalName.lastIndexOf(".")).toLowerCase();
            }

            String savedFilename = UUID.randomUUID().toString() + extension;

            Path savePath = Paths.get(UPLOAD_DIR, savedFilename);
            Files.write(savePath, file.getBytes());

            logger.info("Image saved to: {}", savePath);

            // Store relative URL - served via /hissi-img/ mapping
            String relativeUrl = "/hissi-img/" + savedFilename;

            Map<String, Object> res = new HashMap<>();
            res.put("status", "success");
            res.put("filename", savedFilename);
            res.put("url", relativeUrl);

            return ResponseEntity.ok(res);

        } catch (IOException e) {
            logger.error("Failed to save image: {}", e.getMessage(), e);

            Map<String, Object> res = new HashMap<>();
            res.put("status", "error");
            res.put("message", "Failed to save image: " + e.getMessage());

            return ResponseEntity.status(500).body(res);
        }
    }

    @PostMapping("/api/products")
    @ResponseBody
    public ResponseEntity<?> createProduct(
            @Valid @RequestBody Product product,
            BindingResult br) {

        if (br.hasErrors()) {
            return buildErrorResponse(br);
        }

        try {
            Product saved = productService.createProduct(product);

            Map<String, Object> res = new HashMap<>();
            res.put("status", "success");
            res.put("message", "Product created successfully");
            res.put("product", saved);

            return ResponseEntity.ok(res);

        } catch (Exception e) {
            logger.error("Error creating product: {}", e.getMessage(), e);

            Map<String, Object> res = new HashMap<>();
            res.put("status", "error");
            res.put("message", "Failed to create product");

            return ResponseEntity.status(500).body(res);
        }
    }

    @GetMapping("/api/products")
    @ResponseBody
    public ResponseEntity<?> getAllProducts() {
        try {
            List<Product> products = productService.getAllProducts();

            Map<String, Object> res = new HashMap<>();
            res.put("status", "success");
            res.put("count", products.size());
            res.put("products", products);

            return ResponseEntity.ok(res);

        } catch (Exception e) {
            Map<String, Object> res = new HashMap<>();
            res.put("status", "error");
            res.put("message", "Failed to fetch products");

            return ResponseEntity.status(500).body(res);
        }
    }

    @GetMapping("/api/products/{id}")
    @ResponseBody
    public ResponseEntity<?> getProductById(@PathVariable("id") Long id) {

        Product product = productService.getProductById(id);

        if (product == null) {
            Map<String, Object> res = new HashMap<>();
            res.put("status", "error");
            res.put("message", "Product not found with id: " + id);

            return ResponseEntity.status(404).body(res);
        }

        Map<String, Object> res = new HashMap<>();
        res.put("status", "success");
        res.put("product", product);

        return ResponseEntity.ok(res);
    }

    @PutMapping("/api/products/{id}")
    @ResponseBody
    public ResponseEntity<?> updateProduct(
            @PathVariable("id") Long id,
            @Valid @RequestBody Product product,
            BindingResult br) {

        if (br.hasErrors()) {
            return buildErrorResponse(br);
        }

        Product updated = productService.updateProduct(id, product);

        if (updated == null) {
            Map<String, Object> res = new HashMap<>();
            res.put("status", "error");
            res.put("message", "Product not found with id: " + id);

            return ResponseEntity.status(404).body(res);
        }

        Map<String, Object> res = new HashMap<>();
        res.put("status", "success");
        res.put("message", "Product updated successfully");
        res.put("product", updated);

        return ResponseEntity.ok(res);
    }

    @DeleteMapping("/api/products/{id}")
    @ResponseBody
    public ResponseEntity<?> deleteProduct(@PathVariable("id") Long id) {

        boolean deleted = productService.deleteProduct(id);

        if (!deleted) {
            Map<String, Object> res = new HashMap<>();
            res.put("status", "error");
            res.put("message", "Product not found with id: " + id);

            return ResponseEntity.status(404).body(res);
        }

        Map<String, Object> res = new HashMap<>();
        res.put("status", "success");
        res.put("message", "Product deleted successfully");

        return ResponseEntity.ok(res);
    }

    private ResponseEntity<?> buildErrorResponse(BindingResult br) {

        Map<String, String> errors = new HashMap<>();

        for (FieldError e : br.getFieldErrors()) {
            errors.put(e.getField(), e.getDefaultMessage());
        }

        Map<String, Object> res = new HashMap<>();
        res.put("status", "error");
        res.put("errors", errors);

        return ResponseEntity.badRequest().body(res);
    }
}