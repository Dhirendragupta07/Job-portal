<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
    try {
        if (session != null) {
            session.invalidate();
        }
    } catch (Exception ignored) {}
    response.sendRedirect(request.getContextPath() + "/admin/login.jsp");
%>
