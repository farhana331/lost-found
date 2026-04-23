<%@page import="java.sql.*"%>
<% if(session.getAttribute("staffLog") == null) { response.sendRedirect("login.jsp"); return; } %>
<html>
<head><title>Edit Item</title>
<style>
    @import url('https://fonts.googleapis.com/css2?family=Orbitron:wght@500&family=Poppins:wght@300;400;600&display=swap');
    body { font-family: 'Poppins', sans-serif; background: #0b0c10; color: #fff; display: flex; justify-content: center; align-items: center; height: 100vh; margin: 0; }
    .neon-box { background: #1f2833; padding: 30px; border-radius: 12px; width: 300px; text-align: center; box-shadow: 0 0 20px rgba(242, 169, 0, 0.3); border: 1px solid #f2a900; }
    input[type="text"] { width: 90%; padding: 10px; margin: 10px 0; background: transparent; border: none; border-bottom: 2px solid #45a29e; color: #fff; outline: none; }
    input[type="submit"] { width: 90%; padding: 10px; margin-top: 15px; background: transparent; color: #f2a900; border: 2px solid #f2a900; border-radius: 5px; font-weight: bold; cursor: pointer; text-transform: uppercase; }
    input[type="submit"]:hover { background: #f2a900; color: #0b0c10; box-shadow: 0 0 15px #f2a900; }
</style>
</head>
<body>
<div class="neon-box">
<%
String id = request.getParameter("id");
Class.forName("oracle.jdbc.driver.OracleDriver");
Connection con = DriverManager.getConnection("jdbc:oracle:thin:@localhost:1521:xe","IDP-1","hello");
PreparedStatement ps = con.prepareStatement("SELECT * FROM campus_items WHERE id=?");
ps.setString(1, id);
ResultSet rs = ps.executeQuery();
if(rs.next()) {
%>
<form action="update.jsp" method="POST">
<input type="hidden" name="id" value="<%=id%>">
<input type="text" name="title" value="<%=rs.getString("title")%>"><br>
<input type="text" name="cat" value="<%=rs.getString("category")%>"><br>
<input type="submit" value="Update Item">
</form>
<% } %>
</div>
</body></html>