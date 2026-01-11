package com.voyageconnect.controller;

import com.voyageconnect.model.Offer;
import com.voyageconnect.model.Reservation;
import com.voyageconnect.model.User;
import com.voyageconnect.service.OfferService;
import com.voyageconnect.service.ReservationService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import javax.servlet.http.HttpSession;

@Controller
public class ReservationController {

    @Autowired
    private ReservationService reservationService;

    @Autowired
    private OfferService offerService;

    // 1. AFFICHER LA PAGE DE PAIEMENT (Avant c'était la réservation directe)
    @GetMapping("/book/{id}")
    public String showPaymentPage(@PathVariable("id") int offerId, HttpSession session, Model model) {
        User user = (User) session.getAttribute("currentUser");
        if (user == null) return "redirect:/login";

        Offer offer = offerService.getOfferById(offerId);
        model.addAttribute("offer", offer);

        // On renvoie vers une nouvelle page "payment.jsp"
        return "payment";
    }

    // 2. TRAITER LE PAIEMENT RÉUSSI (Appelé par PayPal via AJAX)
    @PostMapping("/book/process")
    @ResponseBody // Important : indique qu'on ne renvoie pas une vue JSP mais une réponse JSON/Texte
    public String processReservation(@RequestParam("offerId") int offerId, HttpSession session) {
        User user = (User) session.getAttribute("currentUser");
        if (user == null) return "ERROR";

        Offer offer = offerService.getOfferById(offerId);
        if (offer != null) {
            reservationService.bookOffer(user, offer); // Crée la réservation en CONFIRMED
            return "SUCCESS";
        }
        return "ERROR";
    }

    // 3. ANNULER UNE RÉSERVATION
    @GetMapping("/reservation/cancel/{id}")
    public String cancelReservation(@PathVariable("id") int reservationId, HttpSession session) {
        User user = (User) session.getAttribute("currentUser");
        if (user == null) return "redirect:/login";

        // Pour faire propre, on devrait appeler un service qui change le statut
        // Pour l'instant, on va devoir ajouter cette méthode dans le Service
        reservationService.cancelReservation(reservationId);

        return "redirect:/my-reservations";
    }

    // 4. MES RÉSERVATIONS (Inchangé)
    @GetMapping("/my-reservations")
    public String showMyReservations(HttpSession session, Model model) {
        User user = (User) session.getAttribute("currentUser");
        if (user == null) return "redirect:/login";

        model.addAttribute("reservations", reservationService.getUserReservations(user.getId()));
        return "my-reservations";
    }
}