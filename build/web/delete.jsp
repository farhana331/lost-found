<%@page import="java.sql.*"%>
<%
if(session.getAttribute("staffLog") == null) { response.sendRedirect("login.jsp"); return; }
String id = request.getParameter("id");
Class.forName("oracle.jdbc.driver.OracleDriver");
Connection con = DriverManager.getConnection("jdbc:oracle:thin:@localhost:1521:xe","IDP-1","hello");
PreparedStatement ps = con.prepareStatement("DELETE FROM campus_items WHERE id=?");
ps.setString(1, id);
ps.executeUpdate();
response.sendRedirect("dashboard.jsp");
%>