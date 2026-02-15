package com.reservation.repository;

import com.reservation.model.Reservation;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;

import java.time.LocalDate;
import java.time.LocalTime;
import java.util.List;

public interface ReservationRepository extends JpaRepository<Reservation, Long> {
    List<Reservation> findByUtilisateurEmailOrderByDateReservationDescHeureDebutDesc(String email);
    boolean existsByIdAndUtilisateurEmail(Long id, String email);

    @Query("SELECT r FROM Reservation r " +
           "WHERE r.salle.id = :salleId " +
           "AND r.dateReservation = :date " +
           "AND r.id != :excludeId " +
           "AND (r.heureDebut < :heureFin AND r.heureFin > :heureDebut)")
    List<Reservation> findConflictingReservations(
            @Param("salleId") Long salleId,
            @Param("date") LocalDate date,
            @Param("heureDebut") LocalTime heureDebut,
            @Param("heureFin") LocalTime heureFin,
            @Param("excludeId") Long excludeId
    );
}
