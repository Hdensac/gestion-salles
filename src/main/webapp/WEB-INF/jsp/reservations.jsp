<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Gestion des Salles - Liste des Reservations</title>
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
                    <a href="/">Accueil</a>
                    <a href="/reservations" class="active">Reservations</a>
                    <c:if test="${pageContext.request.isUserInRole('ADMIN')}">
                        <a href="/salles">Salles</a>
                        <a href="/utilisateurs">Utilisateurs</a>
                    </c:if>
                </nav>
            </div>
            <div class="topbar-auth">
                <span class="username-pill">${pageContext.request.userPrincipal.name}</span>
                <form class="inline-form" method="post" action="/logout">
                    <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}">
                    <button type="submit" class="btn btn-outline-light">Deconnexion</button>
                </form>
            </div>
        </div>

        <div class="card">
            <div class="section-head">
                <div>
                    <h1>Liste des reservations</h1>
                    <p class="muted">Consultez les reservations par salle, utilisateur et horaire.</p>
                </div>
                <a href="/reservations/formulaire" class="btn btn-success">Nouvelle reservation</a>
            </div>

            <div class="table-shell">
                <table>
                    <thead>
                        <tr>
                            <th>Salle</th>
                            <th>Utilisateur</th>
                            <th>Date</th>
                            <th>Heure</th>
                            <th>Actions</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach var="reservation" items="${reservations}">
                            <tr>
                                <td>${reservation.salle.nom}</td>
                                <td>${reservation.utilisateur.nom}</td>
                                <td>${reservation.dateReservation}</td>
                                <td>${reservation.heureDebut} - ${reservation.heureFin}</td>
                                <td>
                                    <a href="/reservations/${reservation.id}/edit" class="btn btn-sm btn-warning">Modifier</a>
                                    <form method="POST" action="/reservations/${reservation.id}/delete" style="display:inline">
                                        <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}">
                                        <button type="submit" class="btn btn-sm btn-danger" onclick="return confirm('Êtes-vous sûr de vouloir supprimer cette réservation ?')">Supprimer</button>
                                    </form>
                                </td>
                            </tr>
                        </c:forEach>
                    </tbody>
                </table>
            </div>
        </div>
    </div>
</body>
</html>
