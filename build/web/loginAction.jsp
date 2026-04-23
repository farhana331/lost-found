<%@ page contentType="text/html; charset=UTF-8" %>
<%
    String user = request.getParameter("username");
    String pass = request.getParameter("password");

    // Staff Username: staff, Password: 123
    if("staff".equals(user) && "123".equals(pass)){
        session.setAttribute("staffLog", "true"); 
        response.sendRedirect("dashboard.jsp"); 
    } else {
        out.println("<script>alert('Access Denied!'); window.location='login.jsp';</script>");
    }
%>