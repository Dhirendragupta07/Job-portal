<%@ page contentType="application/json;charset=UTF-8" language="java" %>
<%@ page import="DAO.DaoApplication, java.net.URLEncoder, java.nio.charset.StandardCharsets" %>
<%
    String paramId = request.getParameter("id");
    if (paramId == null) paramId = request.getParameter("appId");
    
    String status = request.getParameter("status");
    int appId = 0;
    try {
        if (paramId != null) appId = Integer.parseInt(paramId.trim());
    } catch (Exception ignored) {}

    // Normalize valid statuses
    String normalizedStatus = "Pending";
    if (status != null) {
        String s = status.trim();
        if ("Shortlisted".equalsIgnoreCase(s)) normalizedStatus = "Shortlisted";
        else if ("Hired".equalsIgnoreCase(s)) normalizedStatus = "Hired";
        else if ("Rejected".equalsIgnoreCase(s)) normalizedStatus = "Rejected";
        else normalizedStatus = "Pending";
    }

    boolean isJson = true;
    String format = request.getParameter("format");
    String accept = request.getHeader("Accept");
    String requestedWith = request.getHeader("X-Requested-With");
    if ("html".equalsIgnoreCase(format) || ("XMLHttpRequest".equals(requestedWith) == false && accept != null && accept.contains("text/html") && format == null)) {
        isJson = false;
    }

    int rows = 0;
    if (appId > 0) {
        rows = DaoApplication.updateApplicationStatus(appId, normalizedStatus);
    }

    if (isJson) {
        response.setContentType("application/json");
        response.setCharacterEncoding("UTF-8");
        if (rows >= 0) {
            out.print("{\"success\":true,\"appId\":" + appId + ",\"status\":\"" + normalizedStatus + "\",\"message\":\"Status updated to " + normalizedStatus + "\"}");
        } else {
            response.setStatus(500);
            out.print("{\"success\":false,\"message\":\"Database update failed\"}");
        }
    } else {
        response.sendRedirect(request.getContextPath() + "/applications.jsp?msg=" 
            + URLEncoder.encode("Application #" + appId + " status changed to " + normalizedStatus, StandardCharsets.UTF_8));
    }
%>
