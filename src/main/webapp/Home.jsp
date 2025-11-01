<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>ShopMart | Explore Products</title>
    <link rel="stylesheet" href="./CSS1/Home.css">
    </head>
<body>

<div class="hero">
    <div class="search-section">
        <form action="searchAction.jsp" method="get">
            <input type="text" name="query" placeholder="Search for products..." required>
            <button type="submit">Search</button>
        </form>
    </div>

    <h1>Welcome to ShopMart</h1>
    <p>Tap any product to explore its world!</p>
</div>

<div class="product-gallery">
    <div class="product" onclick="openProduct('laptop')">
    <img src="./CSS1/image/laptop.jpg" alt=""><div class="name">Laptop Pro X</div></div>
    <div class="product" onclick="openProduct('headphones')">
    <img src="./CSS1/image/headphone.jpg" alt=""><div class="name">Sonic Beats</div></div>
    <div class="product" onclick="openProduct('smartwatch')">
    <img src="./CSS1/image/smart.jpg" alt=""><div class="name">Chrono Smartwatch</div></div>
    <div class="product" onclick="openProduct('camera')">
    <img src="./CSS1/image/camera.jpg" alt=""><div class="name">PixelShot DSLR</div></div>
    <div class="product" onclick="openProduct('tablet')">
    <img src="./CSS1/image/tablet.jpg" alt=""><div class="name">Tab Ultra 10</div></div>

    <div class="product" onclick="openProduct('tshirt')">
    <img src="./CSS1/image/tshirt.jpg" alt=""><div class="name">Urban T-Shirt</div></div>
    <div class="product" onclick="openProduct('jeans')">
    <img src="./CSS1/image/jeans.jpg" alt=""><div class="name">Denim Classic Jeans</div></div>
    <div class="product" onclick="openProduct('jacket')">
    <img src="./CSS1/image/jacket.jpg" alt=""><div class="name">Leather Jacket</div></div>
    <div class="product" onclick="openProduct('sneakers')">
    <img src="./CSS1/image/snicker.jpg" alt=""><div class="name">AirFlex Sneakers</div></div>
    <div class="product" onclick="openProduct('handbag')">
    <img src="./CSS1/image/handbag.jpg" alt=""><div class="name">Velvet Handbag</div></div>

    <div class="product" onclick="openProduct('perfume')">
    <img src="./CSS1/image/perfume.jpg" alt=""><div class="name">Bloom Essence</div></div>
    <div class="product" onclick="openProduct('hairdryer')">
    <img src="./CSS1/image/hair.jpg" alt=""><div class="name">SalonPro Dryer</div></div>
    <div class="product" onclick="openProduct('trimmer')">
    <img src="./CSS1/image/trimmer.jpg" alt=""><div class="name">TrimSmart Pro</div></div>
    <div class="product" onclick="openProduct('skincare')">
    <img src="./CSS1/image/skincare.jpg" alt=""><div class="name">Glow Kit</div></div>
    <div class="product" onclick="openProduct('makeup')">
    <img src="./CSS1/image/makeup.jpg" alt=""><div class="name">Glam Studio Kit</div></div>

    <div class="product" onclick="openProduct('coffee')">
    <img src="./CSS1/image/coffee.jpg" alt=""><div class="name">BrewMaster 2.0</div></div>
    <div class="product" onclick="openProduct('fridge')">
    <img src="./CSS1/image/refragirator.jpg" alt=""><div class="name">CoolMate 360</div></div>
    <div class="product" onclick="openProduct('microwave')">
    <img src="./CSS1/image/microwave.jpg" alt=""><div class="name">QuickHeat Oven</div></div>
    <div class="product" onclick="openProduct('vacuum')">
    <img src="./CSS1/image/vaccum.jpg" alt=""><div class="name">DustAway Vacuum</div></div>
    <div class="product" onclick="openProduct('airfryer')">
    <img src="./CSS1/image/air fryer.jpg" alt=""><div class="name">Crispy Fryer</div></div>

    <div class="product" onclick="openProduct('football')">
    <img src="./CSS1/image/football.jpg" alt=""><div class="name">ProStrike Ball</div></div>
    <div class="product" onclick="openProduct('yogamat')">
    <img src="./CSS1/image/yoga.jpg" alt=""><div class="name">Flexi Yoga Mat</div></div>
    <div class="product" onclick="openProduct('dumbbells')">
    <img src="./CSS1/image/dumbell.jpg" alt=""><div class="name">IronTone Dumbbells</div></div>
    <div class="product" onclick="openProduct('bicycle')">
    <img src="./CSS1/image/bicycle.jpg" alt=""><div class="name">Speedster 3000</div></div>
    <div class="product" onclick="openProduct('treadmill')">
    <img src="./CSS1/image/treadmill.jpg" alt=""><div class="name">RunPro Smart</div></div>

    <div class="product" onclick="openProduct('rice')">
    <img src="./CSS1/image/ricepack.jpg" alt=""><div class="name">Basmati Gold 5kg</div></div>
    <div class="product" onclick="openProduct('oil')">
    <img src="./CSS1/image/cooking oil.jpg" alt=""><div class="name">SunPure Oil</div></div>
    <div class="product" onclick="openProduct('chocolate')">
    <img src="./CSS1/image/chocolate.jpg" alt=""><div class="name">ChocoBite</div></div>
    <div class="product" onclick="openProduct('snacks')">
    <img src="./CSS1/image/snacks.jpg" alt=""><div class="name">Crispy Mix Pack</div></div>
    <div class="product" onclick="openProduct('tea')">
    <img src="./CSS1/image/tea.jpg" alt=""><div class="name">Green Leaf Tea</div></div>

    <div class="product" onclick="openProduct('drone')">
    <img src="./CSS1/image/droven.jpg" alt=""><div class="name">SkyZoom Drone</div></div>
    <div class="product" onclick="openProduct('earbuds')">
    <img src="./CSS1/image/earbuds.jpg" alt=""><div class="name">MiniPods</div></div>
    <div class="product" onclick="openProduct('projector')">
    <img src="./CSS1/image/projector.jpg" alt=""><div class="name">ViewMax Projector</div></div>
    <div class="product" onclick="openProduct('speaker')">
    <img src="./CSS1/image/speaker.jpg" alt=""><div class="name">BoomBox 2</div></div>
    <div class="product" onclick="openProduct('printer')">
    <img src="./CSS1/image/printer.jpg" alt=""><div class="name">PrintJet 500</div></div>

    <div class="product" onclick="openProduct('book')">
    <img src="./CSS1/image/book.jpg" alt=""><div class="name">Inspire Daily</div></div>
    <div class="product" onclick="openProduct('toys')">
    <img src="./CSS1/image/toys.jpg" alt=""><div class="name">FunPlay Blocks</div></div>
    <div class="product" onclick="openProduct('watch')">
    <img src="./CSS1/image/watch.jpg" alt=""><div class="name">Titan Neo</div></div>
    <div class="product" onclick="openProduct('lamp')">
    <img src="./CSS1/image/lamp.jpg" alt=""><div class="name">GlowLite</div></div>
    <div class="product" onclick="openProduct('gamepad')">
    <img src="./CSS1/image/gamepad.jpg" alt=""><div class="name">ProGamer Pad</div></div>
</div>

<script>
    function openProduct(id) {
        window.location.href = "product.jsp?id=" + id;
    }
</script>

<footer class="footer">
    <p>&copy; 2025 ShopMart. All rights reserved.</p>
</footer>
</body>
</html>