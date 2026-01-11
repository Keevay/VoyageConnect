package com.voyageconnect.controller;

import com.voyageconnect.model.Offer;
import com.voyageconnect.model.User;
import com.voyageconnect.service.OfferService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.bind.annotation.PathVariable;

import javax.servlet.http.HttpSession;

@Controller
@RequestMapping("/admin")
public class OfferController {

    @Autowired
    private OfferService offerService;

    // --- METHODE PRIVÉE POUR VÉRIFIER L'ACCÈS ---
    private boolean isNotAdmin(HttpSession session) {
        User user = (User) session.getAttribute("currentUser");
        // Si pas connecté OU pas admin -> Vrai (c'est à dire "Il n'est pas admin")
        return user == null || !user.isAdmin();
    }

    @GetMapping("/offers")
    public String showOffers(Model model, HttpSession session) {
        // VÉRIFICATION DE SÉCURITÉ
        if (isNotAdmin(session)) {
            return "redirect:/"; // Hop, retour à l'accueil si pas admin !
        }

        model.addAttribute("offers", offerService.getAllOffers());
        model.addAttribute("newOffer", new Offer());
        return "admin-offers";
    }

    @PostMapping("/offers/add")
    public String addOffer(@ModelAttribute("newOffer") Offer offer, HttpSession session) {
        // VÉRIFICATION DE SÉCURITÉ
        if (isNotAdmin(session)) {
            return "redirect:/";
        }

        offerService.createOffer(offer);
        return "redirect:/admin/offers";
    }

    @GetMapping("/offers/edit/{id}")
    public String showEditForm(@PathVariable("id") int id, Model model, HttpSession session) {
        // Sécurité : Vérifier si Admin
        User user = (User) session.getAttribute("currentUser");
        if (user == null || !user.isAdmin()) return "redirect:/";

        // 1. On récupère l'offre existante en base
        Offer existingOffer = offerService.getOfferById(id);

        // 2. On l'injecte dans le modèle sous le nom "newOffer"
        // (C'est l'astuce : le formulaire JSP utilise "newOffer", donc il va afficher les valeurs !)
        model.addAttribute("newOffer", existingOffer);

        // 3. On recharge la liste pour que le tableau à droite reste plein
        model.addAttribute("offers", offerService.getAllOffers());

        return "admin-offers"; // On retourne sur la même page, mais avec le formulaire pré-rempli
    }

    @GetMapping("/offers/delete/{id}")
    public String deleteOffer(@PathVariable("id") int id, HttpSession session) {
        // VÉRIFICATION DE SÉCURITÉ
        if (isNotAdmin(session)) {
            return "redirect:/";
        }

        offerService.deleteOffer(id);
        return "redirect:/admin/offers";
    }
}