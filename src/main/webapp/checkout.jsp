<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    
    String orderIdParam = request.getParameter("orderId");
    String errorMessage = request.getParameter("error");
    
   
    if (orderIdParam == null || orderIdParam.isEmpty()) {
        response.sendRedirect("Cart.jsp?error=Missing Order ID to finalize checkout.");
        return;
    }

   
    if (session.getAttribute("userId") == null) {
        response.sendRedirect("login.jsp?message=Session expired. Please log in.");
        return;
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Checkout & Payment</title>
    <!-- Assuming CSS1/Home.css is your general site stylesheet -->
    <link rel="stylesheet" href="./CSS1/Home.css">
    <style>
        
        body { background-color: #f3f4f6; font-family: 'Arial', sans-serif; }
        
        .hero { 
            text-align: center; 
            padding: 40px 20px; 
            background: #2563eb; 
            color: white; 
            margin-bottom: 0;
            border-bottom-left-radius: 15px;
            border-bottom-right-radius: 15px;
        }
        .hero h1 { font-size: 2rem; margin-bottom: 5px; }
        .hero p { font-size: 1.1rem; opacity: 0.9; }

        
        .checkout-form { 
            max-width: 600px; 
            margin: 50px auto; 
            padding: 30px; 
            background: #fff; 
            border-radius: 10px; 
            box-shadow: 0 8px 25px rgba(0,0,0,0.15); 
            transform: translateY(-20px); /* Lift form slightly over hero border */
            position: relative;
        }
        .checkout-form h2 { 
            color: #1f2937; 
            text-align: center; 
            margin-bottom: 30px; 
            border-bottom: 2px solid #e5e7eb;
            padding-bottom: 15px;
        }
        .form-group { margin-bottom: 25px; }
        .form-group label { 
            display: block; 
            margin-bottom: 8px; 
            font-weight: 600; 
            color: #374151; 
            font-size: 0.95rem;
        }
        .form-group input, .form-group textarea, .form-group select { 
            width: 100%; 
            padding: 12px; 
            border: 1px solid #d1d5db; 
            border-radius: 6px; 
            box-sizing: border-box; 
            transition: border-color 0.3s;
        }
        .form-group input:focus, .form-group textarea:focus, .form-group select:focus {
            border-color: #2563eb;
            outline: none;
            box-shadow: 0 0 0 3px rgba(37, 99, 235, 0.2);
        }
        
        
        .radio-group { 
            background: #f9fafb; 
            padding: 15px; 
            border-radius: 8px; 
            border: 1px solid #e5e7eb;
        }
        .radio-group label { 
            display: flex; 
            align-items: center;
            margin: 10px 0;
            cursor: pointer;
            font-weight: 400;
        }
        .radio-group input[type="radio"] { 
            width: auto;
            margin-right: 10px;
        }

       
        .final-actions { text-align: center; margin-top: 40px; }
        .pay-btn { 
            background-color: #10b981; 
            color: white; 
            padding: 14px 40px; 
            border: none; 
            border-radius: 8px; 
            cursor: pointer; 
            font-size: 1.15rem; 
            font-weight: bold;
            transition: background-color 0.3s, transform 0.1s;
        }
        .pay-btn:hover { 
            background-color: #059669;
            transform: translateY(-2px);
        }
        
        
        .error-msg { 
            background-color: #fee2e2; 
            color: #dc2626; 
            padding: 15px; 
            border-radius: 8px; 
            margin-bottom: 25px; 
            text-align: center; 
            border: 1px solid #f87171;
        }

        
        .footer {
            text-align: center;
            padding: 20px;
            color: #6b7280;
            font-size: 0.85rem;
        }

    </style>
</head>
<body>

<div class="hero">
    <h1>Finalize Your Order</h1>
    <p>Please confirm your details for Order **#<%= orderIdParam %>**.</p>
</div>

<div class="checkout-form">
    <h2>Shipping & Payment Details</h2>
    
    <% if (errorMessage != null && !errorMessage.isEmpty()) { %>
        <div class="error-msg">⚠️ <%= errorMessage %></div>
    <% } %>

    <form action="finalOrderAction.jsp" method="post">
        <!-- Hidden field to pass the Order ID created by the previous action -->
        <input type="hidden" name="orderId" value="<%= orderIdParam %>">

        <div class="form-group">
            <label for="fullName">Recipient Full Name:</label>
            <input type="text" id="fullName" name="fullName" required placeholder="Enter full name for delivery">
        </div>

        <div class="form-group">
            <label for="mobile">Mobile Number (10 digits):</label>
            <input type="tel" id="mobile" name="mobile" pattern="[0-9]{10}" required title="Please enter a 10 digit mobile number" placeholder="e.g., 9876543210">
        </div>
        
        <div class="form-group">
            <label for="address">Full Delivery Address:</label>
            <textarea id="address" name="address" rows="4" required placeholder="Street, City, State, Pincode"></textarea>
        </div>

        <div class="form-group">
            <label>Select Payment Method:</label>
            <div class="radio-group">
                <label><input type="radio" name="paymentType" value="COD" required> Cash on Delivery (COD)</label>
                <label><input type="radio" name="paymentType" value="UPI"> UPI / Digital Wallet</label>
                <label><input type="radio" name="paymentType" value="CreditCard"> Credit/Debit Card</label>
            </div>
        </div>

        <div class="final-actions">
            <button type="submit" class="pay-btn">CONFIRM & PLACE ORDER</button>
        </div>
    </form>
</div>

<footer class="footer">
    <p>&copy; 2025 ShopMart. All rights reserved. Secure Checkout.</p>
</footer>
</body>
</html>
