package controller;

import DAO.DaoApplication;
import model.Application;
import java.io.IOException;
import java.net.URLEncoder;
import java.nio.charset.StandardCharsets;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.annotation.WebServlet;

@WebServlet(name = "doapplyjob", urlPatterns = {"/doApplyJob", "/doapplyjob", "/controller/doApplyJob", "/controller/doapplyjob"})
public class doapplyjob extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.sendRedirect(request.getContextPath() + "/findajob.jsp");
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        int userId = 0;
        int jobId = 0;
        try {
            userId = Integer.parseInt(request.getParameter("userId"));
            jobId = Integer.parseInt(request.getParameter("jobId"));
        } catch (Exception e) {
            response.sendRedirect(request.getContextPath() + "/findajob.jsp?error=" + URLEncoder.encode("Invalid job application request.", StandardCharsets.UTF_8));
            return;
        }

        Application app = new Application();
        app.setUserID(userId);
        app.setJobID(jobId);
        app.setStatus("Pending");

        int status = DaoApplication.addApplication(app);

        if (status > 0) {
            response.sendRedirect(request.getContextPath() + "/applications.jsp?msg=" + URLEncoder.encode("Application submitted successfully!", StandardCharsets.UTF_8));
        } else {
            response.sendRedirect(request.getContextPath() + "/applications.jsp?error=" + URLEncoder.encode("You have already applied for this opening or an error occurred.", StandardCharsets.UTF_8));
        }
    }
}
