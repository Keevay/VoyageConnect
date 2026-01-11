package com.voyageconnect.service;

import com.voyageconnect.dao.ReservationDao;
import com.voyageconnect.model.Offer;
import com.voyageconnect.model.Reservation;
import com.voyageconnect.model.User;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;

@Service
@Transactional
public class ReservationServiceImpl implements ReservationService {

    @Autowired
    private ReservationDao reservationDao;

    @Override
    public void bookOffer(User user, Offer offer) {
        Reservation reservation = new Reservation(user, offer);
        reservationDao.save(reservation);
    }

    @Override
    public List<Reservation> getUserReservations(int userId) {
        return reservationDao.findByUserId(userId);
    }

    @Override
    public void cancelReservation(int id) {
        Reservation r = reservationDao.findById(id);
        if (r != null) {
            r.setStatus("CANCELLED");
            reservationDao.update(r); // On ne supprime pas, on met à jour le statut
        }
    }
}