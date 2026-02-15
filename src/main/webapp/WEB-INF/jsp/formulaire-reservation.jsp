<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Gestion des Salles - Reservation</title>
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
                    <h1>
                        <c:if test="${edit}">Modifier une reservation</c:if>
                        <c:if test="${!edit}">Nouvelle reservation</c:if>
                    </h1>
                    <p class="muted">
                        <c:if test="${edit}">Mettez a jour les details de reservation.</c:if>
                        <c:if test="${!edit}">Renseignez les details de reservation.</c:if>
                    </p>
                </div>
                <a href="/reservations" class="btn btn-secondary">Retour</a>
            </div>

            <c:if test="${error != null}">
                <div class="notice" style="margin: 0 0 16px 0; max-width:none; padding:12px;">
                    <p style="color:#a1382d;"><strong>Erreur:</strong> ${error}</p>
                </div>
            </c:if>

            <form method="POST" action="${edit ? '/reservations/'.concat(reservation.id).concat('/update') : '/reservations/save'}" class="form-grid">
                <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}">

                <div class="field">
                    <label for="salle">Salle *</label>
                    <select id="salle" name="salle.id" required>
                        <option value="">-- Selectionner une salle --</option>
                        <c:forEach var="salle" items="${salles}">
                            <option value="${salle.id}" ${reservation.salle != null && reservation.salle.id == salle.id ? 'selected' : ''}>
                                ${salle.nom} (${salle.capacite} personnes)
                            </option>
                        </c:forEach>
                    </select>
                </div>

                <c:if test="${isAdmin}">
                    <div class="field">
                        <label for="utilisateur">Utilisateur *</label>
                        <select id="utilisateur" name="utilisateur.id" required>
                            <option value="">-- Selectionner un utilisateur --</option>
                            <c:forEach var="user" items="${utilisateurs}">
                                <option value="${user.id}" ${reservation.utilisateur != null && reservation.utilisateur.id == user.id ? 'selected' : ''}>
                                    ${user.nom} (${user.email})
                                </option>
                            </c:forEach>
                        </select>
                    </div>
                </c:if>

                <c:if test="${!isAdmin}">
                    <div class="field">
                        <label>Utilisateur</label>
                        <input type="text" value="${currentUser.nom} (${currentUser.email})" readonly>
                    </div>
                </c:if>

                <div class="field">
                    <label for="dateReservation">Date *</label>
                    <input type="date" id="dateReservation" name="dateReservation" value="${reservation.dateReservation != null ? reservation.dateReservation : ''}" required>
                </div>

                <div class="field">
                    <label for="heureDebut">Heure de debut *</label>
                    <input type="time" id="heureDebut" name="heureDebut" value="${reservation.heureDebut != null ? reservation.heureDebut : ''}" required>
                </div>

                <div class="field">
                    <label for="heureFin">Heure de fin *</label>
                    <input type="time" id="heureFin" name="heureFin" value="${reservation.heureFin != null ? reservation.heureFin : ''}" required>
                </div>

                <div class="form-actions">
                    <button type="submit" class="btn btn-success">
                        <c:if test="${edit}">Modifier</c:if>
                        <c:if test="${!edit}">Reserver</c:if>
                    </button>
                    <button type="reset" class="btn btn-secondary">Reinitialiser</button>
                </div>
            </form>

            <c:if test="${edit}">
                <form method="POST" action="/reservations/${reservation.id}/delete" style="margin-top:10px;">
                    <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}">
                    <button type="submit" class="btn btn-secondary" onclick="return confirm('Supprimer cette reservation ?')">Supprimer</button>
                </form>
            </c:if>
        </div>
    </div>
</body>
</html>
