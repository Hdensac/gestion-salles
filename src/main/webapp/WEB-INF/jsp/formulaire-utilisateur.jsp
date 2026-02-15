<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Gestion des Salles - <c:if test="${edit}">Modifier Utilisateur</c:if><c:if test="${!edit}">Nouvel Utilisateur</c:if></title>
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
                    <h1><c:if test="${edit}">Modifier un utilisateur</c:if><c:if test="${!edit}">Ajouter un nouvel utilisateur</c:if></h1>
                    <p class="muted"><c:if test="${edit}">Mettez à jour les informations de l'utilisateur.</c:if><c:if test="${!edit}">Renseignez les informations du nouvel utilisateur.</c:if></p>
                </div>
                <a href="/utilisateurs" class="btn btn-secondary">Retour</a>
            </div>

            <form method="POST" action="${edit ? '/utilisateurs/'.concat(utilisateur.id).concat('/update') : '/utilisateurs/save'}" class="form-grid">
                <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}">
                
                <div class="field">
                    <label for="nom">Nom *</label>
                    <input type="text" id="nom" name="nom" value="${utilisateur.nom != null ? utilisateur.nom : ''}" placeholder="Ex: Jean Dupont" required>
                </div>

                <div class="field">
                    <label for="email">Email *</label>
                    <input type="email" id="email" name="email" value="${utilisateur.email != null ? utilisateur.email : ''}" placeholder="Ex: jean@example.com" required>
                </div>

                <div class="field">
                    <label for="role">Role *</label>
                    <select id="role" name="role" required>
                        <option value="">-- Selectionner un role --</option>
                        <option value="ADMIN" ${utilisateur.role == 'ADMIN' ? 'selected' : ''}>Administrateur</option>
                        <option value="CLIENT" ${utilisateur.role == 'CLIENT' ? 'selected' : ''}>Client</option>
                    </select>
                </div>

                <div class="field">
                    <label for="password">Mot de passe <c:if test="${!edit}">(requis)</c:if><c:if test="${edit}">(laisser vide pour ne pas changer)</c:if></label>
                    <input type="password" id="password" name="password" placeholder="**********" ${!edit ? 'required' : ''}>
                </div>

                <div class="field">
                    <label for="enabled">
                        <input type="checkbox" id="enabled" name="enabled" value="true" ${utilisateur.enabled ? 'checked' : ''}>
                        Utilisateur actif
                    </label>
                </div>

                <div class="form-actions">
                    <button type="submit" class="btn btn-success"><c:if test="${edit}">Modifier</c:if><c:if test="${!edit}">Ajouter</c:if> l'utilisateur</button>
                    <button type="reset" class="btn btn-secondary">Reinitialiser</button>
                    <c:if test="${edit}">
                        <form method="POST" action="/utilisateurs/${utilisateur.id}/delete" style="display:inline">
                            <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}">
                            <button type="submit" class="btn btn-danger" onclick="return confirm('Êtes-vous sûr ?')">✗ Supprimer</button>
                        </form>
                    </c:if>
                </div>
            </form>
        </div>
    </div>
</body>
</html>
