<%@ page contentType="text/html; charset=UTF-8" %>
<html>
<head>
    <title>Staff Gateway</title>
    <style>
        @import url('https://fonts.googleapis.com/css2?family=Orbitron:wght@500&family=Poppins:wght@300;400;600&display=swap');
        body { font-family: 'Poppins', sans-serif; background: #050505; display: flex; justify-content: center; align-items: center; height: 100vh; margin: 0; }
        .login-card { background: #111; padding: 40px; border-radius: 10px; width: 300px; text-align: center; border: 1px solid #ff0055; box-shadow: 0 0 20px rgba(255, 0, 85, 0.5); }
        h2 { color: #ff0055; text-shadow: 0 0 10px #ff0055; text-transform: uppercase; margin-bottom: 25px; font-family: 'Orbitron', sans-serif;}
        input { width: 100%; padding: 10px; margin-bottom: 20px; background: transparent; border: none; border-bottom: 2px solid #555; color: #fff; outline: none; box-sizing: border-box; }
        input:focus { border-bottom: 2px solid #ff0055; }
        button { width: 100%; padding: 10px; background: transparent; border: 2px solid #ff0055; color: #ff0055; font-weight: bold; cursor: pointer; transition: 0.3s; text-transform: uppercase; }
        button:hover { background: #ff0055; color: #fff; box-shadow: 0 0 15px #ff0055; }
        .back-link { display: block; margin-top: 15px; color: #555; text-decoration: none; font-size: 12px; }
    </style>
</head>
<body>
    <div class="login-card">
        <h2>Staff Auth</h2>
        <form action="loginAction.jsp" method="POST">
            <input type="text" name="username" placeholder="Staff ID" required>
            <input type="password" name="password" placeholder="Passcode" required>
            <button type="submit">Access Terminal</button>
        </form>
        <a href="index.jsp" class="back-link">Return to Public View</a>
    </div>
</body>
</html>