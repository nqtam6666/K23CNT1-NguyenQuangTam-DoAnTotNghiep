import {
  kiemTraGpsDiemDanh,
  sinhKhoaQrBiMat,
  taoMaQrDong,
  tinhKhoangCachHaversineMet,
  uocTinhThoiGianDiChuyenPhut,
  xacThucMaQrDong,
} from './tien-ich-gps-qr';

describe('Tiện ích GPS Geofencing & QR xoay vòng 15s (Chống gian lận điểm danh)', () => {
  const toaDoPhong = { viDo: 21.0285, kinhDo: 105.8542 };

  it('tính khoảng cách Haversine chính xác cho cùng điểm và khoảng cách ngắn', () => {
    expect(
      tinhKhoangCachHaversineMet(
        toaDoPhong.viDo,
        toaDoPhong.kinhDo,
        toaDoPhong.viDo,
        toaDoPhong.kinhDo,
      ),
    ).toBe(0);

    // 0.0005 độ vĩ độ ~ 55.6m
    const kc = tinhKhoangCachHaversineMet(
      toaDoPhong.viDo,
      toaDoPhong.kinhDo,
      toaDoPhong.viDo + 0.0005,
      toaDoPhong.kinhDo,
    );
    expect(kc).toBeGreaterThan(50);
    expect(kc).toBeLessThan(65);
  });

  it('ước tính thời gian di chuyển theo GPS hợp lý (20 km/h nội đô)', () => {
    expect(uocTinhThoiGianDiChuyenPhut(50)).toBe(1);
    expect(uocTinhThoiGianDiChuyenPhut(5000, 20)).toBe(15);
  });

  it('từ chối và gắn cờ gian lận khi phát hiện Fake GPS (laViTriGia = true hoặc accuracy = 0)', () => {
    const kqMock = kiemTraGpsDiemDanh({
      yeuCauGps: true,
      viDo: toaDoPhong.viDo,
      kinhDo: toaDoPhong.kinhDo,
      viDoPhong: toaDoPhong.viDo,
      kinhDoPhong: toaDoPhong.kinhDo,
      banKinhMet: 100,
      laViTriGia: true,
    });
    expect(kqMock.hopLe).toBe(false);
    expect(kqMock.nghiVanGianLan).toBe(true);

    const kqAccZero = kiemTraGpsDiemDanh({
      yeuCauGps: true,
      viDo: toaDoPhong.viDo,
      kinhDo: toaDoPhong.kinhDo,
      viDoPhong: toaDoPhong.viDo,
      kinhDoPhong: toaDoPhong.kinhDo,
      banKinhMet: 100,
      doChinhXacGps: 0,
    });
    expect(kqAccZero.hopLe).toBe(false);
    expect(kqAccZero.nghiVanGianLan).toBe(true);
  });

  it('chấp nhận khi sinh viên đứng trong bán kính 100m và từ chối khi vượt bán kính', () => {
    const trongVung = kiemTraGpsDiemDanh({
      yeuCauGps: true,
      viDo: toaDoPhong.viDo + 0.0004, // ~44m
      kinhDo: toaDoPhong.kinhDo,
      viDoPhong: toaDoPhong.viDo,
      kinhDoPhong: toaDoPhong.kinhDo,
      banKinhMet: 100,
      doChinhXacGps: 18,
    });
    expect(trongVung.hopLe).toBe(true);
    expect(trongVung.nghiVanGianLan).toBe(false);

    const ngoaiVung = kiemTraGpsDiemDanh({
      yeuCauGps: true,
      viDo: toaDoPhong.viDo + 0.01, // ~1.1km
      kinhDo: toaDoPhong.kinhDo,
      viDoPhong: toaDoPhong.viDo,
      kinhDoPhong: toaDoPhong.kinhDo,
      banKinhMet: 100,
      doChinhXacGps: 15,
    });
    expect(ngoaiVung.hopLe).toBe(false);
    expect(ngoaiVung.nghiVanGianLan).toBe(true);
  });

  it('xác thực mã QR xoay vòng 15 giây hợp lệ và chặn mã quá hạn >30s hoặc giả chữ ký', () => {
    const idBuoi = '11111111-1111-1111-1111-111111111111';
    const khoa = sinhKhoaQrBiMat();
    const t0 = 1_765_000_000_000;

    const qr = taoMaQrDong(idBuoi, khoa, t0, 15);
    expect(xacThucMaQrDong(qr.maQr, idBuoi, khoa, t0 + 5_000, 15).hopLe).toBe(true);
    expect(xacThucMaQrDong(qr.maQr, idBuoi, khoa, t0 + 15_000, 15).hopLe).toBe(true);

    // Chụp ảnh gửi bạn sau 35 giây -> hết hiệu lực
    const quaHan = xacThucMaQrDong(qr.maQr, idBuoi, khoa, t0 + 35_000, 15);
    expect(quaHan.hopLe).toBe(false);

    // Giả mạo chữ ký HMAC -> từ chối
    const giaMao = xacThucMaQrDong(qr.maQr.slice(0, -4) + '0000', idBuoi, khoa, t0, 15);
    expect(giaMao.hopLe).toBe(false);
  });
});
