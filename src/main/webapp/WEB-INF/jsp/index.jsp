<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Gestion des Salles - Accueil</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            margin: 20px;
            background-color: #f5f5f5;
        }
        .container {
            max-width: 800px;
            margin: 0 auto;
            background-color: white;
            padding: 30px;
            border-radius: 8px;
            box-shadow: 0 2px 4px rgba(0,0,0,0.1);
        }
        h1 {
            color: #333;
            text-align: center;
        }
        .menu {
            display: flex;
            flex-direction: column;
            gap: 15px;
            margin-top: 30px;
        }
        .menu a {
            display: inline-block;
            padding: 12px 20px;
            background-color: #007bff;
            color: white;
            text-decoration: none;
            border-radius: 4px;
            text-align: center;
            font-size: 16px;
        }
        .menu a:hover {
            background-color: #0056b3;
        }
    </style>
</head>
<body>
    <div class="container">
        <h1>🏢 Gestion des Salles de Réunion</h1>
        
        <p style="text-align: center; color: #666; margin: 20px 0;">
            Bienvenue dans l'application de gestion des salles de réunion
        </p>
        
        <div class="menu">
            <a href="#salles">📅 Voir les Salles</a>
            <a href="#reservations">📝 Voir les Réservations</a>
            <a href="#utilisateurs">👥 Gérer les Utilisateurs</a>
            <a href="#nouvelle-reservation">➕ Nouvelle Réservation</a>
        </div>
    </div>
</body>
</html>
