# BỘ MÃ SƠ ĐỒ XUẤT HÌNH ẢNH BÁO CÁO (`BaoCao.doc`)
> **Cách xuất ảnh nền trắng sắc nét trên `https://mermaid.live`:**
> 1. Mở `https://mermaid.live`.
> 2. Ở thanh công cụ trên cùng, chuyển giao diện sang **Sáng (Light)** *(biểu tượng Mặt trời)* nếu trình duyệt đang bật nền tối.
> 3. Copy **toàn bộ phần bên trong** mỗi khung code dưới đây (bao gồm cả dòng `%%{init: ...}%%`) dán vào ô **Code** bên trái.
> 4. Bấm **Actions → PNG** (hoặc **Copy image**) rồi dán thẳng vào vị trí tương ứng trong file `BaoCao.doc`.

---

## HÌNH 1. SƠ ĐỒ USE CASE (PHẦN 1 - Y1)

```mermaid
%%{init: {'theme': 'base', 'themeVariables': {'background': '#ffffff', 'primaryColor': '#eff6ff', 'primaryBorderColor': '#1d4ed8', 'primaryTextColor': '#0f172a', 'lineColor': '#334155', 'fontFamily': 'Arial'}}}%%
flowchart LR
    Guest["Khách (Guest)"]
    User["Người dùng (User)"]
    Admin["Quản trị viên (Administrator)"]

    User -->|"Kế thừa"| Guest
    Admin -->|"Kế thừa"| User

    subgraph KH["CHỨC NĂNG KHÁCH HÀNG"]
        UC1(["Liệt kê video (6/trang)"])
        UC2(["Xem chi tiết video & Lịch sử xem"])
        UC3(["Tìm kiếm tiểu phẩm"])
        UC4(["Đăng nhập / Đăng ký / Quên mật khẩu"])
        UC5(["Like / Unlike tiểu phẩm (Ajax)"])
        UC6(["Chia sẻ tiểu phẩm qua Email"])
        UC7(["Xem danh sách yêu thích"])
        UC8(["Đổi mật khẩu / Cập nhật hồ sơ / Đăng xuất"])
    end

    subgraph QT["CHỨC NĂNG QUẢN TRỊ"]
        UC9(["Quản lý Video (Xem, Thêm, Sửa, Xóa)"])
        UC10(["Quản lý User (Xem, Sửa, Xóa)"])
        UC11(["Báo cáo - Thống kê (3 tab)"])
    end

    Guest --- UC1
    Guest --- UC2
    Guest --- UC3
    Guest --- UC4

    User --- UC5
    User --- UC6
    User --- UC7
    User --- UC8

    Admin --- UC9
    Admin --- UC10
    Admin --- UC11
```

---

## HÌNH 2. SƠ ĐỒ ERD - QUAN HỆ THỰC THỂ (PHẦN 1 - Y1)

```mermaid
%%{init: {'theme': 'base', 'themeVariables': {'background': '#ffffff', 'primaryColor': '#f8fafc', 'primaryBorderColor': '#334155', 'primaryTextColor': '#0f172a', 'lineColor': '#334155', 'attributeBackgroundColorOdd': '#ffffff', 'attributeBackgroundColorEven': '#f1f5f9', 'fontFamily': 'Arial'}}}%%
erDiagram
    User ||--o{ Favorite : "yêu thích (1-N)"
    Video ||--o{ Favorite : "được thích (1-N)"
    User ||--o{ Share : "chia sẻ (1-N)"
    Video ||--o{ Share : "được chia sẻ (1-N)"

    User {
        NVARCHAR Id PK "Tên đăng nhập"
        NVARCHAR Password "Mật khẩu"
        NVARCHAR Email UK "Email duy nhất"
        NVARCHAR Fullname "Họ và tên"
        BIT Admin "Vai trò (1:Admin, 0:User)"
    }
    Video {
        NVARCHAR Id PK "YouTube Video ID"
        NVARCHAR Title "Tiêu đề tiểu phẩm"
        NVARCHAR Poster "Ảnh đại diện"
        INT Views "Số lượt xem"
        NVARCHAR Description "Mô tả"
        BIT Active "Trạng thái hiển thị"
    }
    Favorite {
        BIGINT Id PK "Tự tăng"
        NVARCHAR UserId FK "Khóa ngoại User"
        NVARCHAR VideoId FK "Khóa ngoại Video"
        DATE LikeDate "Ngày thích"
    }
    Share {
        BIGINT Id PK "Tự tăng"
        NVARCHAR UserId FK "Khóa ngoại User"
        NVARCHAR VideoId FK "Khóa ngoại Video"
        NVARCHAR Emails "Danh sách email nhận"
        DATE ShareDate "Ngày gửi"
    }
```

---

## HÌNH 3. CLASS DIAGRAM NHÓM 1 - ENTITY VÀ DAO (PHẦN 3 - Y3)

```mermaid
%%{init: {'theme': 'base', 'themeVariables': {'background': '#ffffff', 'primaryColor': '#f8fafc', 'primaryBorderColor': '#1e3a8a', 'primaryTextColor': '#0f172a', 'lineColor': '#334155', 'fontFamily': 'Arial'}}}%%
classDiagram
    direction TB
    class AbstractDAO~T, ID~ {
        <<abstract>>
        -Class~T~ entityClass
        +findById(ID) T
        +findAll() List~T~
        +create(T) T
        +update(T) T
        +deleteById(ID) void
    }
    class UserDAO {
        +findByEmail(String) User
        +findByPage(int, int) List~User~
        +countAll() long
    }
    class VideoDAO {
        +findActiveByViewsDesc(int, int, String) List~Video~
        +countActive(String) long
        +findByPage(int, int) List~Video~
        +countAll() long
        +incrementViews(String) void
        +findByIdsPreserveOrder(List~String~) List~Video~
    }
    class FavoriteDAO {
        +findByUserId(String) List~Favorite~
        +findFavoriteVideoIdsByUser(String) Set~String~
        +toggleLike(String, String) boolean
        +getFavoriteReport() List~FavoriteReport~
        +findVideosWithFavorites() List~Video~
        +findFavoritesByVideoId(String) List~Favorite~
    }
    class ShareDAO {
        +findVideosWithShares() List~Video~
        +findSharesByVideoId(String) List~Share~
    }

    class User {
        <<Entity>>
        -String id
        -String password
        -String email
        -String fullname
        -boolean admin
        +getId() String
        +getFullname() String
        +isAdmin() boolean
    }
    class Video {
        <<Entity>>
        -String id
        -String title
        -String poster
        -int views
        -String description
        -boolean active
        +getResolvedPoster() String
    }
    class Favorite {
        <<Entity>>
        -Long id
        -User user
        -Video video
        -Date likeDate
    }
    class Share {
        <<Entity>>
        -Long id
        -User user
        -Video video
        -String emails
        -Date shareDate
    }
    class FavoriteReport {
        <<DTO>>
        -String videoId
        -String videoTitle
        -Long favoriteCount
        -Date newestDate
        -Date oldestDate
    }

    AbstractDAO <|-- UserDAO : extends
    AbstractDAO <|-- VideoDAO : extends
    AbstractDAO <|-- FavoriteDAO : extends
    AbstractDAO <|-- ShareDAO : extends

    UserDAO ..> User : use
    VideoDAO ..> Video : use
    FavoriteDAO ..> Favorite : use
    FavoriteDAO ..> FavoriteReport : use
    ShareDAO ..> Share : use
    User "1" --> "*" Favorite : favorites
    Video "1" --> "*" Favorite : favorites
    User "1" --> "*" Share : shares
    Video "1" --> "*" Share : shares
```

---

## HÌNH 4. CLASS DIAGRAM NHÓM 2 - SERVLET, FILTER, DAO, UTILITY VÀ JSP (PHẦN 3 - Y3)

```mermaid
%%{init: {'theme': 'base', 'themeVariables': {'background': '#ffffff', 'primaryColor': '#f8fafc', 'primaryBorderColor': '#1e3a8a', 'primaryTextColor': '#0f172a', 'lineColor': '#334155', 'fontFamily': 'Arial'}}}%%
classDiagram
    direction TB
    class HttpServlet {
        <<abstract>>
        #doGet(req, resp) void
        #doPost(req, resp) void
    }
    class Filter {
        <<interface>>
        +doFilter(req, resp, chain) void
    }

    class EncodingFilter {
        +doFilter(req, resp, chain) void
    }
    class AuthFilter {
        +doFilter(req, resp, chain) void
    }

    class HomeServlet {
        -VideoDAO videoDAO
        -FavoriteDAO favoriteDAO
        +doGet(req, resp) void
    }
    class DetailServlet {
        -VideoDAO videoDAO
        -FavoriteDAO favoriteDAO
        +doGet(req, resp) void
    }
    class FavoritesServlet {
        -FavoriteDAO favoriteDAO
        +doGet(req, resp) void
    }
    class LikeApiServlet {
        -FavoriteDAO favoriteDAO
        +doPost(req, resp) void
    }
    class ShareServlet {
        -VideoDAO videoDAO
        -ShareDAO shareDAO
        +doGet(req, resp) void
        +doPost(req, resp) void
    }
    class AccountServlet {
        -UserDAO userDAO
        +doGet(req, resp) void
        +doPost(req, resp) void
    }
    class AdminVideoServlet {
        -VideoDAO videoDAO
        +doGet(req, resp) void
        +doPost(req, resp) void
    }
    class AdminUserServlet {
        -UserDAO userDAO
        +doGet(req, resp) void
        +doPost(req, resp) void
    }
    class AdminReportServlet {
        -FavoriteDAO favoriteDAO
        -ShareDAO shareDAO
        +doGet(req, resp) void
    }

    class UtilityLayer {
        <<Utility>>
        +getEntityManager() EntityManager
        +getCookie(req, name) String
        +addCookie(resp, name, val, hrs) void
        +sendMail(to, subject, body) boolean
        +isValidEmail(email) boolean
    }
    class CustomerJSP {
        <<JSP Views>>
        +layout.jsp
        +home.jsp
        +detail.jsp
        +favorites.jsp
        +share.jsp
        +login.jsp
        +register.jsp
        +change-password.jsp
        +edit-profile.jsp
    }
    class AdminJSP {
        <<JSP Views>>
        +admin/layout.jsp
        +videos.jsp
        +users.jsp
        +reports.jsp
    }

    Filter <|.. EncodingFilter : implements
    Filter <|.. AuthFilter : implements

    HttpServlet <|-- HomeServlet : extends
    HttpServlet <|-- DetailServlet : extends
    HttpServlet <|-- FavoritesServlet : extends
    HttpServlet <|-- LikeApiServlet : extends
    HttpServlet <|-- ShareServlet : extends
    HttpServlet <|-- AccountServlet : extends
    HttpServlet <|-- AdminVideoServlet : extends
    HttpServlet <|-- AdminUserServlet : extends
    HttpServlet <|-- AdminReportServlet : extends

    HomeServlet ..> CustomerJSP : forward
    DetailServlet ..> CustomerJSP : forward
    FavoritesServlet ..> CustomerJSP : forward
    ShareServlet ..> CustomerJSP : forward
    AccountServlet ..> CustomerJSP : forward
    AdminVideoServlet ..> AdminJSP : forward
    AdminUserServlet ..> AdminJSP : forward
    AdminReportServlet ..> AdminJSP : forward

    DetailServlet ..> UtilityLayer : use
    ShareServlet ..> UtilityLayer : use
    AccountServlet ..> UtilityLayer : use
    AdminVideoServlet ..> UtilityLayer : use
    AdminUserServlet ..> UtilityLayer : use
```
