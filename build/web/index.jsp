<%@page import="java.sql.*"%>
<html>
<head>
<title>Student View - Lost & Found</title>
<style>
    @import url('https://fonts.googleapis.com/css2?family=Orbitron:wght@500&family=Poppins:wght@300;400;600&display=swap');
    body { font-family: 'Poppins', sans-serif; text-align: center; background: #0b0c10; color: #c5c6c7; margin: 0; padding: 40px 20px;}
    h2 { color: #66fcf1; font-family: 'Orbitron', sans-serif; text-shadow: 0 0 15px #66fcf1; letter-spacing: 2px; text-transform: uppercase; margin-bottom: 20px;}
    .top-bar { display: flex; justify-content: flex-end; max-width: 80%; margin: auto; padding-bottom: 20px; }
    .staff-login-btn { background: transparent; color: #ff0055; border: 1px solid #ff0055; padding: 8px 15px; text-decoration: none; border-radius: 5px; font-weight: bold; transition: 0.3s; text-transform: uppercase; }
    .staff-login-btn:hover { background: #ff0055; color: #fff; box-shadow: 0 0 15px #ff0055; }
    .table-container { max-width: 80%; margin: auto; background: #1f2833; padding: 20px; border-radius: 12px; box-shadow: 0 0 20px rgba(102, 252, 241, 0.2); border: 1px solid #45a29e; overflow-x: auto; }
    table { margin: auto; border-collapse: collapse; width: 100%; }
    th { background: #0b0c10; color: #66fcf1; text-transform: uppercase; padding: 15px; border-bottom: 2px solid #66fcf1;}
    td { padding: 15px; border-bottom: 1px solid #45a29e; color: #fff; }
    tr:hover td { background: rgba(102, 252, 241, 0.1); }
    .action-link { display: inline-block; padding: 6px 12px; border-radius: 4px; text-decoration: none; font-size: 13px; font-weight: bold; text-transform: uppercase; transition: 0.3s;}
    .btn-claim { color: #66fcf1; border: 1px solid #66fcf1; }
    .btn-claim:hover { background: #66fcf1; color: #0b0c10; box-shadow: 0 0 10px #66fcf1; }
    .btn-claimed-disabled { color: #555; border: 1px solid #555; cursor: not-allowed; }
</style>
</head>
<body>
    <div class="top-bar">
        <a href="login.jsp" class="staff-login-btn">Staff Login</a>
    </div>
    <h2>Campus Lost & Found</h2>
    <div class="table-container">
        <table>
            <tr><th>Item</th><th>Category</th><th>Action</th></tr>
            <%
            try {
                Class.forName("oracle.jdbc.driver.OracleDriver");
                Connection con = DriverManager.getConnection("jdbc:oracle:thin:@localhost:1521:xe","IDP-1","hello");
                Statement st = con.createStatement();
                ResultSet rs = st.executeQuery("SELECT * FROM campus_items ORDER BY id DESC");
                while(rs.next()) {
            %>
            <tr>
                <td><%= rs.getString("title") %></td>
                <td><%= rs.getString("category") %></td>
                <td>
                    <% if("CLAIMED".equalsIgnoreCase(rs.getString("status"))) { %>
                        <span class="action-link btn-claimed-disabled"> Claimed</span>
                    <% } else { %>
                        <a href="verify.jsp?id=<%=rs.getInt("id")%>" class="action-link btn-claim">Claim</a> 
                    <% } %>
                </td>
            </tr>
            <% } con.close(); } catch(Exception e) { out.print("<p style='color:red;'>Error: " + e + "</p>"); } %>
        </table>
    </div>
</body>
</html>