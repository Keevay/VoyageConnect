package com.voyageconnect.dao;

import com.voyageconnect.model.Role;

public interface RoleDao {
    Role findByName(String name);
}