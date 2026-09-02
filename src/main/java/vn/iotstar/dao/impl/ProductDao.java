package vn.iotstar.dao.impl;

import java.util.List;

import jakarta.persistence.*;

import vn.iotstar.config.JpaConfig;
import vn.iotstar.dao.IProductDao;
import vn.iotstar.entity.Product;

public class ProductDao implements IProductDao {

    @Override
    public void insert(Product product) {
        execute(product, true);
    }

    @Override
    public void update(Product product) {
        execute(product, false);
    }

    private void execute(
            Product product,
            boolean insert) {

        EntityManager em =
                JpaConfig.getEntityManager();

        EntityTransaction trans =
                em.getTransaction();

        try {

            trans.begin();

            if (insert) {
                em.persist(product);
            } else {
                em.merge(product);
            }

            trans.commit();

        } catch (RuntimeException e) {

            if (trans.isActive()) {
                trans.rollback();
            }

            throw e;

        } finally {
            em.close();
        }
    }

    @Override
    public void delete(int id) {

        EntityManager em =
                JpaConfig.getEntityManager();

        EntityTransaction trans =
                em.getTransaction();

        try {

            trans.begin();

            Product product =
                    em.find(Product.class, id);

            if (product != null) {
                em.remove(product);
            }

            trans.commit();

        } catch (RuntimeException e) {

            if (trans.isActive()) {
                trans.rollback();
            }

            throw e;

        } finally {
            em.close();
        }
    }

    @Override
    public Product findById(int id) {

        EntityManager em =
                JpaConfig.getEntityManager();

        try {
            return em.find(Product.class, id);

        } finally {
            em.close();
        }
    }

    @Override
    public List<Product> findAll() {

        EntityManager em =
                JpaConfig.getEntityManager();

        try {

            return em.createNamedQuery(
                    "Product.findAll",
                    Product.class
            ).getResultList();

        } finally {
            em.close();
        }
    }

    @Override
    public List<Product> findAll(
            int page,
            int pageSize) {

        EntityManager em =
                JpaConfig.getEntityManager();

        try {

            return em.createQuery(
                            "SELECT p FROM Product p "
                                    + "WHERE p.status = 1 "
                                    + "ORDER BY p.createdDate DESC",
                            Product.class
                    )
                    .setFirstResult(
                            (page - 1) * pageSize
                    )
                    .setMaxResults(pageSize)
                    .getResultList();

        } finally {
            em.close();
        }
    }

    @Override
    public List<Product> findNewest(
            int limit) {

        EntityManager em =
                JpaConfig.getEntityManager();

        try {

            return em.createQuery(
                            "SELECT p FROM Product p "
                                    + "WHERE p.status = 1 "
                                    + "ORDER BY p.createdDate DESC",
                            Product.class
                    )
                    .setMaxResults(limit)
                    .getResultList();

        } finally {
            em.close();
        }
    }

    @Override
    public int count() {

        EntityManager em =
                JpaConfig.getEntityManager();

        try {

            Long total =
                    em.createQuery(
                                    "SELECT COUNT(p) "
                                            + "FROM Product p "
                                            + "WHERE p.status = 1",
                                    Long.class
                            )
                            .getSingleResult();

            return total.intValue();

        } finally {
            em.close();
        }
    }
}