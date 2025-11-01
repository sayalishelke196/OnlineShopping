<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%@ page import="java.util.*" %>
<%
    String id = request.getParameter("id");
    if (id == null) id = "laptop";

    class Product {
        String bg, title, tagline, desc, price;
        String[] features;
        int numericId;
        Product(String bg, String title, String tagline, String desc, String price, String[] features, int numericId) {
            this.bg = bg; this.title = title; this.tagline = tagline; this.desc = desc; this.price = price; this.features = features; this.numericId = numericId;
        }
    }

    Product p = null;
    int currentNumericId = 0;

    switch(id){
        // Electronics
        case "laptop": currentNumericId = 1; p = new Product("./CSS1/image/laptop.jpg",
            "Laptop Pro X","Redefine performance. Elevate your creativity.",
            "High-speed i7 processor, 16GB RAM, 512GB SSD, sleek aluminum body. Ideal for creators and professionals.",
            "₹89,999",
            new String[]{"Intel i7","16GB RAM","4K Retina display"}, 1);
        break;

        case "headphones": currentNumericId = 2; p = new Product("./CSS1/image/headphone.jpg",
            "Sonic Beats","Lose yourself in the sound.",
            "Bass-rich sound, 40-hour battery life, active noise cancellation for immersive audio.",
            "₹9,499",
            new String[]{"Bluetooth 5.2","Noise Cancellation","Fast Charging"}, 2);
        break;

        case "smartwatch": currentNumericId = 3; p = new Product("./CSS1/image/smart.jpg",
            "SmartWatch Elite","Time meets technology.",
            "Track fitness, calls, and health. Water resistant and premium design.",
            "₹12,999",
            new String[]{"Heart rate monitor","AMOLED display","GPS tracking"}, 3);
        break;

        case "camera": currentNumericId = 4; p = new Product("./CSS1/image/camera.jpg",
            "PixelShot DSLR","Capture life in focus.",
            "Professional DSLR with AI autofocus, dual lens, WiFi enabled.",
            "₹64,999",
            new String[]{"24MP lens","WiFi enabled","AI stabilization"}, 4);
        break;

        case "tablet": currentNumericId = 5; p = new Product("./CSS1/image/tablet.jpg",
            "Tab Ultra 10","Portable powerhouse.",
            "High-resolution display tablet with long battery life, perfect for work and play.",
            "₹24,999",
            new String[]{"10-inch display","64GB storage","Multi-touch"}, 5);
        break;

        // Fashion
        case "tshirt": currentNumericId = 6; p = new Product("./CSS1/image/tshirt.jpg",
            "Urban T-Shirt","Wear comfort. Feel confidence.",
            "Premium cotton, lightweight and stylish. Perfect for daily wear.",
            "₹899",
            new String[]{"100% cotton","Breathable fabric","Multiple colors"}, 6);
        break;

        case "jeans": currentNumericId = 7; p = new Product("./CSS1/image/jeans.jpg",
            "Denim Classic Jeans","Comfort meets style.",
            "Slim fit stretchable jeans, all-day comfort, modern look.",
            "₹1,499",
            new String[]{"Stretchable material","Perfect fit","Washed look"}, 7);
        break;

        case "jacket": currentNumericId = 8; p = new Product("./CSS1/image/jacket.jpg",
            "Leather Jacket","Style meets durability.",
            "Premium leather jacket for fashion and warmth.",
            "₹4,999",
            new String[]{"Genuine leather","Zippered pockets","Classic design"}, 8);
        break;

        case "sneakers": currentNumericId = 9; p = new Product("./CSS1/image/snicker.jpg",
            "AirFlex Sneakers","Step up your game.",
            "Lightweight sneakers designed for performance and style.",
            "₹2,999",
            new String[]{"Breathable mesh","Memory foam sole","Slip-resistant grip"}, 9);
        break;

        case "handbag": currentNumericId = 10; p = new Product("./CSS1/image/handbag.jpg",
            "Velvet Handbag","Carry your confidence.",
            "Premium handmade leather bag with spacious compartments.",
            "₹3,499",
            new String[]{"Adjustable strap","Soft inner lining","Durable material"}, 10);
        break;

        // Beauty & Health
        case "perfume": currentNumericId = 11; p = new Product("./CSS1/image/perfume.jpg",
            "Bloom Essence","Elegance in every spray.",
            "Long-lasting floral fragrance.",
            "₹1,299",
            new String[]{"50ml","Floral notes","All day lasting"}, 11);
        break;

        case "hairdryer": currentNumericId = 12; p = new Product("./CSS1/image/hair.jpg",
            "SalonPro Dryer","Style with power.",
            "Fast drying with ionic technology.",
            "₹2,499",
            new String[]{"1000W","Ionic tech","2-speed modes"}, 12);
        break;

        case "trimmer": currentNumericId = 13; p = new Product("./CSS1/image/trimmer.jpg",
            "TrimSmart Pro","Precision trimming.",
            "For beard and hair grooming.",
            "₹1,699",
            new String[]{"Adjustable combs","Rechargeable","Stainless blades"}, 13);
        break;

        case "skincare": currentNumericId = 14; p = new Product("./CSS1/image/skincare.jpg",
            "Glow Kit","Healthy skin daily.",
            "All-in-one skincare kit for glowing skin.",
            "₹3,499",
            new String[]{"Face wash","Moisturizer","Night cream"}, 14);
        break;

        case "makeup": currentNumericId = 15; p = new Product("./CSS1/image/makeup.jpg",
            "Glam Studio Kit","Shine every day.",
            "Complete professional makeup kit.",
            "₹2,999",
            new String[]{"Lipsticks","Eyeshadow palette","Brush set"}, 15);
        break;

        // Home & Kitchen
        case "coffee": currentNumericId = 16; p = new Product("./CSS1/image/coffee.jpg",
            "BrewMaster 2.0","Wake up to perfection.",
            "Smart coffee maker with customizable brew settings.",
            "₹6,999",
            new String[]{"Smart brewing","Auto-clean","Temperature control"}, 16);
        break;

        case "fridge": currentNumericId = 17; p = new Product("./CSS1/image/refragirator.jpg",
            "CoolMate 360","Cool inside, smart outside.",
            "Double door refrigerator with quick freeze mode.",
            "₹27,999",
            new String[]{"Energy efficient","Convertible storage","Silent compressor"}, 17);
        break;

        case "microwave": currentNumericId = 18; p = new Product("./CSS1/image/microwave.jpg",
            "QuickHeat Oven","Cook smarter, faster.",
            "High-power microwave with multiple auto modes.",
            "₹4,999",
            new String[]{"800W power","Auto-cook menus","Compact design"}, 18);
        break;

        case "vacuum": currentNumericId = 19; p = new Product("./CSS1/image/vaccum.jpg",
            "DustAway Vacuum","Clean effortlessly.",
            "Powerful suction vacuum for home cleaning.",
            "₹5,499",
            new String[]{"High suction","Bagless design","HEPA filter"}, 19);
        break;

        case "airfryer": currentNumericId = 20; p = new Product("./CSS1/image/air fryer.jpg",
            "Crispy Fryer","Healthy frying made easy.",
            "Air fryer with multiple cooking presets.",
            "₹3,999",
            new String[]{"Rapid air technology","Non-stick basket","Temperature control"}, 20);
        break;

        // Sports
        case "football": currentNumericId = 21; p = new Product("./CSS1/image/football.jpg",
            "ProStrike Ball","Score like a pro.",
            "Premium quality football for professionals.",
            "₹1,199",
            new String[]{"High durability","FIFA approved","Grip control"}, 21);
        break;

        case "yogamat": currentNumericId = 22; p = new Product("./CSS1/image/yoga.jpg",
            "Flexi Yoga Mat","Stretch your limits.",
            "Comfortable anti-slip yoga mat.",
            "₹699",
            new String[]{"Non-slip","Eco-friendly","Lightweight"}, 22);
        break;

        case "dumbbells": currentNumericId = 23; p = new Product("./CSS1/image/dumbell.jpg",
            "IronTone Dumbbells","Strength in every rep.",
            "High-quality dumbbells set for workouts.",
            "₹2,299",
            new String[]{"Adjustable weight","Ergonomic handle","Durable coating"}, 23);
        break;

        case "bicycle": currentNumericId = 24; p = new Product("./CSS1/image/bicycle.jpg",
            "Speedster 3000","Ride faster, ride safer.",
            "Mountain bike with shock absorption.",
            "₹14,499",
            new String[]{"21-speed gears","Aluminum frame","Shockproof"}, 24);
        break;

        case "treadmill": currentNumericId = 25; p = new Product("./CSS1/image/treadmill.jpg",
            "RunPro Smart","Run smarter.",
            "Smart treadmill with heart rate monitor.",
            "₹32,999",
            new String[]{"Incline adjustment","LCD display","Heart rate monitor"}, 25);
        break;

        // Groceries
        case "rice": currentNumericId = 26; p = new Product("./CSS1/image/ricepack.jpg",
            "Basmati Gold 5kg","Fragrance in every grain.",
            "Long grain aromatic rice for perfect meals.",
            "₹799",
            new String[]{"Aromatic","Long grain","Non-sticky"}, 26);
        break;

        case "oil": currentNumericId = 27; p = new Product("./CSS1/image/cooking oil.jpg",
            "SunPure Oil","Health in your cooking.",
            "Pure refined cooking oil.",
            "₹499",
            new String[]{"Pure","Heart healthy","Light taste"}, 27);
        break;

        case "chocolate": currentNumericId = 28; p = new Product("./CSS1/image/chocolate.jpg",
            "ChocoBite","Sweet delight.",
            "Delicious chocolate bars in assorted flavors.",
            "₹299",
            new String[]{"Rich cocoa","Assorted flavors","Individually packed"}, 28);
        break;

        case "snacks": currentNumericId = 29; p = new Product("./CSS1/image/snacks.jpg",
            "Crispy Mix Pack","Snack smart.",
            "Assorted snacks for any time.",
            "₹399",
            new String[]{"Variety pack","Crunchy","Lightly salted"}, 29);
        break;

        case "tea": currentNumericId = 30; p = new Product("./CSS1/image/tea.jpg",
            "Green Leaf Tea","Refresh naturally.",
            "Premium green tea leaves for daily consumption.",
            "₹199",
            new String[]{"Organic","Rich aroma","Antioxidant-rich"}, 30);
        break;

        // Gadgets
        case "drone": currentNumericId = 31; p = new Product("./CSS1/image/droven.jpg",
            "SkyZoom Drone","Fly beyond limits.",
            "Camera drone for aerial shots.",
            "₹14,999",
            new String[]{"HD camera","Remote control","30 min flight"}, 31);
        break;

        case "earbuds": currentNumericId = 32; p = new Product("./CSS1/image/earbuds.jpg",
            "MiniPods","Music anywhere.",
            "Wireless earbuds with clear sound.",
            "₹3,499",
            new String[]{"Bluetooth 5.0","Noise isolation","Portable case"}, 32);
        break;

        case "projector": currentNumericId = 33; p = new Product("./CSS1/image/projector.jpg",
            "ViewMax Projector","Big screen experience.",
            "Portable projector for home theater.",
            "₹9,999",
            new String[]{"HD projection","Compact design","Built-in speaker"}, 33);
        break;

        case "speaker": currentNumericId = 34; p = new Product("./CSS1/image/speaker.jpg",
            "BoomBox 2","Feel the bass.",
            "Portable Bluetooth speaker with rich sound.",
            "₹2,799",
            new String[]{"12h battery","Water resistant","Deep bass"}, 34);
        break;

        case "printer": currentNumericId = 35; p = new Product("./CSS1/image/printer.jpg",
            "PrintJet 500","Print fast, print smart.",
            "High-speed inkjet printer.",
            "₹4,499",
            new String[]{"Wireless printing","Duplex mode","High-resolution print"}, 35);
        break;

        // Toys & Misc
        case "book": currentNumericId = 36; p = new Product("./CSS1/image/book.jpg",
            "Inspire Daily","Learn & grow.",
            "Motivational book for daily inspiration.",
            "₹399",
            new String[]{"Paperback","Inspiration","Easy read"}, 36);
        break;

        case "toys": currentNumericId = 37; p = new Product("./CSS1/image/toys.jpg",
            "FunPlay Blocks","Build creativity.",
            "Colorful blocks set for kids aged 3-10.",
            "₹999",
            new String[]{"500 pieces","Safe materials","Educational"}, 37);
        break;

        case "watch": currentNumericId = 38; p = new Product("./CSS1/image/watch.jpg",
            "Titan Neo","Timeless elegance.",
            "Stylish analog watch for daily wear.",
            "₹4,499",
            new String[]{"Leather strap","Water resistant","2-year warranty"}, 38);
        break;

        case "lamp": currentNumericId = 39; p = new Product("./CSS1/image/lamp.jpg",
            "GlowLite","Light up your room.",
            "Adjustable LED lamp with brightness control.",
            "₹1,199",
            new String[]{"LED","Adjustable","Energy efficient"}, 39);
        break;

        case "gamepad": currentNumericId = 40; p = new Product("./CSS1/image/gamepad.jpg",
            "ProGamer Pad","Game like a pro.",
            "Wireless gamepad compatible with multiple devices.",
            "₹2,499",
            new String[]{"Wireless","Ergonomic","Multi-platform"}, 40);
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
    <style>
        .cart-buttons {
            display: flex;
            gap: 15px; /* Creates the space between the buttons */
            margin-top: 20px;
        }
    </style>
</head>
<body>

<div class="product-container" style="background-image:url('<%= p.bg %>');">
    <div class="overlay">
        <h1><%= p.title %></h1>
        <p class="tagline"><%= p.tagline %></p>
        <div class="scroll-arrow" onclick="document.getElementById('details').scrollIntoView({behavior:'smooth'})">
            ⬇ Scroll to Explore
        </div>
    </div>
</div>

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

    <div class="actions">
        
        <form action="AddtocardAction.jsp" method="post" class="action-form">
            
            <input type="hidden" name="productId" value="<%= p.numericId %>">
            <input type="hidden" name="productName" value="<%= p.title %>"> 
            
            <input type="hidden" name="price" value="<%= p.price.replace("₹", "").replace(",", "").trim() %>"> 

            <div class="cart-input-group">
                <label for="quantity">Quantity:</label>
                <input type="number" id="quantity" name="quantity" value="1" min="1" required>
            </div>

            <div class="cart-buttons">
                <button type="submit" class="add">Add to Cart 🛒</button>
                
                <button type="submit" formaction="buy.jsp" class="buy">Buy Now ⚡</button>
                
                <button type="button" class="back" onclick="window.location.href='Home.jsp'">← Back to Home</button>
            </div>
        </form>
    </div>
</body>
</html>