package com.voyageconnect.config;

import org.springframework.web.servlet.support.AbstractAnnotationConfigDispatcherServletInitializer;

public class AppInitializer extends AbstractAnnotationConfigDispatcherServletInitializer {

    @Override
    protected Class<?>[] getRootConfigClasses() {
        // Charge la config de la base de données (Hibernate)
        return new Class[] { HibernateConfig.class };
    }

    @Override
    protected Class<?>[] getServletConfigClasses() {
        // Charge la config du Web (Vues, Contrôleurs)
        return new Class[] { WebConfig.class };
    }

    @Override
    protected String[] getServletMappings() {
        // Indique que Spring gère toutes les URL qui commencent par "/"
        return new String[] { "/" };
    }
}