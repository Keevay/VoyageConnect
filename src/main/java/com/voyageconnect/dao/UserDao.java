package com.voyageconnect.dao;

import com.voyageconnect.model.User;
import java.util.List;

public interface UserDao {
    void save(User user);
    User findById(int id);
    User findByEmail(String email);
    List<User> findAll();
}