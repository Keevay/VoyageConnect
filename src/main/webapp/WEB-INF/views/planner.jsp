<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <title>My Custom Route - VoyageConnect</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.7.2/font/bootstrap-icons.css">
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;600;700&display=swap" rel="stylesheet">
    <script src="https://www.paypal.com/sdk/js?client-id=sb&currency=EUR"></script>

    <style>
        :root {
            --primary-color: #FF5A5F;
            --primary-hover: #e04e53;
            --bg-light: #f7f7f7;
            --text-dark: #484848;
        }

        body {
            font-family: 'Poppins', sans-serif;
            background-color: var(--bg-light);
            color: var(--text-dark);
        }

        /* Navbar */
        .navbar {
            background-color: white;
        }
        .navbar-brand {
            color: var(--primary-color) !important;
            font-weight: 700;
        }

        /* Buttons */
        .btn-outline-brand {
            color: var(--primary-color);
            border: 2px solid var(--primary-color);
            background: transparent;
            font-weight: 600;
        }
        .btn-outline-brand:hover {
            background-color: var(--primary-color);
            color: white;
        }

        /* Cards & List */
        .card {
            border: none;
            border-radius: 15px;
            background: white;
        }

        .list-group-item {
            border: none;
            margin-bottom: 10px;
            border-radius: 10px !important;
            background-color: #fff;
            box-shadow: 0 2px 5px rgba(0,0,0,0.03);
            transition: transform 0.2s;
        }
        .list-group-item:hover {
            transform: translateX(5px);
        }

        .price-tag {
            color: var(--primary-color);
            font-weight: 700;
            font-size: 1.1rem;
        }

        .remove-btn {
            width: 35px;
            height: 35px;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            background-color: #fff0f0;
            color: #dc3545;
            text-decoration: none;
            transition: all 0.2s;
        }
        .remove-btn:hover {
            background-color: #dc3545;
            color: white;
        }
    </style>
</head>
<body class="bg-light">

<nav class="navbar navbar-expand-lg navbar-light sticky-top shadow-sm">
    <div class="container">
        <span class="navbar-brand d-flex align-items-center">
            <i class="bi bi-map-fill me-2"></i> Trip Planner
        </span>
        <a href="${pageContext.request.contextPath}/" class="btn btn-outline-brand btn-sm rounded-pill px-3">
            <i class="bi bi-arrow-left me-1"></i> Continue Browsing
        </a>
    </div>
</nav>

<div class="container py-5">
    <div class="row">

        <div class="col-md-8">
            <h4 class="mb-4 fw-bold text-dark">Your Itinerary</h4>

            <div class="card shadow-sm p-3">
                <ul class="list-group list-group-flush">
                    <c:forEach items="${planner}" var="o" varStatus="status">
                        <li class="list-group-item d-flex justify-content-between align-items-center">
                            <div class="d-flex align-items-center">
                                <div class="me-3 text-muted">
                                    <c:if test="${o.type == 'Flight'}"><i class="bi bi-airplane fs-4"></i></c:if>
                                    <c:if test="${o.type == 'Hotel'}"><i class="bi bi-building fs-4"></i></c:if>
                                    <c:if test="${o.type == 'Tour'}"><i class="bi bi-compass fs-4"></i></c:if>
                                </div>
                                <div>
                                    <h6 class="mb-0 fw-bold">${o.title}</h6>
                                    <small class="text-muted">
                                        <span class="badge bg-light text-dark border me-1">${o.type}</span>
                                        ${o.destination}
                                    </small>
                                </div>
                            </div>

                            <div class="d-flex align-items-center">
                                <span class="price-tag me-4">${o.price} €</span>
                                <a href="${pageContext.request.contextPath}/planner/remove/${status.index}"
                                   class="remove-btn" title="Remove from route">
                                    <i class="bi bi-trash"></i>
                                </a>
                            </div>
                        </li>
                    </c:forEach>

                    <c:if test="${empty planner}">
                        <li class="text-center py-5">
                            <i class="bi bi-basket3 display-4 text-muted mb-3 d-block"></i>
                            <h5 class="text-muted">Your route is empty</h5>
                            <p class="text-muted small">Go back and add flights, hotels, or activities!</p>
                        </li>
                    </c:if>
                </ul>
            </div>
        </div>

        <div class="col-md-4">
            <div class="card shadow-sm bg-white sticky-top" style="top: 90px;">
                <div class="card-body">
                    <h5 class="card-title fw-bold">Trip Summary</h5>
                    <hr class="text-muted opacity-25">

                    <ul class="list-unstyled mb-3">
                        <c:forEach items="${planner}" var="o">
                            <li class="d-flex justify-content-between small text-muted mb-2">
                                <span>${o.title}</span>
                                <span>${o.price} €</span>
                            </li>
                        </c:forEach>
                    </ul>

                    <hr class="text-muted opacity-25">

                    <div class="d-flex justify-content-between mb-4 align-items-center">
                        <span class="fw-bold text-dark">Total Amount:</span>
                        <strong class="text-primary fs-2">${totalPrice} €</strong>
                    </div>

                    <div id="message-area" class="mb-3"></div>

                    <c:if test="${not empty planner}">
                        <div id="paypal-button-container"></div>
                        <div class="text-center mt-3">
                            <small class="text-muted"><i class="bi bi-shield-lock-fill"></i> Secure Payment</small>
                        </div>
                    </c:if>

                    <c:if test="${empty planner}">
                        <div class="alert alert-warning text-center rounded-3 border-0 small">
                            Please add trips first!
                        </div>
                    </c:if>
                </div>
            </div>
        </div>
    </div>
</div>

<script>
    // Only render PayPal if planner is not empty
    <c:if test="${not empty planner}">

    paypal.Buttons({
        // 1. Configure the Transaction
        createOrder: function(data, actions) {
            return actions.order.create({
                purchase_units: [{
                    amount: {
                        value: '${totalPrice}' // Java injects total price
                    },
                    description: "VoyageConnect Trip (${planner.size()} items)"
                }]
            });
        },

        // 2. On Success
        onApprove: function(data, actions) {
            return actions.order.capture().then(function(details) {

                const messageArea = document.getElementById('message-area');
                messageArea.innerHTML = '<div class="alert alert-success shadow-sm border-0">Payment successful! Creating your itinerary...</div>';

                // AJAX call to our Controller
                fetch('${pageContext.request.contextPath}/planner/process', {
                    method: 'POST'
                })
                .then(response => response.text())
                .then(result => {
                    if(result === "SUCCESS") {
                        // Redirect after 1.5 seconds
                        setTimeout(() => {
                            window.location.href = "${pageContext.request.contextPath}/my-reservations";
                        }, 1500);
                    } else {
                        messageArea.innerHTML = '<div class="alert alert-danger shadow-sm border-0">Server error.</div>';
                    }
                });
            });
        },

        // 3. On Cancel or Error
        onCancel: function (data) {
             document.getElementById('message-area').innerHTML = '<div class="alert alert-warning shadow-sm border-0">Payment cancelled.</div>';
        },
        onError: function (err) {
             document.getElementById('message-area').innerHTML = '<div class="alert alert-danger shadow-sm border-0">PayPal Error.</div>';
        }

    }).render('#paypal-button-container');

    </c:if>
</script>

</body>
</html>