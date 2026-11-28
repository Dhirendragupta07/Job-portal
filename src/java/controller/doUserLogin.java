package controller;

import DAO.DaoUser;
import model.User; // make sure this exists
import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;



import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpSession;

@WebServlet(name = "doUserLogin", urlPatterns = {"/doUserLogin", "/controller/doUserLogin"})
public class doUserLogin extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {

        String username = request.getParameter("username");
        String password = request.getParameter("password");

        // ✅ Validate from database and return user object
        User user = DaoUser.doLogin(username, password);

        if (user != null) {

            HttpSession session = request.getSession();
            session.setAttribute("username", user.getUsername());
            session.setAttribute("userId", user.getId()); // ✅ Store userId

            response.sendRedirect(request.getContextPath() + "/index.jsp");

        } else {
            request.setAttribute("errorMessage", "Invalid credentials");
            request.getRequestDispatcher("/login.jsp").forward(request, response);
        }
    }
}
