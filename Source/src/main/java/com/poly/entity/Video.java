package com.poly.entity;

import com.fasterxml.jackson.annotation.JsonIgnore;
import jakarta.persistence.*;
import java.util.List;

/**
 * Thực thể ánh xạ bảng Video (Id tương ứng với YouTube Video ID).
 */
@Entity
@Table(name = "Video")
public class Video {

    @Id
    @Column(name = "Id", length = 50, nullable = false)
    private String id;

    @Column(name = "Title", length = 200, nullable = false)
    private String title;

    @Column(name = "Poster", length = 500)
    private String poster;

    @Column(name = "Views", nullable = false)
    private int views = 0;

    @Column(name = "Description", columnDefinition = "NVARCHAR(MAX)")
    private String description;

    @Column(name = "Active", nullable = false)
    private boolean active = true;

    @JsonIgnore
    @OneToMany(mappedBy = "video", cascade = CascadeType.ALL, fetch = FetchType.LAZY)
    private List<Favorite> favorites;

    @JsonIgnore
    @OneToMany(mappedBy = "video", cascade = CascadeType.ALL, fetch = FetchType.LAZY)
    private List<Share> shares;

    public Video() {}

    public Video(String id, String title, String poster, int views, String description, boolean active) {
        this.id = id;
        this.title = title;
        this.poster = poster;
        this.views = views;
        this.description = description;
        this.active = active;
    }

    /**
     * Trả về URL poster hợp lệ; nếu chưa nhập poster thì tự dùng thumbnail chuẩn của YouTube.
     */
    public String getResolvedPoster() {
        if (poster != null && !poster.trim().isEmpty()) {
            return poster.trim();
        }
        return "https://img.youtube.com/vi/" + id + "/hqdefault.jpg";
    }

    public String getId() { return id; }
    public void setId(String id) { this.id = id; }

    public String getTitle() { return title; }
    public void setTitle(String title) { this.title = title; }

    public String getPoster() { return poster; }
    public void setPoster(String poster) { this.poster = poster; }

    public int getViews() { return views; }
    public void setViews(int views) { this.views = views; }

    public String getDescription() { return description; }
    public void setDescription(String description) { this.description = description; }

    public boolean isActive() { return active; }
    public void setActive(boolean active) { this.active = active; }

    public List<Favorite> getFavorites() { return favorites; }
    public void setFavorites(List<Favorite> favorites) { this.favorites = favorites; }

    public List<Share> getShares() { return shares; }
    public void setShares(List<Share> shares) { this.shares = shares; }
}
