<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%@ page import="java.util.*" %>
<%
    String id = request.getParameter("id");
    if (id == null) id = "laptop";

    class Product {
        String bg, title, tagline, desc, price;
        String[] features;
        Product(String bg, String title, String tagline, String desc, String price, String[] features) {
            this.bg = bg; this.title = title; this.tagline = tagline; this.desc = desc; this.price = price; this.features = features;
        }
    }

    Product p = null;

    switch(id){
        // Electronics
        case "laptop": p = new Product("./CSS1/image/laptop.jpg",
            "Laptop Pro X","Redefine performance. Elevate your creativity.",
            "High-speed i7 processor, 16GB RAM, 512GB SSD, sleek aluminum body. Ideal for creators and professionals.",
            "₹89,999",
            new String[]{"Intel i7","16GB RAM","4K Retina display"});
        break;

        case "headphones": p = new Product("./CSS1/image/headphone.jpg",
            "Sonic Beats","Lose yourself in the sound.",
            "Bass-rich sound, 40-hour battery life, active noise cancellation for immersive audio.",
            "₹9,499",
            new String[]{"Bluetooth 5.2","Noise Cancellation","Fast Charging"});
        break;

        case "smartwatch": p = new Product("./CSS1/image/smart.jpg",
            "SmartWatch Elite","Time meets technology.",
            "Track fitness, calls, and health. Water resistant and premium design.",
            "₹12,999",
            new String[]{"Heart rate monitor","AMOLED display","GPS tracking"});
        break;

        case "camera": p = new Product("./CSS1/image/camera.jpg",
            "PixelShot DSLR","Capture life in focus.",
            "Professional DSLR with AI autofocus, dual lens, WiFi enabled.",
            "₹64,999",
            new String[]{"24MP lens","WiFi enabled","AI stabilization"});
        break;

        case "tablet": p = new Product("./CSS1/image/tablet.jpg",
            "Tab Ultra 10","Portable powerhouse.",
            "High-resolution display tablet with long battery life, perfect for work and play.",
            "₹24,999",
            new String[]{"10-inch display","64GB storage","Multi-touch"});
        break;

        // Fashion
        case "tshirt": p = new Product("./CSS1/image/tshirt.jpg",
            "Urban T-Shirt","Wear comfort. Feel confidence.",
            "Premium cotton, lightweight and stylish. Perfect for daily wear.",
            "₹899",
            new String[]{"100% cotton","Breathable fabric","Multiple colors"});
        break;

        case "jeans": p = new Product("./CSS1/image/jeans.jpg",
            "Denim Classic Jeans","Comfort meets style.",
            "Slim fit stretchable jeans, all-day comfort, modern look.",
            "₹1,499",
            new String[]{"Stretchable material","Perfect fit","Washed look"});
        break;

        case "jacket": p = new Product("./CSS1/image/jacket.jpg",
            "Leather Jacket","Style meets durability.",
            "Premium leather jacket for fashion and warmth.",
            "₹4,999",
            new String[]{"Genuine leather","Zippered pockets","Classic design"});
        break;

        case "sneakers": p = new Product("./CSS1/image/snicker.jpg",
            "AirFlex Sneakers","Step up your game.",
            "Lightweight sneakers designed for performance and style.",
            "₹2,999",
            new String[]{"Breathable mesh","Memory foam sole","Slip-resistant grip"});
        break;

        case "handbag": p = new Product("./CSS1/image/handbag.jpg",
            "Velvet Handbag","Carry your confidence.",
            "Premium handmade leather bag with spacious compartments.",
            "₹3,499",
            new String[]{"Adjustable strap","Soft inner lining","Durable material"});
        break;

        // Beauty & Health
        case "perfume": p = new Product("./CSS1/image/perfume.jpg",
            "Bloom Essence","Elegance in every spray.",
            "Long-lasting floral fragrance.",
            "₹1,299",
            new String[]{"50ml","Floral notes","All day lasting"});
        break;

        case "hairdryer": p = new Product("./CSS1/image/hair.jpg",
            "SalonPro Dryer","Style with power.",
            "Fast drying with ionic technology.",
            "₹2,499",
            new String[]{"1000W","Ionic tech","2-speed modes"});
        break;

        case "trimmer": p = new Product("./CSS1/image/trimmer.jpg",
            "TrimSmart Pro","Precision trimming.",
            "For beard and hair grooming.",
            "₹1,699",
            new String[]{"Adjustable combs","Rechargeable","Stainless blades"});
        break;

        case "skincare": p = new Product("./CSS1/image/skincare.jpg",
            "Glow Kit","Healthy skin daily.",
            "All-in-one skincare kit for glowing skin.",
            "₹3,499",
            new String[]{"Face wash","Moisturizer","Night cream"});
        break;

        case "makeup": p = new Product("./CSS1/image/makeup.jpg",
            "Glam Studio Kit","Shine every day.",
            "Complete professional makeup kit.",
            "₹2,999",
            new String[]{"Lipsticks","Eyeshadow palette","Brush set"});
        break;

        // Home & Kitchen
        case "coffee": p = new Product("./CSS1/image/coffee.jpg",
            "BrewMaster 2.0","Wake up to perfection.",
            "Smart coffee maker with customizable brew settings.",
            "₹6,999",
            new String[]{"Smart brewing","Auto-clean","Temperature control"});
        break;

        case "fridge": p = new Product("./CSS1/image/refragirator.jpg",
            "CoolMate 360","Cool inside, smart outside.",
            "Double door refrigerator with quick freeze mode.",
            "₹27,999",
            new String[]{"Energy efficient","Convertible storage","Silent compressor"});
        break;

        case "microwave": p = new Product("./CSS1/image/microwave.jpg",
            "QuickHeat Oven","Cook smarter, faster.",
            "High-power microwave with multiple auto modes.",
            "₹4,999",
            new String[]{"800W power","Auto-cook menus","Compact design"});
        break;

        case "vacuum": p = new Product("./CSS1/image/vaccum.jpg",
            "DustAway Vacuum","Clean effortlessly.",
            "Powerful suction vacuum for home cleaning.",
            "₹5,499",
            new String[]{"High suction","Bagless design","HEPA filter"});
        break;

        case "airfryer": p = new Product("./CSS1/image/air fryer.jpg",
            "Crispy Fryer","Healthy frying made easy.",
            "Air fryer with multiple cooking presets.",
            "₹3,999",
            new String[]{"Rapid air technology","Non-stick basket","Temperature control"});
        break;

        // Sports
        case "football": p = new Product("./CSS1/image/football.jpg",
            "ProStrike Ball","Score like a pro.",
            "Premium quality football for professionals.",
            "₹1,199",
            new String[]{"High durability","FIFA approved","Grip control"});
        break;

        case "yogamat": p = new Product("./CSS1/image/yoga.jpg",
            "Flexi Yoga Mat","Stretch your limits.",
            "Comfortable anti-slip yoga mat.",
            "₹699",
            new String[]{"Non-slip","Eco-friendly","Lightweight"});
        break;

        case "dumbbells": p = new Product("./CSS1/image/dumbell.jpg",
            "IronTone Dumbbells","Strength in every rep.",
            "High-quality dumbbells set for workouts.",
            "₹2,299",
            new String[]{"Adjustable weight","Ergonomic handle","Durable coating"});
        break;

        case "bicycle": p = new Product("./CSS1/image/bicycle.jpg",
            "Speedster 3000","Ride faster, ride safer.",
            "Mountain bike with shock absorption.",
            "₹14,499",
            new String[]{"21-speed gears","Aluminum frame","Shockproof"});
        break;

        case "treadmill": p = new Product("./CSS1/image/treadmill.jpg",
            "RunPro Smart","Run smarter.",
            "Smart treadmill with heart rate monitor.",
            "₹32,999",
            new String[]{"Incline adjustment","LCD display","Heart rate monitor"});
        break;

        // Groceries
        case "rice": p = new Product("./CSS1/image/ricepack.jpg",
            "Basmati Gold 5kg","Fragrance in every grain.",
            "Long grain aromatic rice for perfect meals.",
            "₹799",
            new String[]{"Aromatic","Long grain","Non-sticky"});
        break;

        case "oil": p = new Product("./CSS1/image/cooking oil.jpg",
            "SunPure Oil","Health in your cooking.",
            "Pure refined cooking oil.",
            "₹499",
            new String[]{"Pure","Heart healthy","Light taste"});
        break;

        case "chocolate": p = new Product("./CSS1/image/chocolate.jpg",
            "ChocoBite","Sweet delight.",
            "Delicious chocolate bars in assorted flavors.",
            "₹299",
            new String[]{"Rich cocoa","Assorted flavors","Individually packed"});
        break;

        case "snacks": p = new Product("./CSS1/image/snacks.jpg",
            "Crispy Mix Pack","Snack smart.",
            "Assorted snacks for any time.",
            "₹399",
            new String[]{"Variety pack","Crunchy","Lightly salted"});
        break;

        case "tea": p = new Product("./CSS1/image/tea.jpg",
            "Green Leaf Tea","Refresh naturally.",
            "Premium green tea leaves for daily consumption.",
            "₹199",
            new String[]{"Organic","Rich aroma","Antioxidant-rich"});
        break;

        // Gadgets
        case "drone": p = new Product("./CSS1/image/droven.jpg",
            "SkyZoom Drone","Fly beyond limits.",
            "Camera drone for aerial shots.",
            "₹14,999",
            new String[]{"HD camera","Remote control","30 min flight"});
        break;

        case "earbuds": p = new Product("./CSS1/image/earbuds.jpg",
            "MiniPods","Music anywhere.",
            "Wireless earbuds with clear sound.",
            "₹3,499",
            new String[]{"Bluetooth 5.0","Noise isolation","Portable case"});
        break;

        case "projector": p = new Product("./CSS1/image/projector.jpg",
            "ViewMax Projector","Big screen experience.",
            "Portable projector for home theater.",
            "₹9,999",
            new String[]{"HD projection","Compact design","Built-in speaker"});
        break;

        case "speaker": p = new Product("./CSS1/image/speaker.jpg",
            "BoomBox 2","Feel the bass.",
            "Portable Bluetooth speaker with rich sound.",
            "₹2,799",
            new String[]{"12h battery","Water resistant","Deep bass"});
        break;

        case "printer": p = new Product("./CSS1/image/printer.jpg",
            "PrintJet 500","Print fast, print smart.",
            "High-speed inkjet printer.",
            "₹4,499",
            new String[]{"Wireless printing","Duplex mode","High-resolution print"});
        break;

        // Toys & Misc
        case "book": p = new Product("./CSS1/image/book.jpg",
            "Inspire Daily","Learn & grow.",
            "Motivational book for daily inspiration.",
            "₹399",
            new String[]{"Paperback","Inspiration","Easy read"});
        break;

        case "toys": p = new Product("./CSS1/image/toys.jpg",
            "FunPlay Blocks","Build creativity.",
            "Colorful blocks set for kids aged 3-10.",
            "₹999",
            new String[]{"500 pieces","Safe materials","Educational"});
        break;

        case "watch": p = new Product("./CSS1/image/watch.jpg",
            "Titan Neo","Timeless elegance.",
            "Stylish analog watch for daily wear.",
            "₹4,499",
            new String[]{"Leather strap","Water resistant","2-year warranty"});
        break;

        case "lamp": p = new Product("./CSS1/image/lamp.jpg",
            "GlowLite","Light up your room.",
            "Adjustable LED lamp with brightness control.",
            "₹1,199",
            new String[]{"LED","Adjustable","Energy efficient"});
        break;

        case "gamepad": p = new Product("./CSS1/image/gamepad.jpg",
            "ProGamer Pad","Game like a pro.",
            "Wireless gamepad compatible with multiple devices.",
            "₹2,499",
            new String[]{"Wireless","Ergonomic","Multi-platform"});
        break;
    }

    if (p == null) {
        response.sendRedirect("Home.jsp");
        return;
    }
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title><%= p.title %></title>
    <link rel="stylesheet" href="./CSS1/product.css">
</head>
<body>

<!-- 🖼️ Product Full-Screen Image Section -->
<div class="product-container" style="background-image:url('<%= p.bg %>');">
    <div class="overlay">
        <h1><%= p.title %></h1>
        <p class="tagline"><%= p.tagline %></p>
        <div class="scroll-arrow" onclick="document.getElementById('details').scrollIntoView({behavior:'smooth'})">
            ⬇ Scroll to Explore
        </div>
    </div>
</div>

<!-- 📋 Product Details -->
<div class="details" id="details">
    <h2>About this product</h2>
    <p><%= p.desc %></p>

    <h2>Recommended Price</h2>
    <p class="price"><%= p.price %></p>

    <h2>Key Features</h2>
    <ul>
        <% for(String f : p.features){ %>
            <li><%= f %></li>
        <% } %>
    </ul>

    <!-- 🛒 Add to Cart / Buy Now Section -->
    <div class="actions">
        <form action="Addtocard.jsp" method="post" class="cart-form">
            <input type="hidden" name="productId" value="<%= id %>">
            <input type="hidden" name="productName" value="<%= p.title %>">
            <% String cleanedPrice = p.price.replace("₹", "").replace(",", ""); %>
            <input type="hidden" name="price" value="<%= cleanedPrice %>">

            <div class="cart-input-group">
                <label for="quantity">Quantity:</label>
                <input type="number" id="quantity" name="quantity" value="1" min="1" required>
            </div>

            <div class="cart-buttons">
                <button type="submit" class="add">Add to Cart 🛒</button>
                <button type="button" class="buy" onclick="window.location.href='buy.jsp?id=<%= id %>&qty='+document.getElementById('quantity').value">Buy Now ⚡</button>
                <button type="button" class="back" onclick="window.location.href='Home.jsp'">← Back to Home</button>
            </div>
        </form>
    </div>
</div>

</body>
</html>