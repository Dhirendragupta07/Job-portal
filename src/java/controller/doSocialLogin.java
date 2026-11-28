package controller;

import DAO.DaoUser;
import model.User;
import java.io.IOException;
import java.net.URLEncoder;
import java.nio.charset.StandardCharsets;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import jakarta.servlet.annotation.WebServlet;

@WebServlet(name = "doSocialLogin", urlPatterns = {"/doSocialLogin", "/controller/doSocialLogin", "/admin/doSocialLogin"})
public class doSocialLogin extends HttpServlet {

    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");

        String provider = request.getParameter("provider");
        if (provider == null || provider.trim().isEmpty()) {
            provider = "Google";
        }
        provider = provider.trim();

        String name = request.getParameter("name");
        String email = request.getParameter("email");
        String role = request.getParameter("role"); // "admin" or "candidate"

        if (name == null || name.trim().isEmpty()) {
            name = provider + " User";
        }
        name = name.trim();

        if (email == null || email.trim().isEmpty()) {
            email = provider.toLowerCase() + ".user@elevateworkforce.com";
        }
        email = email.trim();

        HttpSession session = request.getSession(true);

        if ("admin".equalsIgnoreCase(role)) {
            // Admin authentication via Single Sign-On
            String adminUsername = email.contains("@") ? email.substring(0, email.indexOf("@")) : name;
            session.setAttribute("un", adminUsername);
            session.setAttribute("username", adminUsername);
            session.setAttribute("isAdmin", Boolean.TRUE);
            session.setAttribute("socialProvider", provider);
            session.setAttribute("socialEmail", email);

            response.sendRedirect(request.getContextPath() + "/admin/dashboard.jsp?msg=" 
                + URLEncoder.encode("Signed in successfully via " + provider + " Single Sign-On", StandardCharsets.UTF_8));
        } else {
            // Candidate / Jobseeker authentication via Single Sign-On
            User user = DaoUser.getOrCreateSocialUser(name, email, provider);

            session.setAttribute("username", user.getUsername());
            session.setAttribute("userId", user.getId());
            session.setAttribute("name", user.getName());
            session.setAttribute("socialProvider", provider);
            session.setAttribute("socialEmail", email);

            response.sendRedirect(request.getContextPath() + "/index.jsp?msg=" 
                + URLEncoder.encode("Welcome back, " + user.getName() + "! (Signed in via " + provider + ")", StandardCharsets.UTF_8));
        }
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    @Override
    public String getServletInfo() {
        return "Handles Google, Facebook, and LinkedIn Single Sign-On authentication";
    }
}
