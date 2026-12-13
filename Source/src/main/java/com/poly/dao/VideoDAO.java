package com.poly.dao;

import com.poly.entity.Video;
import com.poly.util.XJpa;
import jakarta.persistence.EntityManager;
import jakarta.persistence.EntityTransaction;
import jakarta.persistence.TypedQuery;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

/**
 * DAO thao tác dữ liệu bảng Video.
 */
public class VideoDAO extends AbstractDAO<Video, String> {

    public VideoDAO() {
        super(Video.class);
    }

    public List<Video> findActiveByViewsDesc(int page, int pageSize, String keyword) {
        EntityManager em = XJpa.getEntityManager();
        try {
            boolean hasKeyword = keyword != null && !keyword.trim().isEmpty();
            String jpql = hasKeyword
                    ? "SELECT v FROM Video v WHERE v.active = true AND LOWER(v.title) LIKE LOWER(:kw) ORDER BY v.views DESC, v.id ASC"
                    : "SELECT v FROM Video v WHERE v.active = true ORDER BY v.views DESC, v.id ASC";
            TypedQuery<Video> query = em.createQuery(jpql, Video.class);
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

    public long countActive(String keyword) {
        EntityManager em = XJpa.getEntityManager();
        try {
            boolean hasKeyword = keyword != null && !keyword.trim().isEmpty();
            String jpql = hasKeyword
                    ? "SELECT COUNT(v) FROM Video v WHERE v.active = true AND LOWER(v.title) LIKE LOWER(:kw)"
                    : "SELECT COUNT(v) FROM Video v WHERE v.active = true";
            TypedQuery<Long> query = em.createQuery(jpql, Long.class);
            if (hasKeyword) {
                query.setParameter("kw", "%" + keyword.trim() + "%");
            }
            return query.getSingleResult();
        } finally {
            em.close();
        }
    }

    public List<Video> findByPage(int page, int pageSize) {
        return findByPage(page, pageSize, null);
    }

    public List<Video> findByPage(int page, int pageSize, String keyword) {
        EntityManager em = XJpa.getEntityManager();
        try {
            boolean hasKeyword = keyword != null && !keyword.trim().isEmpty();
            String jpql = hasKeyword
                    ? "SELECT v FROM Video v WHERE LOWER(v.id) LIKE LOWER(:kw) OR LOWER(v.title) LIKE LOWER(:kw) ORDER BY v.views DESC, v.id ASC"
                    : "SELECT v FROM Video v ORDER BY v.views DESC, v.id ASC";
            TypedQuery<Video> query = em.createQuery(jpql, Video.class);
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
                    ? "SELECT COUNT(v) FROM Video v WHERE LOWER(v.id) LIKE LOWER(:kw) OR LOWER(v.title) LIKE LOWER(:kw)"
                    : "SELECT COUNT(v) FROM Video v";
            TypedQuery<Long> query = em.createQuery(jpql, Long.class);
            if (hasKeyword) {
                query.setParameter("kw", "%" + keyword.trim() + "%");
            }
            return query.getSingleResult();
        } finally {
            em.close();
        }
    }

    public void incrementViews(String videoId) {
        EntityManager em = XJpa.getEntityManager();
        EntityTransaction tx = em.getTransaction();
        try {
            tx.begin();
            Video v = em.find(Video.class, videoId);
            if (v != null) {
                v.setViews(v.getViews() + 1);
                em.merge(v);
            }
            tx.commit();
        } catch (RuntimeException e) {
            if (tx.isActive()) {
                tx.rollback();
            }
            throw e;
        } finally {
            em.close();
        }
    }

    /**
     * Lấy danh sách video theo đúng thứ tự ID lưu trong Cookie (video vừa xem ở đầu).
     */
    public List<Video> findByIdsPreserveOrder(List<String> ids) {
        List<Video> result = new ArrayList<>();
        if (ids == null || ids.isEmpty()) {
            return result;
        }
        EntityManager em = XJpa.getEntityManager();
        try {
            TypedQuery<Video> query = em.createQuery(
                    "SELECT v FROM Video v WHERE v.id IN :ids AND v.active = true", Video.class);
            query.setParameter("ids", ids);
            Map<String, Video> map = new HashMap<>();
            for (Video v : query.getResultList()) {
                map.put(v.getId(), v);
            }
            for (String id : ids) {
                Video v = map.get(id);
                if (v != null) {
                    result.add(v);
                }
            }
            return result;
        } finally {
            em.close();
        }
    }
}
