package com.voyageconnect.dao;

import com.voyageconnect.model.Reservation;
import java.util.List;

public interface ReservationDao {
    void save(Reservation reservation);
    List<Reservation> findByUserId(int userId); // Pour afficher "Mes réservations"
    Reservation findById(int id);
    void update(Reservation reservation);
}