package com.voyageconnect.service;

import com.voyageconnect.dao.OfferDao;
import com.voyageconnect.model.Offer;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;

@Service
@Transactional
public class OfferServiceImpl implements OfferService {

    @Autowired
    private OfferDao offerDao;

    @Override
    public void createOffer(Offer offer) {
        offerDao.save(offer);
    }

    @Override
    public List<Offer> getAllOffers() {
        return offerDao.findAll();
    }

    @Override
    public Offer getOfferById(int id) {
        return offerDao.findById(id);
    }

    @Override
    public List<Offer> searchOffers(String keyword) {
        if (keyword != null && !keyword.trim().isEmpty()) {
            return offerDao.search(keyword);
        }
        return offerDao.findAll(); // Si la recherche est vide, on renvoie tout
    }

    @Override
    public void deleteOffer(int id) {
        offerDao.delete(id);
    }
}