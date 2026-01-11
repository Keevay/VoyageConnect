package com.voyageconnect.dao;

import com.voyageconnect.model.Offer;
import org.hibernate.SessionFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public class OfferDaoImpl implements OfferDao {

    @Autowired
    private SessionFactory sessionFactory;

    @Override
    public void save(Offer offer) {
        sessionFactory.getCurrentSession().saveOrUpdate(offer);
    }

    @Override
    public List<Offer> findAll() {
        return sessionFactory.getCurrentSession()
                .createQuery("from Offer", Offer.class).list();
    }

    @Override
    public Offer findById(int id) {
        return sessionFactory.getCurrentSession().get(Offer.class, id);
    }

    @Override
    public List<Offer> search(String keyword) {
        String hql = "FROM Offer o WHERE lower(o.destination) LIKE :key OR lower(o.title) LIKE :key";
        return sessionFactory.getCurrentSession()
                .createQuery(hql, Offer.class)
                .setParameter("key", "%" + keyword.toLowerCase() + "%") // Le % permet de chercher "par" dans "Paris"
                .list();
    }

    @Override
    public void delete(int id) {
        Offer offer = sessionFactory.getCurrentSession().get(Offer.class, id);
        if (offer != null) {
            sessionFactory.getCurrentSession().delete(offer);
        }
    }
}