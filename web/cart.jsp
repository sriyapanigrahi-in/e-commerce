<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ include file="db.jsp" %>
<%
java.util.Map<Integer,Integer> cart=(java.util.Map<Integer,Integer>)session.getAttribute("cart");
if(cart==null){ 
    cart=new java.util.HashMap<>(); 
    session.setAttribute("cart",cart); 
}

// Add product to cart
if(request.getParameter("add")!=null){
   int pid=Integer.parseInt(request.getParameter("add"));
   cart.put(pid, cart.getOrDefault(pid,0)+1);
}

// Remove product
if(request.getParameter("remove")!=null){
   int pid=Integer.parseInt(request.getParameter("remove"));
   cart.remove(pid);
}

// Update quantity
if(request.getParameter("update")!=null){
   int pid=Integer.parseInt(request.getParameter("pid"));
   int qty=Integer.parseInt(request.getParameter("qty"));
   if(qty > 0){
       cart.put(pid, qty);
   } else {
       cart.remove(pid);
   }
}
%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>Your Cart | Panigrahi E-Commerce</title>
  <style>
    body {
      font-family: Arial, sans-serif;
      background: #f4f6f9;
      margin: 0;
      padding: 0;
    }

    header {
      background: linear-gradient(135deg, #4CAF50, #2E7D32);
      color: white;
      padding: 20px;
      text-align: center;
      box-shadow: 0px 2px 6px rgba(0,0,0,0.2);
    }

    h2 {
      text-align: center;
      margin: 20px 0;
      color: #2E7D32;
    }

    table {
      width: 80%;
      margin: 20px auto;
      border-collapse: collapse;
      background: #fff;
      box-shadow: 0px 3px 12px rgba(0,0,0,0.1);
      border-radius: 10px;
      overflow: hidden;
    }

    th, td {
      padding: 15px;
      text-align: center;
      border-bottom: 1px solid #ddd;
    }

    th {
      background: #4CAF50;
      color: white;
    }

    tr:hover {
      background: #f1f1f1;
    }

    .total {
      text-align: right;
      margin: 20px auto;
      width: 80%;
      font-size: 1.3rem;
      font-weight: bold;
      color: #d32f2f;
    }

    .btn {
      padding: 6px 12px;
      background: #4CAF50;
      color: white;
      text-decoration: none;
      border-radius: 6px;
      transition: background 0.3s;
      border: none;
      cursor: pointer;
    }

    .btn:hover {
      background: #2E7D32;
    }

    .remove-btn {
      background: #d32f2f;
    }

    .remove-btn:hover {
      background: #b71c1c;
    }

    footer {
      text-align: center;
      padding: 20px;
      background: #2E7D32;
      color: white;
      margin-top: 40px;
    }
  </style>
</head>
<body>
  <header>
    <h1>Panigrahi E-Commerce</h1>
  </header>

  <h2>Your Shopping Cart</h2>

  <%
  double total=0;
  if(cart.isEmpty()){ %>
      <p style="text-align:center; font-size:1.2rem; color:#555;">🛒 Your cart is empty. <a href="products.jsp">Shop now</a></p>
  <% } else { %>
  <table>
    <tr>
      <th>Product</th>
      <th>Price</th>
      <th>Quantity</th>
      <th>Subtotal</th>
      <th>Action</th>
    </tr>
    <%
    for(int pid:cart.keySet()){
       PreparedStatement ps=con.prepareStatement("SELECT * FROM products WHERE id=?");
       ps.setInt(1,pid);
       ResultSet rs=ps.executeQuery();
       if(rs.next()){
         double price=rs.getDouble("price");
         int qty=cart.get(pid);
         double subtotal=price*qty;
         total+=subtotal;
    %>
    <tr>
      <td><%= rs.getString("name") %></td>
      <td>₹<%= String.format("%.2f", price) %></td>
      <td>
        <form method="post" style="display:inline;">
          <input type="hidden" name="pid" value="<%= pid %>">
          <input type="number" name="qty" value="<%= qty %>" min="1" style="width:50px; text-align:center;">
          <input type="submit" name="update" value="Update" class="btn">
        </form>
      </td>
      <td>₹<%= String.format("%.2f", subtotal) %></td>
      <td><a href="cart.jsp?remove=<%= pid %>" class="btn remove-btn">Remove</a></td>
    </tr>
    <% } } %>
  </table>
  <div class="total">Total: ₹<%= String.format("%.2f", total) %></div>
  <div style="text-align:center; margin:20px;">
    <a href="checkout.jsp" class="btn">Proceed to Checkout</a>
  </div>
  <% } %>

  <footer>
    <p>© 2025 Panigrahi E-Commerce | <a href="products.jsp" style="color:#fff;">Continue Shopping</a></p>
  </footer>
</body>
</html>
