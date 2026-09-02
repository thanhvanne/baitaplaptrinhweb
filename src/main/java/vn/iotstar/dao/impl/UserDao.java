package vn.iotstar.dao.impl;

import jakarta.persistence.EntityManager;
import jakarta.persistence.EntityTransaction;
import jakarta.persistence.NoResultException;
import jakarta.persistence.TypedQuery;

import vn.iotstar.config.JpaConfig;
import vn.iotstar.dao.IUserDao;
import vn.iotstar.entity.User;

public class UserDao implements IUserDao {

    @Override
    public void insert(User user) {

        EntityManager em = JpaConfig.getEntityManager();
        EntityTransaction trans = em.getTransaction();

        try {
            trans.begin();
            em.persist(user);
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
    public void update(User user) {

        EntityManager em = JpaConfig.getEntityManager();
        EntityTransaction trans = em.getTransaction();

        try {
            trans.begin();
            em.merge(user);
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
    public User findByUsername(String username) {

        EntityManager em = JpaConfig.getEntityManager();

        try {

            TypedQuery<User> query = em.createQuery(
                    "SELECT u FROM User u WHERE u.username = :username",
                    User.class
            );

            query.setParameter("username", username);

            return query.getSingleResult();

        } catch (NoResultException e) {
            return null;

        } finally {
            em.close();
        }
    }

    @Override
    public User findByEmail(String email) {

        EntityManager em = JpaConfig.getEntityManager();

        try {

            TypedQuery<User> query = em.createQuery(
                    "SELECT u FROM User u WHERE u.email = :email",
                    User.class
            );

            query.setParameter("email", email);

            return query.getSingleResult();

        } catch (NoResultException e) {
            return null;

        } finally {
            em.close();
        }
    }
}