package com.voyageconnect.model;

import javax.persistence.*;

@Entity
@Table(name = "offers")
public class Offer {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private int id;

    @Column(nullable = false)
    private String title;       // Ex: "Séjour à Paris"

    @Column(nullable = false)
    private String destination; // Ex: "France"

    @Column(length = 1000)
    private String description; // Détails du voyage

    @Column(nullable = false)
    private double price;       // Ex: 1200.50

    @Column(nullable = false)
    private String type;        // "VOL", "HOTEL", "CIRCUIT"

    @Column(name = "image_url")
    private String imageUrl;

    public Offer() {
    }

    public String getImageUrl() {
        return imageUrl;
    }

    public void setImageUrl(String imageUrl) {
        this.imageUrl = imageUrl;
    }

    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public String getTitle() {
        return title;
    }

    public void setTitle(String title) {
        this.title = title;
    }

    public String getDestination() {
        return destination;
    }

    public void setDestination(String destination) {
        this.destination = destination;
    }

    public String getDescription() {
        return description;
    }

    public void setDescription(String description) {
        this.description = description;
    }

    public double getPrice() {
        return price;
    }

    public void setPrice(double price) {
        this.price = price;
    }

    public String getType() {
        return type;
    }

    public void setType(String type) {
        this.type = type;
    }
}