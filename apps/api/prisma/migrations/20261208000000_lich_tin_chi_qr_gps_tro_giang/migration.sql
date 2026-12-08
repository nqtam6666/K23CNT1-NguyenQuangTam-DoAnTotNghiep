-- CreateEnum
CREATE TYPE "vai_tro_trong_lop" AS ENUM ('GIANG_VIEN_CHINH', 'TRO_GIANG', 'MENTOR');

-- AlterEnum
ALTER TYPE "loai_ban_nhap_ai" ADD VALUE 'CHAM_BAI';

-- AlterEnum
ALTER TYPE "phuong_thuc_diem_danh" ADD VALUE 'MA_QR';

-- AlterTable
ALTER TABLE "ban_ghi_diem_danh" ADD COLUMN     "do_chinh_xac_gps" DOUBLE PRECISION,
ADD COLUMN     "khoang_cach_met" DOUBLE PRECISION,
ADD COLUMN     "kinh_do" DOUBLE PRECISION,
ADD COLUMN     "ly_do_nghi_van" VARCHAR(255),
ADD COLUMN     "ma_thiet_bi" VARCHAR(128),
ADD COLUMN     "nghi_van_gian_lan" BOOLEAN NOT NULL DEFAULT false,
ADD COLUMN     "vi_do" DOUBLE PRECISION;

-- AlterTable
ALTER TABLE "buoi_hoc" ADD COLUMN     "ban_kinh_met" INTEGER NOT NULL DEFAULT 100,
ADD COLUMN     "bat_diem_danh_qr" BOOLEAN NOT NULL DEFAULT false,
ADD COLUMN     "khoa_qr_bi_mat" VARCHAR(64),
ADD COLUMN     "kinh_do_phong" DOUBLE PRECISION,
ADD COLUMN     "vi_do_phong" DOUBLE PRECISION,
ADD COLUMN     "yeu_cau_gps" BOOLEAN NOT NULL DEFAULT false;

-- AlterTable
ALTER TABLE "lop_hoc_phan" ADD COLUMN     "ngay_bat_dau" TIMESTAMPTZ(6),
ADD COLUMN     "so_buoi_du_kien" INTEGER NOT NULL DEFAULT 10,
ADD COLUMN     "so_buoi_moi_tuan" INTEGER NOT NULL DEFAULT 1,
ADD COLUMN     "tong_so_gio" INTEGER NOT NULL DEFAULT 45;

-- AlterTable
ALTER TABLE "thoi_khoa_bieu" ADD COLUMN     "ban_kinh_met" INTEGER NOT NULL DEFAULT 100,
ADD COLUMN     "kinh_do" DOUBLE PRECISION,
ADD COLUMN     "vi_do" DOUBLE PRECISION;

-- CreateTable
CREATE TABLE "thanh_vien_giang_day" (
    "id" UUID NOT NULL,
    "id_lop_hoc_phan" UUID NOT NULL,
    "id_nguoi_dung" UUID NOT NULL,
    "vai_tro_lop" "vai_tro_trong_lop" NOT NULL DEFAULT 'TRO_GIANG',
    "ngay_them" TIMESTAMPTZ(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "thanh_vien_giang_day_pkey" PRIMARY KEY ("id")
);

-- CreateIndex
CREATE INDEX "thanh_vien_giang_day_id_lop_hoc_phan_idx" ON "thanh_vien_giang_day"("id_lop_hoc_phan");

-- CreateIndex
CREATE INDEX "thanh_vien_giang_day_id_nguoi_dung_idx" ON "thanh_vien_giang_day"("id_nguoi_dung");

-- CreateIndex
CREATE UNIQUE INDEX "thanh_vien_giang_day_id_lop_hoc_phan_id_nguoi_dung_key" ON "thanh_vien_giang_day"("id_lop_hoc_phan", "id_nguoi_dung");

-- CreateIndex
CREATE INDEX "ban_ghi_diem_danh_id_buoi_hoc_ma_thiet_bi_idx" ON "ban_ghi_diem_danh"("id_buoi_hoc", "ma_thiet_bi");

-- AddForeignKey
ALTER TABLE "thanh_vien_giang_day" ADD CONSTRAINT "thanh_vien_giang_day_id_lop_hoc_phan_fkey" FOREIGN KEY ("id_lop_hoc_phan") REFERENCES "lop_hoc_phan"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "thanh_vien_giang_day" ADD CONSTRAINT "thanh_vien_giang_day_id_nguoi_dung_fkey" FOREIGN KEY ("id_nguoi_dung") REFERENCES "nguoi_dung"("id") ON DELETE CASCADE ON UPDATE CASCADE;
