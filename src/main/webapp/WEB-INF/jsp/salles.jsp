<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Gestion des Salles - Liste des Salles</title>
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
                    <a href="/reservations">Reservations</a>
                    <a href="/salles" class="active">Salles</a>
                    <a href="/utilisateurs">Utilisateurs</a>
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
                    <h1>Liste des salles</h1>
                    <p class="muted">Visualisez toutes les salles disponibles pour les reunions.</p>
                </div>
                <a href="/salles/formulaire" class="btn btn-success">Ajouter une salle</a>
            </div>

            <div class="table-shell">
                <table>
                    <thead>
                        <tr>
                            <th>Nom de la salle</th>
                            <th>Capacite</th>
                            <th>Localisation</th>
                            <th>Disponibilite</th>
                            <th>Actions</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach var="salle" items="${salles}">
                            <tr>
                                <td>${salle.nom}</td>
                                <td>${salle.capacite} personnes</td>
                                <td>${salle.localisation}</td>
                                <td>
                                    <span class="badge ${salle.disponible ? 'badge-ok' : 'badge-ko'}">
                                        ${salle.disponible ? 'Disponible' : 'Indisponible'}
                                    </span>
                                </td>
                                <td>
                                    <a href="/salles/${salle.id}/edit" class="btn btn-sm btn-warning">Modifier</a>
                                    <form method="POST" action="/salles/${salle.id}/delete" style="display:inline">
                                        <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}">
                                        <button type="submit" class="btn btn-sm btn-danger" onclick="return confirm('Êtes-vous sûr de vouloir supprimer cette salle ?')">Supprimer</button>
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
