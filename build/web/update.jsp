<%@page import="java.sql.*"%>
<%
if(session.getAttribute("staffLog") == null) { response.sendRedirect("login.jsp"); return; }
String id = request.getParameter("id");
String title = request.getParameter("title");
String cat = request.getParameter("cat");

Class.forName("oracle.jdbc.driver.OracleDriver");
Connection con = DriverManager.getConnection("jdbc:oracle:thin:@localhost:1521:xe","IDP-1","hello");
PreparedStatement ps = con.prepareStatement("UPDATE campus_items SET title=?, category=? WHERE id=?");
ps.setString(1, title); ps.setString(2, cat); ps.setString(3, id);
ps.executeUpdate();
response.sendRedirect("dashboard.jsp");
%>