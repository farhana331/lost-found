<%@page import="java.sql.*"%>

<% if(session.getAttribute("staffLog") == null) { response.sendRedirect("login.jsp"); return; } %>

<html>

<head>

<title>Report Found Item</title>

<style>

    @import url('https://fonts.googleapis.com/css2?family=Orbitron:wght@500&family=Poppins:wght@300;400;600&display=swap');

    body { font-family: 'Poppins', sans-serif; background: #0b0c10; color: #c5c6c7; text-align: center; display: flex; justify-content: center; align-items: center; height: 100vh; margin: 0; }

    .container { width: 350px; background: #1f2833; padding: 30px; border-radius: 12px; box-shadow: 0 0 20px rgba(57, 255, 20, 0.3); border: 1px solid #39ff14; }

    h2 { color: #39ff14; font-family: 'Orbitron', sans-serif; text-shadow: 0 0 10px #39ff14; margin-bottom: 25px; }

    input, select { width: 90%; padding: 10px; margin: 10px 0; background: transparent; border: none; border-bottom: 2px solid #45a29e; color: #fff; outline: none; transition: 0.3s; }

    input:focus, select:focus { border-bottom: 2px solid #39ff14; }

    input[type="submit"] { background: transparent; color: #39ff14; border: 2px solid #39ff14; border-radius: 5px; font-weight: bold; cursor: pointer; text-transform: uppercase; margin-top: 15px; }

    input[type="submit"]:hover { background: #39ff14; color: #0b0c10; box-shadow: 0 0 15px #39ff14; }

    a { color: #45a29e; text-decoration: none; display: inline-block; margin-top: 15px; }

</style>

</head>

<body>

<div class="container">

<h2> Log New Item</h2>

<form action="insert.jsp" method="POST">

<input type="text" name="title" placeholder="Item Name" required>

<select name="status"><option value="FOUND">Found</option></select>

<input type="text" name="cat" placeholder="Category" required>

<input type="text" name="ques" placeholder="Security Question (e.g. Color?)" required>

<input type="text" name="ans" placeholder="Answer" required>

<input type="text" name="contact" placeholder="Your Floor/Contact No" required>

<input type="submit" value="Save Record">

</form>

<a href="dashboard.jsp">Back to Dashboard</a>

</div>

</body>

</html>

<%

String title = request.getParameter("title");

if(title != null) {

    try {

        Class.forName("oracle.jdbc.driver.OracleDriver");

        Connection con = DriverManager.getConnection("jdbc:oracle:thin:@localhost:1521:xe","IDP-1","hello");

        con.setAutoCommit(false); 

        String sql = "INSERT INTO campus_items (id,title,status,category,question,answer,contact_info) VALUES(item_seq.NEXTVAL,?,?,?,?,?,?)";

        PreparedStatement ps = con.prepareStatement(sql);

        ps.setString(1, title); ps.setString(2, request.getParameter("status")); ps.setString(3, request.getParameter("cat"));

        ps.setString(4, request.getParameter("ques")); ps.setString(5, request.getParameter("ans")); ps.setString(6, request.getParameter("contact"));

        ps.executeUpdate(); con.commit(); con.close();

        response.sendRedirect("dashboard.jsp");

    } catch(Exception e) { e.printStackTrace(); }

}

%>