package com.voyageconnect.service;

import com.voyageconnect.dao.RoleDao;
import com.voyageconnect.dao.UserDao;
import com.voyageconnect.model.Role;
import com.voyageconnect.model.User;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.Collections;
import java.util.HashSet;
import java.util.List;

@Service // Indique à Spring que c'est un service métier
@Transactional // Spring gère automatiquement les transactions (commit/rollback) ici
public class UserServiceImpl implements UserService {

    @Autowired
    private UserDao userDao;

    @Autowired
    private RoleDao roleDao;

    @Override
    public void registerUser(User user) {
        Role clientRole = roleDao.findByName("ROLE_CLIENT");
        if (clientRole != null) {
            user.setRoles(new HashSet<>(Collections.singletonList(clientRole)));
        }
        userDao.save(user);
    }

    @Override
    public List<User> getAllUsers() {
        return userDao.findAll();
    }

    @Override
    public User authenticate(String email, String password) {
        User user = userDao.findByEmail(email);
        if (user != null && user.getPassword().equals(password)) {
            return user;
        }
        return null;
    }
}