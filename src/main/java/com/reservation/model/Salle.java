package com.reservation.model;

import jakarta.persistence.*;
import java.util.List;

@Entity
public class Salle {
    
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id; // [cite: 17]
    
    private String nom; // [cite: 18]
    private int capacite; // [cite: 18]
    private String localisation; // [cite: 19]
    private boolean disponible; // [cite: 19]

    @OneToMany(mappedBy = "salle")
    private List<Reservation> reservations; // Relation 0..* 

    // Constructeurs, Getters et Setters
    public Salle() {}

    public Long getId() { return id; }
    public void setId(Long id) { this.id = id; }
    public String getNom() { return nom; }
    public void setNom(String nom) { this.nom = nom; }
    public int getCapacite() { return capacite; }
    public void setCapacite(int capacite) { this.capacite = capacite; }
    public String getLocalisation() { return localisation; }
    public void setLocalisation(String localisation) { this.localisation = localisation; }
    public boolean isDisponible() { return disponible; }
    public void setDisponible(boolean disponible) { this.disponible = disponible; }
}