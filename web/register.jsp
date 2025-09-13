<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ include file="db.jsp" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>User Registration | Panigrahi E-Commerce</title>
  <style>
    body {
      margin: 0;
      font-family: Arial, sans-serif;
      background: #f4f6f9;
      color: #333;
    }

    header {
      background: linear-gradient(135deg, #4CAF50, #2E7D32);
      color: white;
      padding: 20px;
      text-align: center;
      box-shadow: 0px 2px 6px rgba(0,0,0,0.2);
    }

    header h1 {
      margin: 0;
    }

    nav {
      margin-top: 10px;
    }

    nav a {
      color: #fff;
      text-decoration: none;
      margin: 0 15px;
      font-weight: bold;
      transition: color 0.3s ease;
    }

    nav a:hover {
      color: #ffeb3b;
    }

    .container {
      width: 400px;
      margin: 40px auto;
      background: #fff;
      padding: 30px;
      border-radius: 12px;
      box-shadow: 0px 3px 12px rgba(0,0,0,0.1);
    }

    .container h2 {
      text-align: center;
      margin-bottom: 20px;
      color: #2E7D32;
    }

    form {
      display: flex;
      flex-direction: column;
      gap: 15px;
    }

    input {
      padding: 12px;
      border: 1px solid #ccc;
      border-radius: 8px;
      font-size: 1rem;
    }

    input[type="submit"] {
      background: #4CAF50;
      color: #fff;
      border: none;
      cursor: pointer;
      font-size: 1rem;
      transition: background 0.3s ease;
    }

    input[type="submit"]:hover {
      background: #2E7D32;
    }

    .message {
      text-align: center;
      margin-bottom: 15px;
      font-size: 1rem;
    }

    footer {
      text-align: center;
      padding: 20px;
      background: #2E7D32;
      color: white;
      margin-top: 40px;
    }

    footer a {
      color: #fff;
      text-decoration: underline;
    }
  </style>
</head>
<body>
  <header>
    <h1>Panigrahi E-Commerce</h1>
    <nav>
      <a href="index.html">Home</a>
      <a href="products.jsp">Products</a>
      <a href="about.html">About Us</a>
      <a href="contact.html">Contact</a>
      <a href="login.jsp">Login</a>
    </nav>
  </header>

  <div class="container">
    <h2>User Registration</h2>

    <div class="message">
      <%
        try {
            if (request.getParameter("submit") != null) {
                String name = request.getParameter("name");
                String email = request.getParameter("email");
                String pass = request.getParameter("password");

                // Check if email already exists
                PreparedStatement check = con.prepareStatement("SELECT COUNT(*) FROM users WHERE email=?");
                check.setString(1, email);
                ResultSet rs = check.executeQuery();
                rs.next();
                int count = rs.getInt(1);

                if (count > 0) {
                    out.println("<span style='color:red;'>❌ Email already registered. Please <a href=\"login.jsp\">Login</a>.</span>");
                } else {
                    PreparedStatement ps = con.prepareStatement(
                        "INSERT INTO users(name,email,password) VALUES(?,?,?)"
                    );
                    ps.setString(1, name);
                    ps.setString(2, email);
                    ps.setString(3, pass); // ⚠️ plain password (hash later)
                    ps.executeUpdate();

                    out.println("<span style='color:green;'>✅ Registered Successfully! <a href=\"login.jsp\">Login</a></span>");
                }
            }
        } catch (Exception e) {
            out.println("<span style='color:red;'>Error: " + e.getMessage() + "</span>");
            e.printStackTrace();
        }
      %>
    </div>

    <form method="post">
      <input type="text" name="name" placeholder="Enter your Name" required>
      <input type="email" name="email" placeholder="Enter your Email" required>
      <input type="password" name="password" placeholder="Enter your Password" required>
      <input type="submit" name="submit" value="Register">
    </form>
  </div>

  <footer>
    <p>© 2025 Panigrahi E-Commerce | <a href="index.jsp">Back to Home</a></p>
  </footer>
</body>
</html>
