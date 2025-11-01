<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.model.DAO, com.model.Order, com.model.OrderItem" %>
<%@ page import="java.util.List, java.text.DecimalFormat" %>
<%
   
    DecimalFormat CURRENCY_FORMAT = new DecimalFormat("#,##0.00");
    
    
    Object userIdObj = session.getAttribute("userId");
    String orderIdParam = request.getParameter("orderId");
    
    if (userIdObj == null || orderIdParam == null || orderIdParam.isEmpty()) {
        response.sendRedirect("login.jsp?message=Invalid access or session expired. Please log in.");
        return;
    }
    
    int orderId = -1;
    Order order = null;
    List<OrderItem> items = null;
    String errorMessage = null;

    try {
        orderId = Integer.parseInt(orderIdParam);
        DAO dao = new DAO();
        
        
        order = dao.getOrderById(orderId);
        items = dao.getOrderItemsByOrderId(orderId);
        
        
        if (order == null || order.getUserId() != (Integer)userIdObj) {
             throw new Exception("Order not found or access denied.");
        }
        
    } catch (NumberFormatException e) {
        errorMessage = "Invalid Order ID format.";
    } catch (Exception e) {
        errorMessage = "Error loading order details: " + e.getMessage();
        System.err.println("Order Confirmation Load Error: " + e.getMessage());
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Order Confirmation #<%= orderId %></title>
    <link rel="stylesheet" href="./CSS1/Home.css">
    <style>
        /* General Layout */
        body { background-color: #f3f4f6; font-family: 'Arial', sans-serif; }
        .invoice-container {
            max-width: 800px;
            margin: 40px auto;
            background: #fff;
            padding: 40px;
            border-radius: 12px;
            box-shadow: 0 10px 30px rgba(0,0,0,0.1);
            border-top: 5px solid #10b981;
        }

        /* Header & Status */
        .invoice-header { text-align: center; margin-bottom: 30px; }
        .invoice-header h1 { color: #10b981; font-size: 2.2rem; margin-bottom: 5px; }
        .status-badge { 
            display: inline-block; 
            padding: 8px 15px; 
            border-radius: 20px; 
            font-weight: bold; 
            text-transform: uppercase;
            font-size: 0.9rem;
            margin-top: 10px;
            background-color: #d1fae5; /* Green light */
            color: #059669; /* Green dark */
        }
        .error-message { 
            text-align: center; 
            padding: 20px; 
            color: #dc2626; 
            background-color: #fee2e2; 
            border: 1px solid #ef4444; 
            border-radius: 8px;
        }

        /* Section Styling */
        .section-title { 
            font-size: 1.3rem; 
            color: #1f2937; 
            border-bottom: 2px solid #e5e7eb; 
            padding-bottom: 8px; 
            margin-top: 30px; 
            margin-bottom: 20px;
        }
        .details-grid {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 20px 40px;
            padding: 10px 0;
            border-bottom: 1px solid #f3f4f6;
        }
        .detail-box { background: #f9fafb; padding: 15px; border-radius: 8px; }
        .detail-box strong { display: block; margin-bottom: 5px; color: #374151; font-size: 0.9rem; }
        .detail-box p { margin: 0; font-weight: 500; color: #1f2937; }

        /* Items Table */
        .items-table { width: 100%; border-collapse: collapse; margin-top: 20px; }
        .items-table th, .items-table td { padding: 12px; text-align: left; border-bottom: 1px solid #e5e7eb; }
        .items-table th { background-color: #f9fafb; color: #4b5563; }
        
        /* Summary Totals */
        .totals-summary { 
            width: 100%;
            margin-top: 20px;
            float: right;
        }
        .totals-summary div { 
            display: flex; 
            justify-content: space-between; 
            padding: 8px 0; 
            border-bottom: 1px dashed #e5e7eb; 
            font-size: 1.05rem;
        }
        .totals-summary div:last-child {
            border-top: 2px solid #4b5563;
            border-bottom: none;
            font-weight: bold;
            font-size: 1.3rem;
            color: #10b981;
            padding-top: 15px;
        }
        .totals-summary .label { color: #4b5563; }
        .totals-summary .amount { font-weight: bold; }

        .back-link { text-align: center; margin-top: 40px; }
        .back-link a { color: #2563eb; text-decoration: none; font-weight: 600; }

    </style>
</head>
<body>

<div class="invoice-container">
    
    <% if (order == null || items == null || errorMessage != null) { %>
        <div class="error-message">
            <h2>🚨 Error Loading Order</h2>
            <p><%= errorMessage != null ? errorMessage : "Could not retrieve order details." %></p>
            <div class="back-link"><a href="Home.jsp">← Go back to Home</a></div>
        </div>
    <% } else { %>
        
        <div class="invoice-header">
            <h1>🎉 Order Confirmed!</h1>
            <p>Thank you for your purchase. A confirmation email has been sent to your address.</p>
            <span class="status-badge"><%= order.getStatus() %></span>
        </div>
        
        <div class="details-grid">
            <div class="detail-box">
                <strong>Order Summary</strong>
                <p>Order ID: **<%= order.getOrderId() %>**</p>
                <p>Order Date: <%= new java.text.SimpleDateFormat("dd MMM yyyy, HH:mm").format(order.getOrderDate()) %></p>
                <p>Payment Method: **<%= order.getPaymentMethod() %>**</p>
            </div>
            
            <div class="detail-box">
                <strong>Shipping To</strong>
                <p><%= order.getShippingName() %></p>
                <p><%= order.getShippingAddress() %></p>
                <p>Mobile: <%= order.getMobileNumber() %></p>
            </div>
        </div>

        <div class="section-title">Order Items</div>
        <table class="items-table">
            <thead>
                <tr>
                    <th>Product Name</th>
                    <th>Product ID</th>
                    <th>Unit Price</th>
                    <th>Qty</th>
                    <th>Total</th>
                </tr>
            </thead>
            <tbody>
                <% for (OrderItem item : items) { %>
                    <tr>
                        <td><%= item.getProductName() %></td>
                        <td><%= item.getProductId() %></td>
                        <td>₹<%= CURRENCY_FORMAT.format(item.getPrice()) %></td>
                        <td><%= item.getQuantity() %></td>
                        <td>₹<%= CURRENCY_FORMAT.format(item.getPrice() * item.getQuantity()) %></td>
                    </tr>
                <% } %>
            </tbody>
        </table>
        
        <div class="totals-summary">
            <div>
                <span class="label">Subtotal:</span>
                <span class="amount">₹<%= CURRENCY_FORMAT.format(order.getTotalAmount()) %></span>
            </div>
            <div>
                <span class="label">Shipping Charge:</span>
                <span class="amount">₹0.00 (Free)</span>
            </div>
            <div>
                <span class="label">Grand Total:</span>
                <span class="amount">₹<%= CURRENCY_FORMAT.format(order.getTotalAmount()) %></span>
            </div>
        </div>
        
        <div style="clear: both;"></div>

        <div class="back-link">
            <a href="Home.jsp">Continue Shopping</a> 
            <span style="color:#ccc;">|</span> 
            <a href="orderHistory.jsp" style="font-weight: bold;">View Order History →</a>
        </div>
    <% } %>

</div>

</body>
</html>