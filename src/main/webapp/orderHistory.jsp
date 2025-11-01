<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.model.DAO, com.model.Order, com.model.OrderItem" %>
<%@ page import="java.util.List, java.text.DecimalFormat" %>
<%@ page import="java.text.SimpleDateFormat" %>
<%
    // Helper to format currency correctly
    DecimalFormat CURRENCY_FORMAT = new DecimalFormat("#,##0.00");
    SimpleDateFormat DATE_FORMAT = new SimpleDateFormat("dd MMM yyyy 'at' HH:mm");
    
    // --- 1. Security Check ---
    Object userIdObj = session.getAttribute("userId");
    List<Order> userOrders = null;
    String errorMessage = null;
    int userId = -1;
    DAO dao = null;

    if (userIdObj == null) {
        response.sendRedirect("login.jsp?message=Please log in to view your order history.");
        return;
    }
    
    userId = (Integer)userIdObj;

    try {
        dao = new DAO();
        // --- 2. Fetch all orders for the logged-in user ---
        userOrders = dao.getOrdersByUserId(userId);
        
    } catch (Exception e) {
        errorMessage = "Failed to load order history: " + e.getMessage();
        System.err.println(errorMessage);
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>My Order History</title>
    <link rel="stylesheet" href="./CSS1/Home.css">
    <style>
        /* General Layout */
        body { background-color: #f3f4f6; font-family: 'Arial', sans-serif; }
        .history-container {
            max-width: 1000px;
            margin: 40px auto;
            background: #fff;
            padding: 40px;
            border-radius: 12px;
            box-shadow: 0 10px 30px rgba(0,0,0,0.1);
        }

        .page-header {
            color: #1f2937;
            border-bottom: 2px solid #10b981;
            padding-bottom: 10px;
            margin-bottom: 30px;
        }

        /* Order Card Styles */
        .order-card {
            background-color: #f9fafb;
            border: 1px solid #e5e7eb;
            border-radius: 8px;
            margin-bottom: 20px;
            overflow: hidden;
        }

        .order-summary {
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: 15px 20px;
            background-color: #fff;
            border-bottom: 1px solid #e5e7eb;
            cursor: pointer;
        }

        .summary-item strong { display: block; font-size: 0.8rem; color: #6b7280; margin-bottom: 3px; }
        .summary-item p { margin: 0; font-weight: 600; color: #1f2937; }
        
        .status-badge { 
            padding: 5px 10px; 
            border-radius: 4px; 
            font-size: 0.9rem; 
            font-weight: bold;
            color: #fff;
            background-color: #3b82f6; /* Default: Processing */
        }
        .status-Confirmed { background-color: #10b981; }
        .status-Pending { background-color: #f59e0b; }

        /* Detail Section */
        .order-details {
            max-height: 0;
            overflow: hidden;
            transition: max-height 0.3s ease-in-out;
            padding: 0 20px;
        }
        .order-details.open {
            max-height: 500px; /* Large enough to show content */
            padding: 20px;
            border-top: 1px solid #e5e7eb;
        }

        /* Item Table */
        .items-table { width: 100%; border-collapse: collapse; margin-top: 15px; }
        .items-table th, .items-table td { padding: 10px 0; text-align: left; border-bottom: 1px dashed #e5e7eb; }
        .items-table th { color: #4b5563; font-size: 0.9rem; }
        .items-table tr:last-child td { border-bottom: none; }
        
        .total-row { 
            font-weight: bold; 
            background-color: #e0f2f1; 
            font-size: 1.1rem;
            color: #0d9488;
        }
        .total-row td { border-top: 2px solid #0d9488 !important; }

        .no-orders { text-align: center; color: #6b7280; padding: 50px; }
        
        .toggle-icon {
            font-size: 1.5rem;
            color: #6b7280;
            transition: transform 0.3s;
        }
        .order-card.open .toggle-icon {
            transform: rotate(180deg);
        }

    </style>
</head>
<body>

<div class="history-container">
    <h1 class="page-header">My Orders (<%= userOrders != null ? userOrders.size() : 0 %>)</h1>

    <% if (errorMessage != null) { %>
        <div class="error-message" style="color:#dc2626;"><%= errorMessage %></div>
    <% } else if (userOrders != null && userOrders.isEmpty()) { %>
        <div class="no-orders">
            <h2>No Orders Found 🛍️</h2>
            <p>It looks like you haven't placed any orders yet.</p>
            <p><a href="Home.jsp" style="color:#10b981; font-weight:bold; text-decoration: none;">Start Shopping Now</a></p>
        </div>
    <% } else if (userOrders != null) { %>
        
        <% for (Order order : userOrders) { %>
            <div class="order-card" id="order-<%= order.getOrderId() %>">
                <div class="order-summary" onclick="toggleDetails(<%= order.getOrderId() %>)">
                    
                    <div class="summary-item">
                        <strong>Order ID</strong>
                        <p>#<%= order.getOrderId() %></p>
                    </div>
                    
                    <div class="summary-item">
                        <strong>Order Date</strong>
                        <p><%= DATE_FORMAT.format(order.getOrderDate()) %></p>
                    </div>
                    
                    <div class="summary-item">
                        <strong>Total Amount</strong>
                        <p>₹<%= CURRENCY_FORMAT.format(order.getTotalAmount()) %></p>
                    </div>
                    
                    <div class="summary-item">
                        <strong>Status</strong>
                        <span class="status-badge status-<%= order.getStatus() %>"><%= order.getStatus() %></span>
                    </div>

                    <div class="summary-item toggle-icon">
                        <span class="toggle-icon">▼</span>
                    </div>
                </div>

                <!-- Hidden Details Section -->
                <div class="order-details" id="details-<%= order.getOrderId() %>">
                    
                    <p style="font-weight: 600; margin-bottom: 5px;">Items in Order #<%= order.getOrderId() %>:</p>
                    
                    <table class="items-table">
                        <thead>
                            <tr>
                                <th style="width: 50%;">Product Name</th>
                                <th>Qty</th>
                                <th>Price</th>
                            </tr>
                        </thead>
                        <tbody>
                            <% 
                            List<OrderItem> items = null;
                            try {
                                // Fetch items for the current order when details are expanded
                                items = dao.getOrderItemsByOrderId(order.getOrderId());
                            } catch (Exception e) {
                                // If fetching items fails for this order
                                items = new java.util.ArrayList<>();
                                System.err.println("Failed to fetch items for Order ID " + order.getOrderId() + ": " + e.getMessage());
                            }
                            
                            for (OrderItem item : items) { %>
                                <tr>
                                    <td><%= item.getProductName() %></td>
                                    <td><%= item.getQuantity() %></td>
                                    <td>₹<%= CURRENCY_FORMAT.format(item.getPrice() * item.getQuantity()) %></td>
                                </tr>
                            <% } %>
                            <tr class="total-row">
                                <td colspan="2" style="text-align: right; padding-right: 15px;">**GRAND TOTAL:**</td>
                                <td>₹<%= CURRENCY_FORMAT.format(order.getTotalAmount()) %></td>
                            </tr>
                        </tbody>
                    </table>
                    
                    <div style="margin-top: 20px; padding-top: 15px; border-top: 1px solid #e5e7eb;">
                        <p style="margin: 0; font-weight: 600; color: #374151;">Shipping To: <%= order.getShippingName() %></p>
                        <p style="margin: 0; color: #4b5563; font-size: 0.9rem;">Mobile: <%= order.getMobileNumber() %></p>
                        <p style="margin-top: 10px;">
                            <a href="orderConfirmation.jsp?orderId=<%= order.getOrderId() %>" 
                               style="color: #2563eb; text-decoration: none; font-weight: 600;">View Full Invoice & Address →</a>
                        </p>
                    </div>
                </div>
            </div>
        <% } %>
        
    <% } %>
</div>

<script>
    function toggleDetails(orderId) {
        const details = document.getElementById('details-' + orderId);
        const card = document.getElementById('order-' + orderId);

        // Toggle the 'open' class for both elements
        details.classList.toggle('open');
        card.classList.toggle('open');
    }
</script>

</body>
</html>
