<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Closet | Fashion Shopping</title>

    <style>
        * {
            box-sizing: border-box;
        }

        body {
            margin: 0;
            font-family: Arial, sans-serif;
            background: #f8f9fa;
            color: #222;
        }

        header {
            background: #242424;
            color: white;
            padding: 20px;
            text-align: center;
        }

        header h1 {
            margin: 0;
            font-size: 32px;
        }

        header p {
            margin-bottom: 0;
            color: #ddd;
        }

        nav {
            background: #333;
            padding: 15px;
            display: flex;
            justify-content: center;
            gap: 20px;
            flex-wrap: wrap;
        }

        nav button {
            background: transparent;
            border: none;
            color: white;
            cursor: pointer;
            font-size: 16px;
            padding: 8px;
        }

        nav button:hover {
            color: #ffcc00;
        }

        .hero {
            background: #e8dff5;
            padding: 45px 20px;
            text-align: center;
        }

        .hero h2 {
            font-size: 30px;
            margin-bottom: 10px;
        }

        .hero p {
            font-size: 17px;
        }

        .search-box {
            padding: 25px;
            text-align: center;
        }

        .search-box input {
            padding: 12px;
            width: min(400px, 90%);
            border: 1px solid #ccc;
            border-radius: 6px;
            font-size: 16px;
        }

        .products {
            display: grid;
            grid-template-columns: repeat(
                auto-fit,
                minmax(220px, 1fr)
            );
            gap: 20px;
            padding: 25px;
            max-width: 1200px;
            margin: auto;
        }

        .product-card {
            background: white;
            border-radius: 10px;
            padding: 20px;
            text-align: center;
            box-shadow: 0 2px 8px rgba(0,0,0,0.08);
        }

        .product-image {
            font-size: 75px;
            padding: 25px;
            background: #f1f1f1;
            border-radius: 8px;
        }

        .product-card h3 {
            margin-bottom: 8px;
        }

        .price {
            font-size: 20px;
            font-weight: bold;
            color: #198754;
        }

        .category {
            color: #666;
            font-size: 14px;
        }

        .add-button {
            background: #007bff;
            color: white;
            padding: 12px 18px;
            border: none;
            border-radius: 6px;
            cursor: pointer;
            margin-top: 10px;
        }

        .add-button:hover {
            background: #0056b3;
        }

        .cart {
            background: white;
            max-width: 800px;
            margin: 30px auto;
            padding: 25px;
            border-radius: 10px;
            box-shadow: 0 2px 8px rgba(0,0,0,0.08);
        }

        .cart-item {
            display: flex;
            justify-content: space-between;
            align-items: center;
            gap: 10px;
            padding: 12px 0;
            border-bottom: 1px solid #eee;
        }

        .remove-button {
            background: #dc3545;
            color: white;
            border: none;
            padding: 8px;
            border-radius: 5px;
            cursor: pointer;
        }

        .checkout-button {
            background: #198754;
            color: white;
            padding: 13px 25px;
            border: none;
            border-radius: 6px;
            cursor: pointer;
        }

        footer {
            background: #242424;
            color: white;
            text-align: center;
            padding: 20px;
            margin-top: 40px;
        }

        @media (max-width: 600px) {
            .hero h2 {
                font-size: 24px;
            }

            .products {
                padding: 15px;
            }

            .cart {
                margin: 20px 15px;
            }
        }
    </style>
</head>

<body>

<header>
    <h1>Closet</h1>
    <p>Your Fashion, Your Style</p>
</header>

<nav>
    <button type="button" onclick="filterProducts('All')">
        All Products
    </button>

    <button type="button" onclick="filterProducts('Men')">
        Men
    </button>

    <button type="button" onclick="filterProducts('Women')">
        Women
    </button>

    <button type="button" onclick="filterProducts('Accessories')">
        Accessories
    </button>

    <button type="button" onclick="showCart()">
        Cart (<span id="cart-count">0</span>)
    </button>
</nav>

<section class="hero">
    <h2>Welcome to Closet</h2>
    <p>
        Discover fashionable clothing and accessories
        at affordable Indian prices.
    </p>
    <p>Shop your favourite styles today!</p>
</section>

<div class="search-box">
    <input
        type="text"
        id="search"
        placeholder="Search for products..."
        aria-label="Search products"
        oninput="searchProducts()"
    >
</div>

<main>
    <section
        class="products"
        id="product-container"
        aria-label="Available products"
    ></section>

    <section class="cart" id="cart-section">
        <h2>My Shopping Cart</h2>

        <div id="cart-items">
            <p>Your cart is empty.</p>
        </div>

        <h3>
            Total:
            <span id="cart-total">₹0.00</span>
        </h3>

        <button
            type="button"
            class="checkout-button"
            onclick="checkout()"
        >
            Proceed to Checkout
        </button>
    </section>
</main>

<footer>
    <p>&copy; 2026 Closet. All Rights Reserved.</p>
    <p>Fashion Shopping in India | Currency: INR (₹)</p>
</footer>

<script>
    "use strict";

    // Example product catalogue.
    // All prices are entered directly in Indian Rupees.

    const products = [
        {
            id: 1,
            name: "Men's Casual Shirt",
            price: 899,
            category: "Men",
            image: "👔"
        },
        {
            id: 2,
            name: "Men's Denim Jeans",
            price: 1499,
            category: "Men",
            image: "👖"
        },
        {
            id: 3,
            name: "Men's T-Shirt",
            price: 599,
            category: "Men",
            image: "👕"
        },
        {
            id: 4,
            name: "Women's Summer Dress",
            price: 1299,
            category: "Women",
            image: "👗"
        },
        {
            id: 5,
            name: "Women's Handbag",
            price: 999,
            category: "Accessories",
            image: "👜"
        },
        {
            id: 6,
            name: "Women's Casual Top",
            price: 699,
            category: "Women",
            image: "👚"
        },
        {
            id: 7,
            name: "Stylish Sneakers",
            price: 1999,
            category: "Accessories",
            image: "👟"
        },
        {
            id: 8,
            name: "Classic Wristwatch",
            price: 2499,
            category: "Accessories",
            image: "⌚"
        }
    ];

    let cart = [];
    let selectedCategory = "All";

    // Format a number as Indian Rupees.
    function formatPrice(amount) {
        return new Intl.NumberFormat("en-IN", {
            style: "currency",
            currency: "INR"
        }).format(amount);
    }

    // Display products.
    function displayProducts(items) {
        const container =
            document.getElementById("product-container");

        container.innerHTML = "";

        if (items.length === 0) {
            const message = document.createElement("p");
            message.textContent = "No products found.";
            container.appendChild(message);
            return;
        }

        items.forEach(function(product) {
            const card = document.createElement("div");
            card.className = "product-card";

            const image = document.createElement("div");
            image.className = "product-image";
            image.textContent = product.image;

            const title = document.createElement("h3");
            title.textContent = product.name;

            const category = document.createElement("p");
            category.className = "category";
            category.textContent = product.category;

            const price = document.createElement("p");
            price.className = "price";
            price.textContent = formatPrice(product.price);

            const button = document.createElement("button");
            button.type = "button";
            button.className = "add-button";
            button.textContent = "Add to Cart";

            button.addEventListener("click", function() {
                addToCart(product.id);
            });

            card.appendChild(image);
            card.appendChild(title);
            card.appendChild(category);
            card.appendChild(price);
            card.appendChild(button);

            container.appendChild(card);
        });
    }

    // Filter products by category and search text.
    function updateProducts() {
        const searchText = document
            .getElementById("search")
            .value
            .toLowerCase()
            .trim();

        const filtered = products.filter(function(product) {
            const categoryMatches =
                selectedCategory === "All" ||
                product.category === selectedCategory;

            const searchMatches =
                product.name.toLowerCase().includes(searchText);

            return categoryMatches && searchMatches;
        });

        displayProducts(filtered);
    }

    function filterProducts(category) {
        selectedCategory = category;
        updateProducts();
    }

    function searchProducts() {
        updateProducts();
    }

    // Add a product to the cart.
    function addToCart(productId) {
        const product = products.find(function(item) {
            return item.id === productId;
        });

        if (!product) {
            return;
        }

        const existingItem = cart.find(function(item) {
            return item.id === productId;
        });

        if (existingItem) {
            existingItem.quantity += 1;
        } else {
            cart.push({
                id: product.id,
                name: product.name,
                price: product.price,
                quantity: 1
            });
        }

        updateCart();
        alert(product.name + " added to your cart!");
    }

    // Remove a product from the cart.
    function removeFromCart(productId) {
        cart = cart.filter(function(item) {
            return item.id !== productId;
        });

        updateCart();
    }

    // Display the cart.
    function updateCart() {
        const cartContainer =
            document.getElementById("cart-items");

        const cartCount =
            document.getElementById("cart-count");

        const cartTotal =
            document.getElementById("cart-total");

        cartContainer.innerHTML = "";

        let total = 0;
        let count = 0;

        if (cart.length === 0) {
            const emptyMessage = document.createElement("p");
            emptyMessage.textContent = "Your cart is empty.";
            cartContainer.appendChild(emptyMessage);
        }

        cart.forEach(function(item) {
            total += item.price * item.quantity;
            count += item.quantity;

            const row = document.createElement("div");
            row.className = "cart-item";

            const description = document.createElement("span");
            description.textContent =
                item.name +
                " × " +
                item.quantity +
                " - " +
                formatPrice(item.price * item.quantity);

            const removeButton =
                document.createElement("button");

            removeButton.type = "button";
            removeButton.className = "remove-button";
            removeButton.textContent = "Remove";

            removeButton.addEventListener("click", function() {
                removeFromCart(item.id);
            });

            row.appendChild(description);
            row.appendChild(removeButton);

            cartContainer.appendChild(row);
        });

        cartCount.textContent = count;
        cartTotal.textContent = formatPrice(total);
    }

    // Scroll to the shopping cart.
    function showCart() {
        document
            .getElementById("cart-section")
            .scrollIntoView({
                behavior: "smooth"
            });
    }

    // Demonstration checkout.
    // This does not process real payments.
    function checkout() {
        if (cart.length === 0) {
            alert("Your cart is empty. Please add products.");
            return;
        }

        const total = cart.reduce(function(sum, item) {
            return sum + item.price * item.quantity;
        }, 0);

        alert(
            "Order Summary\n\n" +
            "Total Amount: " + formatPrice(total) +
            "\n\nThis is a demonstration checkout. " +
            "No payment has been processed."
        );
    }

    // Initialize the website.
    updateProducts();
    updateCart();
</script>

</body>
</html>
