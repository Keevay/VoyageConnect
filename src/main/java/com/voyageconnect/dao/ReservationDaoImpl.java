package com.voyageconnect.dao;

import com.voyageconnect.model.Reservation;
import org.hibernate.SessionFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public class ReservationDaoImpl implements ReservationDao {

    @Autowired
    private SessionFactory sessionFactory;

    @Override
    public void save(Reservation reservation) {
        sessionFactory.getCurrentSession().save(reservation);
    }

    @Override
    public List<Reservation> findByUserId(int userId) {
        return sessionFactory.getCurrentSession()
                .createQuery("FROM Reservation r WHERE r.user.id = :userId ORDER BY r.reservationDate DESC", Reservation.class)
                .setParameter("userId", userId)
                .list();
    }

    @Override
    public Reservation findById(int id) {
        return sessionFactory.getCurrentSession().get(Reservation.class, id);
    }

    @Override
    public void update(Reservation reservation) {
        sessionFactory.getCurrentSession().update(reservation);
    }
}