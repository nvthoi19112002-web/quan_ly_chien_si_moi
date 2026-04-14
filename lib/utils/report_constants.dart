// lib/features/report/domain/report_type.dart

enum ReportType {
  defaultType,
  // Mẫu 1: Con ngoại hôn
  conNgoaiHon,
  // Mẫu 2: Cha mẹ ly hôn
  chaMeLyHon,

  // Mẫu 3 - 38
  thanNhanNuocNgoai, // 3
  chuaCoVoCoCon, // 4
  conNguyQuan, // 5
  conNguyQuyen, // 6
  xuLyViPhamHanhChinh, // 7
  taiNanGiaoThong, // 8
  muChuDocVietCham, // 9
  giaDinhDacBietKhoKhan, // 10
  daDiNuocNgoai, // 11
  chaChetMeChet, // 12
  thamGiaBangNhomToiPham, // 13
  xamChamTrenThanThe, // 14
  lamAnXa, // 15
  nguoiDanTocThieuSo, // 16
  nguoiTheoDao, // 17
  tinhNguyenLauDai, // 18
  nguoiThanDiTu, // 19
  thanhNienLamNgheBien, // 20
  conThuongBinhBenhBinh, // 21
  conCanBoQuanDoi, // 22
  conChauLietSi, // 23
  chauMeVNAH, // 24
  nghienThuocLaRuou, // 25
  thamGiaMangXaHoi, // 26
  nhuomToc, // 27
  hocTrungCapDaiHoc, // 28
  conCanBoDangVien, // 29
  laDangVien, // 30
  coNguoiYeu, // 31
  coVoCon, // 32
  coVoConDaDangKyKetHon, // 33
  quanNhanTaoNguonDiaPhuong, // 34
  nguoiThanMacBenhHiemNgheo, // 35
  tongHopChung, // 36
  tongHopCLCT, // 37
  tongHopTruongHopDacBiet, // 38
}

// -------------------------------------------------------------------
// EXTENSION ĐỂ THÊM THUỘC TÍNH TITLE
// -------------------------------------------------------------------

extension ReportTypeExtension on ReportType {
  String get title {
    switch (this) {
      case ReportType.defaultType:
        return 'Tất cả';
      // Mẫu 1-2
      case ReportType.conNgoaiHon:
        return '01. Danh sách chiến sỹ mới là con ngoại hôn';
      case ReportType.chaMeLyHon:
        return '02. Danh sách CSM có cha, mẹ ly hôn';

      // Mẫu 3-10
      case ReportType.thanNhanNuocNgoai:
        return '03. Danh sách CSM có thân nhân ở nước ngoài';
      case ReportType.chuaCoVoCoCon:
        return '04. Danh sách CSM chưa có vợ nhưng đã có con / có vợ nhưng chưa ĐKKH';
      case ReportType.conNguyQuan:
        return '05. Danh sách CSM là con ngụy quân';
      case ReportType.conNguyQuyen:
        return '06. Danh sách CSM là con ngụy quyền';
      case ReportType.xuLyViPhamHanhChinh:
        return '07. Danh sách CSM đã bị xử lý vi phạm hành chính';
      case ReportType.taiNanGiaoThong:
        return '08. Danh sách CSM bị (gây) tai nạn giao thông';
      case ReportType.muChuDocVietCham:
        return '09. Danh sách CSM mù chữ, đọc viết chậm, không biết đọc, không biết viết';
      case ReportType.giaDinhDacBietKhoKhan:
        return '10. Danh sách CSM có hoàn cảnh gia đình đặc biệt khó khăn';

      // Mẫu 11-20
      case ReportType.daDiNuocNgoai:
        return '11. Danh sách CSM đã đi nước ngoài';
      case ReportType.chaChetMeChet:
        return '12. Danh sách CSM có cha chết, mẹ chết, chết cả cha lẫn mẹ';
      case ReportType.thamGiaBangNhomToiPham:
        return '13. Danh sách CSM tham gia băng nhóm tối phạm';
      case ReportType.xamChamTrenThanThe:
        return '14. Danh sách CSM có xăm, chàm trên thân thể';
      case ReportType.lamAnXa:
        return '15. Danh sách CSM làm ăn xa';
      case ReportType.nguoiDanTocThieuSo:
        return '16. Danh sách CSM là người dân tộc thiểu số';
      case ReportType.nguoiTheoDao:
        return '17. Danh sách CSM là người theo đạo';
      case ReportType.tinhNguyenLauDai:
        return '18. Danh sách CSM tình nguyện phục vụ lâu dài trong Quân đội';
      case ReportType.nguoiThanDiTu:
        return '19. Danh sách CSM có người thân đi tù';
      case ReportType.thanhNienLamNgheBien:
        return '20. Danh sách CSM là thanh niên làm nghề biển';

      // Mẫu 21-30
      case ReportType.conThuongBinhBenhBinh:
        return '21. Danh sách CSM là con thương binh, bệnh binh';
      case ReportType.conCanBoQuanDoi:
        return '22. Danh sách CSM là con cán bộ công tác trong Quân đội';
      case ReportType.conChauLietSi:
        return '23. Danh sách CSM là con, cháu liệt sĩ';
      case ReportType.chauMeVNAH:
        return '24. Danh sách CSM là cháu Mẹ VNAH';
      case ReportType.nghienThuocLaRuou:
        return '25. Danh sách CSM nghiện thuốc lá, rượu';
      case ReportType.thamGiaMangXaHoi:
        return '26. Danh sách CSM tham gia mạng xã hội';
      case ReportType.nhuomToc:
        return '27. Danh sách CSM nhuộm tóc';
      case ReportType.hocTrungCapDaiHoc:
        return '28. Danh sách CSM học trung cấp, cao đẳng, đại học';
      case ReportType.conCanBoDangVien:
        return '29. Danh sách CSM là con cán bộ, đảng viên';
      case ReportType.laDangVien:
        return '30. Danh sách CSM là đảng viên';

      // Mẫu 31-38
      case ReportType.coNguoiYeu:
        return '31. Danh sách CSM có người yêu';
      case ReportType.coVoCon:
        return '32. Danh sách CSM có vợ, con';
      case ReportType.coVoConDaDangKyKetHon:
        return '33. Danh sách CSM có vợ, con (đã đăng ký kết hôn)';
      case ReportType.quanNhanTaoNguonDiaPhuong:
        return '34. Danh sách CSM là quân nhân tạo nguồn địa phương';
      case ReportType.nguoiThanMacBenhHiemNgheo:
        return '35. Danh sách CSM có người thân mắc bệnh hiểm nghèo';
      case ReportType.tongHopChung:
        return '36. TỔNG HỢP CHUNG';
      case ReportType.tongHopCLCT:
        return '37. TỔNG HỢP CLCT CSM';
      case ReportType.tongHopTruongHopDacBiet:
        return '38. TỔNG HỢP TRƯỜNG HỢP ĐẶC BIỆT';
    }
  }
}
