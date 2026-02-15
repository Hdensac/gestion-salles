package com.reservation.controller;

import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;

@Controller
public class HomeController {

    // Affiche la page d'accueil (le menu principal)
    @GetMapping("/")
    public String home() {
        return "index"; // Cela cherchera le fichier WEB-INF/jsp/index.jsp
    }

    @GetMapping("/acces-refuse")
    public String accessDenied() {
        return "acces-refuse";
    }
}
