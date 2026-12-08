import {
  sinhDanhSachBuoiHocTheoTinChi,
  tinhPhanBoTietMoiBuoi,
} from './tien-ich-sinh-lich';

describe('Tiện ích tự sinh lịch buổi học theo tín chỉ (3 tín = 45 giờ, 10-11 buổi)', () => {
  it('chia đều 45 giờ thành 10 buổi (4.5 tiết/buổi) với tổng đúng 45 giờ', () => {
    const phanBo = tinhPhanBoTietMoiBuoi(45, 10);
    expect(phanBo).toHaveLength(10);
    expect(phanBo.every((t) => t === 4.5)).toBe(true);
    expect(phanBo.reduce((a, b) => a + b, 0)).toBe(45);
  });

  it('chia 45 giờ thành 11 buổi (10 buổi × 4 tiết + 1 buổi × 5 tiết = 45 giờ)', () => {
    const phanBo = tinhPhanBoTietMoiBuoi(45, 11);
    expect(phanBo).toHaveLength(11);
    expect(phanBo.slice(0, 10).every((t) => t === 4)).toBe(true);
    expect(phanBo[10]).toBe(5);
    expect(phanBo.reduce((a, b) => a + b, 0)).toBe(45);
  });

  it('sinh đúng 10 buổi Thứ 2 hằng tuần (1 buổi/tuần)', () => {
    const ds = sinhDanhSachBuoiHocTheoTinChi(
      {
        ngayBatDau: '2026-09-07T00:00:00.000Z', // Thứ 2
        tongSoGio: 45,
        soBuoiDuKien: 10,
        soBuoiMoiTuan: 1,
        cacThuTrongTuan: [2],
        gioBatDau: '07:30',
        phutMoiTiet: 45,
        banKinhMet: 100,
        xoaLichCuChuaDienRa: false,
      },
      'Lập trình Web',
    );
    expect(ds).toHaveLength(10);
    expect(ds.every((b) => b.thuTrongTuan === 2)).toBe(true);
    expect(ds[0].soTiet).toBe(4.5);
  });

  it('sinh đúng 11 buổi với tần suất 2 buổi/tuần (Thứ 2 & Thứ 5)', () => {
    const ds = sinhDanhSachBuoiHocTheoTinChi(
      {
        ngayBatDau: '2026-09-07T00:00:00.000Z',
        tongSoGio: 45,
        soBuoiDuKien: 11,
        soBuoiMoiTuan: 2,
        cacThuTrongTuan: [2, 5],
        gioBatDau: '13:00',
        phutMoiTiet: 45,
        banKinhMet: 100,
        xoaLichCuChuaDienRa: false,
      },
      'Trí tuệ nhân tạo',
    );
    expect(ds).toHaveLength(11);
    expect(ds.every((b) => b.thuTrongTuan === 2 || b.thuTrongTuan === 5)).toBe(true);
    expect(ds.reduce((s, b) => s + b.soTiet, 0)).toBe(45);
  });
});
