package com.voyageconnect.service;

import com.voyageconnect.model.User;
import java.util.List;

public interface UserService {
    void registerUser(User user);
    List<User> getAllUsers();
    User authenticate(String email, String password);
}