package com.poly.dao;

import com.poly.entity.Favorite;
import com.poly.entity.FavoriteReport;
import com.poly.entity.User;
import com.poly.entity.Video;
import com.poly.util.XJpa;
import jakarta.persistence.EntityManager;
import jakarta.persistence.EntityTransaction;
import jakarta.persistence.TypedQuery;
import java.util.Date;
import java.util.HashMap;
import java.util.HashSet;
import java.util.List;
import java.util.Map;
import java.util.Set;

/**
 * DAO thao tác dữ liệu bảng Favorite và các truy vấn thống kê yêu thích.
 */
public class FavoriteDAO extends AbstractDAO<Favorite, Long> {

    public FavoriteDAO() {
        super(Favorite.class);
    }

    public List<Favorite> findByUserId(String userId) {
        EntityManager em = XJpa.getEntityManager();
        try {
            String jpql = "SELECT f FROM Favorite f JOIN FETCH f.video WHERE f.user.id = :uid AND f.video.active = true ORDER BY f.likeDate DESC, f.id DESC";
            TypedQuery<Favorite> query = em.createQuery(jpql, Favorite.class);
            query.setParameter("uid", userId);
            return query.getResultList();
        } finally {
            em.close();
        }
    }

    public Set<String> findFavoriteVideoIdsByUser(String userId) {
        EntityManager em = XJpa.getEntityManager();
        try {
            String jpql = "SELECT f.video.id FROM Favorite f WHERE f.user.id = :uid";
            TypedQuery<String> query = em.createQuery(jpql, String.class);
            query.setParameter("uid", userId);
            return new HashSet<>(query.getResultList());
        } finally {
            em.close();
        }
    }

    public Favorite findByUserAndVideo(String userId, String videoId) {
        EntityManager em = XJpa.getEntityManager();
        try {
            String jpql = "SELECT f FROM Favorite f WHERE f.user.id = :uid AND f.video.id = :vid";
            TypedQuery<Favorite> query = em.createQuery(jpql, Favorite.class);
            query.setParameter("uid", userId);
            query.setParameter("vid", videoId);
            List<Favorite> list = query.getResultList();
            return list.isEmpty() ? null : list.get(0);
        } finally {
            em.close();
        }
    }

    /**
     * Đảo trạng thái Like/Unlike. Trả về true nếu sau thao tác là Đã thích, false nếu Đã bỏ thích.
     */
    public boolean toggleLike(String userId, String videoId) {
        EntityManager em = XJpa.getEntityManager();
        EntityTransaction tx = em.getTransaction();
        try {
            tx.begin();
            TypedQuery<Favorite> query = em.createQuery(
                    "SELECT f FROM Favorite f WHERE f.user.id = :uid AND f.video.id = :vid", Favorite.class);
            query.setParameter("uid", userId);
            query.setParameter("vid", videoId);
            List<Favorite> existing = query.getResultList();
            boolean liked;
            if (existing.isEmpty()) {
                User user = em.find(User.class, userId);
                Video video = em.find(Video.class, videoId);
                if (user == null || video == null || !video.isActive()) {
                    throw new IllegalArgumentException("User không tồn tại hoặc tiểu phẩm không khả dụng.");
                }
                Favorite fav = new Favorite(user, video, new Date());
                em.persist(fav);
                liked = true;
            } else {
                em.remove(existing.get(0));
                liked = false;
            }
            tx.commit();
            return liked;
        } catch (RuntimeException e) {
            if (tx.isActive()) {
                tx.rollback();
            }
            throw e;
        } finally {
            em.close();
        }
    }

    public List<FavoriteReport> getFavoriteReport() {
        EntityManager em = XJpa.getEntityManager();
        try {
            String jpql = "SELECT new com.poly.entity.FavoriteReport(f.video.id, f.video.title, COUNT(f), MAX(f.likeDate), MIN(f.likeDate)) "
                    + "FROM Favorite f GROUP BY f.video.id, f.video.title ORDER BY COUNT(f) DESC";
            return em.createQuery(jpql, FavoriteReport.class).getResultList();
        } finally {
            em.close();
        }
    }

    public List<Video> findVideosWithFavorites() {
        EntityManager em = XJpa.getEntityManager();
        try {
            String jpql = "SELECT v FROM Video v WHERE EXISTS (SELECT 1 FROM Favorite f WHERE f.video.id = v.id) ORDER BY v.title ASC";
            return em.createQuery(jpql, Video.class).getResultList();
        } finally {
            em.close();
        }
    }

    public List<Favorite> findFavoritesByVideoId(String videoId) {
        EntityManager em = XJpa.getEntityManager();
        try {
            String jpql = "SELECT f FROM Favorite f JOIN FETCH f.user JOIN FETCH f.video WHERE f.video.id = :vid ORDER BY f.likeDate DESC, f.id DESC";
            return em.createQuery(jpql, Favorite.class)
                    .setParameter("vid", videoId)
                    .getResultList();
        } finally {
            em.close();
        }
    }

    public List<Favorite> findAllFavorites() {
        EntityManager em = XJpa.getEntityManager();
        try {
            String jpql = "SELECT f FROM Favorite f JOIN FETCH f.user JOIN FETCH f.video ORDER BY f.likeDate DESC, f.id DESC";
            return em.createQuery(jpql, Favorite.class).getResultList();
        } finally {
            em.close();
        }
    }

    public long countAll() {
        EntityManager em = XJpa.getEntityManager();
        try {
            return em.createQuery("SELECT COUNT(f) FROM Favorite f", Long.class).getSingleResult();
        } finally {
            em.close();
        }
    }

    public long countByVideoId(String videoId) {
        EntityManager em = XJpa.getEntityManager();
        try {
            return em.createQuery("SELECT COUNT(f) FROM Favorite f WHERE f.video.id = :vid", Long.class)
                    .setParameter("vid", videoId)
                    .getSingleResult();
        } finally {
            em.close();
        }
    }

    public Map<String, Long> countFavoritesByVideoMap() {
        EntityManager em = XJpa.getEntityManager();
        try {
            List<Object[]> rows = em.createQuery(
                    "SELECT f.video.id, COUNT(f) FROM Favorite f GROUP BY f.video.id", Object[].class)
                    .getResultList();
            Map<String, Long> result = new HashMap<>();
            for (Object[] row : rows) {
                result.put((String) row[0], (Long) row[1]);
            }
            return result;
        } finally {
            em.close();
        }
    }

    public Map<String, Long> countFavoritesByUserMap() {
        EntityManager em = XJpa.getEntityManager();
        try {
            List<Object[]> rows = em.createQuery(
                    "SELECT f.user.id, COUNT(f) FROM Favorite f GROUP BY f.user.id", Object[].class)
                    .getResultList();
            Map<String, Long> result = new HashMap<>();
            for (Object[] row : rows) {
                result.put((String) row[0], (Long) row[1]);
            }
            return result;
        } finally {
            em.close();
        }
    }
}
