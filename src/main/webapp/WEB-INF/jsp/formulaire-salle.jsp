
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Gestion des Salles - Ajouter une Salle</title>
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
                    <h1><c:if test="${edit}">Modifier une salle</c:if><c:if test="${!edit}">Ajouter une nouvelle salle</c:if></h1>
                    <p class="muted"><c:if test="${edit}">Mettez à jour les caracteristiques de la salle.</c:if><c:if test="${!edit}">Renseignez les caracteristiques de la salle.</c:if></p>
                </div>
                <a href="/salles" class="btn btn-secondary">Retour</a>
            </div>

            <form method="POST" action="${edit ? '/salles/'.concat(salle.id).concat('/update') : '/salles/save'}" class="form-grid">
                <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}">
                
                <div class="field">
                    <label for="nom">Nom de la salle *</label>
                    <input type="text" id="nom" name="nom" value="${salle.nom != null ? salle.nom : ''}" placeholder="Ex: Salle A" required>
                </div>

                <div class="field">
                    <label for="capacite">Capacite (nombre de personnes) *</label>
                    <input type="number" id="capacite" name="capacite" min="1" value="${salle.capacite != null ? salle.capacite : ''}" placeholder="Ex: 10" required>
                </div>

                <div class="field">
                    <label for="localisation">Localisation *</label>
                    <input type="text" id="localisation" name="localisation" value="${salle.localisation != null ? salle.localisation : ''}" placeholder="Ex: Etage 2, Aile Nord" required>
                </div>

                <div class="field">
                    <label for="disponible">
                        <input type="checkbox" id="disponible" name="disponible" value="true" ${salle.disponible ? 'checked' : ''}>
                        Salle disponible
                    </label>
                </div>

                <div class="form-actions">
                    <button type="submit" class="btn btn-success"><c:if test="${edit}">Modifier</c:if><c:if test="${!edit}">Ajouter</c:if> la salle</button>
                    <button type="reset" class="btn btn-secondary">Reinitialiser</button>
                    <c:if test="${edit}">
                        <form method="POST" action="/salles/${salle.id}/delete" style="display:inline">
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
