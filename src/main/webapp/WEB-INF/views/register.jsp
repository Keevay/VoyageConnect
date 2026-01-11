<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
<!DOCTYPE html>
<html>
<head>
    <title>Sign Up - VoyageConnect</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.7.2/font/bootstrap-icons.css">
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;600;700&display=swap" rel="stylesheet">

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
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 40px 0;
        }

        /* Brand Logo above card */
        .brand-header {
            text-align: center;
            margin-bottom: 30px;
            color: var(--primary-color);
            font-weight: 700;
            font-size: 1.8rem;
            text-decoration: none;
            display: block;
        }

        /* Signup Card */
        .card {
            border: none;
            border-radius: 20px;
            box-shadow: 0 10px 40px rgba(0,0,0,0.08);
            overflow: hidden;
            background: white;
            padding: 20px;
        }

        .form-control {
            border-radius: 10px;
            padding: 12px;
            border: 1px solid #eee;
            background-color: #fcfcfc;
        }
        .form-control:focus {
            box-shadow: 0 0 0 3px rgba(255, 90, 95, 0.1);
            border-color: var(--primary-color);
        }

        /* Input Group Icons styling */
        .input-group-text {
            background-color: #fff;
            border: 1px solid #eee;
            border-right: none;
            color: #aaa;
            border-top-left-radius: 10px;
            border-bottom-left-radius: 10px;
        }
        /* Remove left border from input to merge with icon */
        .input-group .form-control {
            border-left: none;
        }

        .btn-brand {
            background-color: var(--primary-color);
            color: white;
            border: none;
            padding: 12px;
            border-radius: 10px;
            font-weight: 600;
            transition: all 0.3s ease;
        }
        .btn-brand:hover {
            background-color: var(--primary-hover);
            color: white;
            transform: translateY(-2px);
            box-shadow: 0 4px 15px rgba(255, 90, 95, 0.3);
        }

        .link-brand {
            color: var(--primary-color);
            text-decoration: none;
            font-weight: 600;
        }
        .link-brand:hover {
            text-decoration: underline;
        }
    </style>
</head>
<body class="bg-light">

<div class="container">
    <div class="row justify-content-center">
        <div class="col-md-6 col-lg-5">

            <a href="${pageContext.request.contextPath}/" class="brand-header">
                <i class="bi bi-airplane-engines-fill me-2"></i>VoyageConnect
            </a>

            <div class="card shadow">
                <div class="card-body p-4">

                    <div class="text-center mb-4">
                        <h3 class="fw-bold mb-1">Create Account</h3>
                        <p class="text-muted small">Join us to book your dream vacation.</p>
                    </div>

                    <form:form action="register" method="post" modelAttribute="user">

                        <div class="row g-2 mb-3">
                            <div class="col-md-6">
                                <label class="form-label fw-bold small text-muted">First Name</label>
                                <form:input path="firstName" cssClass="form-control" placeholder="John" required="true"/>
                            </div>
                            <div class="col-md-6">
                                <label class="form-label fw-bold small text-muted">Last Name</label>
                                <form:input path="lastName" cssClass="form-control" placeholder="Doe" required="true"/>
                            </div>
                        </div>

                        <div class="mb-3">
                            <label class="form-label fw-bold small text-muted">Email Address</label>
                            <div class="input-group">
                                <span class="input-group-text"><i class="bi bi-envelope"></i></span>
                                <form:input path="email" type="email" cssClass="form-control" placeholder="name@example.com" required="true"/>
                            </div>
                        </div>

                        <div class="mb-3">
                            <label class="form-label fw-bold small text-muted">Password</label>
                            <div class="input-group">
                                <span class="input-group-text"><i class="bi bi-lock"></i></span>
                                <form:password path="password" cssClass="form-control" placeholder="••••••••" required="true"/>
                            </div>
                        </div>

                        <div class="mb-4">
                            <label class="form-label fw-bold small text-muted">Phone Number</label>
                            <div class="input-group">
                                <span class="input-group-text"><i class="bi bi-telephone"></i></span>
                                <form:input path="phone" cssClass="form-control" placeholder="+33 6 12 34 56 78"/>
                            </div>
                        </div>

                        <button type="submit" class="btn btn-brand w-100 mb-3">
                            Sign Up
                        </button>
                    </form:form>

                    <div class="text-center mt-4 pt-3 border-top">
                        <p class="small text-muted mb-0">Already have an account?
                            <a href="login" class="link-brand">Log in</a>
                        </p>
                    </div>
                </div>
            </div>

            <div class="text-center mt-4">
                <a href="${pageContext.request.contextPath}/" class="text-muted small text-decoration-none">
                    <i class="bi bi-arrow-left me-1"></i> Back to Home
                </a>
            </div>

        </div>
    </div>
</div>

</body>
</html>