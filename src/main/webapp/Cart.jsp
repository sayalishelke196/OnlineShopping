<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.model.DAO, com.model.Cart, java.util.List, java.util.ArrayList" %>
<%@ page import="java.text.DecimalFormat" %>
<%!
    // Helper to format currency correctly
    private static final DecimalFormat CURRENCY_FORMAT = new DecimalFormat("#,##0.00");
%>
<%
    // --- 1. Security Check & Initialization ---
    Object userIdObj = session.getAttribute("userId");
    if (userIdObj == null) {
        response.sendRedirect("login.jsp?message=Please log in to view your cart.");
        return;
    }
    int userId = (Integer) userIdObj;
    
    List<Cart> cartItems = new ArrayList<>();
    double grandTotal = 0.0;
    
    // Retrieve status messages from redirect
    String statusMessage = request.getParameter("message"); 
    String errorMessage = request.getParameter("error");

    try {
        DAO dao = new DAO();
        
        // --- 2. DAO Execution: Fetch User-Specific Cart ---
        cartItems = dao.getUserCart(userId);
        
        // --- 3. Calculate Grand Total ---
        for (Cart item : cartItems) {
            grandTotal += (item.getPrice() * item.getQuantity());
        }
        
    } catch (Exception e) {
        errorMessage = "Error loading cart details: " + e.getMessage();
        System.err.println("Cart Load Error: " + e.getMessage());
    }
%>
<html>
<head>
<title>Your Shopping Cart</title>
<link rel="stylesheet" href="./CSS1/Home.css"> 
<style>
    body { font-family: sans-serif; background-color: #f8f9fa; }
    h1 { color: #2563eb; text-align: center; margin: 20px 0; }
    table { width: 90%; margin: 30px auto; border-collapse: collapse; background-color: #fff; box-shadow: 0 4px 12px rgba(0,0,0,0.05); }
    th, td { padding: 12px 15px; text-align: left; border-bottom: 1px solid #dee2e6; }
    th { background-color: #e9ecef; font-weight: bold; color: #495057; }
    .delete-btn { background-color: #ef4444; color: white; border: none; padding: 6px 12px; border-radius: 4px; cursor: pointer; font-size: 0.85rem; transition: background-color 0.3s; }
    .delete-btn:hover { background-color: #dc2626; }
    .checkout-btn { background-color: #10b981; color: white; border: none; padding: 12px 25px; border-radius: 6px; cursor: pointer; font-size: 1.1rem; margin-top: 20px; transition: background-color 0.3s, transform 0.1s; box-shadow: 0 4px 6px rgba(16, 185, 129, 0.3); }
    .checkout-btn:hover { background-color: #059669; transform: translateY(-1px); }
    .action-row { text-align: right; padding: 20px 5%; border-top: 2px solid #2563eb; width: 88%; margin: 0 auto; }
    h2.total { color: #065f46; font-size: 1.8rem; }
    .empty-cart { text-align: center; color: #6b7280; padding: 50px; font-style: italic; }
    .status-msg { text-align: center; padding: 12px; margin: 20px 5%; border-radius: 5px; font-weight: 500; }
    .success { background-color: #d1fae5; color: #059669; border: 1px solid #10b981; }
    .error { background-color: #fee2e2; color: #dc2626; border: 1px solid #ef4444; }
</style>
</head>
<body>
<h1>🛒 Your Shopping Cart</h1>

<% if (statusMessage != null) { %>
    <div class="status-msg success"><%= statusMessage %></div>
<% } %>
<% if (errorMessage != null) { %>
    <div class="status-msg error">⚠️ <%= errorMessage %></div>
<% } %>

<table>
<thead>
<tr>
<th>Product ID</th>
<th>Product Name</th>
<th>Price</th>
<th>Quantity</th>
<th>Size</th>
<th>Total Price</th>
<th>Action</th>
</tr>
</thead>
<tbody>

<% if (cartItems.isEmpty()) { %>
    <tr>
        <td colspan="7" class="empty-cart">Your cart is currently empty. <a href="Home.jsp" style="color: #2563eb;">Start shopping!</a></td>
    </tr>
<% } else { %>
    <% for (Cart item : cartItems) { %>
    <% double itemTotal = item.getPrice() * item.getQuantity(); %>
    <tr>
        <td><%= item.getProductId() %></td>
        <td><%= item.getProductName() %></td>
        <td>₹<%= CURRENCY_FORMAT.format(item.getPrice()) %></td>
        <td><%= item.getQuantity() %></td>
        <td><%= item.getSize() != null && !item.getSize().equals("null") ? item.getSize() : "N/A" %></td>
        <td>₹<%= CURRENCY_FORMAT.format(itemTotal) %></td>
        <td>
            <!-- DELETE BUTTON: Submits the unique Cart ID to the action page -->
            <form action="RemoveFromCartAction.jsp" method="post" style="display:inline;">
                <input type="hidden" name="cartId" value="<%= item.getCartId() %>">
                <button type="submit" class="delete-btn">Remove</button>
            </form>
        </td>
    </tr>
    <% } %>
<% } %>
</tbody>
</table>

<div class="action-row">
    <h2 class="total">Grand Total: ₹<%= CURRENCY_FORMAT.format(grandTotal) %></h2>

    <% if (grandTotal > 0) { %>
        <!-- PROCEED TO CHECKOUT: This starts the multi-item checkout flow -->
        <form action="CartToCheckoutAction.jsp" method="post" style="display:inline;">
            <button type="submit" class="checkout-btn">Proceed to Checkout</button>
        </form>
    <% } %>
</div>

<div style="text-align: center; margin-top: 30px;">
    <a href="Home.jsp" style="color: #2563eb; text-decoration: none;">← Continue Shopping</a>
</div>

</body>
</html>
