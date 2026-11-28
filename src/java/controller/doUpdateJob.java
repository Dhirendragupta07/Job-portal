package controller;

import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import model.Job;
import DAO.DaoJobs;

@WebServlet(name = "doUpdateJob", urlPatterns = {"/doUpdateJob", "/controller/doUpdateJob", "/admin/doUpdateJob"})
public class doUpdateJob extends HttpServlet {

    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");

        HttpSession session = request.getSession(false);
        if (session == null || !Boolean.TRUE.equals(session.getAttribute("isAdmin"))) {
            response.sendRedirect(request.getContextPath() + "/admin/login.jsp");
            return;
        }

        String idStr = request.getParameter("id");
        int id = 0;
        try {
            if (idStr != null && !idStr.trim().isEmpty()) {
                id = Integer.parseInt(idStr.trim());
            }
        } catch (NumberFormatException e) {
            response.sendRedirect(request.getContextPath() + "/admin/updatejob.jsp?error=invalidId");
            return;
        }

        if (id <= 0) {
            response.sendRedirect(request.getContextPath() + "/admin/updatejob.jsp?error=invalidId");
            return;
        }

        String title = request.getParameter("title");
        String company = request.getParameter("company");
        String location = request.getParameter("location");
        String salaryStr = request.getParameter("salary");
        String description = request.getParameter("description");
        String type = request.getParameter("type");

        if (title == null || title.trim().isEmpty() ||
            company == null || company.trim().isEmpty() ||
            location == null || location.trim().isEmpty()) {
            response.sendRedirect(request.getContextPath() + "/admin/updatejob.jsp?id=" + id + "&error=missingFields");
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

        Job j = new Job();
        j.setId(id);
        j.setTitle(title.trim());
        j.setCompany(company.trim());
        j.setLocation(location.trim());
        j.setSalary(salary);
        j.setDescription(description != null ? description.trim() : "");
        j.setType(type != null && !type.trim().isEmpty() ? type.trim() : "Full-time");

        int result = DaoJobs.updateJob(j);

        if (result > 0) {
            response.sendRedirect(request.getContextPath() + "/admin/dashboard.jsp?msg=updated");
        } else {
            response.sendRedirect(request.getContextPath() + "/admin/updatejob.jsp?id=" + id + "&error=1");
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
        return "Updates job listing";
    }
}
