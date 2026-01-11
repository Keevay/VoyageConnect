package com.voyageconnect.controller;

import com.voyageconnect.model.User;
import com.voyageconnect.service.UserService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PostMapping;
import javax.servlet.http.HttpSession;
import org.springframework.web.bind.annotation.RequestParam;

@Controller
public class AuthController {

    @Autowired
    private UserService userService;

    // 1. Affiche le formulaire quand on tape /register
    @GetMapping("/register")
    public String showRegisterForm(Model model) {
        model.addAttribute("user", new User());
        return "register"; // Renvoie vers register.jsp
    }

    // 2. Traite les données quand on clique sur "S'inscrire"
    @PostMapping("/register")
    public String processRegister(@ModelAttribute("user") User user) {
        // On enregistre l'utilisateur via le Service créé plus tôt
        userService.registerUser(user);

        // Redirection vers la page de login (qu'on fera plus tard)
        return "redirect:/login";
    }

    // Pour tester : page d'accueil simple
//    @GetMapping("/")
//    public String home() {
//        return "redirect:/login";
//    }

    // 1. Afficher la page de login
    @GetMapping("/login")
    public String showLoginForm() {
        return "login";
    }

    // 2. Traiter la connexion
    @PostMapping("/login")
    public String processLogin(@RequestParam("email") String email,
                               @RequestParam("password") String password,
                               HttpSession session,
                               Model model) {

        User user = userService.authenticate(email, password);

        if (user != null) {
            session.setAttribute("currentUser", user);
            return "redirect:/";
        } else {
            model.addAttribute("error", "Email ou mot de passe incorrect");
            return "login";
        }
    }

    // 3. Déconnexion (Logout)
    @GetMapping("/logout")
    public String logout(HttpSession session) {
        session.invalidate(); // Détruit la session
        return "redirect:/login";
    }
}