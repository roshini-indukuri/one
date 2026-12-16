<!DOCTYPE html>
<html>
<head>
    <title>Roshini Closet</title>

    <style>
        *{
            margin:0;
            padding:0;
            box-sizing:border-box;
        }

        body{
            font-family: Arial, sans-serif;
            background: linear-gradient(to right, #ff9a9e, #fad0c4);
        }

        header{
            background-color:#333;
            color:white;
            text-align:center;
            padding:20px;
        }

        .container{
            width:90%;
            margin:auto;
            padding:20px;
        }

        .products{
            display:flex;
            flex-wrap:wrap;
            justify-content:space-around;
        }

        .card{
            background:white;
            width:300px;
            margin:15px;
            padding:20px;
            border-radius:10px;
            box-shadow:0 2px 10px rgba(0,0,0,0.2);
            text-align:center;
        }

        .price{
            color:green;
            font-size:22px;
            font-weight:bold;
            margin-top:10px;
        }

        footer{
            background:#333;
            color:white;
            text-align:center;
            padding:20px;
            margin-top:30px;
        }
    </style>
</head>

<body>

<header>
    <h1>Roshini Closet</h1>
    <p>Fashion Dresses & Handbags Collection</p>
</header>

<div class="container">

    <h2 style="text-align:center;">Our Products</h2>

    <div class="products">

        <div class="card">
            <h3>Floral Maxi Dress</h3>
            <p>Elegant party wear dress.</p>
            <p class="price">₹1,499</p>
        </div>

        <div class="card">
            <h3>Designer Kurti</h3>
            <p>Comfortable ethnic wear.</p>
            <p class="price">₹999</p>
        </div>

        <div class="card">
            <h3>Evening Gown</h3>
            <p>Premium fashion collection.</p>
            <p class="price">₹2,499</p>
        </div>

        <div class="card">
            <h3>Leather Handbag</h3>
            <p>Stylish and spacious.</p>
            <p class="price">₹1,799</p>
        </div>

        <div class="card">
            <h3>Tote Bag</h3>
            <p>Perfect for daily use.</p>
            <p class="price">₹899</p>
        </div>

        <div class="card">
            <h3>Shoulder Handbag</h3>
            <p>Modern trendy design.</p>
            <p class="price">₹1,299</p>
        </div>

    </div>

</div>

<footer>
    <h2>Contact Us</h2>
    <p>Roshini Closet</p>
    <p>Phone: +91 98765 43210</p>
    <p>Email: contact@roshinicloset.com</p>
</footer>

</body>
</html>
