<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.model.DAO" %>
<%@ page import="com.model.product" %>
<%@ page import="java.util.List" %>
<%@ page import="java.util.ArrayList" %>

<%!
    private product createDemoProduct(int index, String query) {
        String name = "Demo " + query + " Product " + index;
        String desc = "A high-quality demonstration product related to " + query + ". (Demo ID: " + (-index) + ")";
        
       
        String imagePath = "https://placehold.co/300x200/5E4C8A/FFFFFF?text=" + name.replace(" ", "+");
        
        
        return new product(-index, name, desc, (double)(999.00 + index), "Demo/Placeholder", imagePath);
    }
%>

<%
   
    response.setHeader("Cache-Control", "no-cache, no-store, must-revalidate"); 
    response.setHeader("Pragma", "no-cache"); 
    response.setHeader("Expires", "0"); 

   
    String searchQuery = request.getParameter("query");
    if (searchQuery == null) {
        searchQuery = ""; 
    } else {
        searchQuery = searchQuery.trim();
    }

    List<product> finalProductList = new ArrayList<>();
    String errorMessage = null;
    String demoWarning = null;

    try {
        
        DAO dao = new DAO();
        List<product> dbProductList = dao.searchProducts(searchQuery);
        
        if (dbProductList != null) {
            finalProductList.addAll(dbProductList);
        }
        
    } catch (Exception e) {
      
        errorMessage = "Error connecting to the database or searching: " + e.getMessage();
        System.err.println(errorMessage);
    }
    
    
    final int MIN_RESULTS = 5;
    int productsToAdd = MIN_RESULTS - finalProductList.size();
    
    if (productsToAdd > 0) {
        for (int i = 1; i <= productsToAdd; i++) {
            finalProductList.add(createDemoProduct(i, searchQuery));
        }
        
        
        if (finalProductList.size() > productsToAdd || errorMessage != null) {
            demoWarning = "Note: Only " + (finalProductList.size() - productsToAdd) + 
                          " real results found. The rest are demo products.";
        }
    }
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Search Results for <%= searchQuery %></title>
    
    <link rel="stylesheet" href="./CSS1/search.css"> 
    
</head>
<body>

<div class="hero">
    <h1>Search Results for: **<%= searchQuery %>**</h1>
    
    <%-- Conditional Display Logic for status messages --%>
    <% if (errorMessage != null) { %>
        <p style="color: #ef4444; font-weight: 600;">Database Connection Error: <%= errorMessage %></p>
    <% } else if (demoWarning != null) { %>
        <p style="color: #fbbf24; font-weight: 600;"><%= demoWarning %></p>
    <% } else { %>
        <p style="color: #3b82f6;">Found <%= finalProductList.size() %> items matching your search.</p>
    <% } %>
</div>

<div class="results-container">
    
    <%-- Conditional Display Logic for Results --%>
    <% if (finalProductList.size() > 0) { %>
        <div class="results-grid">
            
            <%-- Loop through products (real or demo) and render the cards --%>
            <% for (product product : finalProductList) { %>
                <div class="product-card">
                    <img src="<%= product.getImagePath() %>" alt="<%= product.getName() %>">
                    <div class="product-info">
                        <h3><%= product.getName() %></h3>
                        <p><%= product.getDescription() %></p>
                        <span class="price">₹<%= product.getPrice() %></span>
                        <p style="font-size: 0.8rem; color: #a1a1aa;">Category: <%= product.getCategory() %></p>
                        
                        <a href="product.jsp?id=<%= product.getId() %>" class="search-btn">View Details</a>
                    </div>
                </div>
            <% } %>
            
        </div>
    <% } else { %>
        <div class="no-results">
            Sorry, no products were found matching "**<%= searchQuery %>**".
        </div>
    <% } %>
</div>

<footer class="footer">
    <p>&copy; 2025 ShopMart. All rights reserved.</p>
</footer>
</body>
</html>