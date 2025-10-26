<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>ShopMart - Home</title>
    <!-- Load Tailwind CSS -->
    <script src="https://cdn.tailwindcss.com"></script>
    <style>
        @import url('https://fonts.googleapis.com/css2?family=Inter:wght@100..900&display=swap');
        body {
            font-family: 'Inter', sans-serif;
            background-color: #f3f4f6;
        }
        /* Custom Blue Color Palette */
        .primary-blue { background-color: #3b82f6; }
        .hover-blue:hover { background-color: #2563eb; }
        .text-primary-blue { color: #3b82f6; }
        .border-primary-blue { border-color: #3b82f6; }
    </style>
</head>
<body>

<%
    // 1. Session Check (from your provided home.jsp logic)
    Integer userId = (Integer) session.getAttribute("userId");
    
    // If user is not logged in, redirect to login page
    if (userId == null) {
        response.sendRedirect("login.jsp?error=access_denied");
        return; 
    }

    // 2. Success Message Check (for first-time login/registration)
    String msg = request.getParameter("msg");
    boolean isSignUpSuccess = "valid".equals(msg);
%>

<!-- Success Notification Banner -->
<% if (isSignUpSuccess) { %>
    <div id="success-banner" class="bg-green-500 text-white p-3 text-center text-sm font-semibold sticky top-0 z-50 shadow-md">
        &#10003; Account Registered Successfully! Welcome to the shop, User ID: <%= userId %>.
    </div>
<% } %>

<!-- Header/Navigation Bar -->
<header class="bg-white shadow-md sticky top-0 z-40">
    <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
        <div class="flex justify-between items-center h-20">
            <!-- Logo -->
            <a href="home.jsp" class="text-3xl font-bold text-primary-blue tracking-tighter">ShopMart</a>

            <!-- Search Bar (Visible on Desktop) -->
            <form action="search.jsp" method="GET" class="hidden md:flex flex-1 max-w-xl mx-8">
                <input type="text" name="q" placeholder="Search for products, brands, and more..."
                       class="w-full border border-gray-300 rounded-l-lg py-2 px-4 focus:outline-none focus:border-primary-blue transition duration-200"
                >
                <button type="submit" class="primary-blue text-white p-2.5 rounded-r-lg hover-blue transition duration-200">
                    <svg xmlns="http://www.w3.org/2000/svg" width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><circle cx="11" cy="11" r="8"/><line x1="21" y1="21" x2="16.65" y2="16.65"/></svg>
                </button>
            </form>

            <!-- Utility Icons -->
            <div class="flex items-center space-x-6">
                <!-- Cart Icon -->
                <a href="#" class="relative p-2 rounded-full hover:bg-gray-100 transition duration-150" title="View Cart">
                    <svg xmlns="http://www.w3.org/2000/svg" width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><circle cx="10" cy="20.5" r="1"/><circle cx="18" cy="20.5" r="1"/><path d="M2.5 2.5h2l4 12.5h11l2-7h-15"/></svg>
                    <span class="absolute top-0 right-0 inline-flex items-center justify-center px-2 py-1 text-xs font-bold leading-none text-red-100 transform translate-x-1/2 -translate-y-1/2 bg-red-600 rounded-full">3</span>
                </a>
                
                <!-- Account/Logout Icon with User ID -->
                <a href="Logout.jsp" class="flex items-center space-x-2 text-gray-700 p-2 rounded-lg primary-blue text-white transition duration-150" title="Logout">
                    <svg xmlns="http://www.w3.org/2000/svg" width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M19 21v-2a4 4 0 0 0-4-4H9a4 4 0 0 0-4 4v2"/><circle cx="12" cy="7" r="4"/></svg>
                    <span class="font-semibold hidden lg:inline">User <%= userId %> | Logout</span>
                    <span class="lg:hidden">Logout</span>
                </a>
            </div>
        </div>
    </div>
</header>

<!-- Secondary Navigation/Category Section -->
<nav class="bg-gray-800 shadow-inner">
    <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
        <div class="flex justify-between h-12 overflow-x-auto whitespace-nowrap">
            <!-- Different Icon Sections -->
            <a href="#" class="text-white hover:text-primary-blue px-3 py-3 text-sm font-medium transition duration-150 flex-shrink-0">Electronics</a>
            <a href="#" class="text-white hover:text-primary-blue px-3 py-3 text-sm font-medium transition duration-150 flex-shrink-0">Fashion</a>
            <a href="#" class="text-white hover:text-primary-blue px-3 py-3 text-sm font-medium transition duration-150 flex-shrink-0">Home Goods</a>
            <a href="#" class="text-white hover:text-primary-blue px-3 py-3 text-sm font-medium transition duration-150 flex-shrink-0">Books</a>
            <a href="#" class="text-white hover:text-primary-blue px-3 py-3 text-sm font-medium transition duration-150 flex-shrink-0">Sports</a>
            <a href="#" class="text-white hover:text-primary-blue px-3 py-3 text-sm font-medium transition duration-150 flex-shrink-0">Groceries</a>
            <a href="#" class="text-white hover:text-primary-blue px-3 py-3 text-sm font-medium transition duration-150 flex-shrink-0">Deals</a>
        </div>
    </div>
</nav>

<!-- Main Content / Product Grid -->
<main class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 py-10">

    <!-- Hero Section -->
    <div class="primary-blue text-white rounded-xl shadow-lg p-8 mb-10 md:p-12">
        <h2 class="text-3xl md:text-5xl font-extrabold mb-3">Today's Flash Deals!</h2>
        <p class="text-xl font-light mb-6">Up to 60% off select electronics and apparel. Limited time offer.</p>
        <button class="bg-white text-primary-blue py-3 px-6 rounded-lg font-bold hover:bg-gray-100 transition duration-200 shadow-md">
            Shop Now &rarr;
        </button>
    </div>

    <h3 class="text-2xl font-bold text-gray-800 mb-6 border-b pb-2">Featured Products</h3>

    <!-- Responsive Product Grid -->
    <div class="grid grid-cols-2 sm:grid-cols-3 md:grid-cols-4 lg:grid-cols-5 gap-6">

        <!-- Product Cards (Existing content retained) -->
        <div class="bg-white rounded-xl shadow-lg hover:shadow-xl transition duration-300 overflow-hidden transform hover:-translate-y-1">
            <img src="https://placehold.co/400x300/3b82f6/ffffff?text=Laptop" alt="Product Image" class="w-full h-32 object-cover">
            <div class="p-4">
                <h4 class="text-lg font-semibold text-gray-800 truncate">Sleek Ultrabook Pro</h4>
                <p class="text-sm text-gray-500 line-clamp-2">High-performance machine for work and play.</p>
                <div class="flex items-center mt-2">
                    <span class="text-yellow-400">★★★★☆</span>
                    <span class="text-xs text-gray-500 ml-1">(120)</span>
                </div>
                <p class="mt-3 text-xl font-bold text-primary-blue">$999.00</p>
                <button class="mt-3 w-full primary-blue text-white py-2 rounded-lg text-sm hover-blue">Add to Cart</button>
            </div>
        </div>
        
        <div class="bg-white rounded-xl shadow-lg hover:shadow-xl transition duration-300 overflow-hidden transform hover:-translate-y-1">
            <img src="https://placehold.co/400x300/10b981/ffffff?text=Headphones" alt="Product Image" class="w-full h-32 object-cover">
            <div class="p-4">
                <h4 class="text-lg font-semibold text-gray-800 truncate">Noise Cancelling Headphones</h4>
                <p class="text-sm text-gray-500 line-clamp-2">Immersive audio experience with long battery life.</p>
                <div class="flex items-center mt-2">
                    <span class="text-yellow-400">★★★★★</span>
                    <span class="text-xs text-gray-500 ml-1">(85)</span>
                </div>
                <p class="mt-3 text-xl font-bold text-primary-blue">$199.99</p>
                <button class="mt-3 w-full primary-blue text-white py-2 rounded-lg text-sm hover-blue">Add to Cart</button>
            </div>
        </div>
        
        <div class="bg-white rounded-xl shadow-lg hover:shadow-xl transition duration-300 overflow-hidden transform hover:-translate-y-1">
            <img src="https://placehold.co/400x300/f59e0b/ffffff?text=T-Shirt" alt="Product Image" class="w-full h-32 object-cover">
            <div class="p-4">
                <h4 class="text-lg font-semibold text-gray-800 truncate">Basic Cotton T-Shirt</h4>
                <p class="text-sm text-gray-500 line-clamp-2">Essential comfort wear, multiple colors available.</p>
                <div class="flex items-center mt-2">
                    <span class="text-yellow-400">★★★☆☆</span>
                    <span class="text-xs text-gray-500 ml-1">(250)</span>
                </div>
                <p class="mt-3 text-xl font-bold text-primary-blue">$24.50</p>
                <button class="mt-3 w-full primary-blue text-white py-2 rounded-lg text-sm hover-blue">Add to Cart</button>
            </div>
        </div>
        
        <div class="bg-white rounded-xl shadow-lg hover:shadow-xl transition duration-300 overflow-hidden transform hover:-translate-y-1">
            <img src="https://placehold.co/400x300/ef4444/ffffff?text=Coffee+Maker" alt="Product Image" class="w-full h-32 object-cover">
            <div class="p-4">
                <h4 class="text-lg font-semibold text-gray-800 truncate">Automatic Coffee Brewer</h4>
                <p class="text-sm text-gray-500 line-clamp-2">Wake up to the perfect cup of coffee, every time.</p>
                <div class="flex items-center mt-2">
                    <span class="text-yellow-400">★★★★☆</span>
                    <span class="text-xs text-gray-500 ml-1">(55)</span>
                </div>
                <p class="mt-3 text-xl font-bold text-primary-blue">$79.99</p>
                <button class="mt-3 w-full primary-blue text-white py-2 rounded-lg text-sm hover-blue">Add to Cart</button>
            </div>
        </div>

        <div class="bg-white rounded-xl shadow-lg hover:shadow-xl transition duration-300 overflow-hidden transform hover:-translate-y-1 hidden lg:block">
            <img src="https://placehold.co/400x300/8b5cf6/ffffff?text=Watch" alt="Product Image" class="w-full h-32 object-cover">
            <div class="p-4">
                <h4 class="text-lg font-semibold text-gray-800 truncate">Minimalist Smart Watch</h4>
                <p class="text-sm text-gray-500 line-clamp-2">Track your fitness and stay connected with ease.</p>
                <div class="flex items-center mt-2">
                    <span class="text-yellow-400">★★★★★</span>
                    <span class="text-xs text-gray-500 ml-1">(150)</span>
                </div>
                <p class="mt-3 text-xl font-bold text-primary-blue">$249.00</p>
                <button class="mt-3 w-full primary-blue text-white py-2 rounded-lg text-sm hover-blue">Add to Cart</button>
            </div>
        </div>
    </div>
</main>

<!-- Footer -->
<footer class="bg-gray-800 text-white mt-10">
    <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 py-8 text-center">
        <p class="text-sm">&copy; 2024 ShopMart. All rights reserved.</p>
        <div class="flex justify-center space-x-4 mt-2">
            <a href="#" class="text-sm hover:text-primary-blue">Privacy Policy</a>
            <a href="#" class="text-sm hover:text-primary-blue">Terms of Service</a>
            <a href="#" class="text-sm hover:text-primary-blue">Contact</a>
        </div>
    </div>
</footer>

</body>
</html>