package com.voyageconnect.model;

import javax.persistence.*;
import java.util.Date;

@Entity
@Table(name = "reservations")
public class Reservation {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private int id;

    // Lien vers l'utilisateur qui réserve
    @ManyToOne
    @JoinColumn(name = "user_id", nullable = false)
    private User user;

    // Lien vers le voyage réservé
    @ManyToOne
    @JoinColumn(name = "offer_id", nullable = false)
    private Offer offer;

    @Column(name = "reservation_date")
    @Temporal(TemporalType.TIMESTAMP)
    private Date reservationDate;

    @Column(nullable = false)
    private String status;


    // Constructeur par défaut (Obligatoire pour Hibernate)
    public Reservation() {}

    // Constructeur utile pour nous
    public Reservation(User user, Offer offer) {
        this.user = user;
        this.offer = offer;
        this.reservationDate = new Date();
        this.status = "CONFIRMED";
    }

    public String getStatus() {
        return status;
    }

    public void setStatus(String status) {
        this.status = status;
    }

    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public User getUser() {
        return user;
    }

    public void setUser(User user) {
        this.user = user;
    }

    public Offer getOffer() {
        return offer;
    }

    public void setOffer(Offer offer) {
        this.offer = offer;
    }

    public Date getReservationDate() {
        return reservationDate;
    }

    public void setReservationDate(Date reservationDate) {
        this.reservationDate = reservationDate;
    }
}