<%@page import="java.sql.*"%>
<html>
<head><title>Verify Claim</title>
<style>
    @import url('https://fonts.googleapis.com/css2?family=Orbitron:wght@500&family=Poppins:wght@300;400;600&display=swap');
    body { font-family: 'Poppins', sans-serif; background: #0b0c10; color: #c5c6c7; display: flex; justify-content: center; align-items: center; height: 100vh; margin: 0; }
    .neon-box { background: #1f2833; padding: 40px; border-radius: 12px; width: 350px; text-align: center; box-shadow: 0 0 20px rgba(102, 252, 241, 0.3); border: 1px solid #45a29e; }
    h3 { color: #66fcf1; font-family: 'Orbitron', sans-serif; text-shadow: 0 0 10px #66fcf1; margin-bottom: 15px;}
    p { font-size: 16px; color: #fff; margin-bottom: 25px; background: rgba(69, 162, 158, 0.1); padding: 12px; border-left: 4px solid #66fcf1; }
    input[type="text"] { width: 90%; padding: 10px; margin: 10px 0 20px 0; background: transparent; border: none; border-bottom: 2px solid #45a29e; color: #fff; outline: none; text-align: center; font-size: 16px; }
    input[type="text"]:focus { border-bottom: 2px solid #66fcf1; }
    input[type="submit"] { width: 100%; padding: 12px; background: transparent; color: #66fcf1; border: 2px solid #66fcf1; border-radius: 5px; font-weight: bold; font-size: 16px; cursor: pointer; text-transform: uppercase; }
    input[type="submit"]:hover { background: #66fcf1; color: #0b0c10; box-shadow: 0 0 15px #66fcf1; }
</style>
</head>
<body>
<%
String id = request.getParameter("id");
try {
Class.forName("oracle.jdbc.driver.OracleDriver");
Connection con = DriverManager.getConnection("jdbc:oracle:thin:@localhost:1521:xe","IDP-1","hello");
PreparedStatement ps = con.prepareStatement("SELECT question FROM campus_items WHERE id=?");
ps.setString(1, id);
ResultSet rs = ps.executeQuery();
if(rs.next()) {
%>
<div class="neon-box">
    <h3>Security Question</h3>
    <p><b><%= rs.getString("question") %></b></p>
    <form action="result.jsp" method="POST">
        <input type="hidden" name="id" value="<%=id%>">
        <input type="text" name="user_ans" placeholder="Enter Answer Here" required>
        <input type="submit" value="Verify Identity">
    </form>
</div>
<% } con.close(); } catch(Exception e) { out.print(e); } %>
</body></html>

