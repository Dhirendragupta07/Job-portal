package controller;

import DAO.DaoJobs;
import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpSession;
import model.Job;

@WebServlet(name = "doDeleteJob", urlPatterns = {"/doDeleteJob", "/controller/doDeleteJob", "/admin/doDeleteJob"})
public class doDeleteJob extends HttpServlet {

    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        if (session == null || !Boolean.TRUE.equals(session.getAttribute("isAdmin"))) {
            response.sendRedirect(request.getContextPath() + "/admin/login.jsp");
            return;
        }

        String idParam = request.getParameter("id");
        int result = 0;

        if (idParam != null && !idParam.trim().isEmpty()) {
            try {
                int id = Integer.parseInt(idParam.trim());
                Job j = new Job();
                j.setId(id);
                result = DaoJobs.deljob(j);
            } catch (NumberFormatException e) {
                result = 0;
            }
        }

        String from = request.getParameter("from");
        String referer = request.getHeader("Referer");
        boolean isFromDeletePage = "deletejob".equalsIgnoreCase(from) || (referer != null && referer.contains("deletejob.jsp"));
        boolean isFromViewAll = "viewalljobs".equalsIgnoreCase(from) || (referer != null && referer.contains("viewalljobs.jsp"));

        if (result > 0) {
            if (isFromDeletePage) {
                response.sendRedirect(request.getContextPath() + "/admin/deletejob.jsp?deleted=1");
            } else if (isFromViewAll) {
                response.sendRedirect(request.getContextPath() + "/admin/viewalljobs.jsp?msg=deleted");
            } else {
                response.sendRedirect(request.getContextPath() + "/admin/dashboard.jsp?msg=deleted");
            }
        } else {
            if (isFromDeletePage) {
                response.sendRedirect(request.getContextPath() + "/admin/deletejob.jsp?error=1");
            } else if (isFromViewAll) {
                response.sendRedirect(request.getContextPath() + "/admin/viewalljobs.jsp?error=deleteFailed");
            } else {
                response.sendRedirect(request.getContextPath() + "/admin/dashboard.jsp?error=deleteFailed");
            }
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
        return "Deletes job listing";
    }
}
