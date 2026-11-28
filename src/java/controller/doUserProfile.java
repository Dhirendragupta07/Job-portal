package controller;

import DAO.DaoUser;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import model.User;
import java.io.*;
import jakarta.servlet.*;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.http.*;

import jakarta.servlet.annotation.WebServlet;

@MultipartConfig
@WebServlet(name = "doUserProfile", urlPatterns = {"/doUserProfile", "/controller/doUserProfile"})
public class doUserProfile extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");
        
        int id = 0;
        try {
            String idStr = request.getParameter("id");
            if (idStr != null && !idStr.trim().isEmpty()) {
                id = Integer.parseInt(idStr.trim());
            }
        } catch (NumberFormatException e) {
            id = 0;
        }

        String name = request.getParameter("name");
        String email = request.getParameter("email");
        String username = request.getParameter("username");
        String password = request.getParameter("password");
        String phone = request.getParameter("phone");

        Part filePart = null;
        try {
            filePart = request.getPart("resume");
        } catch (Exception ignored) {}

        String fileName = "";
        String uploadPath = request.getServletContext().getRealPath("") + File.separator + "uploads";

        File uploadDir = new File(uploadPath);
        if (!uploadDir.exists()) uploadDir.mkdirs();

        if (filePart != null && filePart.getSize() > 0) {
            fileName = filePart.getSubmittedFileName();
            if (fileName != null && !fileName.trim().isEmpty()) {
                filePart.write(uploadPath + File.separator + fileName);
            }
        }

        User u = new User();
        u.setId(id);
        u.setName(name != null ? name.trim() : "");
        u.setEmail(email != null ? email.trim() : "");
        u.setUsername(username != null ? username.trim() : "");
        u.setPassword(password != null ? password.trim() : "");
        u.setPhone(phone != null ? phone.trim() : "");
        if (fileName != null && !fileName.isEmpty()) {
            u.setResume("uploads/" + fileName);
        } else {
            // Keep existing resume if not uploaded
            User existing = DaoUser.getUserByUsername(username);
            if (existing != null) {
                u.setResume(existing.getResume());
            }
        }

        int status = DaoUser.updateUser(u);

        if (status > 0) {
            response.sendRedirect(request.getContextPath() + "/profile.jsp?msg=" + java.net.URLEncoder.encode("Profile updated successfully!", java.nio.charset.StandardCharsets.UTF_8));
        } else {
            response.sendRedirect(request.getContextPath() + "/profile.jsp?msg=" + java.net.URLEncoder.encode("Update failed. Try again.", java.nio.charset.StandardCharsets.UTF_8));
        }
    }
}
