// HƯỚNG DẪN LẬP TRÌNH NHẬT KÍ KẾ TOÁN - QUICK START

// ========================================
// 1. CẤU TRÚC FORM (XML)
// ========================================

/* 
File: App_Data/ISWIFT/Dir/nhatkinkt.isf
- <dir id="nhatkinkt"> : ID của form
- <table="nhatkinkt"> : Tên bảng database
- <fieldKey="id_nhatki"> : Khóa chính
- <fields> : Danh sách các trường nhập liệu
*/

// ========================================
// 2. KIỂU DỮ LIỆU (dataType)
// ========================================

dataType="D"   // Date - Ngày
dataType="N"   // Number - Số
dataType="I"   // Integer - Số nguyên
dataType="B"   // Boolean - Có/Không
(không có)     // String/Text - Văn bản mặc định

// ========================================
// 3. LOẠI TRƯỜNG (fieldType)
// ========================================

fieldType="PK"        // Primary Key (Khóa chính)
fieldType="EX"        // External/Computed (Tính toán)
fieldType="EXParam"   // External Parameter

// ========================================
// 4. LOẠI HIỂN THỊ (viewType)
// ========================================

viewType="Lookup"      // Dropdown tìm kiếm từ bảng khác
viewType="Combobox"    // Dropdown cố định
viewType="AutoIncrease" // Tự động tăng

// ========================================
// 5. THÊM TRƯỜNG MỚI
// ========================================

<field name="dia_chi" label="1" field="-" importWidth="300">
  <text v="Địa chỉ" e="Address"></text>
</field>

// ========================================
// 6. THÊM DROPDOWN (Lookup)
// ========================================

<field name="ma_khach_hang" viewType="Lookup" label="1" field="1">
  <text v="Khách hàng" e="Customer"></text>
  <viewInfo 
    lookupType="One"                              // Chọn 1 giá trị
    lookupId="dmkhachang"                         // ID của lookup
    lookupKey="status = 1"                        // Điều kiện
    lookupCheck="1=1"                             // Check condition
    lookupRef="ten_kh"                            // Trường hiển thị
    lookupInfo="dmkhachang|ma_kh|ten_kh"          // Bảng|Key|Display
  />
</field>

// ========================================
// 7. THÊM COMBOBOX (Dropdown cố định)
// ========================================

<field name="kieu_giao_dich" viewType="Combobox" label="1" field="2">
  <text v="Kiểu giao dịch" e="Transaction Type"></text>
  <viewInfo>
    <options>
      <option val="1"><text v="Mua hàng" e="Purchase"></text></option>
      <option val="2"><text v="Bán hàng" e="Sales"></text></option>
      <option val="3"><text v="Chuyển nhượng" e="Transfer"></text></option>
    </options>
  </viewInfo>
</field>

// ========================================
// 8. JAVASCRIPT - SỰ KIỆN LOOKUP
// ========================================

dir$nhatkinkt.prototype.afterLookup = function(fieldname, row) {
  var p = this._dir;
  
  if(fieldname == 'ma_tk_no') {
    // Khi chọn tài khoản Nợ, tự động điền tên
    p.valForm('ten_tk_no', row['ten_tk']);
  }
  
  if(fieldname == 'ma_tk_co') {
    // Khi chọn tài khoản Có, tự động điền tên
    p.valForm('ten_tk_co', row['ten_tk']);
  }
  
  if(fieldname == 'ma_ct') {
    // Khi chọn loại chứng từ, tự động điền tên
    p.valForm('ten_ct', row['ten_ct']);
  }
}

// ========================================
// 9. JAVASCRIPT - KIỂM ĐỊNH (VALIDATION)
// ========================================

dir$nhatkinkt.prototype.beforeSave = function() {
  var p = this._dir;
  
  // Kiểm tra số tiền > 0
  if(p.valForm('so_tien') <= 0) {
    alert(N'Số tiền phải lớn hơn 0');
    return false;
  }
  
  // Kiểm tra tài khoản Nợ ≠ Tài khoản Có
  if(p.valForm('ma_tk_no') == p.valForm('ma_tk_co')) {
    alert(N'Tài khoản Nợ không được trùng với Tài khoản Có');
    return false;
  }
  
  return true; // Cho phép lưu
}

// ========================================
// 10. JAVASCRIPT - SAU KHI LƯU
// ========================================

dir$nhatkinkt.prototype.afterSave = function() {
  var p = this._dir;
  // Làm gì đó sau khi lưu xong
  alert(N'Nhật kí kế toán đã được lưu!');
}

// ========================================
// 11. SQL - TRUY VẤN DỮ LIỆU
// ========================================

-- Lấy dữ liệu một nhật kí
SELECT * FROM nhatkinkt WHERE id_nhatki = @id_nhatki

-- Lấy danh sách nhật kí
SELECT * FROM nhatkinkt 
WHERE ngay_ct BETWEEN @tu_ngay AND @den_ngay
ORDER BY ngay_ct DESC

-- Tính tổng theo tài khoản
SELECT 
  ma_tk_no,
  SUM(so_tien) as tong_no
FROM nhatkinkt
WHERE status = 2  -- Chỉ những cái đã ghi sổ
GROUP BY ma_tk_no

// ========================================
// 12. THÊM NÚT CUSTOM
// ========================================

<button id="ghiso">
  <text v="Ghi sổ" e="Post"></text>
</button>

<script>
  <ghiso>
    <text>
      <![CDATA[
UPDATE nhatkinkt 
SET status = 2, updated_date = GETDATE(), updated_by = '@@user'
WHERE id_nhatki = @id_nhatki
      ]]>
    </text>
  </ghiso>
</script>

// ========================================
// 13. THÊM GRID CON (Child Grid)
// ========================================

<form tabPageIndex="1">
  <text v="Chi tiết" e="Details"></text>
  <fields>
    <field name="nhatkinkt_chitiet" viewType="Grid">
      <text v="" e=""></text>
    </field>
  </fields>
</form>

<grid id="nhatkinkt_chitiet" table="nhatkinkt_chitiet" 
      fieldKey="id_chi_tiet" readOnly="false">
  <fields>
    <field name="id_nhatki" foreignField="id_nhatki" hidden="true"/>
    <field name="id_chi_tiet" fieldType="PK" hidden="true"/>
    <field name="mo_ta" width="300"/>
    <field name="so_tien" dataType="N" format="Money" width="150"/>
  </fields>
</grid>

// ========================================
// 14. HIỂN THỊ THEO ĐIỀU KIỆN
// ========================================

<field name="so_tam_ung" label="1" field="-" 
       hidden="false"  // Ẩn nếu hidden="true"
       readOnly="false" // Chỉ đọc nếu readOnly="true"
>
  <text v="Tạm ứng" e="Advance"></text>
</field>

// ========================================
// 15. GỌI FUNCTION TỪ JAVASCRIPT
// ========================================

// Lấy giá trị từ form
var ngay = p.valForm('ngay_ct');        // Lấy giá trị
var so_tien = p.valForm('so_tien');

// Gán giá trị
p.valForm('ten_tk_no', 'Tiền mặt');     // Gán giá trị

// Disable/Enable field
p.setDisabled('ma_ct', true);           // Disable
p.setDisabled('ma_ct', false);          // Enable

// Alert
alert(N'Thông báo: Lưu thành công');

// Confirm
if(confirm(N'Bạn chắc chắn muốn xóa?')) { ... }

// ========================================
// 16. FORMAT DỮ LIỆU
// ========================================

format="U"      // Chữ hoa (UPPERCASE)
format="L"      // Chữ thường (lowercase)
format="Money"  // Tiền (định dạng 1,000.00)
format="Qty"    // Số lượng
format="Percent" // Phần trăm

// ========================================
// 17. THÊM MESSAGE (THÔNG BÁO)
// ========================================

<messages>
  <message val="tongTienVuotQuy">
    <text v="Tổng tiền không được vượt quá quy định!" 
          e="Total amount exceeds the limit!"/>
  </message>
</messages>

// ========================================
// 18. VÍ DỤ ĐẦY ĐỦ
// ========================================

/* 
File XML hoàn chỉnh cho nhật kí kế toán:

<dir id="nhatkinkt" table="nhatkinkt" fieldKey="id_nhatki">
  <title v="Nhật kí kế toán" e="Journal Entry"></title>
  
  <forms>
    <form columns="120,120,120">
      <fields>
        <!-- Ngày -->
        <field name="ngay_ct" dataType="D" label="1" field="1" allowBlank="false">
          <text v="Ngày chứng từ" e="Date"></text>
        </field>
        
        <!-- Số chứng từ -->
        <field name="so_ct" label="1" field="1" allowBlank="false">
          <text v="Số chứng từ" e="Voucher No"></text>
        </field>
        
        <!-- Tài khoản Nợ -->
        <field name="ma_tk_no" viewType="Lookup" label="1" field="1" allowBlank="false">
          <text v="Tài khoản Nợ" e="Debit Account"></text>
          <viewInfo lookupType="One" lookupId="dmtkkt" 
                    lookupKey="status=1" lookupRef="ten_tk"
                    lookupInfo="dmtkkt|ma_tk|ten_tk"/>
        </field>
        
        <!-- Tài khoản Có -->
        <field name="ma_tk_co" viewType="Lookup" label="1" field="1" allowBlank="false">
          <text v="Tài khoản Có" e="Credit Account"></text>
          <viewInfo lookupType="One" lookupId="dmtkkt"
                    lookupKey="status=1" lookupRef="ten_tk"
                    lookupInfo="dmtkkt|ma_tk|ten_tk"/>
        </field>
        
        <!-- Số tiền -->
        <field name="so_tien" dataType="N" format="Money" label="1" 
               field="1" allowBlank="false">
          <text v="Số tiền" e="Amount"></text>
        </field>
        
        <!-- Diễn giải -->
        <field name="dien_giai" label="1" field="-">
          <text v="Diễn giải" e="Description"></text>
        </field>
      </fields>
    </form>
  </forms>
  
  <js>
    <text>
      <![CDATA[
function dir$nhatkinkt(p) { this.constructor(p); }
dir$nhatkinkt.prototype = new DirEvent();

dir$nhatkinkt.prototype.afterLookup = function(f, row) {
  var p = this._dir;
  if(f == 'ma_tk_no') p.valForm('ten_tk_no', row['ten_tk']);
  if(f == 'ma_tk_co') p.valForm('ten_tk_co', row['ten_tk']);
}

dir$nhatkinkt.prototype.beforeSave = function() {
  var p = this._dir;
  if(p.valForm('so_tien') <= 0) {
    alert(N'Số tiền phải > 0');
    return false;
  }
  return true;
}
      ]]>
    </text>
  </js>
  
  <script>
    <query>
      <text>
        <![CDATA[
SELECT * FROM nhatkinkt WHERE id_nhatki = @id_nhatki
        ]]>
      </text>
    </query>
  </script>
</dir>
*/

// ========================================
// CHÚC BẠN THÀNH CÔNG!
// ========================================
