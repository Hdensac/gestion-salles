package com.reservation.model;

import jakarta.persistence.*;
import java.util.List;

@Entity
public class Utilisateur {
    
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id; // [cite: 13, 22]
    
    private String nom; // [cite: 13]
    private String email; // [cite: 14]
    private String role; // [cite: 15]
    private String password; // mot de passe encodé pour Spring Security
    private boolean enabled = true;

    @OneToMany(mappedBy = "utilisateur")
    private List<Reservation> reservations; // Relation 0..* 

    // Constructeurs, Getters et Setters (obligatoires pour JPA)
    public Utilisateur() {}
    
    public Long getId() { return id; }
    public void setId(Long id) { this.id = id; }
    public String getNom() { return nom; }
    public void setNom(String nom) { this.nom = nom; }
    public String getEmail() { return email; }
    public void setEmail(String email) { this.email = email; }
    public String getRole() { return role; }
    public void setRole(String role) { this.role = role; }
    public String getPassword() { return password; }
    public void setPassword(String password) { this.password = password; }
    public boolean isEnabled() { return enabled; }
    public void setEnabled(boolean enabled) { this.enabled = enabled; }
}