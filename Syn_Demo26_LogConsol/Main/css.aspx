<%@ Page Title="" Language="vb" AutoEventWireup="false" MasterPageFile="~/Main/SubMain.Master" Inherits="ISWIFT.Sys.Web.APage" %>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentHeader" runat="server">
    
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentBody" runat="server">

<body class="modal-open">


    <div id="bodyWrapper" style="margin: 0; padding: 4px;">
        <div id="mainSplitter" class=" dhxlayout_base_dhx_skyblue">
			<div class="dhx_cell_layout">
			</div>
			<div class="dhx_cell_cont_layout">
				<div id="content">
					<div id="DIR_s41_Grid" class="dir" style="position: fixed; width: 100%;">
						<label class="text-title-grid">Báo giá vận chuyển hàng biển FCL</label>
						<label class="sub-title-grid">Thêm, sửa, xóa...</label>
						<div class="divider-line"></div>
						<div style="padding-top: 3px;width: 100%;">
							<div class="col-xs-14 col-sm-14 grid-parent">
								<table class="table-itembar" grid-index="0">
									<tbody>
										<tr>
											<td style="display:inline-flex;line-height:24px;padding-right:8px;cursor:pointer;" title="Thêm (Alt + N)" class="toolbar-add " id="TOOLBAR_s41_0_add">
												<div style="margin-right:4px;"></div>Thêm
											</td>
											<td style="display:inline-flex;line-height:24px;padding-right:8px;cursor:pointer;" title="Sửa (Ctrl + E, Alt + E)" class="toolbar-edit " id="TOOLBAR_s41_0_edit"><div style="margin-right:4px;"></div>Sửa
											</td>
											<td style="display:inline-flex;line-height:24px;padding-right:8px;cursor:pointer;" title="Xóa (Ctrl + D, Alt + D)" class="toolbar-delete mobile-hide" id="TOOLBAR_s41_0_delete"><div style="margin-right:4px;"></div>Xóa</td>
											<td style="display:inline-flex;line-height:24px;padding-right:8px;cursor:pointer;" title="Sao chép (Alt + U)" class="toolbar-copy mobile-hide" id="TOOLBAR_s41_0_copy"><div style="margin-right:4px;"></div>Sao chép</td>
											<td style="display:inline-flex;line-height:24px;padding-right:8px;cursor:pointer;" title="Xem (Alt + W)" class="toolbar-view mobile-hide" id="TOOLBAR_s41_0_view"><div style="margin-right:4px;"></div>Xem</td>
											<td title="-" class="toolbar-split mobile-hide" id="TOOLBAR_s41_0_split"><div></div></td><td title="Tìm kiếm" class="toolbar-find mobile-hide" id="TOOLBAR_s41_0_find"><div></div></td>
											<td title="-" class="toolbar-split mobile-hide" id="TOOLBAR_s41_0_split"><div></div></td><td title="Làm tươi" class="toolbar-refresh mobile-hide" id="TOOLBAR_s41_0_refresh"><div></div></td>
											<td title="Cố định cột" class="toolbar-freeze mobile-hide" id="TOOLBAR_s41_0_freeze"><div></div></td><td title="-" class="toolbar-split mobile-hide" id="TOOLBAR_s41_0_split"><div></div></td>
											<td style="display:inline-flex;line-height:24px;padding-right:8px;cursor:pointer;" title="In ấn (Alt + P)" class="toolbar-print " id="TOOLBAR_s41_0_print"><div style="margin-right:4px;"></div>In ấn</td>
											<td title="Kết xuất dữ liệu" class="toolbar-export mobile-hide" id="TOOLBAR_s41_0_export"><div></div></td>
											<td title="Mở rộng" class="toolbar-extend mobile-show" id="TOOLBAR_s41_0_extend"><div>Mở rộng <span class="caret caret-extend"></span></div></td>
										</tr>
									</tbody>
								</table>
								<img id="WAIT_s41" class="grid-icon-loading" style="display: none;" src="../Images/ic_loading.gif">
							</div>
							<div class="div-paging col-xs-10 col-sm-10" id="PAGE_s41_0">
								<ul class="pagination pagination-sm grid-page"></ul>
							</div>
						</div>
						
					</div>
				</div>
			</div>
		</div>
		<div class="dhxlayout_sep dhxlayout_sep_resize_v" style="left: 300px; top: 0px; width: 5px; height: 612px;"></div>
	</div>
	<div id="mainContent" style="width: 100%; overflow: auto;"></div>
    <div id="subcontent" style="position: fixed; z-index: 1500;">
		<div id="DIR_s41_Dir" class="dir modal" role="dialog" style="z-index: 2002; display: block;">
			<div class="modal-dialog modal-dialog-lg ui-draggable" role="document">
				<div class="modal-content">
					<div class="modal-header ui-draggable-handle">
						<button type="button" btnid="cancel" id="btnCancel" class="btn-close-form">
							<span class="icon-close-form">✖</span>
						</button>
						<button type="button" btnid="zoom" class="btn-close-form mobile-hide">
							<span class="icon-close-form" style="font-size: 20px;">□</span>
						</button>
						<button type="button" btnid="@info" class="btn-close-form">
							<span class="icon-close-form" style="font-size: 20px;">𝒾</span>
						</button>
						<p class="text-title-form">Báo giá vận chuyển hàng biển FCL</p>
					</div>
					<div class="modal-body" style="min-height: 0px;">
						<div class="form-horizontal">
							<div class="row">
								<div class="table-detail">
									<div class="table-scroll-horizontal">
										<div class="table-bottom">
											<table id="TABLE_s41_0" grid-index="0" class="table">
												<colgroup>
													<col style="width: auto;">
													<col class="grid-colgroup so_ct" style="width: 100px;">
													<col class="grid-colgroup ngay_ct" style="width: 120px;">
													<col class="grid-colgroup ma_gd" style="width: 100px;">
													<col class="grid-colgroup ma_ngv" style="width: 100px;">
													<col class="grid-colgroup ma_kh" style="width: 0px;">
													<col class="grid-colgroup ten_kh" style="width: 250px;">
													<col class="grid-colgroup ma_noi_di" style="width: 0px;">
													<col class="grid-colgroup ten_noi_di" style="width: 250px;">
													<col class="grid-colgroup ma_noi_den" style="width: 0px;">
													<col class="grid-colgroup ten_noi_den" style="width: 250px;">
													<col class="grid-colgroup ma_hang" style="width: 0px;">
													<col class="grid-colgroup ten_hang" style="width: 250px;">
													<col class="grid-colgroup ngay_hl" style="width: 120px;">
													<col class="grid-colgroup ngay_hld" style="width: 120px;">
													<col class="grid-colgroup ma_nt" style="width: 0px;">
													<col class="grid-colgroup dien_giai" style="width: 250px;">
													<col class="grid-colgroup status" style="width: 150px;">
													<col class="grid-colgroup unit_id" style="width: 120px;display:none;">
													<col class="grid-colgroup ma_unit" style="width: 100px;">
													<col class="grid-colgroup id" style="width: 0px;display:none;">
												</colgroup>
												<thead>
													<tr>
														<th style="position: relative; z-index: 10;"></th>
														<th class="grid-column so_ct C col-has-focus" style=""><div class="btn-header-options"></div><div class="col-header-resize"></div><span>Số c/từ</span></th>
														<th class="grid-column ngay_ct D col-has-focus" style=""><div class="btn-header-options"></div><div class="col-header-resize"></div><span>Ngày c/từ</span></th>
														<th class="grid-column ma_gd C col-has-focus" style=""><div class="btn-header-options"></div><div class="col-header-resize"></div><span>Giao dịch</span></th>
														<th class="grid-column ma_ngv C col-has-focus" style=""><div class="btn-header-options"></div><div class="col-header-resize"></div><span>Loại hàng hóa</span></th>
														<th class="grid-column ma_kh C col-has-focus" style=""><div class="btn-header-options"></div><div class="col-header-resize"></div><span>Mã khách hàng</span></th>
														<th class="grid-column ten_kh C" style=""><div class="col-header-resize"></div><span>Tên khách hàng</span></th>
														<th class="grid-column ma_noi_di C col-has-focus" style=""><div class="btn-header-options"></div><div class="col-header-resize"></div><span>Nơi đi</span></th>
														<th class="grid-column ten_noi_di C" style=""><div class="col-header-resize"></div><span>Nơi đi </span></th>
														<th class="grid-column ma_noi_den C col-has-focus" style=""><div class="btn-header-options"></div><div class="col-header-resize"></div><span>Nơi đến</span></th>
														<th class="grid-column ten_noi_den C" style=""><div class="col-header-resize"></div><span>Nơi đến </span></th>
														<th class="grid-column ma_hang C col-has-focus" style=""><div class="btn-header-options"></div><div class="col-header-resize"></div><span>Hãng tàu</span></th>
														<th class="grid-column ten_hang C" style=""><div class="col-header-resize"></div><span>Hãng tàu</span></th>
														<th class="grid-column ngay_hl D col-has-focus" style=""><div class="btn-header-options"></div><div class="col-header-resize"></div><span>Ngày hiệu lực</span></th>
														<th class="grid-column ngay_hld D col-has-focus" style=""><div class="btn-header-options"></div><div class="col-header-resize"></div><span>Ngày hiệu lực đến</span></th>
														<th class="grid-column ma_nt C col-has-focus" style=""><div class="btn-header-options"></div><div class="col-header-resize"></div><span>Ngoại tệ</span></th>
														<th class="grid-column dien_giai C col-has-focus" style=""><div class="btn-header-options"></div><div class="col-header-resize"></div><span>Diễn giải</span></th>
														<th class="grid-column status C col-has-focus" style=""><div class="btn-header-options"></div><div class="col-header-resize"></div><span>Trạng thái</span></th>
														<th class="grid-column unit_id I col-has-focus" style="display:none;"><div class="btn-header-options"></div><div class="col-header-resize"></div><span>Unit ID</span></th>
														<th class="grid-column ma_unit C" style=""><div class="col-header-resize"></div><span>Đơn vị</span></th>
														<th class="grid-column id N col-has-focus" style="display:none;"><div class="btn-header-options"></div><div class="col-header-resize"></div><span></span></th>
													</tr>
												</thead>
												<tbody id="BODY_s41_0" class="data">
													<tr>
														<td class="txt-right" style="position: relative; z-index: 9;">1</td>
														<td class="grid-cell so_ct C canfocus" style="" tabindex="1">143</td>
														<td class="grid-cell ngay_ct D canfocus focus" style="" tabindex="2">24/05/2023</td>
														<td class="grid-cell ma_gd C canfocus" style="" tabstop="0" tabindex="3">
															<select class="grid-input-field ma_gd C Combobox txt-center" disabled="" undefined="" tabstop="0" tabindex="4">
																<option value="BQ" selected="">Tạo phiếu mới</option>
																<option value="BG">Lấy từ báo giá</option>
															</select>
														</td>
														<td class="grid-cell ma_ngv C canfocus" style="" tabstop="0" tabindex="5">
															<select class="grid-input-field ma_ngv C Combobox txt-center" disabled="" undefined="" tabstop="0" tabindex="6">
																<option value="1" selected="">Xuất khẩu</option><option value="2">Nhập khẩu</option>
															</select>
														</td>
														<td class="grid-cell ma_kh C canfocus" style="" tabindex="7">0101300842</td>
														<td class="grid-cell ten_kh C canfocus" style="" tabindex="8">CÔNG TY TNHH PHÁT TRIỂN CÔNG NGHỆ THÁI SƠN</td>
														<td class="grid-cell ma_noi_di C canfocus" style="" tabindex="9">AEAJM</td>
														<td class="grid-cell ten_noi_di C canfocus" style="" tabindex="10">AJMAN</td>
														<td class="grid-cell ma_noi_den C canfocus" style="" tabindex="11">AERKT</td>
														<td class="grid-cell ten_noi_den C canfocus" style="" tabindex="12">RAS AL KHAIMAH</td>
														<td class="grid-cell ma_hang C canfocus" style="" tabindex="13"></td>
														<td class="grid-cell ten_hang C canfocus" style="" tabindex="14"></td>
														<td class="grid-cell ngay_hl D canfocus" style="" tabindex="15">24/05/2023</td>
														<td class="grid-cell ngay_hld D canfocus" style="" tabindex="16">31/05/2023</td>
														<td class="grid-cell ma_nt C canfocus" style="" tabindex="17">VND</td>
														<td class="grid-cell dien_giai C canfocus" style="" tabindex="18"></td>
														<td class="grid-cell status C canfocus" style="" tabstop="0" tabindex="19">
															<select class="grid-input-field status C Combobox txt-center" disabled="" undefined="" tabstop="0" tabindex="20">
																<option value="4">Treo</option><option value="5" selected="">Lập báo giá</option>
																<option value="7">Đã duyệt</option><option value="9">Hủy</option>
															</select>
														</td>
														<td class="grid-cell unit_id I txt-right canfocus" style="display:none;" tabstop="0" tabindex="21">1</td>
														<td class="grid-cell ma_unit C canfocus" style="" tabindex="22">CTY</td>
														<td class="grid-cell id N txt-right canfocus" style="display:none;" tabstop="0" tabindex="23">1 658</td>
													</tr>
													<tr>
														<td class="txt-right" style="position: relative; z-index: 9;">2</td>
														<td class="grid-cell so_ct C canfocus" style="" tabindex="24">142</td>
														<td class="grid-cell ngay_ct D canfocus" style="" tabindex="25">23/05/2023</td>
														<td class="grid-cell ma_gd C canfocus" style="" tabstop="0" tabindex="26">
														<select class="grid-input-field ma_gd C Combobox txt-center" disabled="" undefined="" tabstop="0" tabindex="27">
															<option value="BQ">Tạo phiếu mới</option>
															<option value="BG" selected="">Lấy từ báo giá</option>
														</select>
														</td>
														<td class="grid-cell ma_ngv C canfocus" style="" tabstop="0" tabindex="28">
															<select class="grid-input-field ma_ngv C Combobox txt-center" disabled="" undefined="" tabstop="0" tabindex="29">
																<option value="1">Xuất khẩu</option>
																<option value="2" selected="">Nhập khẩu</option>
															</select>
														</td>
														<td class="grid-cell ma_kh C canfocus" style="" tabindex="30">VTP09</td>
														<td class="grid-cell ten_kh C canfocus" style="" tabindex="31">VÕ THÀNH PHÁT</td>
														<td class="grid-cell ma_noi_di C canfocus" style="" tabindex="32">VNBAI</td>
														<td class="grid-cell ten_noi_di C canfocus" style="" tabindex="33">Cửa Khẩu Bắc Đai - An Giang</td>
														<td class="grid-cell ma_noi_den C canfocus" style="" tabindex="34">VNBAN</td>
														<td class="grid-cell ten_noi_den C canfocus" style="" tabindex="35">Cảng Ba Ngòi - Khánh Hòa</td>
														<td class="grid-cell ma_hang C canfocus" style="" tabindex="36">WINWAY</td>
														<td class="grid-cell ten_hang C canfocus" style="" tabindex="37">CÔNG TY TNHH TIẾP VẬN WINWAY</td>
														<td class="grid-cell ngay_hl D canfocus" style="" tabindex="38">23/05/2023</td>
														<td class="grid-cell ngay_hld D canfocus" style="" tabindex="39">31/05/2023</td>
														<td class="grid-cell ma_nt C canfocus" style="" tabindex="40">VND</td>
														<td class="grid-cell dien_giai C canfocus" style="" tabindex="41"></td>
														<td class="grid-cell status C canfocus" style="" tabstop="0" tabindex="42">
															<select class="grid-input-field status C Combobox txt-center" disabled="" undefined="" tabstop="0" tabindex="43">
																<option value="4">Treo</option>
																<option value="5" selected="">Lập báo giá</option>
																<option value="7">Đã duyệt</option>
																<option value="9">Hủy</option>
															</select>
														</td>
														<td class="grid-cell unit_id I txt-right canfocus" style="display:none;" tabstop="0" tabindex="44">1</td>
														<td class="grid-cell ma_unit C canfocus" style="" tabindex="45">CTY</td>
														<td class="grid-cell id N txt-right canfocus" style="display:none;" tabstop="0" tabindex="46">1 642</td>
													</tr>
													<tr>
														<td class="txt-right" style="position: relative; z-index: 9;">3</td>
														<td class="grid-cell so_ct C canfocus" style="" tabindex="47">141</td>
														<td class="grid-cell ngay_ct D canfocus" style="" tabindex="48">23/05/2023</td>
														<td class="grid-cell ma_gd C canfocus" style="" tabstop="0" tabindex="49">
															<select class="grid-input-field ma_gd C Combobox txt-center" disabled="" undefined="" tabstop="0" tabindex="50">
																<option value="BQ">Tạo phiếu mới</option>
																<option value="BG" selected="">Lấy từ báo giá</option>
															</select>
														</td>
														<td class="grid-cell ma_ngv C canfocus" style="" tabstop="0" tabindex="51">
															<select class="grid-input-field ma_ngv C Combobox txt-center" disabled="" undefined="" tabstop="0" tabindex="52">
																<option value="1" selected="">Xuất khẩu</option>
																<option value="2">Nhập khẩu</option>
															</select>
														</td>
														<td class="grid-cell ma_kh C canfocus" style="" tabindex="53">VTP09</td>
														<td class="grid-cell ten_kh C canfocus" style="" tabindex="54">VÕ THÀNH PHÁT</td>
														<td class="grid-cell ma_noi_di C canfocus" style="" tabindex="55">VNBAI</td>
														<td class="grid-cell ten_noi_di C canfocus" style="" tabindex="56">Cửa Khẩu Bắc Đai - An Giang</td>
														<td class="grid-cell ma_noi_den C canfocus" style="" tabindex="57">VNBAN</td>
														<td class="grid-cell ten_noi_den C canfocus" style="" tabindex="58">Cảng Ba Ngòi - Khánh Hòa</td>
														<td class="grid-cell ma_hang C canfocus" style="" tabindex="59">WINWAY</td>
														<td class="grid-cell ten_hang C canfocus" style="" tabindex="60">CÔNG TY TNHH TIẾP VẬN WINWAY</td>
														<td class="grid-cell ngay_hl D canfocus" style="" tabindex="61">23/05/2023</td>
														<td class="grid-cell ngay_hld D canfocus" style="" tabindex="62">31/05/2023</td>
														<td class="grid-cell ma_nt C canfocus" style="" tabindex="63">VND</td>
														<td class="grid-cell dien_giai C canfocus" style="" tabindex="64"></td>
														<td class="grid-cell status C canfocus" style="" tabstop="0" tabindex="65">
															<select class="grid-input-field status C Combobox txt-center" disabled="" undefined="" tabstop="0" tabindex="66">
																<option value="4">Treo</option>
																<option value="5" selected="">Lập báo giá</option>
																<option value="7">Đã duyệt</option>
																<option value="9">Hủy</option>
															</select>
														</td>
														<td class="grid-cell unit_id I txt-right canfocus" style="display:none;" tabstop="0" tabindex="67">1</td>
														<td class="grid-cell ma_unit C canfocus" style="" tabindex="68">CTY</td>
														<td class="grid-cell id N txt-right canfocus" style="display:none;" tabstop="0" tabindex="69">1 641</td>
													</tr>
													<tr>
														<td class="txt-right" style="position: relative; z-index: 9;">4</td>
														<td class="grid-cell so_ct C canfocus" style="" tabindex="70">134</td>
														<td class="grid-cell ngay_ct D canfocus" style="" tabindex="71">16/05/2023</td>
														<td class="grid-cell ma_gd C canfocus" style="" tabstop="0" tabindex="72">
															<select class="grid-input-field ma_gd C Combobox txt-center" disabled="" undefined="" tabstop="0" tabindex="73">
																<option value="BQ">Tạo phiếu mới</option>
																<option value="BG" selected="">Lấy từ báo giá</option>
															</select>
														</td>
														<td class="grid-cell ma_ngv C canfocus" style="" tabstop="0" tabindex="74">
															<select class="grid-input-field ma_ngv C Combobox txt-center" disabled="" undefined="" tabstop="0" tabindex="75">
																<option value="1">Xuất khẩu</option>
																<option value="2">Nhập khẩu</option>
															</select>
														</td>
														<td class="grid-cell ma_kh C canfocus" style="" tabindex="76">KH2802449594</td>
														<td class="grid-cell ten_kh C canfocus" style="" tabindex="77">TRƯỜNG TRUNG HỌC CƠ SỞ NGUYỄN HỒNG LỄ</td>
														<td class="grid-cell ma_noi_di C canfocus" style="" tabindex="78">VNBAI</td>
														<td class="grid-cell ten_noi_di C canfocus" style="" tabindex="79">Cửa Khẩu Bắc Đai - An Giang</td>
														<td class="grid-cell ma_noi_den C canfocus" style="" tabindex="80">VNBAN</td>
														<td class="grid-cell ten_noi_den C canfocus" style="" tabindex="81">Cảng Ba Ngòi - Khánh Hòa</td>
														<td class="grid-cell ma_hang C canfocus" style="" tabindex="82">WINWAY</td>
														<td class="grid-cell ten_hang C canfocus" style="" tabindex="83">CÔNG TY TNHH TIẾP VẬN WINWAY</td>
														<td class="grid-cell ngay_hl D canfocus" style="" tabindex="84">31/05/2022</td>
														<td class="grid-cell ngay_hld D canfocus" style="" tabindex="85">30/06/2023</td>
														<td class="grid-cell ma_nt C canfocus" style="" tabindex="86">VND</td>
														<td class="grid-cell dien_giai C canfocus" style="" tabindex="87"></td>
														<td class="grid-cell status C canfocus" style="" tabstop="0" tabindex="88">
															<select class="grid-input-field status C Combobox txt-center" disabled="" undefined="" tabstop="0" tabindex="89">
																<option value="4">Treo</option><option value="5">Lập báo giá</option>
																<option value="7" selected="">Đã duyệt</option>
																<option value="9">Hủy</option>
															</select>
														</td>
														<td class="grid-cell unit_id I txt-right canfocus" style="display:none;" tabstop="0" tabindex="90">1</td>
														<td class="grid-cell ma_unit C canfocus" style="" tabindex="91">CTY</td>
														<td class="grid-cell id N txt-right canfocus" style="display:none;" tabstop="0" tabindex="92">1 576</td>
													</tr>
												</tbody>
											</table>
										</div>
									</div>
								</div>
							</div>
						</div>
					
						<div class="form-horizontal">
							<div class="row">
								<div class="modal-body-header">
									<div class="modal-left-240">
										<div class="form-group">
											<div class="col-xs-24 col-120">
												<label class="control-label ma_gd">Giao dịch</label>
											</div>
											<div class="col-xs-24 col-120">
												<select class="input-field ma_gd C form-control materail-input" disabled="disabled" style="" tabindex="94" tabstop="0">
													<option value="BQ" selected="">Tạo phiếu mới</option>
													<option value="BG">Lấy từ báo giá</option>
												</select>
											</div>
											<div class="col-xs-24 col-120 invisible">
												<label class="control-label tt">
													<a onclick="getRequest(this);">(Từ báo giá)</a> 
												</label>
											</div>
											<div class="col-xs-24 col-100">
												<label class="control-label ma_ngv">Loại hàng hóa</label>
											</div>
											<div class="col-xs-24 col-120">
												<select class="input-field ma_ngv C form-control materail-input" disabled="disabled" style="" tabindex="95" tabstop="0">
													<option value="1" selected="">Xuất khẩu</option>
													<option value="2">Nhập khẩu</option>
												</select>
											</div>
										</div>
										<div class="form-group">
											<div class="col-xs-24 col-120">
												<label class="control-label ma_kh">Mã khách hàng</label>
											</div>
											<div class="col-xs-24 col-120">
												<input value="0101300842" spellcheck="false" type="text" class="input-field ma_kh C Lookup form-control materail-input C" style="text-transform: uppercase;" disabled="" maxlength="32" tabindex="96">
												<span class="icon-lookup btn-lookup" data-toggle="modal"></span>
											</div>
											<div class="col-xs-24 col-fill-240">
												<input value="CÔNG TY TNHH PHÁT TRIỂN CÔNG NGHỆ THÁI SƠN" spellcheck="false" type="text" class="input-field ten_kh C  form-control materail-input C" tabstop="0" style="" readonly="" disabled="" tabindex="97">
											</div>
										</div>
										<div class="form-group">
											<div class="col-xs-24 col-120">
												<label class="control-label ma_noi_di">Nơi đi</label>
											</div>
											<div class="col-xs-24 col-120">
												<input value="AEAJM" spellcheck="false" type="text" class="input-field ma_noi_di C Lookup form-control materail-input C" style="text-transform: uppercase;" maxlength="32" tabindex="98">
												<span class="icon-lookup btn-lookup" data-toggle="modal"></span>
											</div>
											<div class="col-xs-24 col-150">
												<input value="AJMAN" spellcheck="false" type="text" class="input-field ten_noi_di C  form-control materail-input C" tabstop="0" style="" readonly="" disabled="" tabindex="99">
											</div>
											<div class="col-xs-24 col-120">
												<label class="control-label ma_dk_gh">Điều kiện giao hàng</label>
											</div>
											<div class="col-xs-24 col-70">
												<select class="input-field ma_dk_gh C form-control materail-input" disabled="" style="" tabindex="100">
													<option value="1" selected="">CFS</option><option value="2">CY</option>
													<option value="3">DOOR</option>
												</select>
											</div>
										</div>
										<div class="form-group">
											<div class="col-xs-24 col-120">
												<label class="control-label ma_noi_den">Nơi đến</label>
											</div>
											<div class="col-xs-24 col-120">
												<input value="AERKT" spellcheck="false" type="text" class="input-field ma_noi_den C Lookup form-control materail-input C" style="text-transform: uppercase;" maxlength="32" tabindex="101">
												<span class="icon-lookup btn-lookup" data-toggle="modal"></span>
											</div>
											<div class="col-xs-24 col-150">
												<input value="RAS AL KHAIMAH" spellcheck="false" type="text" class="input-field ten_noi_den C  form-control materail-input C" tabstop="0" style="" readonly="" disabled="" tabindex="102">
											</div>
											<div class="col-xs-24 col-120">
												<label class="control-label ma_dk_nh">Điều kiện nhận hàng</label>
											</div>
											<div class="col-xs-24 col-70">
												<select class="input-field ma_dk_nh C form-control materail-input" disabled="" style="" tabindex="103">
													<option value="1" selected="">CFS</option>
													<option value="2">CY</option>
													<option value="3">DOOR</option>
												</select>
											</div>
										</div>
										<div class="form-group">
											<div class="col-xs-24 col-120">
												<label class="control-label ds_cong">Container</label>
											</div>
											<div class="col-xs-24 col-fill-120">
												<input value="20GP,40GP,40FL" spellcheck="false" type="text" class="input-field ds_cong C Lookup form-control materail-input C" style="text-transform: uppercase;" maxlength="500" tabindex="104">
												<span class="icon-lookup btn-lookup" data-toggle="modal"></span>
											</div>
										</div>
										<div class="form-group">
											<div class="col-xs-24 col-350">
												<label class="control-label tt2">Thông tin vận chuyển
													<a onclick="getRequest2(this);">(Lấy số liệu)</a>
												</label>
											</div>
											<div class="col-xs-24 col-50">
												<input value="" spellcheck="false" type="text" class="input-field tt2 C  form-control materail-input C" tabstop="0" style="" readonly="" disabled="" tabindex="105">
											</div>
										</div>
										<div class="form-group">
											<div class="col-xs-24 col-120">
												<label class="control-label ma_hang">Hãng tàu/ Đại lý</label>
											</div>
											<div class="col-xs-24 col-120">
												<input value="" spellcheck="false" type="text" class="input-field ma_hang C Lookup form-control materail-input C" style="text-transform: uppercase;" disabled="" maxlength="32" tabindex="106">
												<span class="icon-lookup btn-lookup" data-toggle="modal"></span>
											</div>
											<div class="col-xs-24 col-fill-240">
												<input value="" spellcheck="false" type="text" class="input-field ten_hang C  form-control materail-input C" tabstop="0" style="" readonly="" disabled="" tabindex="107">
											</div>
										</div>
										<div class="form-group">
											<div class="col-xs-24 col-120">
												<label class="control-label ds_ngay">Lịch vận chuyển</label>
											</div>
											<div class="col-xs-24 col-120">
												<input value="" spellcheck="false" type="text" class="input-field ds_ngay C Lookup form-control materail-input C" style="text-transform: uppercase;" disabled="" maxlength="500" tabindex="108">
												<span class="icon-lookup btn-lookup" data-toggle="modal"></span>
											</div>
											<div class="col-xs-24 col-100">
												<label class="control-label ngay_hl">Hiệu lực từ/ đến:</label>
											</div>
											<div class="col-xs-24 col-120">
												<input value="24/05/2023" spellcheck="false" type="text" class="input-field ngay_hl D  form-control materail-input D" style="" disabled="" tabindex="109">
												<span class="btn-lookup btn-calendar"></span>
											</div>
											<div class="col-xs-24 col-120">
												<input value="31/05/2023" spellcheck="false" type="text" class="input-field ngay_hld D  form-control materail-input D" style="" disabled="" tabindex="110">
												<span class="btn-lookup btn-calendar"></span>
											</div>
										</div>
										<div class="form-group">
											<div class="col-xs-24 col-120">
												<label class="control-label dien_giai">Diễn giải</label>
											</div>
											<div class="col-xs-24 col-fill-120">
												<input value="" spellcheck="false" type="text" class="input-field dien_giai C  form-control materail-input C" style="" disabled="" maxlength="256" tabindex="111">
											</div>
										</div>
										<div class="form-group form-group-hidden">
											<div class="col-xs-24 col-120">
												<label class="control-label id"></label>
											</div>
											<div class="col-xs-24 col-120">
												<input value="1 658" spellcheck="false" type="text" class="input-field id N  txt-right form-control materail-input N" tabstop="0" style="" disabled="" tabindex="112">
											</div>
										</div>
										<div class="form-group">
											<div class="col-xs-24 col-120">
												<label class="control-label id_yc"></label>
											</div>
											<div class="col-xs-24 col-120">
												<input value="0" spellcheck="false" type="text" class="input-field id_yc N  txt-right form-control materail-input N" style="" disabled="" tabindex="113">
											</div>
										</div>
									</div>
									<div class="modal-right-240">
										<div class="form-group">
											<div class="col-xs-24 col-60">
												<label class="control-label unit_id">Đơn vị</label>
											</div>
											<div class="col-xs-24 col-180">
												<select class="input-field unit_id I form-control materail-input" tabstop="0" disabled="disabled" style="" tabindex="114">
													<option value="1" selected="">Văn Phòng Công Ty</option>
													<option value="2">Trạm An Sương</option>
													<option value="3">Trạm Tỉnh Lộ 8</option>
													<option value="4">Trạm Long An</option>
												</select>
											</div>
										</div>
										<div class="form-group form-group-hidden">
											<div class="col-xs-24 col-60">
												<label class="control-label i_so_ct">Số tăng</label>
											</div>
											<div class="col-xs-24 col-60">
												<input value="143" spellcheck="false" type="text" class="input-field i_so_ct C  form-control materail-input C" tabstop="0" style="" disabled="" tabindex="115">
											</div>
										</div>
										<div class="form-group form-group-hidden">
											<div class="col-xs-24 col-60">
												<label class="control-label ma_nk">Quyển/Số ct</label>
											</div>
											<div class="col-xs-24 col-60">
												<input value="" spellcheck="false" type="text" class="input-field ma_nk C Lookup form-control materail-input C" tabstop="0" style="text-transform: uppercase;" disabled="" maxlength="32" tabindex="116">
												<span class="icon-lookup btn-lookup" data-toggle="modal"></span>
											</div>
											<div class="col-xs-24 col-100">
												<input value="" spellcheck="false" type="text" class="input-field ten_nk C  form-control materail-input C" tabstop="0" style="" readonly="" disabled="" tabindex="117">
											</div>
										</div>
										<div class="form-group">
											<div class="col-xs-24 col-120">
												<label class="control-label so_ct">Số c/từ</label>
											</div>
											<div class="col-xs-24 col-120">
												<input value="143" spellcheck="false" type="text" class="input-field so_ct C  form-control materail-input C" style="text-transform: uppercase;" disabled="" maxlength="32" tabindex="118">
											</div>
										</div>
										<div class="form-group">
											<div class="col-xs-24 col-120">
												<label class="control-label ngay_ct">Ngày chứng từ</label>
											</div>
											<div class="col-xs-24 col-120">
												<input value="24/05/2023" spellcheck="false" type="text" class="input-field ngay_ct D  form-control materail-input D" style="" disabled="disabled" tabindex="119" tabstop="0">
												<span class="btn-lookup btn-calendar"></span>
											</div>
										</div>
										<div class="form-group form-group-hidden">
											<div class="col-xs-24 col-120">
												<label class="control-label ngay_lct">Ngày lập ct</label>
											</div>
											<div class="col-xs-24 col-120">
												<input value="24/05/2023" spellcheck="false" type="text" class="input-field ngay_lct D  form-control materail-input D" tabstop="0" style="" disabled="" tabindex="120">
												<span class="btn-lookup btn-calendar"></span>
											</div>
										</div>
										<div class="form-group">
											<div class="col-xs-24 col-60">
												<label class="control-label ma_nt">Tỷ giá</label>
											</div>
											<div class="col-xs-24 col-60">
												<select class="input-field ma_nt C form-control materail-input" disabled="disabled" style="" tabindex="121" tabstop="0">
													<option value="VND" selected="">VND</option>
													<option value="USD">USD</option>
													<option value="JPY">JPY</option>
													<option value="THB">THB</option>
												</select>
											</div>
											<div class="col-xs-24 col-120">
												<input value="1.0000" spellcheck="false" type="text" class="input-field ty_gia N  txt-right form-control materail-input N" tabstop="0" style="" disabled="disabled" maxlength="11" tabindex="122">
											</div>
										</div>
										<div class="form-group">
											<div class="col-xs-24 col-60">
												<label class="control-label status">Trạng thái</label>
											</div>
											<div class="col-xs-24 col-180">
												<select class="input-field status C form-control materail-input" tabstop="0" disabled="" style="" tabindex="123">
													<option value="4">Treo</option>
													<option value="5" selected="">Lập báo giá</option>
													<option value="7">Đã duyệt</option>
													<option value="9">Hủy</option>
												</select>
											</div>
										</div>
										<div class="form-group form-group-hidden">
											<div class="col-xs-24 col-250">
												<label class="control-label tt3">|-|-|-|-|-|-|-|-|-|-|-|-|-|-|-|-|-|-|-|-|-|-|-|-|-|-|-|-|-|-|-|-|-|-|-|-|-|-|-|-|-|</label>
											</div>
										</div>
										<div class="form-group">
											<div class="col-xs-24 col-120">
												<label class="control-label ma_dk_vc">Đi thẳng/Chuyển tải</label>
											</div>
											<div class="col-xs-24 col-120">
												<select class="input-field ma_dk_vc C form-control materail-input" disabled="" style="" tabindex="124">
													<option value="1" selected="">Đi thẳng</option>
													<option value="2">Chuyển tải</option>
												</select>
											</div>
											<div class="col-xs-24 col-90">
												<label class="control-label ma_cuoc">Loại cước</label>
											</div>
											<div class="col-xs-24 col-150">
												<select class="input-field ma_cuoc C form-control materail-input" disabled="" style="" tabindex="125">
													<option value="1" selected="">Cước trả tại nơi đi</option>
													<option value="2">Cước trả tại nơi đến</option>
												</select>
											</div>
										</div>
										<div class="form-group">
											<div class="col-xs-24 col-140">
												<label class="control-label so_ngay_vc">T.Gian v.chuyển (ngày)</label>
											</div>
											<div class="col-xs-24 col-100">
												<input value="0" spellcheck="false" type="text" class="input-field so_ngay_vc N  txt-right form-control materail-input N" style="" disabled="" tabindex="126">
											</div>
										</div>
									</div>
								</div>
								<div class="modal-body-tab">
									<div class="tab-form">
										<ul class="nav nav-tabs col-xs-24" style="margin-top: 10px;">
											<li class="active">
												<a data-toggle="tab" class="li-tab s41_1" href="#s41_1">Chi tiết</a>
											</li>
											<li>
												<a data-toggle="tab" class="li-tab s41_2" href="#s41_2">Chi phí khác</a>
											</li>
											<li>
												<a data-toggle="tab" class="li-tab s41_3" href="#s41_3">Cảng chuyển tải</a>
											</li>
											<li>
												<a data-toggle="tab" class="li-tab s41_4" href="#s41_4">Nơi hạ Container</a>
											</li>
											<li><a data-toggle="tab" class="li-tab s41_5" href="#s41_5">Khác</a></li>
											<li><a data-toggle="tab" class="li-tab s41_7" href="#s41_7">Đính kèm</a></li>
										</ul>
										<div class="tab-content" style="height: 320px; min-height: 320px;">
											<div id="s41_1" class="tab-pane tab-grid in active">
												<div style="padding-top: 3px;width: 100%;">
													<div class="grid-menubar grid-parent">
														<table class="table-itembar" grid-index="0">
															<tbody>
																<tr>
																	<td style="display:inline-flex;line-height:24px;padding-right:8px;cursor:pointer;" title="Thêm (Alt + N)" class="toolbar-add " id="TOOLBAR_s41_v41_add">
																		<div style="margin-right:4px;"></div>Thêm
																	</td>
																	<td style="display:inline-flex;line-height:24px;padding-right:8px;cursor:pointer;" title="Xóa (Ctrl + D, Alt + D)" class="toolbar-delete " id="TOOLBAR_s41_v41_delete">
																		<div style="margin-right:4px;"></div>Xóa
																	</td>
																	<td style="display:inline-flex;line-height:24px;padding-right:8px;cursor:pointer;" title="Sao chép (Alt + U)" class="toolbar-copy mobile-hide" id="TOOLBAR_s41_v41_copy">
																		<div style="margin-right:4px;"></div>Sao chép
																	</td>
																	<td style="display:inline-flex;line-height:24px;padding-right:8px;cursor:pointer;" title="Dán dữ liệu (Sau khi Ctrl+C từ Excel, Bảng dữ liệu)" class="toolbar-paste " id="TOOLBAR_s41_v41_paste">
																		<div style="margin-right:4px;"></div>Dán dữ liệu
																	</td>
																	<td title="Chuyển lên" class="toolbar-moveup mobile-hide" id="TOOLBAR_s41_v41_moveup">
																		<div></div>
																	</td>
																	<td title="Chuyển xuống" class="toolbar-movedown mobile-hide" id="TOOLBAR_s41_v41_movedown">
																		<div></div>
																	</td>
																	<td title="-" class="toolbar-split mobile-hide" id="TOOLBAR_s41_v41_split">
																		<div></div>
																	</td>
																	<td title="Lấy dữ liệu" class="toolbar-retrieve " id="TOOLBAR_s41_v41_retrieve"><div></div>
																	</td>
																	<td title="-" class="toolbar-split mobile-hide" id="TOOLBAR_s41_v41_split"><div></div>
																	</td>
																	<td title="Cố định cột" class="toolbar-freeze mobile-hide" id="TOOLBAR_s41_v41_freeze"><div></div>
																	</td>
																	<td title="Mở rộng" class="toolbar-extend mobile-show" id="TOOLBAR_s41_v41_extend"><div>Mở rộng <span class="caret caret-extend"></span></div>
																	</td>
																</tr>
															</tbody>
														</table>
														<img id="WAIT_s41_v41" class="grid-icon-loading" style="display:none" src="../Images/ic_loading.gif">
													</div>
												</div>
												<div class="table-detail">
													<div class="table-scroll-horizontal">
														<table id="TABLE_s41_v41" grid-index="0" class="table">
															<colgroup>
																<col style="width: auto;">
																<col class="grid-colgroup id" style="width: 0px;display:none;">
																<col class="grid-colgroup line" style="width: 0px;display:none;">
																<col class="grid-colgroup ma_phi" style="width: 80px;">
																<col class="grid-colgroup ten_phi" style="width: 200px;">
																<col class="grid-colgroup ma_cong" style="width: 100px;">
																<col class="grid-colgroup ten_cong" style="width: 0px;">
																<col class="grid-colgroup ma_dk_phi" style="width: 120px;">
																<col class="grid-colgroup ma_dvt" style="width: 80px;">
																<col class="grid-colgroup ten_dvt" style="width: 0px;">
																<col class="grid-colgroup so_luong" style="width: 100px;">
																<col class="grid-colgroup ct_km" style="width: 100px;display:none;">
																<col class="grid-colgroup gia_nt1" style="width: 100px;">
																<col class="grid-colgroup tien_nt1" style="width: 100px;">
																<col class="grid-colgroup gia_nt2" style="width: 100px;">
																<col class="grid-colgroup tien_nt2" style="width: 100px;">
																<col class="grid-colgroup tl_ck" style="width: 100px;display:none;">
																<col class="grid-colgroup ck_nt" style="width: 100px;display:none;">
																<col class="grid-colgroup ma_nt" style="width: 70px;">
																<col class="grid-colgroup ten_nt" style="width: 0px;">
																<col class="grid-colgroup ty_gia" style="width: 100px;">
																<col class="grid-colgroup gia1" style="width: 100px;display:none;">
																<col class="grid-colgroup gia2" style="width: 0px;">
																<col class="grid-colgroup tien1" style="width: 100px;">
																<col class="grid-colgroup tien2" style="width: 100px;">
																<col class="grid-colgroup ck" style="width: 100px;display:none;">
																<col class="grid-colgroup thue_suat" style="width: 60px;">
																<col class="grid-colgroup thue_nt" style="width: 100px;display:none;">
																<col class="grid-colgroup thue" style="width: 100px;display:none;">
																<col class="grid-colgroup tc_tien2" style="width: 100px;display:none;">
																<col class="grid-colgroup tc_tien_nt2" style="width: 100px;display:none;">
																<col class="grid-colgroup tt" style="width: 100px;">
																<col class="grid-colgroup tt_nt" style="width: 100px;display:none;">
																<col class="grid-colgroup tien_ln" style="width: 100px;">
																<col class="grid-colgroup dien_giai" style="width: 200px;">
															</colgroup>
															<thead>
																<tr>
																	<th style="position: relative; z-index: 10;"></th>
																	<th class="grid-column id N" style="display:none;"><div class="col-header-resize"></div><span></span>
																	</th>
																	<th class="grid-column line I" style="display:none;"><div class="col-header-resize"></div><span>Dòng</span>
																	</th>
																	<th class="grid-column ma_phi C" style="">
																		<div class="col-header-resize"></div><span>Mã phí</span>
																	</th>
																	<th class="grid-column ten_phi C" style=""><div class="col-header-resize"></div><span>Tên phí</span></th>
																	<th class="grid-column ma_cong C" style=""><div class="col-header-resize"></div><span>Container</span></th>
																	<th class="grid-column ten_cong C" style=""><div class="col-header-resize"></div><span>Container</span></th>
																	<th class="grid-column ma_dk_phi C" style=""><div class="col-header-resize"></div><span>Loại phí</span></th>
																	<th class="grid-column ma_dvt C" style=""><div class="col-header-resize"></div><span>Đơn vị</span></th>
																	<th class="grid-column ten_dvt C" style=""><div class="col-header-resize"></div><span>Tên đơn vị</span></th>
																	<th class="grid-column so_luong N" style=""><div class="col-header-resize"></div><span>Số lượng</span></th>
																	<th class="grid-column ct_km C" style="display:none;"><div class="col-header-resize"></div><span>Loại hàng</span></th>
																	<th class="grid-column gia_nt1 N" style=""><div class="col-header-resize"></div><span>Giá mua </span></th>
																	<th class="grid-column tien_nt1 N" style=""><div class="col-header-resize"></div><span>Tiền mua</span></th>
																	<th class="grid-column gia_nt2 N" style=""><div class="col-header-resize"></div><span>Giá bán</span></th>
																	<th class="grid-column tien_nt2 N" style=""><div class="col-header-resize"></div><span>Tiền bán</span></th>
																	<th class="grid-column tl_ck N" style="display:none;"><div class="col-header-resize"></div><span>Tl ck(%)</span></th>
																	<th class="grid-column ck_nt N" style="display:none;"><div class="col-header-resize"></div><span>Ch.khấu </span></th>
																	<th class="grid-column ma_nt C" style=""><div class="col-header-resize"></div><span>Mã NT</span></th>
																	<th class="grid-column ten_nt C" style=""><div class="col-header-resize"></div><span>Tên phí</span></th>
																	<th class="grid-column ty_gia N" style=""><div class="col-header-resize"></div><span>Tỷ giá</span></th>
																	<th class="grid-column gia1 N" style="display:none;"><div class="col-header-resize"></div><span>Giá chuẩn</span></th>
																	<th class="grid-column gia2 N" style=""><div class="col-header-resize"></div><span>Giá bán</span></th>
																	<th class="grid-column tien1 N" style=""><div class="col-header-resize"></div><span>Chi phí</span></th>
																	<th class="grid-column tien2 N" style=""><div class="col-header-resize"></div><span>Doanh thu</span></th>
																	<th class="grid-column ck N" style="display:none;"><div class="col-header-resize"></div><span>Chiết khấu</span></th>
																	<th class="grid-column thue_suat N" style=""><div class="col-header-resize"></div><span>VAT(%)</span></th>
																	<th class="grid-column thue_nt N" style="display:none;"><div class="col-header-resize"></div><span>Thuế %s</span></th>
																	<th class="grid-column thue N" style="display:none;"><div class="col-header-resize"></div><span>Thuế</span></th>
																	<th class="grid-column tc_tien2 N" style="display:none;"><div class="col-header-resize"></div><span></span></th>
																	<th class="grid-column tc_tien_nt2 N" style="display:none;"><div class="col-header-resize"></div><span></span></th>
																	<th class="grid-column tt N" style=""><div class="col-header-resize"></div><span>Tổng cộng</span></th>
																	<th class="grid-column tt_nt N" style="display:none;"><div class="col-header-resize"></div><span></span></th>
																	<th class="grid-column tien_ln N" style=""><div class="col-header-resize"></div><span>Lợi nhuận</span></th>
																	<th class="grid-column dien_giai C" style=""><div class="col-header-resize"></div><span>Diễn giải</span></th>
																</tr>
															</thead>
															<tbody id="BODY_s41_v41" class="data">
																<tr>
																	<td class="txt-right" style="position: relative; z-index: 9;">1</td>
																	<td class="grid-cell id N txt-right canfocus" style="display:none;" tabstop="0" tabindex="127">1 658</td>
																	<td class="grid-cell line I txt-right canfocus" style="display:none;" tabstop="0" tabindex="128">1</td>
																	<td class="grid-cell ma_phi C canfocus" style="" tabindex="129">BTF</td>
																	<td class="grid-cell ten_phi C canfocus" style="" tabstop="0" tabindex="130">Vận đơn bên thứ 3</td>
																	<td class="grid-cell ma_cong C canfocus" style="" tabindex="131">40GP</td>
																	<td class="grid-cell ten_cong C canfocus" style="" tabstop="0" tabindex="132">40'GP</td>
																	<td class="grid-cell ma_dk_phi C canfocus" style="" tabindex="133">
																		<select class="grid-input-field ma_dk_phi C Combobox txt-center" disabled="" undefined="" tabindex="134">
																			<option value="1" selected="">Cước vận chuyển</option>
																			<option value="2">Phí nhập khẩu</option>
																			<option value="3">Phí xuất khẩu</option>
																			<option value="4">Phụ phí</option>
																		</select>
																	</td>
																	<td class="grid-cell ma_dvt C canfocus" style="" tabindex="135"></td>
																	<td class="grid-cell ten_dvt C canfocus" style="" tabstop="0" tabindex="136"></td>
																	<td class="grid-cell so_luong N txt-right canfocus" style="" tabindex="137">1</td>
																	<td class="grid-cell ct_km C canfocus" style="display:none;" tabstop="0" tabindex="138">
																		<select class="grid-input-field ct_km C Combobox txt-center" disabled="" undefined="" tabstop="0" tabindex="139">
																			<option value="0" selected="">Hàng bán</option>
																			<option value="1">Hàng KM</option>
																		</select>
																	</td>
																	<td class="grid-cell gia_nt1 N txt-right canfocus" style="" tabindex="140">1 000</td>
																	<td class="grid-cell tien_nt1 N txt-right canfocus" style="" tabindex="141">1 000</td>
																	<td class="grid-cell gia_nt2 N txt-right canfocus" style="" tabindex="142"></td>
																	<td class="grid-cell tien_nt2 N txt-right canfocus" style="" tabindex="143"></td>
																	<td class="grid-cell tl_ck N txt-right canfocus" style="display:none;" tabstop="0" tabindex="144"></td>
																	<td class="grid-cell ck_nt N txt-right canfocus" style="display:none;" tabstop="0" tabindex="145"></td>
																	<td class="grid-cell ma_nt C canfocus" style="" tabindex="146">USD</td>
																	<td class="grid-cell ten_nt C canfocus" style="" tabstop="0" tabindex="147">Đô là Mỹ</td>
																	<td class="grid-cell ty_gia N txt-right canfocus" style="" tabindex="148">23 450</td>
																	<td class="grid-cell gia1 N txt-right canfocus" style="display:none;" tabstop="0" tabindex="149">1 000</td>
																	<td class="grid-cell gia2 N txt-right canfocus" style="" tabstop="0" tabindex="150"></td>
																	<td class="grid-cell tien1 N txt-right canfocus" style="" tabstop="0" tabindex="151">1 000</td>
																	<td class="grid-cell tien2 N txt-right canfocus" style="" tabstop="0" tabindex="152"></td>
																	<td class="grid-cell ck N txt-right canfocus" style="display:none;" tabstop="0" tabindex="153"></td>
																	<td class="grid-cell thue_suat N txt-right canfocus" style="" tabindex="154"></td>
																	<td class="grid-cell thue_nt N txt-right canfocus" style="display:none;" tabstop="0" tabindex="155"></td>
																	<td class="grid-cell thue N txt-right canfocus" style="display:none;" tabstop="0" tabindex="156"></td>
																	<td class="grid-cell tc_tien2 N txt-right canfocus" style="display:none;" tabstop="0" tabindex="157"></td>
																	<td class="grid-cell tc_tien_nt2 N txt-right canfocus" style="display:none;" tabstop="0" tabindex="158"></td>
																	<td class="grid-cell tt N txt-right canfocus" style="" tabindex="159"></td>
																	<td class="grid-cell tt_nt N txt-right canfocus" style="display:none;" tabstop="0" tabindex="160"></td>
																	<td class="grid-cell tien_ln N txt-right canfocus" style="" tabindex="161">-1 000</td>
																	<td class="grid-cell dien_giai C canfocus" style="" tabstop="0" tabindex="162"></td>
																</tr>
															</tbody>
														</table>
													</div>
												</div>
											</div>
											<div id="s41_2" class="tab-pane tab-grid">
												<div style="padding-top: 3px;width: 100%;">
													<div class="grid-menubar grid-parent">
														<table class="table-itembar" grid-index="1">
															<tbody>
																<tr>
																	<td title="Cố định cột" class="toolbar-freeze " id="TOOLBAR_s41_v413_freeze"><div></div></td>
																	<td title="Mở rộng" class="toolbar-extend mobile-show" id="TOOLBAR_s41_v413_extend"><div>Mở rộng <span class="caret caret-extend"></span></div></td>
																</tr>
															</tbody>
														</table>
														<img id="WAIT_s41_v413" class="grid-icon-loading" style="display:none" src="../Images/ic_loading.gif">
													</div>
												</div>
												<div class="table-detail">
													<div class="table-scroll-horizontal">
														<table id="TABLE_s41_v413" grid-index="1" class="table">
															<colgroup>
																<col style="width: auto;">
																<col class="grid-colgroup id" style="width: 0px;display:none;">
																<col class="grid-colgroup line" style="width: 0px;display:none;">
																<col class="grid-colgroup ma_phi" style="width: 100px;">
																<col class="grid-colgroup ten_phi" style="width: 250px;">
																<col class="grid-colgroup chon_yn" style="width: 80px;">
																<col class="grid-colgroup so_luongx" style="width: 100px;">
																<col class="grid-colgroup gia_ntx2" style="width: 100px;">
																<col class="grid-colgroup tien_ntx2" style="width: 100px;">
																<col class="grid-colgroup ma_nt" style="width: 70px;">
																<col class="grid-colgroup ten_nt" style="width: 0px;">
																<col class="grid-colgroup ty_giax" style="width: 100px;">
																<col class="grid-colgroup giax2" style="width: 0px;">
																<col class="grid-colgroup tienx2" style="width: 100px;">
															</colgroup>
															<thead>
																<tr>
																	<th style="position: relative; z-index: 10;"></th>
																	<th class="grid-column id N" style="display:none;"><div class="col-header-resize"></div><span></span></th>
																	<th class="grid-column line I" style="display:none;"><div class="col-header-resize"></div><span>Dòng</span></th>
																	<th class="grid-column ma_phi C" style=""><div class="col-header-resize"></div><span>Mã phí</span></th>
																	<th class="grid-column ten_phi C" style=""><div class="col-header-resize"></div><span>Tên phí</span></th>
																	<th class="grid-column chon_yn B" style=""><div class="col-header-resize"></div><span>Chọn</span></th>
																	<th class="grid-column so_luongx N" style=""><div class="col-header-resize"></div><span>Số lượng</span></th>
																	<th class="grid-column gia_ntx2 N" style=""><div class="col-header-resize"></div><span>Giá bán</span></th>
																	<th class="grid-column tien_ntx2 N" style=""><div class="col-header-resize"></div><span>Tiền bán</span></th>
																	<th class="grid-column ma_nt C" style=""><div class="col-header-resize"></div><span>Mã NT</span></th>
																	<th class="grid-column ten_nt C" style=""><div class="col-header-resize"></div><span>Tên phí</span></th>
																	<th class="grid-column ty_giax N" style=""><div class="col-header-resize"></div><span>Tỷ giá</span></th>
																	<th class="grid-column giax2 N" style=""><div class="col-header-resize"></div><span>Giá bán</span></th>
																	<th class="grid-column tienx2 N" style=""><div class="col-header-resize"></div><span>Tiền quy đổi</span></th>
																</tr>
															</thead>
															<tbody id="BODY_s41_v413" class="data">
																<tr>
																	<td class="txt-right" style="position: relative; z-index: 9;">1</td>
																	<td class="grid-cell id N txt-right canfocus" style="display:none;" tabstop="0" tabindex="163"></td>
																	<td class="grid-cell line I txt-right canfocus" style="display:none;" tabstop="0" tabindex="164"></td>
																	<td class="grid-cell ma_phi C canfocus" style="" tabstop="0" tabindex="165"></td>
																	<td class="grid-cell ten_phi C canfocus" style="" tabstop="0" tabindex="166"></td>
																	<td class="grid-cell chon_yn B txt-center canfocus" style="" tabindex="167"><div class="checkbox"><label><input type="checkbox" disabled="true"><span class="checkbox-material"><span class="check"></span></span></label></div></td>
																	<td class="grid-cell so_luongx N txt-right canfocus" style="" tabindex="168">1</td>
																	<td class="grid-cell gia_ntx2 N txt-right canfocus" style="" tabindex="169"></td>
																	<td class="grid-cell tien_ntx2 N txt-right canfocus" style="" tabindex="170"></td>
																	<td class="grid-cell ma_nt C canfocus" style="" tabstop="0" tabindex="171"></td>
																	<td class="grid-cell ten_nt C canfocus" style="" tabstop="0" tabindex="172"></td>
																	<td class="grid-cell ty_giax N txt-right canfocus" style="" tabindex="173">1</td>
																	<td class="grid-cell giax2 N txt-right canfocus" style="" tabstop="0" tabindex="174"></td>
																	<td class="grid-cell tienx2 N txt-right canfocus" style="" tabstop="0" tabindex="175"></td>
																</tr>
															</tbody>
														</table>
													</div>
												</div>
											</div>
											<div id="s41_3" class="tab-pane tab-grid">
												<div style="padding-top: 3px;width: 100%;">
													<div class="grid-menubar grid-parent">
														<table class="table-itembar" grid-index="2">
															<tbody>
																<tr>
																	<td style="display:inline-flex;line-height:24px;padding-right:8px;cursor:pointer;" title="Thêm (Alt + N)" class="toolbar-add " id="TOOLBAR_s41_v411_add">
																		<div style="margin-right:4px;"></div>Thêm
																	</td>
																	<td style="display:inline-flex;line-height:24px;padding-right:8px;cursor:pointer;" title="Xóa (Ctrl + D, Alt + D)" class="toolbar-delete " id="TOOLBAR_s41_v411_delete"><div style="margin-right:4px;"></div>Xóa</td>
																	<td style="display:inline-flex;line-height:24px;padding-right:8px;cursor:pointer;" title="Sao chép (Alt + U)" class="toolbar-copy mobile-hide" id="TOOLBAR_s41_v411_copy"><div style="margin-right:4px;"></div>Sao chép</td>
																	<td style="display:inline-flex;line-height:24px;padding-right:8px;cursor:pointer;" title="Dán dữ liệu (Sau khi Ctrl+C từ Excel, Bảng dữ liệu)" class="toolbar-paste " id="TOOLBAR_s41_v411_paste"><div style="margin-right:4px;"></div>Dán dữ liệu</td>
																	<td title="Chuyển lên" class="toolbar-moveup mobile-hide" id="TOOLBAR_s41_v411_moveup"><div></div></td><td title="Chuyển xuống" class="toolbar-movedown mobile-hide" id="TOOLBAR_s41_v411_movedown"><div></div></td>
																	<td title="-" class="toolbar-split mobile-hide" id="TOOLBAR_s41_v411_split"><div></div></td><td title="Cố định cột" class="toolbar-freeze mobile-hide" id="TOOLBAR_s41_v411_freeze"><div></div></td>
																	<td title="Mở rộng" class="toolbar-extend mobile-show" id="TOOLBAR_s41_v411_extend"><div>Mở rộng <span class="caret caret-extend"></span></div></td>
																</tr>
															</tbody>
														</table>
														<img id="WAIT_s41_v411" class="grid-icon-loading" style="display:none" src="../Images/ic_loading.gif">
													</div>
												</div>
												<div class="table-detail">
													<div class="table-scroll-horizontal">
														<table id="TABLE_s41_v411" grid-index="2" class="table">
															<colgroup>
																<col style="width: auto;">
																<col class="grid-colgroup id" style="width: 0px;display:none;">
																<col class="grid-colgroup line" style="width: 0px;display:none;">
																<col class="grid-colgroup ma_cang_ct" style="width: 120px;">
																<col class="grid-colgroup ten_cang_ct" style="width: 250px;">
																<col class="grid-colgroup ghi_chu" style="width: 250px;">
															</colgroup>
															<thead>
																<tr>
																	<th style="position: relative; z-index: 10;"></th>
																	<th class="grid-column id N" style="display:none;"><div class="col-header-resize"></div><span></span></th>
																	<th class="grid-column line I" style="display:none;"><div class="col-header-resize"></div><span>Dòng</span></th>
																	<th class="grid-column ma_cang_ct C" style=""><div class="col-header-resize"></div><span>Mã cảng</span></th>
																	<th class="grid-column ten_cang_ct C" style=""><div class="col-header-resize"></div><span>Cảng chuyển tải</span></th>
																	<th class="grid-column ghi_chu C" style=""><div class="col-header-resize"></div><span>Diễn giải</span></th>
																</tr>
															</thead>
															<tbody id="BODY_s41_v411" class="data">
																<tr>
																	<td class="txt-right" style="position: relative; z-index: 9;">1</td>
																	<td class="grid-cell id N txt-right canfocus" style="display:none;" tabstop="0" tabindex="176">1 658</td>
																	<td class="grid-cell line I txt-right canfocus" style="display:none;" tabstop="0" tabindex="177">1</td>
																	<td class="grid-cell ma_cang_ct C canfocus" style="" tabindex="178"></td>
																	<td class="grid-cell ten_cang_ct C canfocus" style="" tabstop="0" tabindex="179"></td>
																	<td class="grid-cell ghi_chu C canfocus" style="" tabstop="0" tabindex="180"></td>
																</tr>
															</tbody>
														</table>
													</div>
												</div>
											</div>
											<div id="s41_4" class="tab-pane tab-grid">
												<div style="padding-top: 3px;width: 100%;">
													<div class="grid-menubar grid-parent">
														<table class="table-itembar" grid-index="3">
															<tbody>
																<tr>
																	<td style="display:inline-flex;line-height:24px;padding-right:8px;cursor:pointer;" title="Thêm (Alt + N)" class="toolbar-add " id="TOOLBAR_s41_v412_add"><div style="margin-right:4px;"></div>Thêm</td>
																	<td style="display:inline-flex;line-height:24px;padding-right:8px;cursor:pointer;" title="Xóa (Ctrl + D, Alt + D)" class="toolbar-delete " id="TOOLBAR_s41_v412_delete"><div style="margin-right:4px;"></div>Xóa</td>
																	<td style="display:inline-flex;line-height:24px;padding-right:8px;cursor:pointer;" title="Sao chép (Alt + U)" class="toolbar-copy mobile-hide" id="TOOLBAR_s41_v412_copy"><div style="margin-right:4px;"></div>Sao chép</td>
																	<td style="display:inline-flex;line-height:24px;padding-right:8px;cursor:pointer;" title="Dán dữ liệu (Sau khi Ctrl+C từ Excel, Bảng dữ liệu)" class="toolbar-paste " id="TOOLBAR_s41_v412_paste"><div style="margin-right:4px;"></div>Dán dữ liệu</td>
																	<td title="Chuyển lên" class="toolbar-moveup mobile-hide" id="TOOLBAR_s41_v412_moveup"><div></div></td>
																	<td title="Chuyển xuống" class="toolbar-movedown mobile-hide" id="TOOLBAR_s41_v412_movedown"><div></div></td>
																	<td title="-" class="toolbar-split mobile-hide" id="TOOLBAR_s41_v412_split"><div></div></td>
																	<td title="Cố định cột" class="toolbar-freeze mobile-hide" id="TOOLBAR_s41_v412_freeze"><div></div></td>
																	<td title="Mở rộng" class="toolbar-extend mobile-show" id="TOOLBAR_s41_v412_extend"><div>Mở rộng <span class="caret caret-extend"></span></div></td>
																</tr>
															</tbody>
														</table>
														<img id="WAIT_s41_v412" class="grid-icon-loading" style="display:none" src="../Images/ic_loading.gif">
													</div>
												</div>
												<div class="table-detail">
													<div class="table-scroll-horizontal">
														<table id="TABLE_s41_v412" grid-index="3" class="table">
															<colgroup>
																<col style="width: auto;">
																<col class="grid-colgroup id" style="width: 0px;display:none;">
																<col class="grid-colgroup line" style="width: 0px;display:none;">
																<col class="grid-colgroup ma_noi_ha" style="width: 120px;">
																<col class="grid-colgroup ten_noi_ha" style="width: 250px;">
																<col class="grid-colgroup dien_giai" style="width: 250px;">
															</colgroup>
															<thead>
																<tr>
																	<th style="position: relative; z-index: 10;"></th>
																	<th class="grid-column id N" style="display:none;"><div class="col-header-resize"></div><span></span></th>
																	<th class="grid-column line I" style="display:none;"><div class="col-header-resize"></div><span>Dòng</span></th>
																	<th class="grid-column ma_noi_ha C" style=""><div class="col-header-resize"></div><span>Nơi hạ</span></th>
																	<th class="grid-column ten_noi_ha C" style=""><div class="col-header-resize"></div><span>Nơi hạ container</span></th>
																	<th class="grid-column dien_giai C" style="">
																		<div class="col-header-resize"></div>
																		<span>Diễn giải</span>
																	</th>
																</tr>
															</thead>
															<tbody id="BODY_s41_v412" class="data">
																<tr>
																	<td class="txt-right" style="position: relative; z-index: 9;">1</td>
																	<td class="grid-cell id N txt-right canfocus" style="display:none;" tabstop="0" tabindex="181">1 658</td>
																	<td class="grid-cell line I txt-right canfocus" style="display:none;" tabstop="0" tabindex="182">1</td>
																	<td class="grid-cell ma_noi_ha C canfocus" style="" tabindex="183"></td>
																	<td class="grid-cell ten_noi_ha C canfocus" style="" tabstop="0" tabindex="184"></td>
																	<td class="grid-cell dien_giai C canfocus" style="" tabstop="0" tabindex="185"></td>
																</tr>
															</tbody>
														</table>
													</div>
												</div>
											</div>
											<div id="s41_5" class="tab-pane">
												<div class="row">
													<div class="modal-left-0">
														<div class="form-group">
															<div class="col-xs-24 col-120">
																<label class="control-label ma_nv">Mã nhân viênn</label>
															</div>
															<div class="col-xs-24 col-120">
																<input value="" spellcheck="false" type="text" class="input-field ma_nv C Lookup form-control materail-input C" style="text-transform: uppercase;" disabled="" maxlength="32" tabindex="186"><span class="icon-lookup btn-lookup" data-toggle="modal"></span>
															</div>
															<div class="col-xs-24 col-fill-240">
																<input value="" spellcheck="false" type="text" class="input-field ten_nv C  form-control materail-input C" tabstop="0" style="" readonly="" disabled="" tabindex="187">
															</div>
														</div>
														<div class="form-group">
															<div class="col-xs-24 col-120">
																<label class="control-label ma_ptvc">Phương tiện v/c</label>
															</div>
															<div class="col-xs-24 col-120">
																<input value="" spellcheck="false" type="text" class="input-field ma_ptvc C Lookup form-control materail-input C" style="text-transform: uppercase;" disabled="" maxlength="32" tabindex="188"><span class="icon-lookup btn-lookup" data-toggle="modal"></span>
															</div>
															<div class="col-xs-24 col-fill-240">
																<input value="" spellcheck="false" type="text" class="input-field ten_ptvc C  form-control materail-input C" tabstop="0" style="" readonly="" disabled="" tabindex="189">
															</div>
														</div>
														<div class="form-group">
															<div class="col-xs-24 col-120">
																<label class="control-label ma_pttt">Ph/th thanh toán</label>
															</div>
															<div class="col-xs-24 col-120">
																<input value="" spellcheck="false" type="text" class="input-field ma_pttt C Lookup form-control materail-input C" style="text-transform: uppercase;" disabled="" maxlength="32" tabindex="190"><span class="icon-lookup btn-lookup" data-toggle="modal"></span>
															</div>
															<div class="col-xs-24 col-fill-240">
																<input value="" spellcheck="false" type="text" class="input-field ten_pttt C  form-control materail-input C" tabstop="0" style="" readonly="" disabled="" tabindex="191">
															</div>
														</div>
														<div class="form-group">
															<div class="col-xs-24 col-120">
																<label class="control-label ma_ptgh">Ph/th giao hàng</label>
															</div>
															<div class="col-xs-24 col-120">
																<input value="" spellcheck="false" type="text" class="input-field ma_ptgh C Lookup form-control materail-input C" style="text-transform: uppercase;" disabled="" maxlength="32" tabindex="192"><span class="icon-lookup btn-lookup" data-toggle="modal"></span>
															</div>
															<div class="col-xs-24 col-fill-240">
																<input value="" spellcheck="false" type="text" class="input-field ten_ptgh C  form-control materail-input C" tabstop="0" style="" readonly="" disabled="" tabindex="193">
															</div>
														</div>
														<div class="form-group form-group-hidden">
															<div class="col-xs-24 col-120">
																<label class="control-label t_ck_nt">Tổng chiết khấu</label>
															</div>
															<div class="col-xs-24 col-120">
																<input value="0.00" spellcheck="false" type="text" class="input-field t_ck_nt N  txt-right form-control materail-input N" tabstop="0" style="" disabled="" maxlength="13" tabindex="194">
															</div>
															<div class="col-xs-24 col-120">
																<input value="0" spellcheck="false" type="text" class="input-field t_ck N  txt-right form-control materail-input N" tabstop="0" style="" disabled="" maxlength="13" tabindex="195">
															</div>
														</div>
														<div class="form-group">
															<div class="col-xs-24 col-120">
																<label class="control-label t_tc_tien_nt2">Tổng tiền hàng</label>
															</div>
															<div class="col-xs-24 col-120">
																<input value="0.00" spellcheck="false" type="text" class="input-field t_tc_tien_nt2 N  txt-right form-control materail-input N" style="" disabled="" maxlength="13" tabindex="196">
															</div>
															<div class="col-xs-24 col-120">
																<input value="0" spellcheck="false" type="text" class="input-field t_tc_tien2 N  txt-right form-control materail-input N" style="" disabled="" maxlength="13" tabindex="197">
															</div>
														</div>
														<div class="form-group form-group-hidden">
															<div class="col-xs-24 col-120">
																<label class="control-label t_km_nt">Tổng tiền KM</label>
															</div>
															<div class="col-xs-24 col-120">
																<input value="0.00" spellcheck="false" type="text" class="input-field t_km_nt N  txt-right form-control materail-input N" tabstop="0" style="" disabled="" tabindex="198">
															</div>
															<div class="col-xs-24 col-120">
																<input value="0" spellcheck="false" type="text" class="input-field t_km N  txt-right form-control materail-input N" tabstop="0" style="" disabled="" tabindex="199">
															</div>
														</div>
													</div>
												</div>
											</div>
											<div id="s41_7" class="tab-pane">
												<div class="row">
													<div class="modal-left-0">
														<div class="form-group css4control-xfile">
															<div class="col-xs-24 col-120">
																<label class="control-label xfile">Chọn files</label>
															</div>
															<div class="col-xs-24 col-480">
																<div class="upload-field xfile C File" style="" old-val="">
																	<div class="ajax-file-upload" style="position: relative; overflow: hidden; cursor: default;">
																		<img src="../Images/ic_file_upload.png" class="btn-file-upload">
																		<form method="POST" action="../AppHandler/FileHandler.ashx?param=VXBsb2FkW0AjXTA=" enctype="multipart/form-data" style="margin: 0px; padding: 0px;">
																			<input type="file" id="ajax-upload-id-1685334650262" name="file-xfile[]" accept="*" multiple="" disabled="disabled" style="position: absolute; cursor: pointer; top: 0px; width: 100%; height: 100%; left: 0px; z-index: 100; opacity: 0;">
																		</form>
																	</div>
																	<div></div>
																</div>
																<div class="">
																	<div class="container-file-multiple"></div>
																</div>
															</div>
														</div>
													</div>
												</div>
											</div>
										</div>
									</div>
								</div>
								<div class="modal-body-fotter">
									<div class="modal-left-0">
										<div class="form-group">
											<div class="col-xs-24 col-100">
												<label class="control-label t_so_luong" style="font-weight: bold;">Tổng số lượng</label>
											</div>
											<div class="col-xs-24 col-100">
												<input value="1" spellcheck="false" type="text" class="input-field t_so_luong N  txt-right form-control materail-input N" style="font-weight: bold;" disabled="" maxlength="13" tabindex="200">
											</div>
											<div class="col-xs-24 col-100">
												<label class="control-label t_tien_nt1">Tổng tiền mua</label>
											</div>
											<div class="col-xs-24 col-100">
												<input value="1 000.00" spellcheck="false" type="text" class="input-field t_tien_nt1 N  txt-right form-control materail-input N" style="" disabled="" maxlength="13" tabindex="201">
											</div>
											<div class="col-xs-24 col-100">
												<input value="1 000" spellcheck="false" type="text" class="input-field t_tien1 N  txt-right form-control materail-input N" tabstop="0" style="" disabled="" maxlength="13" tabindex="202">
											</div>
											<div class="col-xs-24 col-60">
												<label class="control-label t_tienx2">Phụ thêm</label>
											</div>
											<div class="col-xs-24 col-100">
												<input value="0" spellcheck="false" type="text" class="input-field t_tienx2 N  txt-right form-control materail-input N" tabstop="0" style="" disabled="" maxlength="13" tabindex="203">
											</div>
										</div>
										<div class="form-group">
											<div class="col-xs-24 col-200"></div>
										</div>
										<div class="col-xs-24 col-100">
											<label class="control-label t_tien_nt2" style="font-weight: bold;">Tổng tiền bán</label>
										</div>
										<div class="col-xs-24 col-100">
											<input value="0.00" spellcheck="false" type="text" class="input-field t_tien_nt2 N  txt-right form-control materail-input N" style="font-weight: bold;" disabled="" maxlength="13" tabindex="204">
										</div>
										<div class="col-xs-24 col-100">
											<input value="0" spellcheck="false" type="text" class="input-field t_tien2 N  txt-right form-control materail-input N" tabstop="0" style="font-weight: bold;" disabled="" maxlength="13" tabindex="205">
										</div>
										<div class="col-xs-24 col-100">
											<input value="0" spellcheck="false" type="text" class="input-field t_tt N  txt-right form-control materail-input N" style="font-weight: bold;" disabled="" maxlength="13" tabindex="206">
										</div>
										<div class="col-xs-24 col-80">
											<label class="control-label t_tl_ln">% Lợi nhuận</label>
										</div>
										<div class="col-xs-24 col-60">
											<input value="0.00" spellcheck="false" type="text" class="input-field t_tl_ln N  txt-right form-control materail-input N" style="" disabled="" maxlength="13" tabindex="207">
										</div>
									</div>
									<div class="form-group form-group-hidden">
										<div class="col-xs-24 col-200"></div>
										<div class="col-xs-24 col-100">
											<label class="control-label t_thue_nt" style="font-weight: bold;">Tổng thuế</label>
										</div>
										<div class="col-xs-24 col-100">
											<input value="0.00" spellcheck="false" type="text" class="input-field t_thue_nt N  txt-right form-control materail-input N" tabstop="0" style="font-weight: bold;" disabled="" maxlength="13" tabindex="208">
										</div>
										<div class="col-xs-24 col-100">
											<input value="0" spellcheck="false" type="text" class="input-field t_thue N  txt-right form-control materail-input N" tabstop="0" style="font-weight: bold;" disabled="" maxlength="13" tabindex="209">
										</div>
										<div class="col-xs-24 col-100">
											<label class="control-label t_tt_nt" style="font-weight: bold;">Tổng thanh toán</label>
										</div>
										<div class="col-xs-24 col-130">
											<input value="0.00" spellcheck="false" type="text" class="input-field t_tt_nt N  txt-right form-control materail-input N" tabstop="0" style="font-weight: bold;" disabled="" maxlength="13" tabindex="210">
										</div>
									</div>
									<div class="form-group form-group-hidden">
										<div class="col-xs-24 col-100">
											<label class="control-label t_so_luongx">Tổng số lượng</label>
										</div>
										<div class="col-xs-24 col-100">
											<input value="0" spellcheck="false" type="text" class="input-field t_so_luongx N  txt-right form-control materail-input N" tabstop="0" style="" disabled="" maxlength="13" tabindex="211">
										</div>
									</div>
									<div class="form-group form-group-hidden">
										<div class="col-xs-24 col-200"></div>
										<div class="col-xs-24 col-100">
											<label class="control-label t_tien_ntx2">Tổng tiền bán</label>
										</div>
										<div class="col-xs-24 col-100">
											<input value="0.00" spellcheck="false" type="text" class="input-field t_tien_ntx2 N  txt-right form-control materail-input N" tabstop="0" style="" disabled="" maxlength="13" tabindex="212">
										</div>
									</div>
								</div>
							</div>
						</div>
					</div>
				</div>
				<div class="modal-footer">
					<img id="WAIT_s41" class="dir-icon-loading" style="display:none" src="../Images/ic_loading.gif">
					<button type="button" title="" btnid="printForm" class="btn btn-default" tabindex="213">In</button>
					<button type="button" title="" btnid="deleteForm" class="btn btn-default" tabindex="214">Xóa</button>
					<button type="button" title="Sửa (Ctrl + E, Alt + E)" btnid="editForm" class="btn btn-default" tabindex="215">Sửa</button>
					<button type="button" title="Hủy (ESC)" btnid="cancel" class="btn btn-default" tabindex="216">Hủy</button>
				</div>
			</div>
		</div>
		<div id="BACKDROP_Dir_s41_2001" class="modal-backdrop in" style="z-index: 2001;"></div>
	</div>
    <div id="footer"></div>
	<div id="SYS_Calendar" class="date-picker clearfix noselect" style="display: none;"><div class="date-header"><div class="date-btn-today">29/05/2023</div><div style="float: right;"><select name="month" class="date-month"><option value="1">1</option><option value="2">2</option><option value="3">3</option><option value="4">4</option><option value="5">5</option><option value="6">6</option><option value="7">7</option><option value="8">8</option><option value="9">9</option><option value="10">10</option><option value="11">11</option><option value="12">12</option></select><select name="year" class="date-year"><option value="2018">2018</option><option value="2019">2019</option><option value="2020">2020</option><option value="2021">2021</option><option value="2022">2022</option><option value="2023">2023</option><option value="2024">2024</option><option value="2025">2025</option><option value="2026">2026</option><option value="2027">2027</option><option value="2028">2028</option></select></div></div><div class="date-body"><ul class="date-week clearfix"><li style="color: #F44336;">CN</li><li>HAI</li><li>BA</li><li>TƯ</li><li>NĂM</li><li>SÁU</li><li style="color: #25c65e;">BẢY</li></ul><ul class="date-day clearfix"><li style="margin-left: 40px;">1</li><li>2</li><li>3</li><li>4</li><li>5</li><li>6</li><li>7</li><li>8</li><li>9</li><li>10</li><li>11</li><li>12</li><li>13</li><li>14</li><li>15</li><li>16</li><li>17</li><li>18</li><li>19</li><li>20</li><li>21</li><li>22</li><li>23</li><li>24</li><li>25</li><li>26</li><li>27</li><li>28</li><li>29</li><li>30</li><li>31</li></ul></div></div><div id="userinfo" class="popup"><div class="navbar-boxuser hide-outside"><div class="arrow-top-border"></div><div class="arrow-top-background"></div><div class="navbar-boxuser-content"><div class="row"><div class="col-xs-10"><div class="user-avata"></div></div><div class="col-xs-14"><div class="box-user-row"><b>ADMIN</b></div><div class="box-user-row">Administrator</div><div class="text-muted box-user-row"></div></div></div></div><div class="navbar-boxuser-footer"><a id="UserLabel" style="float: left;">Người sử dụng</a><a id="Logout" style="float: right;">Thoát</a></div></div></div>


	<style iswiftindex="2000" id="CSS_s41_Grid">
		.table-bottom{
			left: 0px!important;
			height: calc(100% - 77px);
			top: 0px;
			position: relative;
			margin-top: 27px;
			clear: both;
			border-bottom: 1px solid #ddd;
		}
		#content .dir{
			position: relative !important;
			height: 100%;
		}

		@media only screen and (max-width: 767px) {
			.table-bottom{
				margin-top: 42px;
				height: calc(100% - 92px);
			}
		}
	</style>
	
	<script>
		$('#btnCancel').click(function() {
			document.getE
		});
	</script>
</body>
</asp:Content>


