<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>Mon Espace</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body>
<div class="container mt-5">
    <div class="alert alert-info">
        <h1>Bienvenue, ${user.firstName} !</h1>
        <p>Vous êtes connecté avec l'email : ${user.email}</p>
        <a href="logout" class="btn btn-danger">Se déconnecter</a>
    </div>
</div>
</body>
</html>