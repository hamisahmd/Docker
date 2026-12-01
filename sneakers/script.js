// =========================
// SHOPPING CART
// =========================

let cartCount = 0;

function addToCart(productName, price) {

    cartCount++;

    // Update cart counter
    document.getElementById("cart-count").textContent = cartCount;

    // Show confirmation
    alert(
        productName +
        " has been added to your cart!\nPrice: $" +
        price.toFixed(2)
    );
}


// =========================
// SEARCH
// =========================

const searchInput = document.getElementById("search");

searchInput.addEventListener("input", function () {

    const searchText =
        searchInput.value.toLowerCase();

    const products =
        document.querySelectorAll(".product-card");

    products.forEach(function (product) {

        const productName =
            product.querySelector("h3")
                .textContent
                .toLowerCase();

        if (productName.includes(searchText)) {
            product.style.display = "block";
        } else {
            product.style.display = "none";
        }

    });

});


// =========================
// CATEGORY FILTER
// =========================

const categorySelect =
    document.getElementById("category");

categorySelect.addEventListener("change", function () {

    const selectedCategory =
        categorySelect.value;

    const products =
        document.querySelectorAll(".product-card");

    products.forEach(function (product) {

        const productCategory =
            product.dataset.category;

        if (
            selectedCategory === "all" ||
            productCategory === selectedCategory
        ) {

            product.style.display = "block";

        } else {

            product.style.display = "none";

        }

    });

});

