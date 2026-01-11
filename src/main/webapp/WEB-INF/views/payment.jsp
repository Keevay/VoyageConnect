<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>Secure Checkout - VoyageConnect</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.7.2/font/bootstrap-icons.css">
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;600;700&display=swap" rel="stylesheet">
    <script src="https://www.paypal.com/sdk/js?client-id=sb&currency=EUR"></script>

    <style>
        :root {
            --primary-color: #FF5A5F;
            --bg-light: #f7f7f7;
            --text-dark: #484848;
        }

        body {
            font-family: 'Poppins', sans-serif;
            background-color: var(--bg-light);
            color: var(--text-dark);
        }

        /* Centered Logo */
        .brand-header {
            text-align: center;
            padding: 40px 0 20px;
            color: var(--primary-color);
            font-weight: 700;
            font-size: 1.5rem;
            text-decoration: none;
            display: block;
        }

        /* Checkout Card */
        .card {
            border: none;
            border-radius: 20px;
            box-shadow: 0 10px 30px rgba(0,0,0,0.05);
            overflow: hidden;
        }

        .card-header {
            background-color: white;
            border-bottom: 2px dashed #eee; /* Receipt style */
            padding: 25px;
        }

        .price-display {
            font-size: 2rem;
            font-weight: 700;
            color: var(--primary-color);
        }

        .trip-icon {
            font-size: 2.5rem;
            color: #ddd;
        }

        .trust-badge {
            font-size: 0.8rem;
            color: #888;
            margin-top: 15px;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 5px;
        }

        .btn-link-custom {
            color: #888;
            text-decoration: none;
            font-size: 0.9rem;
            transition: color 0.2s;
        }
        .btn-link-custom:hover {
            color: var(--primary-color);
        }
    </style>
</head>
<body class="bg-light">

<div class="container">
    <a href="${pageContext.request.contextPath}/" class="brand-header">
        <i class="bi bi-airplane-engines-fill me-2"></i>VoyageConnect
    </a>

    <div class="row justify-content-center">
        <div class="col-md-5">
            <h4 class="text-center mb-4 fw-bold">Secure Checkout</h4>

            <div class="card shadow-sm">
                <div class="card-header text-center">
                    <div class="mb-2 trip-icon"><i class="bi bi-geo-alt-fill"></i></div>
                    <h5 class="card-title fw-bold mb-1">${offer.title}</h5>
                    <p class="text-muted small mb-0">${offer.destination}</p>
                </div>

                <div class="card-body p-4">
                    <div class="d-flex justify-content-between align-items-center mb-4">
                        <span class="fw-bold text-muted">Total to pay</span>
                        <span class="price-display">${offer.price} €</span>
                    </div>

                    <div id="message-area" class="mb-3"></div>

                    <div id="paypal-button-container"></div>

                    <div class="trust-badge">
                        <i class="bi bi-shield-lock-fill"></i> SSL Encrypted Transaction
                    </div>

                    <hr class="my-4 opacity-25">

                    <div class="text-center">
                        <a href="${pageContext.request.contextPath}/" class="btn-link-custom">
                            <i class="bi bi-arrow-left me-1"></i> Cancel and return to shop
                        </a>
                    </div>
                </div>
            </div>

            <p class="text-center text-muted small mt-4 opacity-50">
                &copy; 2026 VoyageConnect Inc.
            </p>
        </div>
    </div>
</div>

<script>
    // PayPal Configuration
    paypal.Buttons({
        // 1. Configure the Transaction
        createOrder: function(data, actions) {
            return actions.order.create({
                purchase_units: [{
                    amount: {
                        value: '${offer.price}' // Price injected from Java
                    },
                    description: "Booking: ${offer.title}"
                }]
            });
        },

        // 2. On Success
        onApprove: function(data, actions) {
            return actions.order.capture().then(function(details) {

                const messageArea = document.getElementById('message-area');
                messageArea.innerHTML = '<div class="alert alert-success shadow-sm border-0 text-center">Payment Successful! processing booking...</div>';

                // AJAX Call to Controller
                fetch('${pageContext.request.contextPath}/book/process', {
                    method: 'POST',
                    headers: {'Content-Type': 'application/x-www-form-urlencoded'},
                    body: 'offerId=${offer.id}'
                })
                .then(response => response.text())
                .then(result => {
                    if(result === "SUCCESS") {
                        // Redirect to My Reservations
                        setTimeout(() => {
                            window.location.href = "${pageContext.request.contextPath}/my-reservations";
                        }, 1000);
                    } else {
                        messageArea.innerHTML = '<div class="alert alert-danger shadow-sm border-0 text-center">Server Error during registration.</div>';
                    }
                });
            });
        },

        // 3. On Cancel or Error
        onCancel: function (data) {
             document.getElementById('message-area').innerHTML = '<div class="alert alert-warning shadow-sm border-0 text-center">Payment Cancelled.</div>';
        },
        onError: function (err) {
             document.getElementById('message-area').innerHTML = '<div class="alert alert-danger shadow-sm border-0 text-center">An error occurred with PayPal.</div>';
        }

    }).render('#paypal-button-container');
</script>

</body>
</html>