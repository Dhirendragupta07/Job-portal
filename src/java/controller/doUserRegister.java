/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package controller;

import DAO.DaoUser;
import java.io.IOException;
import java.io.PrintWriter;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import jakarta.servlet.annotation.WebServlet;
import model.User;

@WebServlet(name = "doUserRegister", urlPatterns = {"/doUserRegister", "/controller/doUserRegister"})
public class doUserRegister extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String name = request.getParameter("name");
        String email = request.getParameter("email");
        String username = request.getParameter("username");
        String password = request.getParameter("password");
        String phone = request.getParameter("phone");

        User u = new User();
        u.setName(name);
        u.setEmail(email);
        u.setUsername(username);
        u.setPassword(password);
        u.setPhone(phone);

        int status = DaoUser.registerUser(u);

        if (status > 0) {
            response.sendRedirect(request.getContextPath() + "/login.jsp?msg=" + java.net.URLEncoder.encode("Registration successful! Please login.", java.nio.charset.StandardCharsets.UTF_8));
        } else {
            response.sendRedirect(request.getContextPath() + "/register.jsp?msg=" + java.net.URLEncoder.encode("Registration failed. Try again.", java.nio.charset.StandardCharsets.UTF_8));
        }
    }
}

