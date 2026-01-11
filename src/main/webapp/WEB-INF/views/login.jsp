<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <title>Log In - VoyageConnect</title>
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

        /* Login Card */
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

        .login-icon {
            font-size: 3rem;
            color: var(--primary-color);
            opacity: 0.1;
            margin-bottom: -10px;
        }
    </style>
</head>
<body class="bg-light">

<div class="container">
    <div class="row justify-content-center">
        <div class="col-md-5 col-lg-4">

            <a href="${pageContext.request.contextPath}/" class="brand-header">
                <i class="bi bi-airplane-engines-fill me-2"></i>VoyageConnect
            </a>

            <div class="card shadow">
                <div class="card-body p-4">

                    <div class="text-center mb-4">
                        <h3 class="fw-bold mb-1">Welcome Back</h3>
                        <p class="text-muted small">Please enter your details to sign in.</p>
                    </div>

                    <c:if test="${not empty error}">
                        <div class="alert alert-danger border-0 shadow-sm d-flex align-items-center mb-4">
                            <i class="bi bi-exclamation-circle-fill me-2"></i>
                            <div>${error}</div>
                        </div>
                    </c:if>

                    <form action="login" method="post">
                        <div class="mb-3">
                            <label class="form-label fw-bold small text-muted">Email Address</label>
                            <div class="input-group">
                                <span class="input-group-text bg-white border-end-0 text-muted border-light ps-3"><i class="bi bi-envelope"></i></span>
                                <input type="email" name="email" class="form-control border-start-0 ps-2" placeholder="name@example.com" required>
                            </div>
                        </div>

                        <div class="mb-4">
                            <div class="d-flex justify-content-between">
                                <label class="form-label fw-bold small text-muted">Password</label>
                            </div>
                            <div class="input-group">
                                <span class="input-group-text bg-white border-end-0 text-muted border-light ps-3"><i class="bi bi-lock"></i></span>
                                <input type="password" name="password" class="form-control border-start-0 ps-2" placeholder="••••••••" required>
                            </div>
                        </div>

                        <button type="submit" class="btn btn-brand w-100 mb-3">
                            Log In
                        </button>
                    </form>

                    <div class="text-center mt-4 pt-3 border-top">
                        <p class="small text-muted mb-0">Don't have an account?
                            <a href="register" class="link-brand">Sign up</a>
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