<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Gestion des Salles - Accueil</title>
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
                    <c:if test="${pageContext.request.userPrincipal != null}">
                        <a href="/reservations">Reservations</a>
                    </c:if>
                    <c:if test="${pageContext.request.isUserInRole('ADMIN')}">
                        <a href="/salles">Salles</a>
                        <a href="/utilisateurs">Utilisateurs</a>
                    </c:if>
                </nav>
            </div>
            <div class="topbar-auth">
                <c:if test="${pageContext.request.userPrincipal == null}">
                    <a href="/login" class="btn btn-light">Se connecter</a>
                    <a href="/signup" class="btn btn-outline-light">S'inscrire</a>
                </c:if>
                <c:if test="${pageContext.request.userPrincipal != null}">
                    <span class="username-pill">${pageContext.request.userPrincipal.name}</span>
                    <form class="inline-form" method="post" action="/logout">
                        <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}">
                        <button type="submit" class="btn btn-outline-light">Deconnexion</button>
                    </form>
                </c:if>
            </div>
        </div>

        <div class="card hero">
            <h1>Tableau de bord des salles de reunion</h1>
            <p class="muted">
                Organisez vos espaces, suivez les reservations et gardez une vue claire sur la disponibilite.
            </p>

            <div class="menu-grid">
                <c:if test="${pageContext.request.userPrincipal == null}">
                    <a class="action-card" href="/login">
                        <strong>Connexion requise</strong>
                        <span class="muted">Connectez-vous pour acceder aux reservations.</span>
                    </a>
                    <a class="action-card" href="/signup">
                        <strong>Creer un compte client</strong>
                        <span class="muted">Inscrivez-vous pour reserver une salle.</span>
                    </a>
                </c:if>
                <c:if test="${pageContext.request.userPrincipal != null}">
                    <a class="action-card" href="/reservations">
                        <strong>Voir les reservations</strong>
                        <span class="muted">Planning des salles et horaires reserves.</span>
                    </a>
                    <a class="action-card" href="/reservations/formulaire">
                        <strong>Nouvelle reservation</strong>
                        <span class="muted">Creer rapidement une nouvelle demande.</span>
                    </a>
                </c:if>
                <c:if test="${pageContext.request.isUserInRole('ADMIN')}">
                    <a class="action-card" href="/salles">
                        <strong>Voir les salles</strong>
                        <span class="muted">Capacite, localisation et disponibilite.</span>
                    </a>
                    <a class="action-card" href="/utilisateurs">
                        <strong>Gerer les utilisateurs</strong>
                        <span class="muted">Liste des comptes et roles.</span>
                    </a>
                </c:if>
            </div>
        </div>
    </div>
</body>
</html>
