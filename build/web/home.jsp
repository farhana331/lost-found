<%@page contentType="text/html" pageEncoding="UTF-8"%>
<html>
<head>
<title>System Dashboard - Lost & Found</title>
<style>
    @import url('https://fonts.googleapis.com/css2?family=Orbitron:wght@500;700&family=Poppins:wght@300;400;600&display=swap');
    
    body {
        font-family: 'Poppins', sans-serif;
        background: #0b0c10;
        color: #c5c6c7;
        text-align: center;
        display: flex;
        flex-direction: column;
        justify-content: center;
        align-items: center;
        height: 100vh;
        margin: 0;
    }
    
    h1 {
        color: #66fcf1;
        font-family: 'Orbitron', sans-serif;
        text-shadow: 0 0 20px #66fcf1;
        font-size: 40px;
        margin-bottom: 10px;
        text-transform: uppercase;
        letter-spacing: 3px;
    }
    
    p { color: #45a29e; font-size: 18px; margin-bottom: 40px; }

    .menu-container {
        display: flex;
        gap: 30px;
        flex-wrap: wrap;
        justify-content: center;
    }

    .menu-card {
        background: #1f2833;
        width: 220px;
        padding: 30px 20px;
        border-radius: 12px;
        border: 2px solid #45a29e;
        text-decoration: none;
        color: #fff;
        font-family: 'Orbitron', sans-serif;
        font-weight: bold;
        text-transform: uppercase;
        letter-spacing: 1px;
        transition: 0.4s ease-in-out;
        box-shadow: 0 0 15px rgba(102, 252, 241, 0.1);
        display: flex;
        flex-direction: column;
        align-items: center;
    }
    
    .menu-card img { width: 50px; margin-bottom: 15px; }

    /* Hover Effects for different cards */
    .card-report:hover { border-color: #39ff14; box-shadow: 0 0 25px #39ff14, inset 0 0 10px #39ff14; color: #39ff14; transform: translateY(-10px); }
    .card-view:hover { border-color: #66fcf1; box-shadow: 0 0 25px #66fcf1, inset 0 0 10px #66fcf1; color: #66fcf1; transform: translateY(-10px); }
    .card-history:hover { border-color: #f2a900; box-shadow: 0 0 25px #f2a900, inset 0 0 10px #f2a900; color: #f2a900; transform: translateY(-10px); }

</style>
</head>
<body>

    <h1>Cyber Campus</h1>
    <p>Centralized Lost & Found Database</p>

    <div class="menu-container">
        <a href="index.jsp" class="menu-card card-report">
            <span style="font-size: 40px; margin-bottom: 10px;">📡</span>
            Report Found Item
        </a>
        <a href="view.jsp" class="menu-card card-view">
            <span style="font-size: 40px; margin-bottom: 10px;">💾</span>
            Active Database
        </a>
        
      
    </div>

</body>
</html>