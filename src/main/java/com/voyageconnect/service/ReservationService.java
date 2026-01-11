package com.voyageconnect.service;

import com.voyageconnect.model.Reservation;
import com.voyageconnect.model.User;
import com.voyageconnect.model.Offer;
import java.util.List;

public interface ReservationService {
    void bookOffer(User user, Offer offer);
    List<Reservation> getUserReservations(int userId);
    void cancelReservation(int id);
}