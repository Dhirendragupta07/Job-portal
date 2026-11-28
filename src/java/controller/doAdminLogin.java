package controller;

import DAO.DaoAdmin;
import java.io.IOException;
import java.net.URLEncoder;
import java.nio.charset.StandardCharsets;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import jakarta.servlet.annotation.WebServlet;
import model.Admin;

@WebServlet(name = "doAdminLogin", urlPatterns = {"/doAdminLogin", "/controller/doAdminLogin", "/admin/doAdminLogin"})
public class doAdminLogin extends HttpServlet {

    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");

        String username = request.getParameter("username");
        String password = request.getParameter("password");

        if (username == null || username.trim().isEmpty() || password == null || password.trim().isEmpty()) {
            response.sendRedirect(request.getContextPath() + "/admin/login.jsp?error=" + URLEncoder.encode("Username and password are required.", StandardCharsets.UTF_8));
            return;
        }

        Admin a = new Admin();
        a.setUsername(username.trim());
        a.setPassword(password.trim());

        int i = DaoAdmin.doLogin(a);
        if (i > 0) {
            HttpSession session = request.getSession(true);
            session.setAttribute("un", username.trim());
            session.setAttribute("username", username.trim());
            session.setAttribute("isAdmin", Boolean.TRUE);
            response.sendRedirect(request.getContextPath() + "/admin/dashboard.jsp");
        } else {
            response.sendRedirect(request.getContextPath() + "/admin/login.jsp?error=" + URLEncoder.encode("Invalid credentials", StandardCharsets.UTF_8));
        }
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.sendRedirect(request.getContextPath() + "/admin/login.jsp");
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    @Override
    public String getServletInfo() {
        return "Admin Authentication Handler";
    }
}
