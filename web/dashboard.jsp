dashboard

<%@page import="java.sql.*"%>
<% if(session.getAttribute("staffLog") == null) { response.sendRedirect("login.jsp"); return; } %>
<html>
<head>
<title>Staff Dashboard</title>
<style>
    @import url('https://fonts.googleapis.com/css2?family=Orbitron:wght@500&family=Poppins:wght@300;400;600&display=swap');
    body { font-family: 'Poppins', sans-serif; text-align: center; background: #0b0c10; color: #c5c6c7; margin: 0; padding: 40px 20px;}
    h2 { color: #f2a900; font-family: 'Orbitron', sans-serif; text-shadow: 0 0 15px #f2a900; letter-spacing: 2px; text-transform: uppercase; margin-bottom: 20px;}
    .header-bar { display: flex; justify-content: space-between; max-width: 80%; margin: auto; padding-bottom: 20px; align-items: center;}
    .btn-add { background: #39ff14; color: #0b0c10; padding: 10px 15px; text-decoration: none; font-weight: bold; border-radius: 5px; box-shadow: 0 0 10px #39ff14; }
    .btn-logout { background: #ff0055; color: #fff; padding: 10px 15px; text-decoration: none; font-weight: bold; border-radius: 5px; box-shadow: 0 0 10px #ff0055; }
    .table-container { max-width: 80%; margin: auto; background: #1f2833; padding: 20px; border-radius: 12px; box-shadow: 0 0 20px rgba(242, 169, 0, 0.2); border: 1px solid #f2a900; overflow-x: auto; }
    table { margin: auto; border-collapse: collapse; width: 100%; }
    th { background: #0b0c10; color: #f2a900; text-transform: uppercase; padding: 15px; border-bottom: 2px solid #f2a900;}
    td { padding: 15px; border-bottom: 1px solid #45a29e; color: #fff; }
    tr:hover td { background: rgba(242, 169, 0, 0.1); }
    .action-link { display: inline-block; padding: 6px 12px; margin: 2px; border-radius: 4px; text-decoration: none; font-size: 13px; font-weight: bold; text-transform: uppercase;}
    .btn-edit { color: #f2a900; border: 1px solid #f2a900; }
    .btn-edit:hover { background: #f2a900; color: #0b0c10; box-shadow: 0 0 10px #f2a900; }
    .btn-delete { color: #ff0055; border: 1px solid #ff0055; }
    .btn-delete:hover { background: #ff0055; color: #fff; box-shadow: 0 0 10px #ff0055; }
</style>
</head>
<body>
    <div class="header-bar">
        <a href="insert.jsp" class="btn-add">Add Found Item</a>
        <a href="logout.jsp" class="btn-logout">Logout</a>
    </div>
    <h2> Floor Staff Terminal</h2>
    <div class="table-container">
        <table>
            <tr><th>ID</th><th>Item</th><th>Category</th><th>Status</th><th>Action</th></tr>
            <%
            try {
                Class.forName("oracle.jdbc.driver.OracleDriver");
                Connection con = DriverManager.getConnection("jdbc:oracle:thin:@localhost:1521:xe","IDP-1","hello");
                Statement st = con.createStatement();
                ResultSet rs = st.executeQuery("SELECT * FROM campus_items ORDER BY id DESC");
                while(rs.next()) {
            %>
            <tr>
                <td>#<%= rs.getInt("id") %></td>
                <td><%= rs.getString("title") %></td>
                <td><%= rs.getString("category") %></td>
                <td style="color:<%= rs.getString("status").equalsIgnoreCase("CLAIMED") ? "#555" : "#39ff14" %>"><%= rs.getString("status") %></td>
                <td>
                    <a href="edit.jsp?id=<%=rs.getInt("id")%>" class="action-link btn-edit">Edit</a> 
                    <a href="delete.jsp?id=<%=rs.getInt("id")%>" class="action-link btn-delete">Delete</a>
                </td>
            </tr>
            <% } con.close(); } catch(Exception e) { out.print("<p style='color:red;'>Error: " + e + "</p>"); } %>
        </table>
    </div>
</body>
</html>