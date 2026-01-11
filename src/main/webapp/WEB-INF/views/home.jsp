<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!DOCTYPE html>
<html>
<head>
    <title>VoyageConnect</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.7.2/font/bootstrap-icons.css">
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;600;700&display=swap" rel="stylesheet">

    <style>
        :root {
            /* THEME VARIABLES */
            --primary-color: #FF5A5F; /* Sunset Coral - Unified Button Color */
            --primary-hover: #e04e53;
            --accent-color: #00A699;  /* Teal - For Route/Accents */
            --bg-light: #f7f7f7;
            --text-dark: #484848;
        }

        body {
            font-family: 'Poppins', sans-serif;
            background-color: var(--bg-light);
            color: var(--text-dark);
            display: flex;
            flex-direction: column;
            min-height: 100vh;
        }

        /* --- UNIFIED BUTTON STYLES --- */
        .btn-brand {
            background-color: var(--primary-color);
            color: white;
            border: none;
            transition: all 0.3s ease;
        }
        .btn-brand:hover {
            background-color: var(--primary-hover);
            color: white;
            transform: translateY(-2px);
            box-shadow: 0 4px 12px rgba(255, 90, 95, 0.3);
        }

        .btn-outline-brand {
            color: var(--primary-color);
            border: 2px solid var(--primary-color);
            background: transparent;
            transition: all 0.3s ease;
        }
        .btn-outline-brand:hover {
            background-color: var(--primary-color);
            color: white;
        }

        /* --- NAVBAR --- */
        .navbar {
            background-color: white;
            padding: 15px 0;
        }
        .navbar-brand {
            color: var(--primary-color) !important;
            font-size: 1.5rem;
            letter-spacing: -0.5px;
        }
        .nav-link {
            color: var(--text-dark) !important;
            font-weight: 500;
        }
        .nav-link:hover {
            color: var(--primary-color) !important;
        }

        /* --- HERO SECTION --- */
        .hero-section {
            background: linear-gradient(rgba(0,0,0,0.4), rgba(0,0,0,0.4)), url('https://images.unsplash.com/photo-1476514525535-07fb3b4ae5f1?ixlib=rb-4.0.3&auto=format&fit=crop&w=2070&q=80');
            background-size: cover;
            background-position: center;
            background-repeat: no-repeat;
            color: white;
            padding: 120px 0;
            margin-bottom: 60px;
            border-radius: 0 0 30px 30px; /* Modern curved bottom */
        }

        .search-bar-container {
            background: rgba(255, 255, 255, 0.95);
            padding: 10px;
            border-radius: 50px; /* Pill shape */
            box-shadow: 0 10px 25px rgba(0,0,0,0.2);
        }

        .form-control:focus {
            box-shadow: none;
            border-color: transparent;
        }

        /* --- CARDS --- */
        .card {
            border: none;
            border-radius: 15px;
            overflow: hidden;
            transition: transform 0.3s ease, box-shadow 0.3s ease;
            background: white;
        }
        .card:hover {
            transform: translateY(-5px); /* Lift effect */
            box-shadow: 0 15px 30px rgba(0,0,0,0.1);
        }
        .card-img-top {
            height: 220px;
            object-fit: cover;
        }
        .badge-type {
            background-color: rgba(0,0,0,0.05);
            color: var(--text-dark);
            border: 1px solid rgba(0,0,0,0.1);
        }
        .price-tag {
            color: var(--primary-color);
            font-size: 1.4rem;
        }

        /* --- ROUTE BADGE --- */
        .badge-route {
            background-color: var(--primary-color);
            color: white;
            border-radius: 50%;
            padding: 4px 8px;
            font-size: 0.75rem;
            vertical-align: top;
        }

        /* Footer */
        footer {
            background-color: white !important;
            color: var(--text-dark) !important;
            border-top: 1px solid #eee;
        }
    </style>
</head>
<body>

<nav class="navbar navbar-expand-lg navbar-light sticky-top shadow-sm">
    <div class="container">
        <a class="navbar-brand fw-bold" href="${pageContext.request.contextPath}/">
            <i class="bi bi-airplane-engines-fill me-2"></i>VoyageConnect
        </a>

        <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
            <span class="navbar-toggler-icon"></span>
        </button>

        <div class="collapse navbar-collapse" id="navbarNav">
            <ul class="navbar-nav ms-auto align-items-center">

                <c:if test="${not empty user}">
                    <li class="nav-item me-3">
                        <a class="btn btn-outline-dark btn-sm rounded-pill px-3" href="${pageContext.request.contextPath}/planner/view">
                            <i class="bi bi-map me-1"></i> My Route
                            <c:if test="${sessionScope.myPlanner != null && sessionScope.myPlanner.size() > 0}">
                                <span class="badge-route ms-1">${sessionScope.myPlanner.size()}</span>
                            </c:if>
                        </a>
                    </li>

                    <li class="nav-item me-3">
                        <a class="nav-link" href="${pageContext.request.contextPath}/my-reservations">
                            My Reservations
                        </a>
                    </li>

                    <c:if test="${user.admin}">
                        <li class="nav-item me-3">
                            <a class="btn btn-warning btn-sm fw-bold text-dark rounded-pill" href="${pageContext.request.contextPath}/admin/offers">
                                <i class="bi bi-gear-fill"></i> Admin
                            </a>
                        </li>
                    </c:if>

                    <li class="nav-item border-start mx-2 d-none d-lg-block" style="height: 25px;"></li>

                    <li class="nav-item me-3">
                        <span class="navbar-text">
                            Hello, <strong>${user.firstName}</strong>
                        </span>
                    </li>

                    <li class="nav-item">
                        <a href="${pageContext.request.contextPath}/logout" class="btn btn-outline-danger btn-sm rounded-pill px-3">
                            Log out
                        </a>
                    </li>
                </c:if>

                <c:if test="${empty user}">
                    <li class="nav-item me-3">
                        <a href="${pageContext.request.contextPath}/login" class="nav-link">
                            Log in
                        </a>
                    </li>
                    <li class="nav-item">
                        <a href="${pageContext.request.contextPath}/register" class="btn btn-brand rounded-pill px-4">
                            Sign Up
                        </a>
                    </li>
                </c:if>

            </ul>
        </div>
    </div>
</nav>

<div class="hero-section text-center">
    <div class="container">
        <h1 class="display-3 fw-bold mb-3">Your Next Adventure</h1>
        <p class="lead mb-5 fs-4" style="font-weight: 300; opacity: 0.9;">
            Explore the world with the best personalized itineraries.
        </p>

        <div class="row justify-content-center">
            <div class="col-md-7">
                <form action="${pageContext.request.contextPath}/" method="get" class="d-flex search-bar-container">
                    <input type="text" name="keyword" class="form-control border-0 bg-transparent ps-4"
                           placeholder="Where do you want to go? (e.g. Paris, Bali...)"
                           style="height: 50px; font-size: 1.1rem;"
                           value="${keyword}">

                    <button type="submit" class="btn btn-brand rounded-pill px-4 fw-bold" style="min-width: 120px;">
                        <i class="bi bi-search me-2"></i>
                    </button>

                    <c:if test="${not empty keyword}">
                        <a href="${pageContext.request.contextPath}/" class="btn btn-light rounded-circle ms-2 d-flex align-items-center justify-content-center" style="width: 50px;">✕</a>
                    </c:if>
                </form>
            </div>
        </div>
    </div>
</div>

<div class="container mb-5">
    <div class="d-flex justify-content-between align-items-center mb-4">
        <h3 class="fw-bold">Trending Destinations</h3>
        <span class="text-muted">Explore our best offers</span>
    </div>

    <div class="row">
        <c:forEach items="${offers}" var="o">
            <div class="col-md-4 mb-4">
                <div class="card shadow-sm h-100">

                    <div class="position-relative">
                        <img src="${o.imageUrl}" class="card-img-top" alt="${o.destination}"
                             onerror="this.src='https://via.placeholder.com/300x200?text=No+Image'">
                        <span class="position-absolute top-0 start-0 m-3 badge bg-white text-dark shadow-sm">
                            ${o.type}
                        </span>
                    </div>

                    <div class="card-body">
                        <div class="d-flex justify-content-between align-items-start mb-2">
                            <h5 class="card-title fw-bold mb-0">${o.title}</h5>
                        </div>
                        <p class="text-muted small mb-3">
                            <i class="bi bi-geo-alt-fill text-danger me-1"></i> ${o.destination}
                        </p>
                        <p class="card-text text-secondary" style="font-size: 0.95rem;">
                            ${o.description}
                        </p>
                    </div>

                    <div class="card-footer bg-white border-top-0 pb-4 px-3">
                        <div class="d-flex justify-content-between align-items-center mb-3">
                            <span class="text-muted small">Starting from</span>
                            <span class="price-tag fw-bold">${o.price} €</span>
                        </div>

                        <div class="d-flex gap-2">
                            <a href="${pageContext.request.contextPath}/book/${o.id}"
                               class="btn btn-brand flex-grow-1 fw-bold py-2">
                                Book Now
                            </a>

                            <a href="${pageContext.request.contextPath}/planner/add/${o.id}"
                               class="btn btn-outline-brand d-flex align-items-center justify-content-center"
                               title="Add to my route"
                               style="width: 44px; height: 44px; border-radius: 10px;">
                                <i class="bi bi-plus-lg fs-5"></i>
                            </a>
                        </div>
                    </div>
                </div>
            </div>
        </c:forEach>
    </div>
</div>

<footer class="py-4 mt-auto text-center">
    <div class="container">
        <p class="mb-1 fw-bold">VoyageConnect</p>
        <p class="small text-muted mb-0">&copy; 2026 All rights reserved.</p>
    </div>
</footer>

</body>
</html>