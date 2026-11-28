package controller;

import DAO.DaoJobs;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import jakarta.servlet.annotation.WebServlet;
import java.io.IOException;
import model.Job;

@WebServlet(name = "doAddJob", urlPatterns = {"/doAddJob", "/controller/doAddJob", "/admin/doAddJob"})
public class doAddJob extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        if (session == null || !Boolean.TRUE.equals(session.getAttribute("isAdmin"))) {
            response.sendRedirect(request.getContextPath() + "/admin/login.jsp");
            return;
        }
        response.sendRedirect(request.getContextPath() + "/admin/addnewjob.jsp");
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        HttpSession session = request.getSession(false);
        if (session == null || !Boolean.TRUE.equals(session.getAttribute("isAdmin"))) {
            response.sendRedirect(request.getContextPath() + "/admin/login.jsp");
            return;
        }

        // Get form data
        String title = request.getParameter("title");
        String company = request.getParameter("company");
        String location = request.getParameter("location");
        String salaryStr = request.getParameter("salary");
        String description = request.getParameter("description");
        String type = request.getParameter("type");

        if (title == null || title.trim().isEmpty() ||
            company == null || company.trim().isEmpty() ||
            location == null || location.trim().isEmpty()) {
            response.sendRedirect(request.getContextPath() + "/admin/addnewjob.jsp?error=missingFields");
            return;
        }

        double salary = 0;
        if (salaryStr != null && !salaryStr.trim().isEmpty()) {
            try {
                salary = Double.parseDouble(salaryStr.trim());
                if (salary < 0) salary = 0;
            } catch (NumberFormatException e) {
                salary = 0;
            }
        }

        // Create Job object
        Job j = new Job();
        j.setTitle(title.trim());
        j.setCompany(company.trim());
        j.setLocation(location.trim());
        j.setSalary(salary);
        j.setDescription(description != null ? description.trim() : "");
        j.setType(type != null && !type.trim().isEmpty() ? type.trim() : "Full-time");

        // Save to database
        int result = DaoJobs.addJob(j);

        if (result > 0) {
            response.sendRedirect(request.getContextPath() + "/admin/dashboard.jsp?msg=added");
        } else {
            response.sendRedirect(request.getContextPath() + "/admin/addnewjob.jsp?error=1");
        }
    }
}
