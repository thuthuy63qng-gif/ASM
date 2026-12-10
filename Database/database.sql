-- ============================================================================
-- DỰ ÁN: WEBSITE GIỚI THIỆU TIỂU PHẨM HÀI - ONLINE ENTERTAINMENT (OE)
-- HỆ QUẢN TRỊ CSDL: MICROSOFT SQL SERVER 2022
-- CƠ SỞ DỮ LIỆU: PolyOE
-- ============================================================================

SET NOCOUNT ON;
GO

IF DB_ID(N'PolyOE') IS NULL
BEGIN
    CREATE DATABASE PolyOE;
END
GO

USE PolyOE;
GO

-- ----------------------------------------------------------------------------
-- 1. DỌN DẸP ĐỐI TƯỢNG CŨ NẾU TỒN TẠI (ĐỂ CHẠY LẠI AN TOÀN)
-- ----------------------------------------------------------------------------
IF OBJECT_ID(N'dbo.sp_GetFavoriteStats', N'P') IS NOT NULL DROP PROCEDURE dbo.sp_GetFavoriteStats;
IF OBJECT_ID(N'dbo.vw_FavoriteSummary', N'V') IS NOT NULL DROP VIEW dbo.vw_FavoriteSummary;
IF OBJECT_ID(N'dbo.Share', N'U') IS NOT NULL DROP TABLE dbo.Share;
IF OBJECT_ID(N'dbo.Favorite', N'U') IS NOT NULL DROP TABLE dbo.Favorite;
IF OBJECT_ID(N'dbo.Video', N'U') IS NOT NULL DROP TABLE dbo.Video;
IF OBJECT_ID(N'dbo.[User]', N'U') IS NOT NULL DROP TABLE dbo.[User];
GO

-- ----------------------------------------------------------------------------
-- 2. TẠO CẤU TRÚC 4 BẢNG CHÍNH + RÀNG BUỘC TOÀN VẸN
-- ----------------------------------------------------------------------------

-- Bảng tài khoản người dùng & nhân viên quản trị
CREATE TABLE [User] (
    Id        NVARCHAR(50)  NOT NULL,
    Password  NVARCHAR(255) NOT NULL,
    Email     NVARCHAR(255) NOT NULL,
    Fullname  NVARCHAR(100) NOT NULL,
    Admin     BIT           NOT NULL CONSTRAINT DF_User_Admin DEFAULT (0),

    CONSTRAINT PK_User PRIMARY KEY CLUSTERED (Id),
    CONSTRAINT UQ_User_Email UNIQUE (Email),
    CONSTRAINT CK_User_IdLen CHECK (LEN(LTRIM(RTRIM(Id))) >= 3),
    CONSTRAINT CK_User_EmailFormat CHECK (Email LIKE '%_@_%._%')
);
GO

-- Bảng danh mục tiểu phẩm hài (Id dùng mã video YouTube)
CREATE TABLE Video (
    Id          NVARCHAR(50)   NOT NULL,
    Title       NVARCHAR(200)  NOT NULL,
    Poster      NVARCHAR(500)  NULL,
    Views       INT            NOT NULL CONSTRAINT DF_Video_Views DEFAULT (0),
    Description NVARCHAR(MAX)  NULL,
    Active      BIT            NOT NULL CONSTRAINT DF_Video_Active DEFAULT (1),

    CONSTRAINT PK_Video PRIMARY KEY CLUSTERED (Id),
    CONSTRAINT CK_Video_ViewsNonNegative CHECK (Views >= 0)
);
GO

-- Bảng lưu tiểu phẩm yêu thích của từng người dùng
CREATE TABLE Favorite (
    Id       BIGINT IDENTITY(1,1) NOT NULL,
    UserId   NVARCHAR(50)         NOT NULL,
    VideoId  NVARCHAR(50)         NOT NULL,
    LikeDate DATE                 NOT NULL CONSTRAINT DF_Favorite_LikeDate DEFAULT (CAST(GETDATE() AS DATE)),

    CONSTRAINT PK_Favorite PRIMARY KEY CLUSTERED (Id),
    CONSTRAINT FK_Favorite_User  FOREIGN KEY (UserId)  REFERENCES [User](Id) ON DELETE CASCADE,
    CONSTRAINT FK_Favorite_Video FOREIGN KEY (VideoId) REFERENCES Video(Id)  ON DELETE CASCADE,
    CONSTRAINT UQ_Favorite_UserVideo UNIQUE (UserId, VideoId)
);
GO

-- Bảng lưu lịch sử chia sẻ tiểu phẩm qua email
CREATE TABLE Share (
    Id        BIGINT IDENTITY(1,1) NOT NULL,
    UserId    NVARCHAR(50)         NOT NULL,
    VideoId   NVARCHAR(50)         NOT NULL,
    Emails    NVARCHAR(MAX)        NOT NULL,
    ShareDate DATE                 NOT NULL CONSTRAINT DF_Share_ShareDate DEFAULT (CAST(GETDATE() AS DATE)),

    CONSTRAINT PK_Share PRIMARY KEY CLUSTERED (Id),
    CONSTRAINT FK_Share_User  FOREIGN KEY (UserId)  REFERENCES [User](Id) ON DELETE CASCADE,
    CONSTRAINT FK_Share_Video FOREIGN KEY (VideoId) REFERENCES Video(Id)  ON DELETE CASCADE
);
GO

-- ----------------------------------------------------------------------------
-- 3. CHỈ MỤC (INDEX) TỐI ƯU HIỆU NĂNG TRUY VẤN & PHÂN TRANG
-- ----------------------------------------------------------------------------
CREATE NONCLUSTERED INDEX IX_Video_Active_Views
    ON Video (Active, Views DESC) INCLUDE (Title, Poster);

CREATE NONCLUSTERED INDEX IX_Favorite_UserId
    ON Favorite (UserId, LikeDate DESC);

CREATE NONCLUSTERED INDEX IX_Favorite_VideoId
    ON Favorite (VideoId, LikeDate DESC);

CREATE NONCLUSTERED INDEX IX_Share_VideoId
    ON Share (VideoId, ShareDate DESC);
GO

-- ----------------------------------------------------------------------------
-- 4. VIEW & STORED PROCEDURE HỖ TRỢ BÁO CÁO THỐNG KÊ
-- ----------------------------------------------------------------------------
CREATE VIEW vw_FavoriteSummary AS
SELECT
    v.Id          AS VideoId,
    v.Title       AS VideoTitle,
    COUNT(f.Id)   AS FavoriteCount,
    MAX(f.LikeDate) AS LatestDate,
    MIN(f.LikeDate) AS OldestDate
FROM Video v
INNER JOIN Favorite f ON v.Id = f.VideoId
GROUP BY v.Id, v.Title;
GO

CREATE PROCEDURE sp_GetFavoriteStats
AS
BEGIN
    SET NOCOUNT ON;
    SELECT VideoId, VideoTitle, FavoriteCount, LatestDate, OldestDate
    FROM vw_FavoriteSummary
    ORDER BY FavoriteCount DESC, VideoTitle ASC;
END;
GO

-- ----------------------------------------------------------------------------
-- 5. DỮ LIỆU MẪU HOÀN TOÀN MỚI (14 USERS, 15 VIDEOS, FAVORITES, SHARES)
-- ----------------------------------------------------------------------------
INSERT INTO [User] (Id, Password, Email, Fullname, Admin) VALUES
(N'quantri',   N'123456', N'quantri@oecomedy.vn',  N'Lê Minh Quân',      1),
(N'nhipt',     N'123456', N'nhipt@oecomedy.vn',    N'Phạm Thảo Nhi',     1),
(N'khoapn',    N'123456', N'khoapn@gmail.com',     N'Phạm Nhật Khoa',    0),
(N'linhdtm',   N'123456', N'linhdtm@gmail.com',    N'Đặng Thị Mỹ Linh',  0),
(N'tuananh',   N'123456', N'tuananh@gmail.com',    N'Bùi Tuấn Anh',      0),
(N'vynguyen',  N'123456', N'vynguyen@gmail.com',   N'Nguyễn Khánh Vy',   0),
(N'namphong',  N'123456', N'namphong@gmail.com',   N'Trần Nam Phong',    0),
(N'chaule',    N'123456', N'chaule@gmail.com',     N'Lê Bảo Châu',       0),
(N'duongtran', N'123456', N'duongtran@gmail.com',  N'Trần Hải Dương',    0),
(N'hienvo',    N'123456', N'hienvo@gmail.com',     N'Võ Thu Hiền',       0),
(N'phucbui',   N'123456', N'phucbui@gmail.com',    N'Bùi Hoàng Phúc',    0),
(N'ngochuynh', N'123456', N'ngochuynh@gmail.com',  N'Huỳnh Bảo Ngọc',    0),
(N'sonha',     N'123456', N'sonha@gmail.com',      N'Hà Thanh Sơn',      0),
(N'baokhanh',  N'123456', N'baokhanh@gmail.com',   N'Đinh Bảo Khánh',    0);
GO

INSERT INTO Video (Id, Title, Poster, Views, Description, Active) VALUES
(N'M7lc1UVf-VE', N'Gala Khai Xuân - Đón Khách Quý Doanh Nghiệp',
 N'https://img.youtube.com/vi/M7lc1UVf-VE/hqdefault.jpg', 2480,
 N'Tiểu phẩm mở màn sân khấu Gala thường niên với những màn đối đáp dí dỏm dành cho khách mời doanh nghiệp.', 1),

(N'aqz-KE-bpKQ', N'Siêu Thị Bất Ổn - Khách Hàng Là Thượng Đế',
 N'https://img.youtube.com/vi/aqz-KE-bpKQ/hqdefault.jpg', 2150,
 N'Những tình huống tréo ngoe giữa nhân viên bán hàng nhiệt tình quá mức và vị khách khó tính.', 1),

(N'ScMzIvxBSi4', N'Lớp Học Diễn Xuất Cấp Tốc Cho Sếp',
 N'https://img.youtube.com/vi/ScMzIvxBSi4/hqdefault.jpg', 1890,
 N'Khi giám đốc quyết định tự đóng tiểu phẩm tri ân nhân viên và cái kết cười ra nước mắt.', 1),

(N'ysz5S6PUM-U', N'Táo Quân Công Sở - Chuyện Báo Cáo Cuối Năm',
 N'https://img.youtube.com/vi/ysz5S6PUM-U/hqdefault.jpg', 1640,
 N'Tổng kết một năm làm việc đầy biến động qua lăng kính hài hước, châm biếm nhẹ nhàng.', 1),

(N'LXb3EKWsInQ', N'Chuyến Xe Bão Táp Ngày Hội Thao',
 N'https://img.youtube.com/vi/LXb3EKWsInQ/hqdefault.jpg', 1420,
 N'Hành trình đi dã ngoại của cả phòng ban gặp đủ sự cố dở khóc dở cười dọc đường.', 1),

(N'tgbNymZ7vqY', N'Ban Nhạc Bất Đắc Dĩ Tại Tiệc Gala',
 N'https://img.youtube.com/vi/tgbNymZ7vqY/hqdefault.jpg', 1290,
 N'Khi ban nhạc chính kẹt xe và nhóm nhân viên văn phòng phải lên sân khấu chữa cháy.', 1),

(N'C0DPdy98e4c', N'Cuộc Họp Chiến Lược Không Hồi Kết',
 N'https://img.youtube.com/vi/C0DPdy98e4c/hqdefault.jpg', 1105,
 N'Bàn tròn ý tưởng kéo dài xuyên trưa vì ai cũng muốn bảo vệ sáng kiến độc lạ của mình.', 1),

(N'YE7VzlLtp-4', N'Đại Náo Khu Vườn Sự Kiện Ngoài Trời',
 N'https://img.youtube.com/vi/YE7VzlLtp-4/hqdefault.jpg', 940,
 N'Tiểu phẩm hài hình thể sôi động, phù hợp khuấy động không khí đầu giờ cho hội nghị.', 1),

(N'hY7m5jjJ9mM', N'Trợ Lý Bốn Chân Và Cái Kết Bất Ngờ',
 N'https://img.youtube.com/vi/hY7m5jjJ9mM/hqdefault.jpg', 830,
 N'Những khoảnh khắc hài hước khi mang thú cưng đi làm ngày thứ Sáu vui vẻ.', 1),

(N'2Vv-BfVoq4g', N'Màn Cầu Hôn Nhầm Kịch Bản Trên Sân Khấu',
 N'https://img.youtube.com/vi/2Vv-BfVoq4g/hqdefault.jpg', 720,
 N'Tiểu phẩm tình huống lãng mạn pha hài hước trong đêm tiệc kỷ niệm thành lập công ty.', 1),

(N'fJ9rUzIMcZQ', N'Liên Khúc Kịch Ngắn Đêm Hội Ngộ',
 N'https://img.youtube.com/vi/fJ9rUzIMcZQ/hqdefault.jpg', 615,
 N'Tuyển tập các trích đoạn hài ngắn 5 phút được nhiều đối tác đặt diễn nhiều nhất.', 1),

(N'kXYiU_JCYtU', N'Cuộc Đua Chạy Deadline Cuối Quý',
 N'https://img.youtube.com/vi/kXYiU_JCYtU/hqdefault.jpg', 530,
 N'Nỗi lòng dân văn phòng mỗi dịp chốt số liệu cuối quý được tái hiện cực duyên dáng.', 1),

(N'YQHsXMglC9A', N'Lời Chào Tái Ngộ Sau Mười Năm Xa Cách',
 N'https://img.youtube.com/vi/YQHsXMglC9A/hqdefault.jpg', 410,
 N'Cuộc gặp gỡ bất ngờ giữa hai người bạn học cũ nay trở thành đối tác làm ăn.', 1),

(N'jfKfPfyJRdk', N'Quán Cà Phê Ý Tưởng Đêm Khuya',
 N'https://img.youtube.com/vi/jfKfPfyJRdk/hqdefault.jpg', 295,
 N'Câu chuyện hài nhẹ nhàng tại quán cà phê quen thuộc của nhóm biên kịch trẻ.', 1),

(N'3JZ_D3ELwOQ', N'Hậu Trường Tập Kịch Đêm Gala (Đang Biên Tập)',
 N'https://img.youtube.com/vi/3JZ_D3ELwOQ/hqdefault.jpg', 85,
 N'Bản dựng thử nội bộ, tạm ẩn trên trang chủ để hoàn thiện âm thanh trước khi công chiếu.', 0);
GO

INSERT INTO Favorite (UserId, VideoId, LikeDate) VALUES
(N'khoapn',    N'M7lc1UVf-VE', '2026-09-12'),
(N'khoapn',    N'aqz-KE-bpKQ', '2026-09-18'),
(N'khoapn',    N'ScMzIvxBSi4', '2026-10-02'),
(N'linhdtm',   N'M7lc1UVf-VE', '2026-09-25'),
(N'linhdtm',   N'ysz5S6PUM-U', '2026-10-11'),
(N'tuananh',   N'M7lc1UVf-VE', '2026-10-14'),
(N'tuananh',   N'LXb3EKWsInQ', '2026-10-20'),
(N'vynguyen',  N'aqz-KE-bpKQ', '2026-10-22'),
(N'namphong',  N'tgbNymZ7vqY', '2026-11-01'),
(N'chaule',    N'M7lc1UVf-VE', '2026-11-05'),
(N'duongtran', N'ScMzIvxBSi4', '2026-11-10'),
(N'hienvo',    N'ysz5S6PUM-U', '2026-11-18');
GO

INSERT INTO Share (UserId, VideoId, Emails, ShareDate) VALUES
(N'khoapn',    N'M7lc1UVf-VE', N'sukien@doitac.vn; nhansu@congty.vn', '2026-10-05'),
(N'linhdtm',   N'aqz-KE-bpKQ', N'minhthu@gmail.com',                   '2026-10-19'),
(N'tuananh',   N'M7lc1UVf-VE', N'truyen.thong@oecomedy.vn',            '2026-11-03'),
(N'vynguyen',  N'ScMzIvxBSi4', N'hoangnam@gmail.com; anhthu@gmail.com','2026-11-15'),
(N'namphong',  N'tgbNymZ7vqY', N'ban.to.chuc@event.vn',                '2026-11-24');
GO

-- Kiểm tra nhanh dữ liệu vừa khởi tạo
EXEC sp_GetFavoriteStats;
GO
