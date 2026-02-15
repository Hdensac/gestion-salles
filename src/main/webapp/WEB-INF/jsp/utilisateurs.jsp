<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Gestion des Salles - Utilisateurs</title>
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
                    <a href="/salles">Salles</a>
                    <a href="/utilisateurs" class="active">Utilisateurs</a>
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
                    <h1>Gestion des utilisateurs</h1>
                    <p class="muted">Consultez les profils et leurs niveaux d'acces.</p>
                </div>
                <a href="/utilisateurs/formulaire" class="btn btn-success">Ajouter un utilisateur</a>
            </div>

            <div class="table-shell">
                <table>
                    <thead>
                        <tr>
                            <th>Nom</th>
                            <th>Email</th>
                            <th>Role</th>
                            <th>Actions</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach var="user" items="${utilisateurs}">
                            <tr>
                                <td>${user.nom}</td>
                                <td>${user.email}</td>
                                <td>
                                    <c:if test="${user.role == 'ADMIN' || user.role == 'Admin'}">
                                        <span class="badge badge-admin">Admin</span>
                                    </c:if>
                                    <c:if test="${user.role != 'ADMIN' && user.role != 'Admin'}">
                                        <span class="badge badge-user">Utilisateur</span>
                                    </c:if>
                                </td>
                                <td>
                                    <a href="/utilisateurs/${user.id}/edit" class="btn btn-sm btn-warning">Modifier</a>
                                    <form method="POST" action="/utilisateurs/${user.id}/delete" style="display:inline">
                                        <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}">
                                        <button type="submit" class="btn btn-sm btn-danger" onclick="return confirm('Êtes-vous sûr de vouloir supprimer cet utilisateur ?')">Supprimer</button>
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
