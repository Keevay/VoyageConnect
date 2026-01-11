package com.voyageconnect.dao;

import com.voyageconnect.model.Role;
import org.hibernate.SessionFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Repository;

@Repository
public class RoleDaoImpl implements RoleDao {

    @Autowired
    private SessionFactory sessionFactory;

    @Override
    public Role findByName(String name) {
        try {
            return sessionFactory.getCurrentSession()
                    .createQuery("FROM Role r WHERE r.name = :name", Role.class)
                    .setParameter("name", name)
                    .uniqueResult();
        } catch (Exception e) {
            return null; // Retourne null si le rôle n'est pas trouvé
        }
    }
}