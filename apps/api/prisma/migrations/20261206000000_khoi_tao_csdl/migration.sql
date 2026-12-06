-- CreateSchema
CREATE SCHEMA IF NOT EXISTS "public";

-- CreateExtension
CREATE EXTENSION IF NOT EXISTS "vector";

-- CreateEnum
CREATE TYPE "vai_tro" AS ENUM ('QUAN_TRI_VIEN', 'BAN_GIAM_HIEU', 'GIAO_VU', 'GIAO_VIEN', 'HOC_SINH', 'PHU_HUYNH');

-- CreateEnum
CREATE TYPE "trang_thai_diem_danh" AS ENUM ('CO_MAT', 'VANG_CO_PHEP', 'VANG_KHONG_PHEP', 'DI_MUON');

-- CreateEnum
CREATE TYPE "phuong_thuc_diem_danh" AS ENUM ('THU_CONG', 'MA_PIN', 'TRUC_TUYEN', 'KHUON_MAT', 'DON_XIN_NGHI');

-- CreateEnum
CREATE TYPE "trang_thai_bai_nop" AS ENUM ('CHUA_NOP', 'DA_NOP', 'NOP_MUON', 'DA_CHAM', 'DA_TRA');

-- CreateEnum
CREATE TYPE "trang_thai_don_xin_nghi" AS ENUM ('CHO_DUYET', 'DA_DUYET', 'TU_CHOI');

-- CreateEnum
CREATE TYPE "loai_ban_nhap_ai" AS ENUM ('CAU_HOI', 'NHAN_XET', 'BAI_TAP', 'TOM_TAT');

-- CreateEnum
CREATE TYPE "trang_thai_ban_nhap_ai" AS ENUM ('CHO_DUYET', 'DA_DUYET', 'TU_CHOI');

-- CreateEnum
CREATE TYPE "trang_thai_buoi_hoc" AS ENUM ('CHUA_BAT_DAU', 'DANG_DIEN_RA', 'DA_KET_THUC', 'DA_HUY');

-- CreateEnum
CREATE TYPE "loai_tai_lieu" AS ENUM ('GIAO_TRINH', 'BAI_GIANG', 'SLIDE', 'TAI_LIEU_THAM_KHAO');

-- CreateEnum
CREATE TYPE "hinh_thuc_nop" AS ENUM ('TEP_TIN', 'VAN_BAN', 'LIEN_KET');

-- CreateEnum
CREATE TYPE "loai_cau_hoi" AS ENUM ('TRAC_NGHIEM_MOT_DAP_AN', 'TRAC_NGHIEM_NHIEU_DAP_AN', 'DUNG_SAI', 'TU_LUAN');

-- CreateEnum
CREATE TYPE "loai_thong_bao" AS ENUM ('HE_THONG', 'LOP_HOC', 'BAI_TAP', 'DIEM_SO', 'DIEM_DANH', 'NHAC_NHO');

-- CreateEnum
CREATE TYPE "loai_bao_loi_dong_gop" AS ENUM ('BAO_LOI', 'DONG_GOP_Y_KIEN', 'HO_TRO_KY_THUAT');

-- CreateEnum
CREATE TYPE "muc_do_uu_tien_bao_loi" AS ENUM ('THAP', 'TRUNG_BINH', 'CAO', 'KHAN_CAP');

-- CreateEnum
CREATE TYPE "trang_thai_bao_loi" AS ENUM ('CHO_TIEP_NHAN', 'DANG_XU_LY', 'DA_XU_LY', 'TU_CHOI');

-- CreateEnum
CREATE TYPE "che_do_kiem_tra" AS ENUM ('LUYEN_TAP', 'THI_THU');

-- CreateEnum
CREATE TYPE "trang_thai_bai_kiem_tra" AS ENUM ('BAN_NHAP', 'DANG_MO', 'DA_DONG');

-- CreateEnum
CREATE TYPE "trang_thai_luot_lam" AS ENUM ('DANG_LAM', 'DA_NOP', 'DA_CHAM');

-- CreateTable
CREATE TABLE "nguoi_dung" (
    "id" UUID NOT NULL,
    "email" VARCHAR(255) NOT NULL,
    "mat_khau" VARCHAR(255) NOT NULL,
    "ho_ten" VARCHAR(100) NOT NULL,
    "so_dien_thoai" VARCHAR(20),
    "anh_dai_dien" TEXT,
    "vai_tro" "vai_tro" NOT NULL DEFAULT 'HOC_SINH',
    "kich_hoat" BOOLEAN NOT NULL DEFAULT true,
    "ngay_tao" TIMESTAMPTZ(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "ngay_cap_nhat" TIMESTAMPTZ(6) NOT NULL,
    "ngay_xoa" TIMESTAMPTZ(6),

    CONSTRAINT "nguoi_dung_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "phien_dang_nhap" (
    "id" UUID NOT NULL,
    "id_nguoi_dung" UUID NOT NULL,
    "refresh_token_hash" VARCHAR(255) NOT NULL,
    "thong_tin_thiet_bi" VARCHAR(255),
    "dia_chi_ip" VARCHAR(45),
    "da_thu_hoi" BOOLEAN NOT NULL DEFAULT false,
    "het_han_luc" TIMESTAMPTZ(6) NOT NULL,
    "ngay_tao" TIMESTAMPTZ(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "ngay_cap_nhat" TIMESTAMPTZ(6) NOT NULL,

    CONSTRAINT "phien_dang_nhap_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "ho_so_hoc_sinh" (
    "id" UUID NOT NULL,
    "id_nguoi_dung" UUID NOT NULL,
    "ma_hoc_sinh" VARCHAR(50) NOT NULL,
    "id_lop_hanh_chinh" UUID,
    "ngay_sinh" DATE,
    "dia_chi" VARCHAR(255),
    "ngay_tao" TIMESTAMPTZ(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "ngay_cap_nhat" TIMESTAMPTZ(6) NOT NULL,

    CONSTRAINT "ho_so_hoc_sinh_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "ho_so_giao_vien" (
    "id" UUID NOT NULL,
    "id_nguoi_dung" UUID NOT NULL,
    "ma_giao_vien" VARCHAR(50) NOT NULL,
    "hoc_vi" VARCHAR(50),
    "chuyen_mon" VARCHAR(100),
    "ngay_tao" TIMESTAMPTZ(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "ngay_cap_nhat" TIMESTAMPTZ(6) NOT NULL,

    CONSTRAINT "ho_so_giao_vien_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "phu_huynh_hoc_sinh" (
    "id" UUID NOT NULL,
    "id_phu_huynh" UUID NOT NULL,
    "id_hoc_sinh" UUID NOT NULL,
    "moi_quan_he" VARCHAR(50) NOT NULL,
    "ngay_tao" TIMESTAMPTZ(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "phu_huynh_hoc_sinh_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "nam_hoc" (
    "id" UUID NOT NULL,
    "ten_nam_hoc" VARCHAR(50) NOT NULL,
    "hien_tai" BOOLEAN NOT NULL DEFAULT false,
    "ngay_tao" TIMESTAMPTZ(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "nam_hoc_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "hoc_ky" (
    "id" UUID NOT NULL,
    "id_nam_hoc" UUID NOT NULL,
    "ten_hoc_ky" VARCHAR(50) NOT NULL,
    "hien_tai" BOOLEAN NOT NULL DEFAULT false,
    "ngay_bat_dau" DATE NOT NULL,
    "ngay_ket_thuc" DATE NOT NULL,
    "ngay_tao" TIMESTAMPTZ(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "hoc_ky_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "mon_hoc" (
    "id" UUID NOT NULL,
    "ma_mon_hoc" VARCHAR(50) NOT NULL,
    "ten_mon_hoc" VARCHAR(100) NOT NULL,
    "so_tin_chi" INTEGER NOT NULL DEFAULT 3,
    "mo_ta" TEXT,
    "ngay_tao" TIMESTAMPTZ(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "mon_hoc_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "lop_hanh_chinh" (
    "id" UUID NOT NULL,
    "ma_lop" VARCHAR(50) NOT NULL,
    "ten_lop" VARCHAR(100) NOT NULL,
    "khoi_lop" INTEGER NOT NULL,
    "id_giao_vien_cn" UUID,
    "ngay_tao" TIMESTAMPTZ(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "lop_hanh_chinh_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "lop_hoc_phan" (
    "id" UUID NOT NULL,
    "ma_lop_hoc_phan" VARCHAR(50) NOT NULL,
    "ten_lop_hoc_phan" VARCHAR(100) NOT NULL,
    "id_mon_hoc" UUID NOT NULL,
    "id_hoc_ky" UUID NOT NULL,
    "id_giao_vien" UUID NOT NULL,
    "ma_tham_gia" VARCHAR(10) NOT NULL,
    "mo_ta" TEXT,
    "kich_hoat" BOOLEAN NOT NULL DEFAULT true,
    "ngay_tao" TIMESTAMPTZ(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "ngay_cap_nhat" TIMESTAMPTZ(6) NOT NULL,

    CONSTRAINT "lop_hoc_phan_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "ghi_danh" (
    "id" UUID NOT NULL,
    "id_lop_hoc_phan" UUID NOT NULL,
    "id_hoc_sinh" UUID NOT NULL,
    "ngay_ghi_danh" TIMESTAMPTZ(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "ghi_danh_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "thoi_khoa_bieu" (
    "id" UUID NOT NULL,
    "id_lop_hoc_phan" UUID NOT NULL,
    "thu_trong_tuan" INTEGER NOT NULL,
    "tiet_bat_dau" INTEGER NOT NULL,
    "so_tiet" INTEGER NOT NULL,
    "phong_hoc" VARCHAR(50),
    "ngay_tao" TIMESTAMPTZ(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "thoi_khoa_bieu_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "buoi_hoc" (
    "id" UUID NOT NULL,
    "id_lop_hoc_phan" UUID NOT NULL,
    "chu_de" VARCHAR(200) NOT NULL,
    "thoi_gian_bd" TIMESTAMPTZ(6) NOT NULL,
    "thoi_gian_kt" TIMESTAMPTZ(6) NOT NULL,
    "trang_thai" "trang_thai_buoi_hoc" NOT NULL DEFAULT 'CHUA_BAT_DAU',
    "ma_diem_danh" VARCHAR(10),
    "han_ma_diem_danh" TIMESTAMPTZ(6),
    "bat_diem_danh_khuon_mat" BOOLEAN NOT NULL DEFAULT false,
    "han_diem_danh_khuon_mat" TIMESTAMPTZ(6),
    "ngay_tao" TIMESTAMPTZ(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "buoi_hoc_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "phong_truc_tuyen" (
    "id" UUID NOT NULL,
    "id_lop_hoc_phan" UUID NOT NULL,
    "ten_phong" VARCHAR(100) NOT NULL,
    "dang_mo" BOOLEAN NOT NULL DEFAULT false,
    "mat_khau_phong" VARCHAR(50),
    "ngay_tao" TIMESTAMPTZ(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "phong_truc_tuyen_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "bai_dang" (
    "id" UUID NOT NULL,
    "id_lop_hoc_phan" UUID NOT NULL,
    "id_nguoi_dung" UUID NOT NULL,
    "noi_dung" TEXT NOT NULL,
    "ghim_dau_trang" BOOLEAN NOT NULL DEFAULT false,
    "ngay_tao" TIMESTAMPTZ(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "ngay_cap_nhat" TIMESTAMPTZ(6) NOT NULL,

    CONSTRAINT "bai_dang_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "binh_luan" (
    "id" UUID NOT NULL,
    "id_bai_dang" UUID NOT NULL,
    "id_nguoi_dung" UUID NOT NULL,
    "noi_dung" TEXT NOT NULL,
    "ngay_tao" TIMESTAMPTZ(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "ngay_cap_nhat" TIMESTAMPTZ(6) NOT NULL,

    CONSTRAINT "binh_luan_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "tai_lieu" (
    "id" UUID NOT NULL,
    "id_lop_hoc_phan" UUID NOT NULL,
    "tieu_de" VARCHAR(200) NOT NULL,
    "mo_ta" TEXT,
    "duong_dan_tep" TEXT NOT NULL,
    "loai_tai_lieu" "loai_tai_lieu" NOT NULL DEFAULT 'TAI_LIEU_THAM_KHAO',
    "kich_thuoc_tep" INTEGER NOT NULL,
    "ngay_tao" TIMESTAMPTZ(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "tai_lieu_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "bai_tap" (
    "id" UUID NOT NULL,
    "id_lop_hoc_phan" UUID NOT NULL,
    "tieu_de" VARCHAR(200) NOT NULL,
    "noi_dung" TEXT NOT NULL,
    "han_nop" TIMESTAMPTZ(6) NOT NULL,
    "diem_toi_da" DOUBLE PRECISION NOT NULL DEFAULT 10.0,
    "hinh_thuc_nop" "hinh_thuc_nop" NOT NULL DEFAULT 'TEP_TIN',
    "ngay_tao" TIMESTAMPTZ(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "ngay_cap_nhat" TIMESTAMPTZ(6) NOT NULL,

    CONSTRAINT "bai_tap_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "bai_nop" (
    "id" UUID NOT NULL,
    "id_bai_tap" UUID NOT NULL,
    "id_nguoi_dung" UUID NOT NULL,
    "noi_dung" TEXT,
    "duong_dan_tep" TEXT,
    "trang_thai" "trang_thai_bai_nop" NOT NULL DEFAULT 'DA_NOP',
    "diem_so" DOUBLE PRECISION,
    "nhan_xet" TEXT,
    "ngay_nop" TIMESTAMPTZ(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "ngay_cham" TIMESTAMPTZ(6),

    CONSTRAINT "bai_nop_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "bai_kiem_tra" (
    "id" UUID NOT NULL,
    "id_lop_hoc_phan" UUID NOT NULL,
    "tieu_de" VARCHAR(200) NOT NULL,
    "mo_ta" TEXT,
    "che_do" "che_do_kiem_tra" NOT NULL DEFAULT 'LUYEN_TAP',
    "trang_thai" "trang_thai_bai_kiem_tra" NOT NULL DEFAULT 'DANG_MO',
    "thoi_gian_lam_phut" INTEGER NOT NULL DEFAULT 30,
    "so_luot_toi_da" INTEGER NOT NULL DEFAULT 3,
    "diem_toi_da" DOUBLE PRECISION NOT NULL DEFAULT 10.0,
    "tron_cau_hoi" BOOLEAN NOT NULL DEFAULT true,
    "hien_dap_an_ngay" BOOLEAN NOT NULL DEFAULT true,
    "han_ket_thuc" TIMESTAMPTZ(6),
    "ngay_tao" TIMESTAMPTZ(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "ngay_cap_nhat" TIMESTAMPTZ(6) NOT NULL,

    CONSTRAINT "bai_kiem_tra_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "cau_hoi" (
    "id" UUID NOT NULL,
    "id_bai_kiem_tra" UUID NOT NULL,
    "thu_tu" INTEGER NOT NULL DEFAULT 1,
    "noi_dung" TEXT NOT NULL,
    "loai_cau_hoi" "loai_cau_hoi" NOT NULL DEFAULT 'TRAC_NGHIEM_MOT_DAP_AN',
    "cac_phuong_an" JSONB NOT NULL,
    "dap_an_dung" VARCHAR(100) NOT NULL,
    "giai_thich" TEXT,
    "diem_cau" DOUBLE PRECISION NOT NULL DEFAULT 1.0,
    "ngay_tao" TIMESTAMPTZ(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "cau_hoi_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "luot_lam_bai" (
    "id" UUID NOT NULL,
    "id_bai_kiem_tra" UUID NOT NULL,
    "id_hoc_sinh" UUID NOT NULL,
    "lan_thu" INTEGER NOT NULL DEFAULT 1,
    "trang_thai" "trang_thai_luot_lam" NOT NULL DEFAULT 'DA_CHAM',
    "chi_tiet_tra_loi" JSONB NOT NULL,
    "so_cau_dung" INTEGER NOT NULL DEFAULT 0,
    "tong_so_cau" INTEGER NOT NULL DEFAULT 0,
    "diem_so" DOUBLE PRECISION NOT NULL DEFAULT 0.0,
    "nhan_xet_ai" TEXT,
    "thoi_gian_bat_dau" TIMESTAMPTZ(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "thoi_gian_nop" TIMESTAMPTZ(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "thoi_luong_giay" INTEGER NOT NULL DEFAULT 0,

    CONSTRAINT "luot_lam_bai_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "ban_ghi_diem_danh" (
    "id" UUID NOT NULL,
    "id_buoi_hoc" UUID NOT NULL,
    "id_hoc_sinh" UUID NOT NULL,
    "trang_thai" "trang_thai_diem_danh" NOT NULL DEFAULT 'CO_MAT',
    "phuong_thuc" "phuong_thuc_diem_danh" NOT NULL DEFAULT 'THU_CONG',
    "do_tin_cay" DOUBLE PRECISION,
    "ghi_chu" VARCHAR(255),
    "ngay_diem_danh" TIMESTAMPTZ(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "ban_ghi_diem_danh_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "du_lieu_khuon_mat" (
    "id" UUID NOT NULL,
    "id_nguoi_dung" UUID NOT NULL,
    "vector_dac_trung" JSONB NOT NULL,
    "vector_nhung" vector(128),
    "so_mau_chup" INTEGER NOT NULL DEFAULT 3,
    "diem_chat_luong" DOUBLE PRECISION,
    "kich_hoat" BOOLEAN NOT NULL DEFAULT true,
    "ngay_dang_ky" TIMESTAMPTZ(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "ngay_cap_nhat" TIMESTAMPTZ(6) NOT NULL,

    CONSTRAINT "du_lieu_khuon_mat_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "nhat_ky_tham_gia" (
    "id" UUID NOT NULL,
    "id_buoi_hoc" UUID NOT NULL,
    "id_nguoi_dung" UUID NOT NULL,
    "thoi_gian_vao" TIMESTAMPTZ(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "thoi_gian_ra" TIMESTAMPTZ(6),
    "thoi_luong_giay" INTEGER,

    CONSTRAINT "nhat_ky_tham_gia_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "don_xin_nghi" (
    "id" UUID NOT NULL,
    "id_buoi_hoc" UUID NOT NULL,
    "id_nguoi_dung" UUID NOT NULL,
    "ly_do" TEXT NOT NULL,
    "minh_chung" TEXT,
    "trang_thai" "trang_thai_don_xin_nghi" NOT NULL DEFAULT 'CHO_DUYET',
    "phan_hoi" VARCHAR(255),
    "ngay_tao" TIMESTAMPTZ(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "don_xin_nghi_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "cot_diem" (
    "id" UUID NOT NULL,
    "id_lop_hoc_phan" UUID NOT NULL,
    "ten_cot_diem" VARCHAR(100) NOT NULL,
    "he_so" DOUBLE PRECISION NOT NULL DEFAULT 1.0,
    "ngay_tao" TIMESTAMPTZ(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "cot_diem_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "diem_so" (
    "id" UUID NOT NULL,
    "id_cot_diem" UUID NOT NULL,
    "id_hoc_sinh" UUID NOT NULL,
    "gia_tri" DOUBLE PRECISION NOT NULL,
    "ghi_chu" VARCHAR(255),
    "ngay_tao" TIMESTAMPTZ(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "diem_so_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "phien_tro_ly" (
    "id" UUID NOT NULL,
    "id_nguoi_dung" UUID NOT NULL,
    "tieu_de" VARCHAR(200) NOT NULL,
    "ngay_tao" TIMESTAMPTZ(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "phien_tro_ly_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "tin_nhan_tro_ly" (
    "id" UUID NOT NULL,
    "id_phien" UUID NOT NULL,
    "vai_tro" VARCHAR(20) NOT NULL,
    "noi_dung" TEXT NOT NULL,
    "trich_dan" JSONB,
    "ngay_tao" TIMESTAMPTZ(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "tin_nhan_tro_ly_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "doan_tai_lieu" (
    "id" UUID NOT NULL,
    "id_tai_lieu" UUID NOT NULL,
    "id_lop_hoc_phan" UUID NOT NULL,
    "so_thu_tu" INTEGER NOT NULL,
    "noi_dung" TEXT NOT NULL,
    "vector_nhung" vector,
    "ngay_tao" TIMESTAMPTZ(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "doan_tai_lieu_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "ban_nhap_ai" (
    "id" UUID NOT NULL,
    "id_lop_hoc_phan" UUID NOT NULL,
    "id_giao_vien" UUID NOT NULL,
    "loai_ban_nhap" "loai_ban_nhap_ai" NOT NULL,
    "tieu_de" VARCHAR(200) NOT NULL,
    "du_lieu_json" JSONB NOT NULL,
    "trang_thai" "trang_thai_ban_nhap_ai" NOT NULL DEFAULT 'CHO_DUYET',
    "ngay_tao" TIMESTAMPTZ(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "ban_nhap_ai_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "nhat_ky_su_dung_ai" (
    "id" UUID NOT NULL,
    "id_nguoi_dung" UUID NOT NULL,
    "loai_tac_vu" VARCHAR(50) NOT NULL,
    "so_luong_token" INTEGER NOT NULL,
    "do_tre_ms" INTEGER NOT NULL,
    "ngay_tao" TIMESTAMPTZ(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "nhat_ky_su_dung_ai_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "thong_bao" (
    "id" UUID NOT NULL,
    "id_nguoi_dung" UUID NOT NULL,
    "tieu_de" VARCHAR(200) NOT NULL,
    "noi_dung" TEXT NOT NULL,
    "loai" "loai_thong_bao" NOT NULL DEFAULT 'HE_THONG',
    "da_doc" BOOLEAN NOT NULL DEFAULT false,
    "lien_ket" VARCHAR(255),
    "ngay_tao" TIMESTAMPTZ(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "thong_bao_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "nhat_ky_he_thong" (
    "id" UUID NOT NULL,
    "id_nguoi_dung" UUID,
    "hanh_dong" VARCHAR(100) NOT NULL,
    "thuc_the" VARCHAR(50) NOT NULL,
    "id_thuc_the" VARCHAR(100),
    "dia_chi_ip" VARCHAR(45),
    "chi_tiet" JSONB,
    "ngay_tao" TIMESTAMPTZ(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "nhat_ky_he_thong_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "cai_dat_he_thong" (
    "id" UUID NOT NULL,
    "khoa" VARCHAR(100) NOT NULL,
    "gia_tri" TEXT NOT NULL,
    "nhom" VARCHAR(50) NOT NULL DEFAULT 'CHUNG',
    "mo_ta" VARCHAR(255),
    "kieu_du_lieu" VARCHAR(20) NOT NULL DEFAULT 'CHUOI',
    "cong_khai" BOOLEAN NOT NULL DEFAULT true,
    "ngay_tao" TIMESTAMPTZ(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "ngay_cap_nhat" TIMESTAMPTZ(6) NOT NULL,

    CONSTRAINT "cai_dat_he_thong_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "bao_loi_dong_gop" (
    "id" UUID NOT NULL,
    "id_nguoi_dung" UUID NOT NULL,
    "loai_phan_hoi" "loai_bao_loi_dong_gop" NOT NULL DEFAULT 'BAO_LOI',
    "muc_do_uu_tien" "muc_do_uu_tien_bao_loi" NOT NULL DEFAULT 'TRUNG_BINH',
    "tieu_de" VARCHAR(200) NOT NULL,
    "noi_dung" TEXT NOT NULL,
    "anh_dinh_kem" TEXT,
    "thong_tin_trinh_duyet" VARCHAR(255),
    "trang_thai" "trang_thai_bao_loi" NOT NULL DEFAULT 'CHO_TIEP_NHAN',
    "phan_hoi_xu_ly" TEXT,
    "id_nguoi_xu_ly" UUID,
    "ngay_tao" TIMESTAMPTZ(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "ngay_cap_nhat" TIMESTAMPTZ(6) NOT NULL,

    CONSTRAINT "bao_loi_dong_gop_pkey" PRIMARY KEY ("id")
);

-- CreateIndex
CREATE UNIQUE INDEX "nguoi_dung_email_key" ON "nguoi_dung"("email");

-- CreateIndex
CREATE INDEX "nguoi_dung_email_idx" ON "nguoi_dung"("email");

-- CreateIndex
CREATE INDEX "nguoi_dung_vai_tro_idx" ON "nguoi_dung"("vai_tro");

-- CreateIndex
CREATE INDEX "phien_dang_nhap_id_nguoi_dung_idx" ON "phien_dang_nhap"("id_nguoi_dung");

-- CreateIndex
CREATE UNIQUE INDEX "ho_so_hoc_sinh_id_nguoi_dung_key" ON "ho_so_hoc_sinh"("id_nguoi_dung");

-- CreateIndex
CREATE UNIQUE INDEX "ho_so_hoc_sinh_ma_hoc_sinh_key" ON "ho_so_hoc_sinh"("ma_hoc_sinh");

-- CreateIndex
CREATE UNIQUE INDEX "ho_so_giao_vien_id_nguoi_dung_key" ON "ho_so_giao_vien"("id_nguoi_dung");

-- CreateIndex
CREATE UNIQUE INDEX "ho_so_giao_vien_ma_giao_vien_key" ON "ho_so_giao_vien"("ma_giao_vien");

-- CreateIndex
CREATE UNIQUE INDEX "phu_huynh_hoc_sinh_id_phu_huynh_id_hoc_sinh_key" ON "phu_huynh_hoc_sinh"("id_phu_huynh", "id_hoc_sinh");

-- CreateIndex
CREATE UNIQUE INDEX "nam_hoc_ten_nam_hoc_key" ON "nam_hoc"("ten_nam_hoc");

-- CreateIndex
CREATE UNIQUE INDEX "mon_hoc_ma_mon_hoc_key" ON "mon_hoc"("ma_mon_hoc");

-- CreateIndex
CREATE UNIQUE INDEX "lop_hanh_chinh_ma_lop_key" ON "lop_hanh_chinh"("ma_lop");

-- CreateIndex
CREATE UNIQUE INDEX "lop_hoc_phan_ma_lop_hoc_phan_key" ON "lop_hoc_phan"("ma_lop_hoc_phan");

-- CreateIndex
CREATE UNIQUE INDEX "lop_hoc_phan_ma_tham_gia_key" ON "lop_hoc_phan"("ma_tham_gia");

-- CreateIndex
CREATE INDEX "lop_hoc_phan_id_mon_hoc_idx" ON "lop_hoc_phan"("id_mon_hoc");

-- CreateIndex
CREATE INDEX "lop_hoc_phan_id_hoc_ky_idx" ON "lop_hoc_phan"("id_hoc_ky");

-- CreateIndex
CREATE INDEX "lop_hoc_phan_id_giao_vien_idx" ON "lop_hoc_phan"("id_giao_vien");

-- CreateIndex
CREATE UNIQUE INDEX "ghi_danh_id_lop_hoc_phan_id_hoc_sinh_key" ON "ghi_danh"("id_lop_hoc_phan", "id_hoc_sinh");

-- CreateIndex
CREATE INDEX "buoi_hoc_id_lop_hoc_phan_idx" ON "buoi_hoc"("id_lop_hoc_phan");

-- CreateIndex
CREATE UNIQUE INDEX "phong_truc_tuyen_id_lop_hoc_phan_key" ON "phong_truc_tuyen"("id_lop_hoc_phan");

-- CreateIndex
CREATE UNIQUE INDEX "phong_truc_tuyen_ten_phong_key" ON "phong_truc_tuyen"("ten_phong");

-- CreateIndex
CREATE INDEX "bai_dang_id_lop_hoc_phan_idx" ON "bai_dang"("id_lop_hoc_phan");

-- CreateIndex
CREATE INDEX "tai_lieu_id_lop_hoc_phan_idx" ON "tai_lieu"("id_lop_hoc_phan");

-- CreateIndex
CREATE INDEX "bai_tap_id_lop_hoc_phan_idx" ON "bai_tap"("id_lop_hoc_phan");

-- CreateIndex
CREATE INDEX "bai_nop_id_nguoi_dung_idx" ON "bai_nop"("id_nguoi_dung");

-- CreateIndex
CREATE UNIQUE INDEX "bai_nop_id_bai_tap_id_nguoi_dung_key" ON "bai_nop"("id_bai_tap", "id_nguoi_dung");

-- CreateIndex
CREATE INDEX "bai_kiem_tra_id_lop_hoc_phan_idx" ON "bai_kiem_tra"("id_lop_hoc_phan");

-- CreateIndex
CREATE INDEX "cau_hoi_id_bai_kiem_tra_idx" ON "cau_hoi"("id_bai_kiem_tra");

-- CreateIndex
CREATE INDEX "luot_lam_bai_id_bai_kiem_tra_idx" ON "luot_lam_bai"("id_bai_kiem_tra");

-- CreateIndex
CREATE INDEX "luot_lam_bai_id_hoc_sinh_idx" ON "luot_lam_bai"("id_hoc_sinh");

-- CreateIndex
CREATE UNIQUE INDEX "ban_ghi_diem_danh_id_buoi_hoc_id_hoc_sinh_key" ON "ban_ghi_diem_danh"("id_buoi_hoc", "id_hoc_sinh");

-- CreateIndex
CREATE UNIQUE INDEX "du_lieu_khuon_mat_id_nguoi_dung_key" ON "du_lieu_khuon_mat"("id_nguoi_dung");

-- CreateIndex
CREATE INDEX "nhat_ky_tham_gia_id_buoi_hoc_idx" ON "nhat_ky_tham_gia"("id_buoi_hoc");

-- CreateIndex
CREATE UNIQUE INDEX "diem_so_id_cot_diem_id_hoc_sinh_key" ON "diem_so"("id_cot_diem", "id_hoc_sinh");

-- CreateIndex
CREATE INDEX "phien_tro_ly_id_nguoi_dung_idx" ON "phien_tro_ly"("id_nguoi_dung");

-- CreateIndex
CREATE INDEX "doan_tai_lieu_id_lop_hoc_phan_idx" ON "doan_tai_lieu"("id_lop_hoc_phan");

-- CreateIndex
CREATE INDEX "thong_bao_id_nguoi_dung_da_doc_idx" ON "thong_bao"("id_nguoi_dung", "da_doc");

-- CreateIndex
CREATE INDEX "nhat_ky_he_thong_id_nguoi_dung_idx" ON "nhat_ky_he_thong"("id_nguoi_dung");

-- CreateIndex
CREATE INDEX "nhat_ky_he_thong_ngay_tao_idx" ON "nhat_ky_he_thong"("ngay_tao");

-- CreateIndex
CREATE UNIQUE INDEX "cai_dat_he_thong_khoa_key" ON "cai_dat_he_thong"("khoa");

-- CreateIndex
CREATE INDEX "cai_dat_he_thong_nhom_idx" ON "cai_dat_he_thong"("nhom");

-- CreateIndex
CREATE INDEX "bao_loi_dong_gop_id_nguoi_dung_idx" ON "bao_loi_dong_gop"("id_nguoi_dung");

-- CreateIndex
CREATE INDEX "bao_loi_dong_gop_trang_thai_idx" ON "bao_loi_dong_gop"("trang_thai");

-- CreateIndex
CREATE INDEX "bao_loi_dong_gop_loai_phan_hoi_idx" ON "bao_loi_dong_gop"("loai_phan_hoi");

-- CreateIndex
CREATE INDEX "bao_loi_dong_gop_ngay_tao_idx" ON "bao_loi_dong_gop"("ngay_tao");

-- AddForeignKey
ALTER TABLE "phien_dang_nhap" ADD CONSTRAINT "phien_dang_nhap_id_nguoi_dung_fkey" FOREIGN KEY ("id_nguoi_dung") REFERENCES "nguoi_dung"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "ho_so_hoc_sinh" ADD CONSTRAINT "ho_so_hoc_sinh_id_nguoi_dung_fkey" FOREIGN KEY ("id_nguoi_dung") REFERENCES "nguoi_dung"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "ho_so_hoc_sinh" ADD CONSTRAINT "ho_so_hoc_sinh_id_lop_hanh_chinh_fkey" FOREIGN KEY ("id_lop_hanh_chinh") REFERENCES "lop_hanh_chinh"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "ho_so_giao_vien" ADD CONSTRAINT "ho_so_giao_vien_id_nguoi_dung_fkey" FOREIGN KEY ("id_nguoi_dung") REFERENCES "nguoi_dung"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "phu_huynh_hoc_sinh" ADD CONSTRAINT "phu_huynh_hoc_sinh_id_phu_huynh_fkey" FOREIGN KEY ("id_phu_huynh") REFERENCES "nguoi_dung"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "phu_huynh_hoc_sinh" ADD CONSTRAINT "phu_huynh_hoc_sinh_id_hoc_sinh_fkey" FOREIGN KEY ("id_hoc_sinh") REFERENCES "ho_so_hoc_sinh"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "hoc_ky" ADD CONSTRAINT "hoc_ky_id_nam_hoc_fkey" FOREIGN KEY ("id_nam_hoc") REFERENCES "nam_hoc"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "lop_hanh_chinh" ADD CONSTRAINT "lop_hanh_chinh_id_giao_vien_cn_fkey" FOREIGN KEY ("id_giao_vien_cn") REFERENCES "ho_so_giao_vien"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "lop_hoc_phan" ADD CONSTRAINT "lop_hoc_phan_id_mon_hoc_fkey" FOREIGN KEY ("id_mon_hoc") REFERENCES "mon_hoc"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "lop_hoc_phan" ADD CONSTRAINT "lop_hoc_phan_id_hoc_ky_fkey" FOREIGN KEY ("id_hoc_ky") REFERENCES "hoc_ky"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "lop_hoc_phan" ADD CONSTRAINT "lop_hoc_phan_id_giao_vien_fkey" FOREIGN KEY ("id_giao_vien") REFERENCES "ho_so_giao_vien"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "ghi_danh" ADD CONSTRAINT "ghi_danh_id_lop_hoc_phan_fkey" FOREIGN KEY ("id_lop_hoc_phan") REFERENCES "lop_hoc_phan"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "ghi_danh" ADD CONSTRAINT "ghi_danh_id_hoc_sinh_fkey" FOREIGN KEY ("id_hoc_sinh") REFERENCES "ho_so_hoc_sinh"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "thoi_khoa_bieu" ADD CONSTRAINT "thoi_khoa_bieu_id_lop_hoc_phan_fkey" FOREIGN KEY ("id_lop_hoc_phan") REFERENCES "lop_hoc_phan"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "buoi_hoc" ADD CONSTRAINT "buoi_hoc_id_lop_hoc_phan_fkey" FOREIGN KEY ("id_lop_hoc_phan") REFERENCES "lop_hoc_phan"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "phong_truc_tuyen" ADD CONSTRAINT "phong_truc_tuyen_id_lop_hoc_phan_fkey" FOREIGN KEY ("id_lop_hoc_phan") REFERENCES "lop_hoc_phan"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "bai_dang" ADD CONSTRAINT "bai_dang_id_lop_hoc_phan_fkey" FOREIGN KEY ("id_lop_hoc_phan") REFERENCES "lop_hoc_phan"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "bai_dang" ADD CONSTRAINT "bai_dang_id_nguoi_dung_fkey" FOREIGN KEY ("id_nguoi_dung") REFERENCES "nguoi_dung"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "binh_luan" ADD CONSTRAINT "binh_luan_id_bai_dang_fkey" FOREIGN KEY ("id_bai_dang") REFERENCES "bai_dang"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "binh_luan" ADD CONSTRAINT "binh_luan_id_nguoi_dung_fkey" FOREIGN KEY ("id_nguoi_dung") REFERENCES "nguoi_dung"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "tai_lieu" ADD CONSTRAINT "tai_lieu_id_lop_hoc_phan_fkey" FOREIGN KEY ("id_lop_hoc_phan") REFERENCES "lop_hoc_phan"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "bai_tap" ADD CONSTRAINT "bai_tap_id_lop_hoc_phan_fkey" FOREIGN KEY ("id_lop_hoc_phan") REFERENCES "lop_hoc_phan"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "bai_nop" ADD CONSTRAINT "bai_nop_id_bai_tap_fkey" FOREIGN KEY ("id_bai_tap") REFERENCES "bai_tap"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "bai_nop" ADD CONSTRAINT "bai_nop_id_nguoi_dung_fkey" FOREIGN KEY ("id_nguoi_dung") REFERENCES "nguoi_dung"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "bai_kiem_tra" ADD CONSTRAINT "bai_kiem_tra_id_lop_hoc_phan_fkey" FOREIGN KEY ("id_lop_hoc_phan") REFERENCES "lop_hoc_phan"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "cau_hoi" ADD CONSTRAINT "cau_hoi_id_bai_kiem_tra_fkey" FOREIGN KEY ("id_bai_kiem_tra") REFERENCES "bai_kiem_tra"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "luot_lam_bai" ADD CONSTRAINT "luot_lam_bai_id_bai_kiem_tra_fkey" FOREIGN KEY ("id_bai_kiem_tra") REFERENCES "bai_kiem_tra"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "luot_lam_bai" ADD CONSTRAINT "luot_lam_bai_id_hoc_sinh_fkey" FOREIGN KEY ("id_hoc_sinh") REFERENCES "ho_so_hoc_sinh"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "ban_ghi_diem_danh" ADD CONSTRAINT "ban_ghi_diem_danh_id_buoi_hoc_fkey" FOREIGN KEY ("id_buoi_hoc") REFERENCES "buoi_hoc"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "ban_ghi_diem_danh" ADD CONSTRAINT "ban_ghi_diem_danh_id_hoc_sinh_fkey" FOREIGN KEY ("id_hoc_sinh") REFERENCES "ho_so_hoc_sinh"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "du_lieu_khuon_mat" ADD CONSTRAINT "du_lieu_khuon_mat_id_nguoi_dung_fkey" FOREIGN KEY ("id_nguoi_dung") REFERENCES "nguoi_dung"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "nhat_ky_tham_gia" ADD CONSTRAINT "nhat_ky_tham_gia_id_buoi_hoc_fkey" FOREIGN KEY ("id_buoi_hoc") REFERENCES "buoi_hoc"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "don_xin_nghi" ADD CONSTRAINT "don_xin_nghi_id_buoi_hoc_fkey" FOREIGN KEY ("id_buoi_hoc") REFERENCES "buoi_hoc"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "don_xin_nghi" ADD CONSTRAINT "don_xin_nghi_id_nguoi_dung_fkey" FOREIGN KEY ("id_nguoi_dung") REFERENCES "nguoi_dung"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "cot_diem" ADD CONSTRAINT "cot_diem_id_lop_hoc_phan_fkey" FOREIGN KEY ("id_lop_hoc_phan") REFERENCES "lop_hoc_phan"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "diem_so" ADD CONSTRAINT "diem_so_id_cot_diem_fkey" FOREIGN KEY ("id_cot_diem") REFERENCES "cot_diem"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "diem_so" ADD CONSTRAINT "diem_so_id_hoc_sinh_fkey" FOREIGN KEY ("id_hoc_sinh") REFERENCES "ho_so_hoc_sinh"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "phien_tro_ly" ADD CONSTRAINT "phien_tro_ly_id_nguoi_dung_fkey" FOREIGN KEY ("id_nguoi_dung") REFERENCES "nguoi_dung"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "tin_nhan_tro_ly" ADD CONSTRAINT "tin_nhan_tro_ly_id_phien_fkey" FOREIGN KEY ("id_phien") REFERENCES "phien_tro_ly"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "doan_tai_lieu" ADD CONSTRAINT "doan_tai_lieu_id_tai_lieu_fkey" FOREIGN KEY ("id_tai_lieu") REFERENCES "tai_lieu"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "ban_nhap_ai" ADD CONSTRAINT "ban_nhap_ai_id_lop_hoc_phan_fkey" FOREIGN KEY ("id_lop_hoc_phan") REFERENCES "lop_hoc_phan"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "ban_nhap_ai" ADD CONSTRAINT "ban_nhap_ai_id_giao_vien_fkey" FOREIGN KEY ("id_giao_vien") REFERENCES "ho_so_giao_vien"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "nhat_ky_su_dung_ai" ADD CONSTRAINT "nhat_ky_su_dung_ai_id_nguoi_dung_fkey" FOREIGN KEY ("id_nguoi_dung") REFERENCES "nguoi_dung"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "thong_bao" ADD CONSTRAINT "thong_bao_id_nguoi_dung_fkey" FOREIGN KEY ("id_nguoi_dung") REFERENCES "nguoi_dung"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "nhat_ky_he_thong" ADD CONSTRAINT "nhat_ky_he_thong_id_nguoi_dung_fkey" FOREIGN KEY ("id_nguoi_dung") REFERENCES "nguoi_dung"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "bao_loi_dong_gop" ADD CONSTRAINT "bao_loi_dong_gop_id_nguoi_dung_fkey" FOREIGN KEY ("id_nguoi_dung") REFERENCES "nguoi_dung"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "bao_loi_dong_gop" ADD CONSTRAINT "bao_loi_dong_gop_id_nguoi_xu_ly_fkey" FOREIGN KEY ("id_nguoi_xu_ly") REFERENCES "nguoi_dung"("id") ON DELETE SET NULL ON UPDATE CASCADE;

