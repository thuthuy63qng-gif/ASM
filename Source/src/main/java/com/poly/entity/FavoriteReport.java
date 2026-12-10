package com.poly.entity;

import java.util.Date;

/**
 * DTO chứa kết quả thống kê số lượt yêu thích của từng tiểu phẩm (Tab Favorites trong Reports).
 */
public class FavoriteReport {

    private String videoId;
    private String videoTitle;
    private Long favoriteCount;
    private Date newestDate;
    private Date oldestDate;

    public FavoriteReport() {}

    public FavoriteReport(String videoId, String videoTitle, Long favoriteCount, Date newestDate, Date oldestDate) {
        this.videoId = videoId;
        this.videoTitle = videoTitle;
        this.favoriteCount = favoriteCount;
        this.newestDate = newestDate;
        this.oldestDate = oldestDate;
    }

    public String getVideoId() { return videoId; }
    public void setVideoId(String videoId) { this.videoId = videoId; }

    public String getVideoTitle() { return videoTitle; }
    public void setVideoTitle(String videoTitle) { this.videoTitle = videoTitle; }

    public Long getFavoriteCount() { return favoriteCount; }
    public void setFavoriteCount(Long favoriteCount) { this.favoriteCount = favoriteCount; }

    public Date getNewestDate() { return newestDate; }
    public void setNewestDate(Date newestDate) { this.newestDate = newestDate; }

    public Date getOldestDate() { return oldestDate; }
    public void setOldestDate(Date oldestDate) { this.oldestDate = oldestDate; }
}
