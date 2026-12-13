package com.poly.dao;

import com.poly.entity.User;
import com.poly.util.XJpa;
import jakarta.persistence.EntityManager;
import jakarta.persistence.TypedQuery;
import java.util.List;

/**
 * DAO thao tác dữ liệu bảng [User].
 */
public class UserDAO extends AbstractDAO<User, String> {

    public UserDAO() {
        super(User.class);
    }

    public User findByEmail(String email) {
        EntityManager em = XJpa.getEntityManager();
        try {
            String jpql = "SELECT u FROM User u WHERE LOWER(u.email) = LOWER(:email)";
            TypedQuery<User> query = em.createQuery(jpql, User.class);
            query.setParameter("email", email.trim());
            List<User> list = query.getResultList();
            return list.isEmpty() ? null : list.get(0);
        } finally {
            em.close();
        }
    }

    public List<User> findByPage(int page, int pageSize) {
        return findByPage(page, pageSize, null);
    }

    public List<User> findByPage(int page, int pageSize, String keyword) {
        EntityManager em = XJpa.getEntityManager();
        try {
            boolean hasKeyword = keyword != null && !keyword.trim().isEmpty();
            String jpql = hasKeyword
                    ? "SELECT u FROM User u WHERE LOWER(u.id) LIKE LOWER(:kw) OR LOWER(u.fullname) LIKE LOWER(:kw) OR LOWER(u.email) LIKE LOWER(:kw) ORDER BY u.admin DESC, u.id ASC"
                    : "SELECT u FROM User u ORDER BY u.admin DESC, u.id ASC";
            TypedQuery<User> query = em.createQuery(jpql, User.class);
            if (hasKeyword) {
                query.setParameter("kw", "%" + keyword.trim() + "%");
            }
            query.setFirstResult((page - 1) * pageSize);
            query.setMaxResults(pageSize);
            return query.getResultList();
        } finally {
            em.close();
        }
    }

    public long countAll() {
        return countAll(null);
    }

    public long countAll(String keyword) {
        EntityManager em = XJpa.getEntityManager();
        try {
            boolean hasKeyword = keyword != null && !keyword.trim().isEmpty();
            String jpql = hasKeyword
                    ? "SELECT COUNT(u) FROM User u WHERE LOWER(u.id) LIKE LOWER(:kw) OR LOWER(u.fullname) LIKE LOWER(:kw) OR LOWER(u.email) LIKE LOWER(:kw)"
                    : "SELECT COUNT(u) FROM User u";
            TypedQuery<Long> query = em.createQuery(jpql, Long.class);
            if (hasKeyword) {
                query.setParameter("kw", "%" + keyword.trim() + "%");
            }
            return query.getSingleResult();
        } finally {
            em.close();
        }
    }
}
