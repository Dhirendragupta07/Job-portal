<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="DAO.DaoApplication, DAO.DaoUser, model.User" %>
<%
    String username = (String) session.getAttribute("username");
    if (username == null) {
        response.sendRedirect("login.jsp?error=" + java.net.URLEncoder.encode("Please sign in to manage your applications.", "UTF-8"));
        return;
    }

    Object uidObj = session.getAttribute("userId");
    int userId = 0;
    if (uidObj instanceof Integer) {
        userId = (Integer) uidObj;
    } else if (uidObj != null) {
        try { userId = Integer.parseInt(uidObj.toString()); } catch(Exception ignored) {}
    }

    if (userId == 0) {
        User u = DaoUser.getUserByUsername(username);
        if (u != null) {
            userId = u.getId();
            session.setAttribute("userId", userId);
        }
    }

    String paramId = request.getParameter("id");
    int appId = 0;
    try {
        if (paramId != null) appId = Integer.parseInt(paramId.trim());
    } catch (Exception ignored) {}

    if (appId <= 0 || userId <= 0) {
        response.sendRedirect("applications.jsp?error=" + java.net.URLEncoder.encode("Invalid application withdrawal request.", "UTF-8"));
        return;
    }

    int rows = DaoApplication.withdrawApplication(appId, userId);
    if (rows > 0) {
        response.sendRedirect("applications.jsp?msg=" + java.net.URLEncoder.encode("Application has been successfully withdrawn.", "UTF-8"));
    } else {
        response.sendRedirect("applications.jsp?error=" + java.net.URLEncoder.encode("Could not withdraw application. It may already be in review or has been processed.", "UTF-8"));
    }
%>
