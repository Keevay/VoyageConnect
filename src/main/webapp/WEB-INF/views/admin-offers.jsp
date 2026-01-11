<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>

<!DOCTYPE html>
<html>
<head>
    <title>Admin Dashboard - VoyageConnect</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.7.2/font/bootstrap-icons.css">
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;600;700&display=swap" rel="stylesheet">

    <style>
        :root {
            --primary-color: #FF5A5F;
            --primary-hover: #e04e53;
            --bg-light: #f7f7f7;
            --text-dark: #484848;
            --card-border-radius: 12px;
        }

        body {
            font-family: 'Poppins', sans-serif;
            background-color: var(--bg-light);
            color: var(--text-dark);
            min-height: 100vh;
        }

        /* Navbar */
        .navbar {
            background-color: white;
            border-bottom: 1px solid #eee;
        }
        .navbar-brand {
            font-weight: 700;
            color: var(--primary-color) !important;
        }

        /* Cards */
        .card {
            border: none;
            border-radius: var(--card-border-radius);
            box-shadow: 0 5px 20px rgba(0,0,0,0.05);
            background: white;
            margin-bottom: 30px;
        }

        .card-header {
            background-color: white;
            border-bottom: 1px solid #f0f0f0;
            padding: 20px;
            border-radius: var(--card-border-radius) var(--card-border-radius) 0 0 !important;
        }
        .card-title {
            margin-bottom: 0;
            font-weight: 700;
            color: var(--text-dark);
        }

        /* Buttons */
        .btn-brand {
            background-color: var(--primary-color);
            border: none;
            color: white;
            font-weight: 600;
            padding: 10px;
            border-radius: 8px;
            transition: 0.3s;
        }
        .btn-brand:hover {
            background-color: var(--primary-hover);
            color: white;
            transform: translateY(-2px);
            box-shadow: 0 4px 10px rgba(255, 90, 95, 0.3);
        }

        /* Form Controls */
        .form-control, .form-select {
            border-radius: 8px;
            padding: 10px;
            border: 1px solid #eee;
            background-color: #fcfcfc;
        }
        .form-control:focus, .form-select:focus {
            box-shadow: 0 0 0 3px rgba(255, 90, 95, 0.1);
            border-color: var(--primary-color);
        }
        .form-label {
            font-size: 0.85rem;
            font-weight: 600;
            color: #888;
        }

        /* Table */
        .table {
            vertical-align: middle;
        }
        .table thead th {
            border-bottom: 2px solid #f0f0f0;
            background-color: #fcfcfc;
            color: #888;
            font-weight: 600;
            font-size: 0.75rem;
            text-transform: uppercase;
            padding: 15px;
        }
        .table td {
            border-bottom: 1px solid #f0f0f0;
            padding: 15px;
        }

        /* Badge for Type */
        .badge-type {
            background-color: #fff0f0;
            color: var(--primary-color);
            border: 1px solid rgba(255, 90, 95, 0.2);
            padding: 5px 8px;
            border-radius: 6px;
            font-size: 0.7rem;
            font-weight: 600;
        }
    </style>
</head>
<body class="bg-light">

<nav class="navbar navbar-expand-lg navbar-light shadow-sm mb-5">
    <div class="container">
        <span class="navbar-brand">
            <i class="bi bi-speedometer2 me-2"></i>Admin Dashboard
        </span>
        <div class="d-flex align-items-center">
            <a href="${pageContext.request.contextPath}/" class="btn btn-outline-dark btn-sm me-2 rounded-pill px-3">
                <i class="bi bi-eye"></i> View Site
            </a>
            <a href="${pageContext.request.contextPath}/logout" class="btn btn-outline-danger btn-sm rounded-pill px-3">
                <i class="bi bi-box-arrow-right"></i> Logout
            </a>
        </div>
    </div>
</nav>

<div class="container">
    <div class="row">

        <div class="col-lg-4">
            <div class="card">
                <div class="card-header">
                    <h5 class="card-title"><i class="bi bi-pencil-square me-2 text-primary"></i>Manage Offer</h5>
                </div>
                <div class="card-body">
                    <form:form action="${pageContext.request.contextPath}/admin/offers/add" method="post" modelAttribute="newOffer">

                        <form:hidden path="id"/>

                        <div class="mb-3">
                            <label class="form-label">Trip Title</label>
                            <form:input path="title" cssClass="form-control" placeholder="e.g. Weekend in Rome" required="true"/>
                        </div>

                        <div class="mb-3">
                            <label class="form-label">Destination</label>
                            <form:input path="destination" cssClass="form-control" placeholder="e.g. Italy" required="true"/>
                        </div>

                        <div class="mb-3">
                            <label class="form-label">Image URL</label>
                            <form:input path="imageUrl" cssClass="form-control" placeholder="https://..." required="true"/>
                            <div class="form-text small text-muted">Paste a link from Unsplash or Google Images.</div>
                        </div>

                        <div class="row">
                            <div class="col-md-6 mb-3">
                                <label class="form-label">Type</label>
                                <form:select path="type" cssClass="form-select">
                                    <form:option value="Flight">Flight</form:option>
                                    <form:option value="Hotel">Hotel</form:option>
                                    <form:option value="Tour">Tour</form:option>
                                </form:select>
                            </div>
                            <div class="col-md-6 mb-3">
                                <label class="form-label">Price (€)</label>
                                <form:input path="price" type="number" step="0.01" cssClass="form-control" required="true"/>
                            </div>
                        </div>

                        <div class="mb-4">
                            <label class="form-label">Description</label>
                            <form:textarea path="description" cssClass="form-control" rows="4" placeholder="Trip details..."/>
                        </div>

                        <button type="submit" class="btn btn-brand w-100">
                            <i class="bi bi-check-circle-fill me-2"></i> Save Offer
                        </button>

                        <c:if test="${newOffer.id > 0}">
                             <a href="${pageContext.request.contextPath}/admin/offers" class="btn btn-light w-100 mt-2 text-muted">Cancel Edit</a>
                        </c:if>
                    </form:form>
                </div>
            </div>
        </div>

        <div class="col-lg-8">
            <div class="card">
                <div class="card-header d-flex justify-content-between align-items-center">
                    <h5 class="card-title">Active Listings</h5>
                    <span class="badge bg-light text-dark border rounded-pill px-3">${offers.size()} Offers</span>
                </div>
                <div class="card-body p-0 table-responsive">
                    <table class="table table-hover mb-0">
                        <thead>
                            <tr>
                                <th class="ps-4">Image</th>
                                <th>Details</th>
                                <th>Price</th>
                                <th class="text-end pe-4">Actions</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:forEach items="${offers}" var="o">
                                <tr>
                                    <td class="ps-4" style="width: 100px;">
                                        <img src="${o.imageUrl}" alt="Img" class="rounded shadow-sm"
                                             style="height: 60px; width: 80px; object-fit: cover;"
                                             onerror="this.src='https://via.placeholder.com/80?text=No+Img'">
                                    </td>
                                    <td>
                                        <div class="fw-bold text-dark mb-1">${o.title}</div>
                                        <div class="d-flex align-items-center">
                                            <span class="badge-type me-2">${o.type}</span>
                                            <small class="text-muted"><i class="bi bi-geo-alt me-1"></i>${o.destination}</small>
                                        </div>
                                    </td>
                                    <td class="fw-bold text-dark">${o.price} €</td>
                                    <td class="text-end pe-4">
                                        <a href="${pageContext.request.contextPath}/admin/offers/edit/${o.id}"
                                           class="btn btn-sm btn-outline-warning border-0"
                                           title="Edit">
                                            <i class="bi bi-pencil-square fs-5"></i>
                                        </a>

                                        <a href="${pageContext.request.contextPath}/admin/offers/delete/${o.id}"
                                           class="btn btn-sm btn-outline-danger border-0 ms-1"
                                           onclick="return confirm('Are you sure you want to delete this offer?');"
                                           title="Delete">
                                            <i class="bi bi-trash fs-5"></i>
                                        </a>
                                    </td>
                                </tr>
                            </c:forEach>

                            <c:if test="${empty offers}">
                                <tr>
                                    <td colspan="4" class="text-center py-5 text-muted">
                                        <i class="bi bi-inbox fs-1 d-block mb-3 opacity-25"></i>
                                        <p>No offers available yet.</p>
                                    </td>
                                </tr>
                            </c:if>
                        </tbody>
                    </table>
                </div>
            </div>
        </div>

    </div>
</div>

</body>
</html>