<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ include file="db.jsp" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>User Login | Panigrahi E-Commerce</title>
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
      margin: 50px auto;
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
      <a href="register.jsp">Register</a>
    </nav>
  </header>

  <div class="container">
    <h2>User Login</h2>

    <div class="message">
      <%
        if(request.getParameter("submit")!=null){
           String email=request.getParameter("email");
           String pass=request.getParameter("password");

           try {
             PreparedStatement ps=con.prepareStatement("SELECT * FROM users WHERE email=? AND password=?");
             ps.setString(1,email);
             ps.setString(2,pass);
             ResultSet rs=ps.executeQuery();

             if(rs.next()){
               session.setAttribute("userId", rs.getInt("id"));
               response.sendRedirect("products.jsp");
             } else {
               out.println("<span style='color:red;'>❌ Invalid login. Please try again.</span>");
             }
           } catch(Exception e) {
             out.println("<span style='color:red;'>Error: " + e.getMessage() + "</span>");
             e.printStackTrace();
           }
        }
      %>
    </div>

    <form method="post">
      <input type="email" name="email" placeholder="Enter your Email" required>
      <input type="password" name="password" placeholder="Enter your Password" required>
      <input type="submit" name="submit" value="Login">
    </form>
  </div>

  <footer>
    <p>© 2025 Panigrahi E-Commerce | <a href="index.jsp">Back to Home</a></p>
  </footer>
</body>
</html>
