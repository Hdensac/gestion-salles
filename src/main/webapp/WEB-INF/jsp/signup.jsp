<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Gestion des Salles - Inscription</title>
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Manrope:wght@400;600;700;800&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="/css/app.css">
</head>
<body>
    <div class="page-wrap">
        <div class="topbar">
            <div class="topbar-main">
                <a href="/" class="brand">Gestion des Salles</a>
                <nav class="nav-links">
                    <a href="/" class="active">Accueil</a>
                </nav>
            </div>
            <div class="topbar-auth">
                <a href="/login" class="btn btn-light">Se connecter</a>
            </div>
        </div>

        <div class="notice">
            <h1>Creer un compte client</h1>
            <p class="muted">Inscription rapide pour effectuer des reservations.</p>

            <c:if test="${not empty error}">
                <p class="muted" style="color:#a1382d; margin-top:10px;">${error}</p>
            </c:if>

            <form method="post" action="/signup/save" class="form-grid" style="margin-top:16px;">
                <div class="field">
                    <label for="nom">Nom</label>
                    <input id="nom" name="nom" required>
                </div>

                <div class="field">
                    <label for="email">Email</label>
                    <input id="email" name="email" type="email" required>
                </div>

                <div class="field">
                    <label for="password">Mot de passe</label>
                    <input id="password" name="password" type="password" required>
                </div>

                <div class="form-actions">
                    <button class="btn btn-primary" type="submit">S'inscrire</button>
                    <a href="/" class="btn btn-secondary">Retour</a>
                </div>
            </form>
        </div>
    </div>
</body>
</html>
