import { createHmac, randomBytes, timingSafeEqual } from 'crypto';

const BAN_KINH_TRAI_DAT_MET = 6_371_000;

/**
 * Tính khoảng cách đường chim bay (mét) giữa 2 tọa độ GPS bằng công thức Haversine
 */
export function tinhKhoangCachHaversineMet(
  viDo1: number,
  kinhDo1: number,
  viDo2: number,
  kinhDo2: number,
): number {
  const rad = (deg: number) => (deg * Math.PI) / 180;
  const dLat = rad(viDo2 - viDo1);
  const dLon = rad(kinhDo2 - kinhDo1);
  const a =
    Math.sin(dLat / 2) * Math.sin(dLat / 2) +
    Math.cos(rad(viDo1)) *
      Math.cos(rad(viDo2)) *
      Math.sin(dLon / 2) *
      Math.sin(dLon / 2);
  const c = 2 * Math.atan2(Math.sqrt(a), Math.sqrt(1 - a));
  return Math.round(BAN_KINH_TRAI_DAT_MET * c * 10) / 10;
}

/**
 * Ước lượng thời gian di chuyển (phút) dựa trên khoảng cách GPS và tốc độ trung bình (mặc định 20 km/h nội đô)
 */
export function uocTinhThoiGianDiChuyenPhut(
  khoangCachMet: number,
  tocDoKmh = 20,
): number {
  if (khoangCachMet <= 100) return 1;
  const km = khoangCachMet / 1000;
  return Math.max(1, Math.ceil((km / Math.max(5, tocDoKmh)) * 60));
}

export interface KetQuaKiemTraGps {
  hopLe: boolean;
  khoangCachMet: number | null;
  nghiVanGianLan: boolean;
  lyDo?: string;
}

/**
 * Kiểm tra tọa độ GPS khi sinh viên điểm danh:
 * - Chặn Mock Location / Fake GPS (laViTriGia = true hoặc accuracy = 0 bất thường)
 * - Chặn tín hiệu GPS quá nhiễu (accuracy > 150m)
 * - Chặn ngoài bán kính Geofence phòng học (mặc định 50-100m)
 */
export function kiemTraGpsDiemDanh(thamSo: {
  yeuCauGps: boolean;
  viDo?: number;
  kinhDo?: number;
  viDoPhong?: number | null;
  kinhDoPhong?: number | null;
  banKinhMet?: number;
  doChinhXacGps?: number;
  laViTriGia?: boolean;
}): KetQuaKiemTraGps {
  if (thamSo.laViTriGia) {
    return {
      hopLe: false,
      khoangCachMet: null,
      nghiVanGianLan: true,
      lyDo: 'Phát hiện giả lập vị trí (Fake GPS / Mock Location). Điểm danh bị từ chối.',
    };
  }

  if (thamSo.doChinhXacGps !== undefined && thamSo.doChinhXacGps === 0) {
    return {
      hopLe: false,
      khoangCachMet: null,
      nghiVanGianLan: true,
      lyDo: 'Độ chính xác GPS bất thường (0m — dấu hiệu ứng dụng Fake GPS).',
    };
  }

  if (!thamSo.yeuCauGps) {
    return { hopLe: true, khoangCachMet: null, nghiVanGianLan: false };
  }

  if (thamSo.viDoPhong == null || thamSo.kinhDoPhong == null) {
    return { hopLe: true, khoangCachMet: null, nghiVanGianLan: false };
  }

  if (thamSo.viDo === undefined || thamSo.kinhDo === undefined) {
    return {
      hopLe: false,
      khoangCachMet: null,
      nghiVanGianLan: false,
      lyDo: 'Buổi học yêu cầu bật định vị GPS để xác nhận bạn đang có mặt tại lớp.',
    };
  }

  if (thamSo.doChinhXacGps !== undefined && thamSo.doChinhXacGps > 150) {
    return {
      hopLe: false,
      khoangCachMet: null,
      nghiVanGianLan: true,
      lyDo: `Tín hiệu GPS quá yếu (sai số ${Math.round(thamSo.doChinhXacGps)}m > 150m). Vui lòng bật GPS độ chính xác cao.`,
    };
  }

  const banKinh = thamSo.banKinhMet ?? 100;
  const khoangCachMet = tinhKhoangCachHaversineMet(
    thamSo.viDo,
    thamSo.kinhDo,
    thamSo.viDoPhong,
    thamSo.kinhDoPhong,
  );

  if (khoangCachMet > banKinh) {
    return {
      hopLe: false,
      khoangCachMet,
      nghiVanGianLan: khoangCachMet > banKinh * 5,
      lyDo: `Bạn đang cách phòng học ${Math.round(khoangCachMet)}m (vượt quá bán kính cho phép ${banKinh}m).`,
    };
  }

  return {
    hopLe: true,
    khoangCachMet,
    nghiVanGianLan: false,
  };
}

export function sinhKhoaQrBiMat(): string {
  return randomBytes(24).toString('hex');
}

function kyHmacQr(idBuoiHoc: string, khungThoiGian: number, khoaBiMat: string): string {
  return createHmac('sha256', khoaBiMat)
    .update(`${idBuoiHoc}:${khungThoiGian}`)
    .digest('hex')
    .slice(0, 16);
}

/**
 * Sinh mã QR xoay vòng mỗi 15 giây (chống chụp ảnh màn hình gửi bạn điểm danh hộ)
 */
export function taoMaQrDong(
  idBuoiHoc: string,
  khoaBiMat: string,
  thoiDiemMs = Date.now(),
  chuKyGiay = 15,
): { maQr: string; hetHanSauGiay: number; chuKyGiay: number; khungThoiGian: number } {
  const chuKyMs = chuKyGiay * 1000;
  const khungThoiGian = Math.floor(thoiDiemMs / chuKyMs);
  const chuKy = kyHmacQr(idBuoiHoc, khungThoiGian, khoaBiMat);
  const hetHanSauGiay = Math.max(1, Math.ceil((chuKyMs - (thoiDiemMs % chuKyMs)) / 1000));
  return {
    maQr: `SCQR:${idBuoiHoc}:${khungThoiGian}:${chuKy}`,
    hetHanSauGiay,
    chuKyGiay,
    khungThoiGian,
  };
}

/**
 * Xác thực mã QR xoay vòng (cho phép lệch tối đa 1 chu kỳ 15s để tránh rớt mạng khi vừa đổi mã)
 */
export function xacThucMaQrDong(
  maQr: string,
  idBuoiHoc: string,
  khoaBiMat: string,
  thoiDiemMs = Date.now(),
  chuKyGiay = 15,
): { hopLe: boolean; lyDo?: string } {
  const phan = maQr.trim().split(':');
  if (phan.length !== 4 || phan[0] !== 'SCQR') {
    return { hopLe: false, lyDo: 'Định dạng mã QR điểm danh không hợp lệ.' };
  }
  const [, idTrongQr, khungStr, chuKyGuiLen] = phan;
  if (idTrongQr !== idBuoiHoc) {
    return { hopLe: false, lyDo: 'Mã QR không thuộc buổi học này.' };
  }
  const khungQr = Number(khungStr);
  if (!Number.isInteger(khungQr)) {
    return { hopLe: false, lyDo: 'Mã QR không hợp lệ.' };
  }

  const khungHienTai = Math.floor(thoiDiemMs / (chuKyGiay * 1000));
  if (Math.abs(khungHienTai - khungQr) > 1) {
    return {
      hopLe: false,
      lyDo: 'Mã QR đã hết hiệu lực (mã đổi mỗi 15 giây). Vui lòng quét trực tiếp trên màn hình giảng viên.',
    };
  }

  const chuKyDung = kyHmacQr(idBuoiHoc, khungQr, khoaBiMat);
  const bufGui = Buffer.from(chuKyGuiLen, 'utf8');
  const bufDung = Buffer.from(chuKyDung, 'utf8');
  if (bufGui.length !== bufDung.length || !timingSafeEqual(bufGui, bufDung)) {
    return { hopLe: false, lyDo: 'Chữ ký mã QR không hợp lệ.' };
  }

  return { hopLe: true };
}
