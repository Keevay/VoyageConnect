<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<!DOCTYPE html>
<html>
<head>
    <title>My Reservations - VoyageConnect</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.7.2/font/bootstrap-icons.css">
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;600;700&display=swap" rel="stylesheet">

    <style>
        :root {
            --primary-color: #FF5A5F;
            --primary-hover: #e04e53;
            --bg-light: #f7f7f7;
            --text-dark: #484848;
            --success-bg: #e6fcf5;
            --success-text: #0ca678;
            --cancel-bg: #f8f9fa;
            --cancel-text: #adb5bd;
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

        .btn-brand {
            background-color: var(--primary-color);
            color: white;
            border: none;
            transition: all 0.3s ease;
        }
        .btn-brand:hover {
            background-color: var(--primary-hover);
            color: white;
        }

        /* Table Styling */
        .card {
            border: none;
            border-radius: 15px;
            overflow: hidden;
        }

        .table {
            vertical-align: middle;
        }

        .table thead th {
            border-bottom: 2px solid #f0f0f0;
            background-color: white;
            color: #aaa;
            font-weight: 600;
            text-transform: uppercase;
            font-size: 0.8rem;
            padding: 15px;
        }

        .table td {
            padding: 15px;
            border-bottom: 1px solid #f0f0f0;
        }

        /* Status Badges */
        .badge-status {
            padding: 8px 12px;
            border-radius: 30px;
            font-weight: 500;
            font-size: 0.85rem;
        }
        .status-confirmed {
            background-color: var(--success-bg);
            color: var(--success-text);
        }
        .status-cancelled {
            background-color: var(--cancel-bg);
            color: var(--cancel-text);
            text-decoration: line-through;
        }

        /* Cancelled Row Styling */
        .row-cancelled td {
            opacity: 0.6;
        }
        .row-cancelled .trip-title {
            text-decoration: line-through;
        }
    </style>
</head>
<body class="bg-light">

<nav class="navbar navbar-expand-lg navbar-light sticky-top shadow-sm mb-4">
    <div class="container">
        <span class="navbar-brand d-flex align-items-center">
            <i class="bi bi-ticket-perforated-fill me-2"></i> My Reservations
        </span>
        <a href="${pageContext.request.contextPath}/" class="btn btn-outline-brand btn-sm rounded-pill px-3">
            <i class="bi bi-arrow-left me-1"></i> Back to Offers
        </a>
    </div>
</nav>

<div class="container">
    <div class="d-flex justify-content-between align-items-center mb-4">
        <h3 class="fw-bold mb-0">Booked Trips</h3>
        <span class="text-muted small">History of your adventures</span>
    </div>

    <div class="card shadow-sm">
        <div class="card-body p-0">
            <table class="table table-hover mb-0">
                <thead>
                    <tr>
                        <th class="ps-4">Trip Details</th>
                        <th>Price</th>
                        <th>Booking Date</th>
                        <th>Status</th>
                        <th class="text-end pe-4">Actions</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach items="${reservations}" var="r">
                        <tr class="${r.status == 'CANCELLED' ? 'row-cancelled' : ''}">

                            <td class="ps-4">
                                <div class="d-flex align-items-center">
                                    <div class="rounded-circle bg-light d-flex align-items-center justify-content-center me-3" style="width: 40px; height: 40px;">
                                        <i class="bi bi-geo-alt text-muted"></i>
                                    </div>
                                    <div>
                                        <h6 class="mb-0 fw-bold trip-title text-dark">${r.offer.title}</h6>
                                        <small class="text-muted">${r.offer.destination}</small>
                                    </div>
                                </div>
                            </td>

                            <td class="fw-bold text-dark">${r.offer.price} €</td>

                            <td class="text-muted small">
                                <i class="bi bi-calendar3 me-1"></i>
                                <fmt:formatDate value="${r.reservationDate}" pattern="dd/MM/yyyy HH:mm"/>
                            </td>

                            <td>
                                <c:choose>
                                    <c:when test="${r.status == 'CANCELLED'}">
                                        <span class="badge badge-status status-cancelled">Cancelled</span>
                                    </c:when>
                                    <c:otherwise>
                                        <span class="badge badge-status status-confirmed">Confirmed</span>
                                    </c:otherwise>
                                </c:choose>
                            </td>

                            <td class="text-end pe-4">
                                <c:if test="${r.status != 'CANCELLED'}">
                                    <a href="${pageContext.request.contextPath}/reservation/cancel/${r.id}"
                                       class="btn btn-sm btn-outline-danger rounded-pill px-3"
                                       onclick="return confirm('Are you sure you want to cancel this trip? (This action cannot be undone)');">
                                        Cancel
                                    </a>
                                </c:if>
                                <c:if test="${r.status == 'CANCELLED'}">
                                    <span class="text-muted small">No actions</span>
                                </c:if>
                            </td>
                        </tr>
                    </c:forEach>

                    <c:if test="${empty reservations}">
                        <tr>
                            <td colspan="5" class="text-center py-5">
                                <div class="mb-3">
                                    <i class="bi bi-journal-x display-4 text-muted opacity-50"></i>
                                </div>
                                <h5 class="text-muted">No reservations yet</h5>
                                <p class="text-muted small mb-4">Looks like you haven't booked your next adventure.</p>
                                <a href="${pageContext.request.contextPath}/" class="btn btn-brand rounded-pill px-4">
                                    Discover Offers
                                </a>
                            </td>
                        </tr>
                    </c:if>
                </tbody>
            </table>
        </div>
    </div>
</div>

</body>
</html>