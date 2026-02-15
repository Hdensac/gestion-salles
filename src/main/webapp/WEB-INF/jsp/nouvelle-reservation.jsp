<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Gestion des Salles - Nouvelle Reservation</title>
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Manrope:wght@400;600;700;800&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="/css/app.css">
</head>
<body>
    <div class="page-wrap">
        <div class="topbar">
            <a href="/" class="brand">Gestion des Salles</a>
            <nav class="nav-links">
                <a href="/">Accueil</a>
                <a href="/salles">Salles</a>
                <a href="/reservations" class="active">Reservations</a>
                <a href="/utilisateurs">Utilisateurs</a>
            </nav>
        </div>

        <div class="card">
            <div class="section-head">
                <div>
                    <h1>Nouvelle reservation</h1>
                    <p class="muted">Renseignez les informations ci-dessous pour reserver une salle.</p>
                </div>
                <a href="/" class="btn btn-secondary">Retour au menu</a>
            </div>

            <form method="POST" action="/save-reservation" class="form-grid">
                <div class="field">
                    <label for="salle">Salle *</label>
                    <select id="salle" name="salle" required>
                        <option value="">-- Selectionner une salle --</option>
                        <option value="1">Salle A (10 personnes)</option>
                        <option value="2">Salle B (20 personnes)</option>
                        <option value="3">Salle C (5 personnes)</option>
                        <option value="4">Salle D (30 personnes)</option>
                    </select>
                </div>

                <div class="field">
                    <label for="utilisateur">Utilisateur *</label>
                    <select id="utilisateur" name="utilisateur" required>
                        <option value="">-- Selectionner un utilisateur --</option>
                        <option value="1">Jean Dupont</option>
                        <option value="2">Marie Martin</option>
                        <option value="3">Pierre Bernard</option>
                        <option value="4">Sophie Laurent</option>
                    </select>
                </div>

                <div class="field">
                    <label for="date">Date *</label>
                    <input type="date" id="date" name="date" required>
                </div>

                <div class="field">
                    <label for="heure_debut">Heure de debut *</label>
                    <input type="time" id="heure_debut" name="heure_debut" required>
                </div>

                <div class="field">
                    <label for="heure_fin">Heure de fin *</label>
                    <input type="time" id="heure_fin" name="heure_fin" required>
                </div>

                <div class="field">
                    <label for="objet">Objet de la reservation *</label>
                    <input type="text" id="objet" name="objet" placeholder="Ex: Reunion d'equipe" required>
                </div>

                <div class="field">
                    <label for="description">Description</label>
                    <textarea id="description" name="description" rows="4" placeholder="Details supplementaires..."></textarea>
                </div>

                <div class="form-actions">
                    <button type="submit" class="btn btn-success">Reserver</button>
                    <button type="reset" class="btn btn-secondary">Reinitialiser</button>
                </div>
            </form>
        </div>
    </div>
</body>
</html>
