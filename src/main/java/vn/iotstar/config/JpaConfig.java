package vn.iotstar.config;

import jakarta.persistence.EntityManager;
import jakarta.persistence.EntityManagerFactory;
import jakarta.persistence.Persistence;

public class JpaConfig {

    private static final EntityManagerFactory factory =
            Persistence.createEntityManagerFactory("jpa-hibernate-mysql");

    private JpaConfig() {
    }

    public static EntityManager getEntityManager() {
        return factory.createEntityManager();
    }
}