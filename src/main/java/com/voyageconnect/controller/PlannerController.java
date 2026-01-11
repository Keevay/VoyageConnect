package com.voyageconnect.controller;

import com.voyageconnect.model.Offer;
import com.voyageconnect.model.User;
import com.voyageconnect.service.OfferService;
import com.voyageconnect.service.ReservationService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.ResponseBody;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;

import javax.servlet.http.HttpSession;
import java.util.ArrayList;
import java.util.List;

@Controller
@RequestMapping("/planner")
public class PlannerController {

    @Autowired
    private OfferService offerService;

    @Autowired
    private ReservationService reservationService;

    // 1. Ajouter une offre au circuit (Panier)
    @GetMapping("/add/{id}")
    public String addToPlanner(@PathVariable("id") int id, HttpSession session) {
        // Récupérer le circuit actuel de la session
        List<Offer> planner = (List<Offer>) session.getAttribute("myPlanner");

        // S'il n'existe pas encore, on le crée
        if (planner == null) {
            planner = new ArrayList<>();
        }

        // Récupérer l'offre depuis la BDD
        Offer offer = offerService.getOfferById(id);

        // Ajouter l'offre à la liste (si elle n'y est pas déjà pour éviter les doublons)
        boolean exists = false;
        for(Offer o : planner) {
            if(o.getId() == id) exists = true;
        }

        if (offer != null && !exists) {
            planner.add(offer);
        }

        // Sauvegarder la liste mise à jour dans la session
        session.setAttribute("myPlanner", planner);

        // On reste sur la page d'accueil pour continuer à choisir
        return "redirect:/";
    }

    // 2. Voir mon circuit (Page Panier)
    @GetMapping("/view")
    public String viewPlanner(HttpSession session, Model model) {
        List<Offer> planner = (List<Offer>) session.getAttribute("myPlanner");

        if (planner == null) {
            planner = new ArrayList<>();
        }

        // Calcul du prix total
        double totalPrice = 0;
        for (Offer o : planner) {
            totalPrice += o.getPrice();
        }

        model.addAttribute("planner", planner);
        model.addAttribute("totalPrice", totalPrice);

        return "planner"; // On va créer ce fichier JSP
    }

    // 3. Retirer un élément du circuit
    @GetMapping("/remove/{index}")
    public String removeFromPlanner(@PathVariable("index") int index, HttpSession session) {
        List<Offer> planner = (List<Offer>) session.getAttribute("myPlanner");
        if (planner != null && index >= 0 && index < planner.size()) {
            planner.remove(index);
        }
        return "redirect:/planner/view";
    }

    // 4. TRAITER LE PAIEMENT DU CIRCUIT (Appelé par PayPal via AJAX)
    @PostMapping("/process")
    @ResponseBody // Renvoie du texte (SUCCESS/ERROR) au JavaScript
    public String processPlannerPayment(HttpSession session) {
        User user = (User) session.getAttribute("currentUser");
        if (user == null) return "ERROR";

        // Récupérer le circuit
        List<Offer> planner = (List<Offer>) session.getAttribute("myPlanner");

        if (planner != null && !planner.isEmpty()) {
            for (Offer offer : planner) {
                // On crée chaque réservation officiellement
                reservationService.bookOffer(user, offer);
            }

            // On vide le panier une fois payé !
            session.removeAttribute("myPlanner");
            return "SUCCESS";
        }

        return "ERROR_EMPTY";
    }
}