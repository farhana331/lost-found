<%@page import="java.sql.*"%>
<html>
<head><title>Claim Result</title>
<style>
    @import url('https://fonts.googleapis.com/css2?family=Orbitron:wght@500&family=Poppins:wght@300;400;600&display=swap');
    body { font-family: 'Poppins', sans-serif; background: #0b0c10; color: #c5c6c7; display: flex; justify-content: center; align-items: center; height: 100vh; margin: 0; }
    .neon-box { background: #1f2833; padding: 40px; border-radius: 12px; width: 350px; text-align: center; border: 1px solid #333; }
    .success-text { color: #39ff14; font-family: 'Orbitron', sans-serif; text-shadow: 0 0 15px #39ff14; }
    .error-text { color: #ff0055; font-family: 'Orbitron', sans-serif; text-shadow: 0 0 15px #ff0055; }
    .contact-box { background: rgba(57, 255, 20, 0.1); border: 1px solid #39ff14; padding: 15px; border-radius: 8px; margin-top: 15px; color: #fff; }
    .btn { display: inline-block; padding: 10px 20px; margin-top: 25px; text-decoration: none; border: 2px solid #ff0055; color: #ff0055; font-weight: bold; border-radius: 5px; text-transform: uppercase; }
    .btn:hover { background: #ff0055; color: #fff; box-shadow: 0 0 15px #ff0055; }
    .btn-success-back { border-color: #39ff14; color: #39ff14; }
    .btn-success-back:hover { background: #39ff14; color: #0b0c10; box-shadow: 0 0 15px #39ff14; }
</style>
</head>
<body>
<div class="neon-box">
<%
String id = request.getParameter("id");
String userAns = request.getParameter("user_ans");
try {
Class.forName("oracle.jdbc.driver.OracleDriver");
Connection con = DriverManager.getConnection("jdbc:oracle:thin:@localhost:1521:xe","IDP-1","hello");
PreparedStatement ps = con.prepareStatement("SELECT answer, contact_info FROM campus_items WHERE id=?");
ps.setString(1, id);
ResultSet rs = ps.executeQuery();
if(rs.next()) {
if(rs.getString("answer").equalsIgnoreCase(userAns)) {
    PreparedStatement ps2 = con.prepareStatement("UPDATE campus_items SET status='CLAIMED' WHERE id=?");
    ps2.setString(1, id); ps2.executeUpdate();
%>
<h2 class="success-text">SYSTEM OVERRIDE SUCCESS!</h2>
<div class="contact-box">Contact: <br><b style="font-size: 20px;"><%= rs.getString("contact_info") %></b></div>
<a href="index.jsp" class="btn btn-success-back">Return to Board</a>
<% } else { %>
<h2 class="error-text">ACCESS DENIED!</h2>
<p>Wrong Answer.</p>
<a href="index.jsp" class="btn">Try Again</a>
<% } } con.close(); } catch(Exception e) { out.print(e); } %>
</div>
</body></html>