<div align="center">

# SmartClass AI

**Hệ thống Lớp học số tích hợp Trí tuệ nhân tạo**

*Nghiên cứu, thiết kế và phát triển nền tảng quản lý học tập hợp nhất: lớp học phần, phòng học trực tuyến WebRTC, điểm danh đa phương thức và Trợ lý học tập AI theo giáo trình (RAG).*

![Next.js](https://img.shields.io/badge/Next.js-15-0F766E?style=flat-square&logo=nextdotjs&logoColor=white)
![React](https://img.shields.io/badge/React-19-0F766E?style=flat-square&logo=react&logoColor=white)
![NestJS](https://img.shields.io/badge/NestJS-10-0F766E?style=flat-square&logo=nestjs&logoColor=white)
![PostgreSQL](https://img.shields.io/badge/PostgreSQL-16%20%2B%20pgvector-0F766E?style=flat-square&logo=postgresql&logoColor=white)
![Prisma](https://img.shields.io/badge/Prisma-6-0F766E?style=flat-square&logo=prisma&logoColor=white)
![LiveKit](https://img.shields.io/badge/LiveKit-WebRTC%20SFU-0F766E?style=flat-square)
![Tests](https://img.shields.io/badge/Jest%20%26%20Supertest-165%2F165%20passed-15803D?style=flat-square)

</div>

---

## Thông tin đồ án

| Mục | Thông tin |
|---|---|
| **Đề tài** | Nghiên cứu, thiết kế và phát triển hệ thống lớp học số tích hợp trí tuệ nhân tạo SmartClass AI |
| **Đơn vị** | Trường Đại học Nguyễn Trãi — Khoa Công nghệ thông tin & Chuyển đổi số |
| **Giảng viên hướng dẫn** | ThS. Phạm Thị Hương |
| **Sinh viên thực hiện** | Nguyễn Quang Tâm |
| **Mã sinh viên / Lớp** | `2310900093` — `K23CNT1` (Khóa 2023–2027) |

---

## Phân hệ chức năng chính

Hệ thống hợp nhất toàn bộ quy trình giảng dạy tín chỉ vào một cơ sở dữ liệu duy nhất gồm **37 bảng PostgreSQL (pgvector)**, **17 mô-đun API NestJS** và **18 trang giao diện Next.js**:

| Phân hệ | Tính năng cốt lõi |
|---|---|
| **1. Xác thực & Phân quyền** | Đăng nhập JWT + Refresh Token xoay vòng (HttpOnly Cookie), băm mật khẩu Argon2id, kiểm soát truy cập RBAC/ABAC bằng CASL chống lỗ hổng IDOR trên toàn bộ endpoint. |
| **2. Quản lý Học vụ & Lớp học phần** | Quản lý năm học, học kỳ, môn học, lớp hành chính, mở lớp học phần, ghi danh bằng danh sách/mã mời, thời khóa biểu phát hiện xung đột, bảng tin và kho học liệu theo phiên bản. |
| **3. Phòng học trực tuyến & Điểm danh** | Phòng học video/audio WebRTC tích hợp trực tiếp qua LiveKit SFU; điểm danh đa phương thức gồm Webhook tự động theo thời lượng hiện diện, mã PIN 6 chữ số có thời hạn và nhận diện khuôn mặt cục bộ 128 chiều (`@vladmandic/face-api`) hỗ trợ tự điểm danh lẫn Camera lớp học. |
| **4. Bài tập, Kiểm tra & Sổ điểm GPA** | Giao và nộp bài tập đính kèm tệp, luyện tập & thi thử trắc nghiệm tính giờ, sổ điểm trọng số quy đổi tự động GPA hệ 10 / hệ 4 / điểm chữ và đồng bộ điểm tự động. |
| **5. Trợ lý học tập AI (RAG)** | Lập chỉ mục học liệu vector 768 chiều trên `pgvector` (chỉ mục HNSW), bắt buộc lọc quyền theo lớp trước truy hồi (**Pre-filtering**), trả lời kèm trích dẫn tên tài liệu và số trang, chọn 3 mức độ giải thích, từ chối suy đoán ngoài giáo trình. Mọi đề thi hoặc nhận xét do AI gợi ý đều lưu ở bảng `ban_nhap_ai` chờ giảng viên duyệt (**Human-in-the-loop**). |
| **6. Bảng điều khiển & Quản trị** | Bảng điều khiển đa vai trò (Quản trị viên, Ban giám hiệu, Giáo vụ, Giảng viên, Sinh viên, Phụ huynh) dùng bộ nhớ đệm Redis, theo dõi hạn mức token AI, báo lỗi/đóng góp và tùy biến cấu hình hệ thống. |

---

## Kiến trúc hệ thống

```mermaid
flowchart TB
  subgraph Client["Tầng Giao diện (apps/web)"]
    Web["Next.js 15 + React 19 + Tailwind CSS\nFace-API 128D cục bộ · LiveKit Client"]
  end

  subgraph Shared["Gói dùng chung (packages/chung)"]
    Zod["Zod Schemas · TypeScript Types · CASL Subjects"]
  end

  subgraph Server["Tầng Ứng dụng (apps/api — NestJS 10)"]
    Guard["AuthGuard · CaslAbilityGuard · ZodPipe"]
    Service["17 Mô-đun Nghiệp vụ (Controller → Service → Repository)"]
  end

  subgraph Infra["Tầng Hạ tầng & Dịch vụ ngoài"]
    PG[("PostgreSQL 16 + pgvector\n37 bảng · Vector 768D & 128D")]
    Redis[("Redis 7\nCache · Rate Limit")]
    MinIO[("MinIO S3\nLưu trữ tệp")]
    LiveKit["LiveKit SFU\nWebRTC + Webhook"]
    LLM["Google Gemini / LLM API\nRAG & Embedding"]
  end

  Web -->|REST API /api/v1| Guard --> Service
  Web -.->|WebRTC| LiveKit
  Web -.-> Zod
  Service -.-> Zod
  Service --> PG
  Service --> Redis
  Service --> MinIO
  Service <-->|Token & Webhook| LiveKit
  Service -->|Pre-filtered Context| LLM
```

---

## Cấu trúc Monorepo

```text
K23CNT1-NguyenQuangTam-DoAnTotNghiep/
├── apps/
│   ├── api/                 # Backend NestJS 10 (17 mô-đun, Prisma 6, Jest/Supertest)
│   │   ├── prisma/          # Lược đồ CSDL (37 bảng, 18 Enum) & dữ liệu mẫu (seed.ts)
│   │   └── src/
│   │       ├── cot-loi/     # Guard, Pipe, Exception Filter, tiện ích tệp tải lên
│   │       ├── mo-dun/      # 17 mô-đun nghiệp vụ (Controller → Service → Repository)
│   │       └── phan-quyen/  # CASL Ability Factory (RBAC/ABAC)
│   └── web/                 # Frontend Next.js 15 App Router (18 trang, Warm Minimal)
│       ├── public/models/   # Trọng số mô hình nhận diện khuôn mặt @vladmandic/face-api
│       └── src/
│           ├── app/         # Trang chủ, Xác thực và nhóm (bang-dieu-khien)
│           ├── thanh-phan/  # Modal Portal, Bảng điều khiển, Hội thoại khuôn mặt
│           └── tien-ich/    # API client, nhận diện khuôn mặt, cài đặt hệ thống
├── packages/
│   └── chung/               # Lược đồ Zod, hằng số trạng thái, kiểu dữ liệu dùng chung
├── docker-compose.yml       # Hạ tầng PostgreSQL pgvector, Redis, MinIO, LiveKit
├── turbo.json               # Điều phối build / typecheck / test song song
└── .env.example             # Mẫu biến môi trường
```

---

## Cài đặt và khởi chạy cục bộ

### Yêu cầu môi trường
- **Node.js** `>= 20.0.0`
- **pnpm** `>= 9.0.0` (khuyến nghị `10.5.2`)
- **Docker** & **Docker Compose**

### Các bước thực hiện

```bash
# 1. Sao chép cấu hình môi trường
cp .env.example .env

# 2. Khởi chạy hạ tầng (PostgreSQL pgvector, Redis, MinIO, LiveKit)
pnpm ha-tang:bat

# 3. Cài đặt gói phụ thuộc và biên dịch gói dùng chung
pnpm install
pnpm --filter @lms/chung build

# 4. Sinh Prisma Client, khởi tạo CSDL và nạp dữ liệu mẫu
pnpm prisma:sinh
pnpm --filter @lms/api exec prisma migrate deploy
pnpm --filter @lms/api prisma:gieo-mam

# 5. Khởi chạy đồng thời Backend API (:4000) và Frontend Web (:3000)
pnpm --filter @lms/api dev
pnpm --filter @lms/web dev:watch
```

### Danh sách cổng dịch vụ

| Dịch vụ | Địa chỉ mặc định | Mô tả |
|---|---|---|
| **Frontend Web** | `http://localhost:3000` | Giao diện ứng dụng Next.js 15 |
| **Backend API** | `http://localhost:4000/api/v1` | REST API NestJS 10 |
| **Swagger OpenAPI** | `http://localhost:4000/api/tai-lieu` | Tài liệu API tương tác |
| **PostgreSQL (pgvector)** | `localhost:5432` | CSDL quan hệ + tìm kiếm vector |
| **Redis** | `localhost:6379` | Bộ nhớ đệm & giới hạn tần suất |
| **MinIO Console** | `http://localhost:9001` | Lưu trữ đối tượng tương thích S3 |
| **LiveKit SFU** | `ws://localhost:7880` | Máy chủ phòng học trực tuyến WebRTC |

### Tài khoản mẫu (sau khi chạy `prisma:gieo-mam`)

| Vai trò | Email | Mật khẩu |
|---|---|---|
| **Quản trị viên** | `admin@lms.edu.vn` | `MatKhau@123` |
| **Ban giám hiệu** | `bangiamhieu@lms.edu.vn` | `MatKhau@123` |
| **Giáo vụ** | `giaovu@lms.edu.vn` | `MatKhau@123` |
| **Giảng viên** | `giaovien1@lms.edu.vn` | `MatKhau@123` |
| **Sinh viên** | `hocsinh1@lms.edu.vn` | `MatKhau@123` |
| **Phụ huynh** | `phuhuynh1@lms.edu.vn` | `MatKhau@123` |

---

## Kiểm thử và kiểm tra chất lượng

```bash
# Kiểm tra kiểu dữ liệu TypeScript toàn Monorepo
pnpm typecheck

# Chạy toàn bộ 23 test suites (165 ca kiểm thử Jest & Supertest)
pnpm --filter @lms/api test

# Kiểm tra định dạng mã nguồn
pnpm kiem-tra-dinh-dang
```

---

## Giấy phép

Mã nguồn phục vụ mục đích học tập và bảo vệ Đồ án Tốt nghiệp Đại học ngành Công nghệ thông tin — Trường Đại học Nguyễn Trãi (2026).
