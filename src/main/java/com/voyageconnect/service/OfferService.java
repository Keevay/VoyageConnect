package com.voyageconnect.service;

import com.voyageconnect.model.Offer;
import java.util.List;

public interface OfferService {
    void createOffer(Offer offer);
    List<Offer> getAllOffers();
    Offer getOfferById(int id);
    List<Offer> searchOffers(String keyword);
    void deleteOffer(int id);
}