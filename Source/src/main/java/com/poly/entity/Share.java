package com.poly.entity;

import jakarta.persistence.*;
import java.util.Date;

/**
 * Thực thể ánh xạ bảng Share (Lưu lịch sử chia sẻ video qua email).
 */
@Entity
@Table(name = "Share")
public class Share {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "Id")
    private Long id;

    @ManyToOne(fetch = FetchType.EAGER)
    @JoinColumn(name = "UserId", nullable = false)
    private User user;

    @ManyToOne(fetch = FetchType.EAGER)
    @JoinColumn(name = "VideoId", nullable = false)
    private Video video;

    @Column(name = "Emails", columnDefinition = "NVARCHAR(MAX)", nullable = false)
    private String emails;

    @Temporal(TemporalType.DATE)
    @Column(name = "ShareDate", nullable = false)
    private Date shareDate = new Date();

    public Share() {}

    public Share(User user, Video video, String emails, Date shareDate) {
        this.user = user;
        this.video = video;
        this.emails = emails;
        this.shareDate = shareDate;
    }

    public Long getId() { return id; }
    public void setId(Long id) { this.id = id; }

    public User getUser() { return user; }
    public void setUser(User user) { this.user = user; }

    public Video getVideo() { return video; }
    public void setVideo(Video video) { this.video = video; }

    public String getEmails() { return emails; }
    public void setEmails(String emails) { this.emails = emails; }

    public Date getShareDate() { return shareDate; }
    public void setShareDate(Date shareDate) { this.shareDate = shareDate; }
}
