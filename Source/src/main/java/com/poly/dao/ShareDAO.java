package com.poly.dao;

import com.poly.entity.Share;
import com.poly.entity.Video;
import com.poly.util.XJpa;
import jakarta.persistence.EntityManager;
import java.util.List;

/**
 * DAO thao tác dữ liệu bảng Share và truy vấn lọc người gửi/nhận.
 */
public class ShareDAO extends AbstractDAO<Share, Long> {

    public ShareDAO() {
        super(Share.class);
    }

    public List<Video> findVideosWithShares() {
        EntityManager em = XJpa.getEntityManager();
        try {
            String jpql = "SELECT DISTINCT s.video FROM Share s ORDER BY s.video.title ASC";
            return em.createQuery(jpql, Video.class).getResultList();
        } finally {
            em.close();
        }
    }

    public List<Share> findSharesByVideoId(String videoId) {
        EntityManager em = XJpa.getEntityManager();
        try {
            String jpql = "SELECT s FROM Share s JOIN FETCH s.user WHERE s.video.id = :vid ORDER BY s.shareDate DESC, s.id DESC";
            return em.createQuery(jpql, Share.class)
                    .setParameter("vid", videoId)
                    .getResultList();
        } finally {
            em.close();
        }
    }
}
