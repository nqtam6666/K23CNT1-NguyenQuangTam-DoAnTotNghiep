import { SinhLichBuoiHocInput } from '@lms/chung';

export interface BuoiHocDuKien {
  thuTuBuoi: number;
  chuDe: string;
  thoiGianBD: Date;
  thoiGianKT: Date;
  soTiet: number;
  thuTrongTuan: number;
}

/**
 * Chia tổng số giờ/tiết (VD: 45 giờ cho môn 3 tín chỉ) thành danh sách số tiết cho từng buổi:
 * - 45 giờ / 10 buổi -> 4.5 tiết/buổi (202.5 phút) hoặc phân bổ nguyên nếu chẵn
 * - 45 giờ / 11 buổi -> 10 buổi đầu × 4 tiết + buổi cuối × 5 tiết = 45 tiết
 */
export function tinhPhanBoTietMoiBuoi(tongSoGio: number, soBuoiDuKien: number): number[] {
  if (soBuoiDuKien <= 0) return [];
  const coBan = Math.floor(tongSoGio / soBuoiDuKien);
  const du = tongSoGio % soBuoiDuKien;

  // Nếu dư đúng một nửa số buổi (VD: 45 / 10 = 4.5 tiết/buổi), giữ đều 4.5 tiết mỗi buổi
  if (du * 2 === soBuoiDuKien) {
    return Array.from({ length: soBuoiDuKien }, () => coBan + 0.5);
  }

  // Phân bổ phần dư vào các buổi cuối (VD: 45 / 11 -> 10 buổi × 4 tiết, 1 buổi × 5 tiết)
  return Array.from({ length: soBuoiDuKien }, (_, idx) =>
    idx >= soBuoiDuKien - du ? coBan + 1 : coBan,
  );
}

/**
 * Chuyển thứ kiểu Việt Nam (2 = Thứ 2 .. 7 = Thứ 7, 8 = Chủ nhật) sang JS getDay() (0 = CN, 1 = T2 .. 6 = T7)
 */
function thuVnSangJsDay(thuVn: number): number {
  return thuVn === 8 ? 0 : thuVn - 1;
}

/**
 * Tự động sinh chuỗi buổi học lặp theo tuần từ cấu hình tín chỉ (VD: 3 tín = 45 giờ, 10 hoặc 11 buổi, 1-2 buổi/tuần)
 */
export function sinhDanhSachBuoiHocTheoTinChi(
  input: SinhLichBuoiHocInput,
  tenLopHocPhan: string,
): BuoiHocDuKien[] {
  const [gioStr, phutStr] = input.gioBatDau.split(':');
  const gio = Number(gioStr);
  const phut = Number(phutStr);

  // Chuẩn hóa danh sách thứ trong tuần theo số buổi mỗi tuần
  const cacThuUnique = Array.from(new Set(input.cacThuTrongTuan)).sort((a, b) => a - b);
  const cacThuApDung = cacThuUnique.slice(0, Math.max(1, input.soBuoiMoiTuan));
  const tapJsDay = new Set(cacThuApDung.map(thuVnSangJsDay));

  const phanBoTiet = tinhPhanBoTietMoiBuoi(input.tongSoGio, input.soBuoiDuKien);
  const ketQua: BuoiHocDuKien[] = [];

  const ngayHienTai = new Date(input.ngayBatDau);
  ngayHienTai.setHours(gio, phut, 0, 0);

  let anToanLap = 0;
  while (ketQua.length < input.soBuoiDuKien && anToanLap < 365) {
    if (tapJsDay.has(ngayHienTai.getDay())) {
      const idx = ketQua.length;
      const soTiet = phanBoTiet[idx] ?? 4;
      const thoiGianBD = new Date(ngayHienTai.getTime());
      const thoiLuongPhut = Math.round(soTiet * input.phutMoiTiet);
      const thoiGianKT = new Date(thoiGianBD.getTime() + thoiLuongPhut * 60 * 1000);
      const jsDay = thoiGianBD.getDay();
      const thuTrongTuan = jsDay === 0 ? 8 : jsDay + 1;

      ketQua.push({
        thuTuBuoi: idx + 1,
        chuDe: `Buổi ${idx + 1}/${input.soBuoiDuKien} — ${tenLopHocPhan} (${soTiet} tiết)`,
        thoiGianBD,
        thoiGianKT,
        soTiet,
        thuTrongTuan,
      });
    }
    ngayHienTai.setDate(ngayHienTai.getDate() + 1);
    anToanLap++;
  }

  return ketQua;
}
