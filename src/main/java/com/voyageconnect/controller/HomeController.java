package com.voyageconnect.controller;

import com.voyageconnect.service.OfferService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestParam;

import javax.servlet.http.HttpSession;

@Controller
public class HomeController {

    @Autowired
    private OfferService offerService;

    @GetMapping("/")
    public String home(Model model, HttpSession session, @RequestParam(value = "keyword", required = false) String keyword) {

        if (keyword != null && !keyword.isEmpty()) {
            model.addAttribute("offers", offerService.searchOffers(keyword));
            model.addAttribute("keyword", keyword); // Pour garder le mot dans la barre après recherche
        } else {
            model.addAttribute("offers", offerService.getAllOffers());
        }

        model.addAttribute("user", session.getAttribute("currentUser"));

        return "home";
    }

}