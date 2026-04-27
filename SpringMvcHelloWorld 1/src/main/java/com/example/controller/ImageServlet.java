package com.example.controller;

import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.File;
import java.io.IOException;
import java.nio.file.Files;

@WebServlet("/hissi-img/*")
public class ImageServlet extends HttpServlet {

    private static final String UPLOAD_DIR = "C:/Users/Arika/AppData/Local/hissi-uploads";

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse res)
            throws IOException {

        String filename = req.getPathInfo();
        if (filename == null || filename.equals("/")) {
            res.sendError(HttpServletResponse.SC_NOT_FOUND);
            return;
        }

        // Strip leading slash
        filename = filename.substring(1);

        // Security: block path traversal
        if (filename.contains("..") || filename.contains("/") || filename.contains("\\")) {
            res.sendError(HttpServletResponse.SC_FORBIDDEN);
            return;
        }

        File file = new File(UPLOAD_DIR, filename);
        if (!file.exists() || !file.isFile()) {
            res.sendError(HttpServletResponse.SC_NOT_FOUND);
            return;
        }

        String contentType = Files.probeContentType(file.toPath());
        if (contentType == null) contentType = "application/octet-stream";

        res.setContentType(contentType);
        res.setContentLengthLong(file.length());
        Files.copy(file.toPath(), res.getOutputStream());
    }
}