package com.reservation.config;

import com.reservation.model.Reservation;
import com.reservation.model.Salle;
import com.reservation.model.Utilisateur;
import com.reservation.repository.ReservationRepository;
import com.reservation.repository.SalleRepository;
import com.reservation.repository.UtilisateurRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.CommandLineRunner;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Component;

import java.time.LocalDate;
import java.time.LocalTime;
import java.util.Locale;

@Component
public class DataLoader implements CommandLineRunner {

    @Autowired
    private UtilisateurRepository utilisateurRepository;

    @Autowired
    private SalleRepository salleRepository;

    @Autowired
    private ReservationRepository reservationRepository;

    @Autowired
    private PasswordEncoder passwordEncoder;

    @Override
    public void run(String... args) {
        if (utilisateurRepository.count() > 0) {
            for (Utilisateur u : utilisateurRepository.findAll()) {
                boolean changed = false;

                String normalizedRole = normalizeRole(u.getRole());
                if (!normalizedRole.equals(u.getRole())) {
                    u.setRole(normalizedRole);
                    changed = true;
                }

                if (u.getPassword() == null || u.getPassword().isBlank()) {
                    if ("ADMIN".equalsIgnoreCase(normalizedRole)) {
                        u.setPassword(passwordEncoder.encode("adminpass"));
                    } else {
                        u.setPassword(passwordEncoder.encode("clientpass"));
                    }
                    changed = true;
                }

                if (changed) {
                    utilisateurRepository.save(u);
                }
            }
        }

        if (salleRepository.count() > 0) {
            return;
        }

        Utilisateur u1 = new Utilisateur();
        u1.setNom("Jean Dupont");
        u1.setEmail("jean.dupont@example.com");
        u1.setRole("ADMIN");
        u1.setPassword(passwordEncoder.encode("adminpass"));
        utilisateurRepository.save(u1);

        Utilisateur u2 = new Utilisateur();
        u2.setNom("Marie Martin");
        u2.setEmail("marie.martin@example.com");
        u2.setRole("CLIENT");
        u2.setPassword(passwordEncoder.encode("clientpass"));
        utilisateurRepository.save(u2);

        Utilisateur u3 = new Utilisateur();
        u3.setNom("Pierre Bernard");
        u3.setEmail("pierre.bernard@example.com");
        u3.setRole("CLIENT");
        u3.setPassword(passwordEncoder.encode("clientpass"));
        utilisateurRepository.save(u3);

        Salle s1 = new Salle();
        s1.setNom("Salle A");
        s1.setCapacite(10);
        s1.setLocalisation("Etage 2");
        s1.setDisponible(true);
        salleRepository.save(s1);

        Salle s2 = new Salle();
        s2.setNom("Salle B");
        s2.setCapacite(20);
        s2.setLocalisation("Etage 2");
        s2.setDisponible(true);
        salleRepository.save(s2);

        Salle s3 = new Salle();
        s3.setNom("Salle C");
        s3.setCapacite(5);
        s3.setLocalisation("Etage 1");
        s3.setDisponible(false);
        salleRepository.save(s3);

        Reservation r1 = new Reservation();
        r1.setDateReservation(LocalDate.now().plusDays(1));
        r1.setHeureDebut(LocalTime.of(9, 0));
        r1.setHeureFin(LocalTime.of(10, 30));
        r1.setUtilisateur(u1);
        r1.setSalle(s1);
        reservationRepository.save(r1);

        Reservation r2 = new Reservation();
        r2.setDateReservation(LocalDate.now().plusDays(2));
        r2.setHeureDebut(LocalTime.of(14, 0));
        r2.setHeureFin(LocalTime.of(15, 0));
        r2.setUtilisateur(u2);
        r2.setSalle(s2);
        reservationRepository.save(r2);
    }

    private String normalizeRole(String role) {
        if (role == null || role.isBlank()) {
            return "CLIENT";
        }
        String normalized = role.trim().toUpperCase(Locale.ROOT);
        if (normalized.startsWith("ROLE_")) {
            normalized = normalized.substring("ROLE_".length());
        }
        return normalized;
    }
}
