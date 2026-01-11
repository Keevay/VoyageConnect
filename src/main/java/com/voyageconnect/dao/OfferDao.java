package com.voyageconnect.dao;

import com.voyageconnect.model.Offer;
import java.util.List;

public interface OfferDao {
    void save(Offer offer);
    List<Offer> findAll();
    Offer findById(int id);
    List<Offer> search(String keyword);
    void delete(int id);
}