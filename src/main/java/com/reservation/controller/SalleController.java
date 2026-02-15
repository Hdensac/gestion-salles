package com.reservation.controller;

import com.reservation.model.Salle;
import com.reservation.repository.SalleRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.PathVariable;

import java.util.List;
import java.util.Optional;

@Controller
@RequestMapping("/salles")
public class SalleController {

    @Autowired
    private SalleRepository salleRepository;

    // Affiche la liste de toutes les salles
    @GetMapping
    public String listSalles(Model model) {
        List<Salle> salles = salleRepository.findAll();
        model.addAttribute("salles", salles);
        return "salles";
    }

    // Affiche le formulaire d'ajout d'une salle
    @GetMapping("/formulaire")
    public String formulaire(Model model) {
        model.addAttribute("salle", new Salle());
        return "formulaire-salle";
    }

    // Sauvegarde une nouvelle salle
    @PostMapping("/save")
    public String save(Salle salle) {
        salleRepository.save(salle);
        return "redirect:/salles";
    }

    // Affiche le formulaire d'édition d'une salle
    @GetMapping("/{id}/edit")
    public String edit(@PathVariable Long id, Model model) {
        Optional<Salle> salle = salleRepository.findById(id);
        if (salle.isPresent()) {
            model.addAttribute("salle", salle.get());
            model.addAttribute("edit", true);
            return "formulaire-salle";
        }
        return "redirect:/salles";
    }

    // Met à jour une salle
    @PostMapping("/{id}/update")
    public String update(@PathVariable Long id, Salle salle) {
        salle.setId(id);
        salleRepository.save(salle);
        return "redirect:/salles";
    }

    // Supprime une salle
    @PostMapping("/{id}/delete")
    public String delete(@PathVariable Long id) {
        salleRepository.deleteById(id);
        return "redirect:/salles";
    }
}
