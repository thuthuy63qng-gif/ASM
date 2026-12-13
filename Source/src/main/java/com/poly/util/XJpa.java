package com.poly.util;

import jakarta.persistence.EntityManager;
import jakarta.persistence.EntityManagerFactory;
import jakarta.persistence.Persistence;
import java.util.HashMap;
import java.util.Map;

/**
 * Tiện ích quản lý EntityManagerFactory duy nhất (Singleton) cho JPA.
 */
public final class XJpa {

    private static EntityManagerFactory factory;

    private XJpa() {}

    public static synchronized EntityManagerFactory getFactory() {
        if (factory == null || !factory.isOpen()) {
            Map<String, Object> properties = new HashMap<>();
            String dbPassword = System.getenv("POLYOE_DB_PASSWORD");
            if (dbPassword != null && !dbPassword.isBlank()) {
                properties.put("jakarta.persistence.jdbc.password", dbPassword);
            }
            factory = Persistence.createEntityManagerFactory("PolyOE", properties);
        }
        return factory;
    }

    public static EntityManager getEntityManager() {
        return getFactory().createEntityManager();
    }

    public static synchronized void shutdown() {
        if (factory != null && factory.isOpen()) {
            factory.close();
        }
    }
}
