package com.reservation.controller;

import com.reservation.model.Reservation;
import com.reservation.model.Salle;
import com.reservation.model.Utilisateur;
import com.reservation.repository.ReservationRepository;
import com.reservation.repository.SalleRepository;
import com.reservation.repository.UtilisateurRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.core.Authentication;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import java.util.List;
import java.util.Optional;

@Controller
@RequestMapping("/reservations")
public class ReservationController {

    @Autowired
    private ReservationRepository reservationRepository;

    @Autowired
    private SalleRepository salleRepository;

    @Autowired
    private UtilisateurRepository utilisateurRepository;

    @GetMapping
    public String listReservations(Model model, Authentication authentication) {
        String email = authentication.getName();
        boolean admin = isAdmin(authentication);

        List<Reservation> reservations = admin
                ? reservationRepository.findAll()
                : reservationRepository.findByUtilisateurEmailOrderByDateReservationDescHeureDebutDesc(email);

        model.addAttribute("reservations", reservations);
        model.addAttribute("isAdmin", admin);
        return "reservations";
    }

    @GetMapping("/formulaire")
    public String formulaire(Model model, Authentication authentication) {
        Reservation reservation = new Reservation();
        fillReservationFormModel(model, reservation, false, authentication);
        return "formulaire-reservation";
    }

    @PostMapping("/save")
    public String save(Reservation reservation, Model model, Authentication authentication, RedirectAttributes redirectAttributes) {
        if (!hydrateAndValidateReservationOwner(reservation, authentication, model, false)) {
            fillReservationFormModel(model, reservation, false, authentication);
            return "formulaire-reservation";
        }

        if (hasConflict(reservation, -1L)) {
            model.addAttribute("error", "Cette salle est deja reservee a cette date et sur ce creneau.");
            fillReservationFormModel(model, reservation, false, authentication);
            return "formulaire-reservation";
        }

        reservationRepository.save(reservation);
        redirectAttributes.addFlashAttribute("success", "Reservation creee avec succes.");
        return "redirect:/reservations";
    }

    @GetMapping("/{id}/edit")
    public String edit(@PathVariable Long id, Model model, Authentication authentication) {
        Optional<Reservation> opt = reservationRepository.findById(id);
        if (opt.isEmpty()) {
            return "redirect:/reservations";
        }

        Reservation reservation = opt.get();
        if (!canAccessReservation(authentication, reservation)) {
            return "redirect:/acces-refuse";
        }

        fillReservationFormModel(model, reservation, true, authentication);
        return "formulaire-reservation";
    }

    @PostMapping("/{id}/update")
    public String update(@PathVariable Long id, Reservation payload, Model model, Authentication authentication, RedirectAttributes redirectAttributes) {
        Optional<Reservation> opt = reservationRepository.findById(id);
        if (opt.isEmpty()) {
            return "redirect:/reservations";
        }

        Reservation existing = opt.get();
        if (!canAccessReservation(authentication, existing)) {
            return "redirect:/acces-refuse";
        }

        existing.setSalle(payload.getSalle());
        existing.setDateReservation(payload.getDateReservation());
        existing.setHeureDebut(payload.getHeureDebut());
        existing.setHeureFin(payload.getHeureFin());

        if (!hydrateAndValidateReservationOwner(existing, authentication, model, true)) {
            existing.setId(id);
            fillReservationFormModel(model, existing, true, authentication);
            return "formulaire-reservation";
        }

        if (hasConflict(existing, id)) {
            model.addAttribute("error", "Cette salle est deja reservee a cette date et sur ce creneau.");
            existing.setId(id);
            fillReservationFormModel(model, existing, true, authentication);
            return "formulaire-reservation";
        }

        reservationRepository.save(existing);
        redirectAttributes.addFlashAttribute("success", "Reservation modifiee avec succes.");
        return "redirect:/reservations";
    }

    @PostMapping("/{id}/delete")
    public String delete(@PathVariable Long id, Authentication authentication, RedirectAttributes redirectAttributes) {
        Optional<Reservation> opt = reservationRepository.findById(id);
        if (opt.isEmpty()) {
            return "redirect:/reservations";
        }

        Reservation reservation = opt.get();
        if (!canAccessReservation(authentication, reservation)) {
            return "redirect:/acces-refuse";
        }

        reservationRepository.deleteById(id);
        redirectAttributes.addFlashAttribute("success", "Reservation supprimee avec succes.");
        return "redirect:/reservations";
    }

    private boolean hasConflict(Reservation reservation, Long excludeId) {
        if (reservation.getSalle() == null || reservation.getSalle().getId() == null ||
            reservation.getDateReservation() == null || reservation.getHeureDebut() == null ||
            reservation.getHeureFin() == null) {
            return false;
        }
        return !reservationRepository.findConflictingReservations(
                reservation.getSalle().getId(),
                reservation.getDateReservation(),
                reservation.getHeureDebut(),
                reservation.getHeureFin(),
                excludeId
        ).isEmpty();
    }

    private void fillReservationFormModel(Model model, Reservation reservation, boolean edit, Authentication authentication) {
        boolean admin = isAdmin(authentication);
        model.addAttribute("reservation", reservation);
        model.addAttribute("edit", edit);
        model.addAttribute("isAdmin", admin);
        model.addAttribute("salles", salleRepository.findAll());

        if (admin) {
            model.addAttribute("utilisateurs", utilisateurRepository.findAll());
        } else {
            Optional<Utilisateur> currentUser = utilisateurRepository.findByEmail(authentication.getName());
            currentUser.ifPresent(user -> {
                if (reservation.getUtilisateur() == null) {
                    reservation.setUtilisateur(user);
                }
                model.addAttribute("currentUser", user);
            });
        }
    }

    private boolean hydrateAndValidateReservationOwner(Reservation reservation, Authentication authentication, Model model, boolean edit) {
        boolean admin = isAdmin(authentication);
        if (admin) {
            if (reservation.getUtilisateur() == null || reservation.getUtilisateur().getId() == null) {
                model.addAttribute("error", "Veuillez selectionner un utilisateur.");
                model.addAttribute("edit", edit);
                return false;
            }
            Optional<Utilisateur> user = utilisateurRepository.findById(reservation.getUtilisateur().getId());
            if (user.isEmpty()) {
                model.addAttribute("error", "Utilisateur invalide.");
                model.addAttribute("edit", edit);
                return false;
            }
            reservation.setUtilisateur(user.get());
            return true;
        }

        Optional<Utilisateur> currentUser = utilisateurRepository.findByEmail(authentication.getName());
        if (currentUser.isEmpty()) {
            model.addAttribute("error", "Utilisateur connecte introuvable.");
            model.addAttribute("edit", edit);
            return false;
        }
        reservation.setUtilisateur(currentUser.get());
        return true;
    }

    private boolean canAccessReservation(Authentication authentication, Reservation reservation) {
        if (isAdmin(authentication)) {
            return true;
        }
        return reservation.getUtilisateur() != null &&
               reservation.getUtilisateur().getEmail() != null &&
               reservation.getUtilisateur().getEmail().equalsIgnoreCase(authentication.getName());
    }

    private boolean isAdmin(Authentication authentication) {
        return authentication.getAuthorities().stream()
                .anyMatch(a -> "ROLE_ADMIN".equals(a.getAuthority()));
    }
}
