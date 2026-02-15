package com.reservation.controller;

import com.reservation.model.Utilisateur;
import com.reservation.repository.UtilisateurRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import java.util.List;
import java.util.Optional;

@Controller
@RequestMapping("/utilisateurs")
public class UtilisateurController {

    @Autowired
    private UtilisateurRepository utilisateurRepository;

    @Autowired
    private PasswordEncoder passwordEncoder;

    // Affiche la liste de tous les utilisateurs
    @GetMapping
    public String listUtilisateurs(Model model) {
        List<Utilisateur> utilisateurs = utilisateurRepository.findAll();
        model.addAttribute("utilisateurs", utilisateurs);
        return "utilisateurs";
    }

    // Affiche le formulaire de création d'un nouvel utilisateur (ADMIN only)
    @GetMapping("/formulaire")
    public String formulaire(Model model) {
        model.addAttribute("utilisateur", new Utilisateur());
        return "formulaire-utilisateur";
    }

    // Sauvegarde un nouvel utilisateur
    @PostMapping("/save")
    public String save(Utilisateur utilisateur, RedirectAttributes redirectAttributes) {
        // Encoder le mot de passe par défaut si non fourni
        if (utilisateur.getPassword() == null || utilisateur.getPassword().isEmpty()) {
            utilisateur.setPassword(passwordEncoder.encode("password123"));
        } else {
            utilisateur.setPassword(passwordEncoder.encode(utilisateur.getPassword()));
        }
        utilisateur.setEnabled(true);
        utilisateurRepository.save(utilisateur);
        redirectAttributes.addFlashAttribute("success", "Utilisateur créé avec succès.");
        return "redirect:/utilisateurs";
    }

    // Affiche le formulaire d'édition d'un utilisateur
    @GetMapping("/{id}/edit")
    public String edit(@PathVariable Long id, Model model) {
        Optional<Utilisateur> utilisateur = utilisateurRepository.findById(id);
        if (utilisateur.isPresent()) {
            model.addAttribute("utilisateur", utilisateur.get());
            model.addAttribute("edit", true);
            return "formulaire-utilisateur";
        }
        return "redirect:/utilisateurs";
    }

    // Met à jour un utilisateur
    @PostMapping("/{id}/update")
    public String update(@PathVariable Long id, Utilisateur utilisateur, RedirectAttributes redirectAttributes) {
        Optional<Utilisateur> existing = utilisateurRepository.findById(id);
        if (existing.isPresent()) {
            Utilisateur user = existing.get();
            user.setNom(utilisateur.getNom());
            user.setEmail(utilisateur.getEmail());
            user.setRole(utilisateur.getRole());
            user.setEnabled(utilisateur.isEnabled());
            
            // Ne pas modifier le mot de passe si vide (le laisser inchangé)
            if (utilisateur.getPassword() != null && !utilisateur.getPassword().isEmpty()) {
                user.setPassword(passwordEncoder.encode(utilisateur.getPassword()));
            }
            
            utilisateurRepository.save(user);
            redirectAttributes.addFlashAttribute("success", "Utilisateur modifié avec succès.");
        }
        return "redirect:/utilisateurs";
    }

    // Supprime un utilisateur
    @PostMapping("/{id}/delete")
    public String delete(@PathVariable Long id, RedirectAttributes redirectAttributes) {
        utilisateurRepository.deleteById(id);
        redirectAttributes.addFlashAttribute("success", "Utilisateur supprimé avec succès.");
        return "redirect:/utilisateurs";
    }
}
