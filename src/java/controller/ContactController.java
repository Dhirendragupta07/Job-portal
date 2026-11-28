package controller;

import DAO.DaoInquiry;
import model.Inquiry;
import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.annotation.WebServlet;

@WebServlet(name = "ContactController", urlPatterns = {"/ContactController", "/contactcontroller", "/controller/ContactController"})
public class ContactController extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.sendRedirect(request.getContextPath() + "/contact.jsp");
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");

        String name = request.getParameter("name");
        String email = request.getParameter("email");
        String phone = request.getParameter("phone");
        String contactMethod = request.getParameter("contactMethod");
        String message = request.getParameter("message");

        if (name != null) name = name.trim();
        if (email != null) email = email.trim();
        if (phone != null) phone = phone.trim();
        if (contactMethod == null || contactMethod.trim().isEmpty()) {
            contactMethod = "email";
        }
        if (message != null) message = message.trim();

        // 1. Persist inquiry into the database
        Inquiry inquiry = new Inquiry(0, name, email, phone, contactMethod, message, "New", null);
        DaoInquiry.addInquiry(inquiry);

        // 2. Log inquiry details to server console
        System.out.println("📬 [Contact Inquiry Saved] From: " + name + " <" + email + "> | Phone: " + phone + " | Method: " + contactMethod);
        System.out.println("Message: " + message);

        // 3. Redirect back to contact page with success confirmation
        response.sendRedirect(request.getContextPath() + "/contact.jsp?success=1");
    }

    @Override
    public String getServletInfo() {
        return "Handles user inquiry and contact requests";
    }
}
