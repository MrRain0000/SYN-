# 📚 HƯỚNG DẪN NHẬT KÍ KẾ TOÁN - JOURNAL ENTRY MODULE

## 1️⃣ GIỚI THIỆU MODULE

Module **Nhật kí Kế toán** cho phép bạn:
- ✏️ Ghi nhập liệu các giao dịch kế toán
- 📊 Quản lý các chứng từ ghi sổ
- 🔍 Tìm kiếm và lọc dữ liệu theo ngày, loại chứng từ, tài khoản
- 📄 Xuất báo cáo dưới dạng PDF, Excel
- ✅ Theo dõi trạng thái (Nháp/Đã ghi sổ/Hủy)

---

## 2️⃣ CỤC TRÚC DỮ LIỆU

### Các trường chính:

| Trường | Kiểu | Bắt buộc | Mô tả |
|--------|------|---------|-------|
| Ngày chứng từ (ngay_ct) | Ngày | ✅ | Ngày ghi sổ |
| Số chứng từ (so_ct) | Text | ✅ | Số hiệu chứng từ |
| Loại chứng từ (ma_ct) | Lookup | ✅ | Từ danh mục chứng từ |
| Tài khoản Nợ (ma_tk_no) | Lookup | ✅ | Từ danh mục tài khoản |
| Tài khoản Có (ma_tk_co) | Lookup | ✅ | Từ danh mục tài khoản |
| Số tiền (so_tien) | Tiền tệ | ✅ | Số tiền ghi sổ |
| Diễn giải (dien_giai) | Text | ❌ | Nội dung chi tiết |
| Trạng thái (status) | Combo | | 1=Nháp, 2=Đã ghi sổ, 0=Hủy |

---

## 3️⃣ CÁC FILE ĐÃ TẠO

```
App_Data/
├── ISWIFT/
│   ├── Dir/
│   │   └── nhatkinkt.isf          (Form nhập liệu)
│   ├── Grid/
│   │   └── nhatkinkt.isf          (Danh sách)
│   ├── Lookup/
│   │   └── nhatkinkt.isf          (Tìm kiếm)
│   ├── Filter/
│   │   └── nhatkinkt.isf          (Lọc dữ liệu)
│   └── Report/
│       └── nhatkinkt.xml          (Báo cáo)
└── SQL/
    └── CreateTable_nhatkinkt.sql  (Tạo bảng)
```

---

## 4️⃣ HƯỚNG DẪN CÀI ĐẶT

### Bước 1: Tạo bảng trong Database

```sql
-- Chạy script: App_Data/SQL/CreateTable_nhatkinkt.sql
-- Hoặc chạy SQL tương đương
```

### Bước 2: Kiểm tra các file XML

Đảm bảo các file nằm đúng vị trí:
- `nhatkinkt.isf` trong thư mục `Dir` (form nhập liệu)
- `nhatkinkt.isf` trong thư mục `Grid` (danh sách)
- `nhatkinkt.isf` trong thư mục `Lookup` (tìm kiếm)
- `nhatkinkt.isf` trong thư mục `Filter` (lọc)
- `nhatkinkt.xml` trong thư mục `Report` (báo cáo)

### Bước 3: Cấp quyền truy cập (nếu cần)

Thêm module vào menu nếu project có tính năng quản lý menu.

---

## 5️⃣ HƯỚNG DẪN SỬ DỤNG

### Nhập liệu nhật kí mới

1. Mở module "Nhật kí kế toán"
2. Nhấn nút **"Thêm"** (New)
3. Điền thông tin:
   - **Ngày chứng từ**: Ngày ghi sổ (tự động là ngày hôm nay)
   - **Số chứng từ**: VD: DH-001, CT-2026-001
   - **Loại chứng từ**: Chọn từ dropdown (Phiếu chi, Phiếu thu, v.v.)
   - **Tài khoản Nợ**: Chọn tài khoản (VD: 1001 - Tiền mặt)
   - **Tài khoản Có**: Chọn tài khoản (VD: 5001 - Thu nhập)
   - **Số tiền**: Nhập số tiền (VD: 1,000,000)
   - **Diễn giải**: Mô tả giao dịch (VD: Thu tiền bán hàng ngày 01/06/2026)
4. Nhấn **"Lưu"** (Save)

### Tìm kiếm nhật kí

1. Vào **Danh sách** (Grid)
2. Dùng thanh **Tìm kiếm** để nhập:
   - Số chứng từ
   - Ngày
   - Tài khoản
3. Nhấn **"Tìm"** (Search)

### Lọc dữ liệu

1. Nhấn nút **"Lọc"** (Filter)
2. Thiết lập điều kiện:
   - **Từ ngày - Đến ngày**: Chọn khoảng thời gian
   - **Loại chứng từ**: Chọn loại cụ thể
   - **Trạng thái**: Nháp / Đã ghi sổ / Hủy
3. Nhấn **"Áp dụng"** (Apply)

### Xuất báo cáo

1. Chọn một nhật kí trong danh sách
2. Nhấn nút **"In"** (Print) hoặc **"Xuất"** (Export)
3. Chọn định dạng: PDF hoặc Excel

---

## 6️⃣ HƯỚNG DẪN LẬP TRÌNH (CODE)

### A. Cấu trúc file XML

File `nhatkinkt.isf` (Dir) bao gồm:

```xml
<dir id="nhatkinkt" table="nhatkinkt" fieldKey="id_nhatki">
  <!-- 1. Tiêu đề -->
  <title v="Nhật kí kế toán" e="Journal Entry"></title>
  
  <!-- 2. Form nhập liệu -->
  <forms>
    <form>
      <fields>
        <!-- Các trường dữ liệu -->
        <field name="ngay_ct" dataType="D">
          <text v="Ngày chứng từ" e="Voucher Date"></text>
        </field>
        <!-- ... các field khác ... -->
      </fields>
    </form>
  </forms>
  
  <!-- 3. Code JavaScript xử lý sự kiện -->
  <js>
    <text>
      <![CDATA[
        function dir$nhatkinkt(p) { ... }
        dir$nhatkinkt.prototype.afterLookup = function(...) { ... }
      ]]>
    </text>
  </js>
  
  <!-- 4. Câu lệnh SQL -->
  <script>
    <query>
      <text>
        <![CDATA[
          SELECT ... FROM nhatkinkt WHERE id_nhatki = @id_nhatki
        ]]>
      </text>
    </query>
  </script>
</dir>
```

### B. Các điểm mở rộng

**1. Thêm trường mới:**

```xml
<field name="ten_khach_hang" label="1" field="-">
  <text v="Tên khách hàng" e="Customer Name"></text>
</field>
```

**2. Thêm xác thực dữ liệu:**

```javascript
dir$nhatkinkt.prototype.beforeSave = function() {
  var p = this._dir;
  if(p.valForm('so_tien') <= 0) {
    alert('Số tiền phải lớn hơn 0!');
    return false;
  }
  return true;
}
```

**3. Tính toán tự động:**

```javascript
dir$nhatkinkt.prototype.afterLookup = function(fieldname, row) {
  var p = this._dir;
  if(fieldname == 'ma_tk_no') {
    // Tự động điền tên tài khoản
    p.valForm('ten_tk_no', row['ten_tk']);
  }
}
```

### C. Thêm chức năng "Ghi sổ" (Post)

```xml
<button id="post">
  <text v="Ghi sổ" e="Post"></text>
</button>

<script>
  function post() {
    UPDATE nhatkinkt SET status = 2 WHERE id_nhatki = @id_nhatki
  }
</script>
```

### D. Tạo báo cáo tổng hợp

```xml
<!-- Trong file Report/nhatkinkt.xml -->
<query>
  <text>
    <![CDATA[
    SELECT 
      ma_tk, ten_tk,
      SUM(CASE WHEN type='Nợ' THEN so_tien ELSE 0 END) as so_no,
      SUM(CASE WHEN type='Có' THEN so_tien ELSE 0 END) as so_co,
      SUM(CASE WHEN type='Nợ' THEN so_tien ELSE 0 END) - 
      SUM(CASE WHEN type='Có' THEN so_tien ELSE 0 END) as so_du
    FROM nhatkinkt
    GROUP BY ma_tk, ten_tk
    ]]>
  </text>
</query>
```

---

## 7️⃣ CÁC TRUY VẤN SQL THƯỜNG DÙNG

### Xem tất cả nhật kí theo khoảng thời gian:

```sql
SELECT * FROM nhatkinkt 
WHERE ngay_ct BETWEEN '2026-01-01' AND '2026-06-01'
ORDER BY ngay_ct DESC
```

### Xem tổng tiền theo tài khoản:

```sql
SELECT 
  ma_tk_no as 'Tài khoản',
  SUM(so_tien) as 'Tổng Nợ'
FROM nhatkinkt 
GROUP BY ma_tk_no
```

### Xem nhật kí chưa ghi sổ:

```sql
SELECT * FROM nhatkinkt 
WHERE status = 1
ORDER BY ngay_ct DESC
```

### Lấy số chứng từ cuối cùng:

```sql
SELECT TOP 1 so_ct FROM nhatkinkt 
ORDER BY id_nhatki DESC
```

---

## 8️⃣ LỖI THƯỜNG GẶP & GIẢI PHÁP

| Lỗi | Nguyên nhân | Giải pháp |
|-----|------------|----------|
| Không tìm thấy tài khoản | Tài khoản không tồn tại | Kiểm tra danh mục tài khoản |
| Lỗi lưu dữ liệu | SQL sai, bảng không tồn tại | Chạy CreateTable_nhatkinkt.sql |
| Không hiển thị form | File XML không đúng vị trí | Kiểm tra đường dẫn file |
| Dropdown không hoạt động | Lookup config sai | Kiểm tra `lookupInfo` trong XML |

---

## 9️⃣ MƯỚC TIẾP THEO (TÙYỆU ĐỀI)

- [ ] Tạo báo cáo Sổ cái chi tiết
- [ ] Thêm chức năng "Đảo ngược ghi sổ" (Reverse posting)
- [ ] Thêm kiểm soát tồn tại Số chứng từ trùng
- [ ] Tích hợp với module bán hàng/mua hàng
- [ ] Thêm chứng chỉ số dư tài khoản

---

## 🔟 HỖ TRỢ

Nếu có câu hỏi hoặc muốn thêm tính năng:
1. Kiểm tra file hướng dẫn này
2. Xem ví dụ trong các file XML khác (dmtkkt, dmchungtu)
3. Liên hệ với đội hỗ trợ phát triển

---

**Phiên bản**: 1.0  
**Ngày tạo**: 01/06/2026  
**Tác giả**: Development Team
