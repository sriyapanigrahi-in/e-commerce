<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ include file="db.jsp" %>
<%
Statement st = con.createStatement();
ResultSet rs = st.executeQuery("SELECT * FROM products");
%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>Products | Panigrahi E-Commerce</title>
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
      width: 90%;
      margin: 30px auto;
    }

    h2 {
      text-align: center;
      margin-bottom: 20px;
      color: #2E7D32;
    }

    .products {
      display: grid;
      grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
      gap: 20px;
    }

    .card {
      background: #fff;
      padding: 20px;
      border-radius: 12px;
      box-shadow: 0px 3px 12px rgba(0,0,0,0.1);
      text-align: center;
      transition: transform 0.2s;
    }

    .card:hover {
      transform: scale(1.05);
    }

    .card h3 {
      margin: 10px 0;
    }

    .price {
      font-size: 1.2rem;
      color: #d32f2f;
      font-weight: bold;
    }

    .original-price {
      text-decoration: line-through;
      color: #888;
      margin-left: 10px;
    }

    .offer {
      background: #ff9800;
      color: white;
      padding: 5px 10px;
      border-radius: 8px;
      font-size: 0.9rem;
      margin-top: 5px;
      display: inline-block;
    }

    .btn {
      display: inline-block;
      margin-top: 15px;
      padding: 10px 20px;
      background: #4CAF50;
      color: white;
      border: none;
      border-radius: 8px;
      text-decoration: none;
      font-weight: bold;
      transition: background 0.3s;
    }

    .btn:hover {
      background: #2E7D32;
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
      <a href="cart.jsp">Cart</a>
    </nav>
  </header>

  <div class="container">
    <h2>Our Product Catalog</h2>
    <div class="products">
      <%
        while(rs.next()){
          double originalPrice = rs.getDouble("price");
          double discount = 0.5; // 50% off
          double finalPrice = originalPrice * (1 - discount);
      %>
        <div class="card">
          <h3><%= rs.getString("name") %></h3>
          <p class="price">₹<%= String.format("%.2f", finalPrice) %>
            <span class="original-price">₹<%= String.format("%.2f", originalPrice) %></span>
          </p>
          <span class="offer">50% OFF</span>
          <br>
          <a class="btn" href="cart.jsp?add=<%= rs.getInt("id") %>">Add to Cart</a>
        </div>
      <% } %>
    </div>
  </div>

  <footer>
    <p>© 2025 Panigrahi E-Commerce | <a href="cart.jsp">View Cart</a></p>
  </footer>
</body>
</html>
