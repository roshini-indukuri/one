!DOCTYPE html>
<html>
<head>
    <title>Roshini Closet</title>

    <style>
        body{
            font-family: Arial, sans-serif;
            margin:0;
            background:#f5f5f5;
        }

        header{
            background:#ff4081;
            color:white;
            text-align:center;
            padding:20px;
        }

        .container{
            display:flex;
            flex-wrap:wrap;
            justify-content:center;
            padding:20px;
        }

        .card{
            width:300px;
            background:white;
            margin:15px;
            border-radius:10px;
            overflow:hidden;
            box-shadow:0px 2px 8px gray;
        }

        .card img{
            width:100%;
            height:300px;
            object-fit:cover;
        }

        .card h3{
            text-align:center;
        }

        .price{
            color:green;
            font-size:22px;
            font-weight:bold;
            text-align:center;
        }

        footer{
            background:#333;
            color:white;
            text-align:center;
            padding:20px;
        }
    </style>
</head>

<body>

<header>
    <h1>🌸 Roshini Closet 🌸</h1>
    <h2>Fashion Dresses & Handbags</h2>
</header>

<div class="container">

    <div class="card">
        <img src="https://images.unsplash.com/photo-1496747611176-843222e1e57c">
        <h3>Floral Maxi Dress</h3>
        <p class="price">₹1,499</p>
    </div>

    <div class="card">
        <img src="https://images.unsplash.com/photo-1515886657613-9f3515b0c78f">
        <h3>Party Wear Dress</h3>
        <p class="price">₹2,299</p>
    </div>

    <div class="card">
        <img src="https://images.unsplash.com/photo-1529139574466-a303027c1d8b">
        <h3>Designer Dress</h3>
        <p class="price">₹1,999</p>
    </div>

    <div class="card">
        <img src="https://images.unsplash.com/photo-1584917865442-de89df76afd3">
        <h3>Leather Hand Bag</h3>
        <p class="price">₹1,799</p>
    </div>

    <div class="card">
        <img src="https://images.unsplash.com/photo-1591561954557-26941169b49e">
        <h3>Luxury Hand Bag</h3>
        <p class="price">₹2,499</p>
    </div>

    <div class="card">
        <img src="https://images.unsplash.com/photo-1542291026-7eec264c27ff">
        <h3>Premium Tote Bag</h3>
        <p class="price">₹1,299</p>
    </div>

</div>

<footer>
    <h2>Contact Us</h2>
    <p>📞 Phone: +91 98765 43210</p>
    <p>📧 Email: roshinicloset@gmail.com</p>
    <p>📍 Hyderabad, Telangana</p>
</footer>

</body>
</html>
