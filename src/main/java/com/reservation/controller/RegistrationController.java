package com.reservation.controller;

import com.reservation.model.Utilisateur;
import com.reservation.repository.UtilisateurRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

@Controller
public class RegistrationController {

    @Autowired
    private UtilisateurRepository utilisateurRepository;

    @Autowired
    private PasswordEncoder passwordEncoder;

    @GetMapping("/signup")
    public String signupForm() {
        return "signup";
    }

    @PostMapping("/signup/save")
    public String saveSignup(@RequestParam String nom,
                             @RequestParam String email,
                             @RequestParam String password,
                             Model model) {

        // Vérifier si l'email existe déjà
        if (utilisateurRepository.findByEmail(email).isPresent()) {
            model.addAttribute("error", "Un compte existe déjà pour cet email.");
            return "signup";
        }

        Utilisateur u = new Utilisateur();
        u.setNom(nom);
        u.setEmail(email);
        u.setRole("CLIENT");
        u.setPassword(passwordEncoder.encode(password));
        u.setEnabled(true);
        utilisateurRepository.save(u);

        return "redirect:/login?signupSuccess";
    }
}
