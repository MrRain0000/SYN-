<%@ Page Title="" Language="vb" AutoEventWireup="false" MasterPageFile="~/Main/MasterPageDemo.Master" Inherits="ISWIFT.Sys.Web.APage" %>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentHeader" runat="server">
    <link href="//cdnjs.cloudflare.com/ajax/libs/font-awesome/4.7.0/css/font-awesome.css" />
	<link rel="stylesheet" href="../Js/Schema/chosen/chosen.css">
	<link rel="stylesheet" href="//code.jquery.com/ui/1.12.1/themes/base/jquery-ui.css">
	<link href="//cdnjs.cloudflare.com/ajax/libs/bootstrap-datepicker/1.3.0/css/datepicker.css" rel="stylesheet" type="text/css" />	
	
	<style type="text/css">
        .auto-style1 {
            width: 94%;
            height: 471px;
        }
		.banner-title {
			min-width: 500px;
			margin: 0 50px;
		}
		#SYS_Calendar {
			display: none;
		}
		.dis-block {
			display: block !important;
		}
		.dis-none {
			display: none !important;
		}
    </style>
	

	<style>
		/*==Style cho menu===*/
		#menu {
			z-index: 10;
			position: absolute;
			height: 80px;
			right: 0;
			left: 0;
			top: 0;
		}	
		#menu ul {
			background-color: #4c5a663b;
			list-style-type: none;
			text-align: center;
		}
		#menu li {
		  color: #f1f1f1;
		  display: inline-block;
		  width: 120px;
		  height: 80px;
		  line-height: 80px;
		  margin-left: -5px;
		}
		#menu a {
		  text-decoration: none;
		  color: #fff;
		  display: block;
		  font-size: 15px;
		}
		#menu a:hover {
		  background: #00918d;
		  color: #d78430;
		}

		/*==Dropdown Menu==*/
		.sub-menu {
		  display: none;
		  position: absolute;
		}
		#menu li {
		  position: relative;
		}
		#menu li:hover .sub-menu {
		  display: block;
		}
		.sub-menu li {
		  margin-left: 0 !important;
		}

		/*==Menu cấp 3==*/
		.sub-menu > ul {
		  display: none !mportant;
		}
	</style>

</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentBody" runat="server">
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
		
		.table-detail {
			height: calc(100% - 30px) !important;
		}
		
		.col-fill-300 {
			width: calc(100% - 300px)
		}
		
		#content .tab-content {
			padding: 20px 0;
			padding-top: 0;
		}
		
		#content .tab-content {
			border: none;
		}
		
		#content .tab-content>div {
			border: none;
		}
		
		.selected {
			background-color: coral;
		}
		
		.table>tbody>tr.selected>td:not(:first-child) {
			background-color: #ffe895 !important;
		}
	</style>
	
	<style>
		.tabs-wrapper {
            box-shadow: 2px 1px 20px #296770;
            padding: 1rem;
            background-color: white;
            border-radius: 0.5rem;
			width: 600px;
			max-width: 600px;
            /* height: 380px; */
        }
 
        .tabs-wrapper ul {
            list-style-type: none;
            padding-left: 0;
        }

        .tabs-wrapper .nav-tabs {
            display: flex;
            flex-wrap: wrap;
            justify-content: flex-start;
        }

		.tabs-wrapper .nav-tabs li {
			border: 1px solid #ddd;
			width: 33.333333%;
			text-align: center;
		}

        .tabs-wrapper .tab {
            padding: 1rem 1.5rem;
            cursor: pointer;
            transition: all 0.3s ease 0s;
        }

		.tab.is-active {
			background: #00918d;
			color: #fff;
		}

        .tab-panel {
            display: none;
        }

		.tab-panel p {
			line-height: 1.6;
		}

		.tab-panel.is-active {
			display: block;
		}
		
		.tab-panel .chosen-container-multi .chosen-choices {
			border: none;
			border-bottom: 1px solid #aaa !important;
		}
		
		.tab-panel .col-xs-24 {
			margin: 8px 0 !important;
		}
	</style>
	
	<style>
		.switch {
			position: relative;
			display: inline-block;
			width: 60px;
			height: 20px;
		}

		.switch input { 
			opacity: 0;
			width: 0;
			height: 0;
		}

		.slider {
			position: absolute;
			cursor: pointer;
			top: 0;
			left: 0;
			right: 0;
			bottom: 0;
			background-color: #ccc;
			-webkit-transition: .4s;
			transition: .4s;
		}

		.slider:before {
			position: absolute;
			content: "";
			height: 12px;
			width: 12px;
			left: 4px;
			bottom: 4px;
			background-color: white;
			-webkit-transition: .4s;
			transition: .4s;
		}

		input:checked + .slider {
			background-color: #2196F3;
		}

		input:focus + .slider {
			box-shadow: 0 0 1px #2196F3;
		}

		input:checked + .slider:before {
			-webkit-transform: translateX(39px);
			-ms-transform: translateX(39px);
			transform: translateX(39px);
		}

		/* Rounded sliders */
		.slider.round {
			border-radius: 34px;
		}

		.slider.round:before {
			border-radius: 50%;
		}
	</style>
	
	<header id="banner">
        <div class="banner-title">

			<!--
            <h1 class="banner-text">Technology</h1>
            <div class="banner-underline"></div>
            <div class="banner-btn">
                <button type="button">Buy Now</button>
                <button type="button">About Us</button>
            </div>
			-->

			<div id="bodyWrapper" style="margin: 0; padding: 4px;">
				<div id="mainSplitter" class=" dhxlayout_base_dhx_skyblue">
					<div class="dhx_cell_layout">
					</div>
					<div class="dhx_cell_cont_layout">
						<div id="content">
							<div id="DIR_s41_Grid" class="dir" style="position: fixed; width: 100%;">
								
								<div class="tabs-wrapper">
									<ul class="nav-tabs">
										<li class="nav-item tab is-active flaticon-sea-ship-with-containers "data-role="tab" data-target="#tabs-home3">
											Báo giá FCL
										</li>

										<li class="nav-item tab icon-archive" data-role="tab" data-target="#tabs-profile3">
											Báo giá LCL
										</li>

										<li class="nav-item tab icon-flight" data-role="tab" data-target="#tabs-messages3">
											Báo giá AIR
										</li>
									</ul>

									<div class="tab-content">
										<div class="tab-panel is-active" id="tabs-home3">
											<form method="post" class="form-horizontal">
												<div class="form-group">
													<div class="col-xs-24 col-120">
														<label class="control-label ma_kh">Cảng đi</label>
													</div>
													<div class="col-xs-24 col-120">
														<input value="" id="fq_fromFCL" name="fq_fromFCL" spellcheck="false" type="text" class="input-field ma_kh C Lookup form-control materail-input C" style="text-transform: uppercase;" maxlength="32" tabindex="96">
														<span class="icon-lookup btn-lookup" data-toggle="modal"></span>
													</div>
													<div class="col-xs-24 col-fill-240">
														<input value="" spellcheck="false" id="fq_TextfromFCL" type="text" class="input-field ten_kh C  form-control materail-input C" tabstop="0" style="" readonly="" disabled="" tabindex="97">
													</div>
												</div>
												<div class="form-group">
													<div class="col-xs-24 col-120">
														<label class="control-label ma_kh">Cảng đến</label>
													</div>
													<div class="col-xs-24 col-120">
														<input value="" id="fq_toFCL" name="fq_toFCL" spellcheck="false" type="text" class="input-field ma_kh C Lookup form-control materail-input C" style="text-transform: uppercase;" maxlength="32" tabindex="96">
														<span class="icon-lookup btn-lookup" data-toggle="modal"></span>
													</div>
													<div class="col-xs-24 col-fill-240">
														<input value="" spellcheck="false" id="fq_TexttoFCL" type="text" class="input-field ten_kh C  form-control materail-input C" tabstop="0" style="" readonly="" disabled="" tabindex="97">
													</div>
												</div>
												<div class="form-group">
													<div class="col-xs-24 col-120">
														<label class="control-label ma_kh">Loại công</label>
													</div>
													<div class="col-xs-24 col-120 " id="output" style="display: none;">
														
													</div>
													<div class="col-xs-24 col-fill-120">
														<select data-placeholder=" " name="tags[]" multiple class="form-control chosen-select" id="multi-cong">
														 
														</select>
													</div>
												</div>

												 
												<div class="form-group">
													<div class="col-xs-24 col-120">
														<label class="control-label ma_kh">Thời gian đi - đến</label>
													</div>
													<div class="col-xs-24 col-180">
														<input value="" id="cf-FromFCL" placeholder="dd/mm/yyyy" spellcheck="false" type="text" class="datepicker px-3 input-field ma_kh C Lookup form-control materail-input C" style="text-transform: uppercase;" maxlength="32" tabindex="96">
														<span class="icon-lookup btn-lookup" data-toggle="modal"></span>
													</div>
													<div class="col-xs-24 col-fill-300">
														<input value="" id="cf-ToFCL" placeholder="dd/mm/yyyy" spellcheck="false" type="text" class="datepicker px-3 input-field ma_kh C Lookup form-control materail-input C" style="text-transform: uppercase;" maxlength="32" tabindex="96">
														<span class="icon-lookup btn-lookup" data-toggle="modal"></span>
													</div>
												</div>
												
												<div class="form-group">
													<div class="col-xs-24 col-80">
														<label class="control-label ma_kh">Nhập khẩu</label>
													</div>
													<div class="col-xs-24 col-80">
														<label class="switch">
															<input type="checkbox" name="switchFCL">
															<span class="slider round"></span>
														</label>	
													</div>
													<div class="col-xs-24 col-fill-360">
														<label class="control-label ma_kh">Xuất khẩu</label>
													</div>
												</div>
												
									   
												<div class="form-group text-center">
													<input type="submit" class="btn btn-primary text-white py-2 px-4" style="margin-right: auto; margin-left: auto;" id="btnSchemaFCL" value="Thực hiện" />
												</div>
												
												
												<div class="form-group text-center">
													<div id="msg_FCL">&nbsp;&nbsp;&nbsp;</div>
													<div class="form-horizontal dis-none" id="container_table_FCL">
														<div class="row">
															<div class="table-detail">
																<div class="table-scroll-horizontal">
																	<div class="table-bottom">
																		<table id="TABLE_FCL_0" grid-index="0" class="table">
																			<colgroup>
																				<col style="width: auto;">
																				<col class="grid-colgroup so_ct" style="width: 100px;">
																				<col class="grid-colgroup ngay_ct" style="width: 120px;">
																				<col class="grid-colgroup ma_gd" style="width: 100px;display:none;">
																				<col class="grid-colgroup ma_ngv" style="width: 100px;display:none;">
																				<col class="grid-colgroup ma_kh" style="width: 0px;">
																				<col class="grid-colgroup ten_kh" style="width: 250px;">
																				<col class="grid-colgroup ma_noi_di" style="width: 0px;">
																				<col class="grid-colgroup ten_noi_di" style="width: 250px;">
																				<col class="grid-colgroup ma_noi_den" style="width: 0px;">
																				<col class="grid-colgroup ten_noi_den" style="width: 250px;">
																				<col class="grid-colgroup ma_hang" style="width: 0px;">
																				<col class="grid-colgroup ten_hang" style="width: 250px;display:none;">
																				<col class="grid-colgroup ngay_hl" style="width: 120px;">
																				<col class="grid-colgroup ngay_hld" style="width: 120px;">
																				<col class="grid-colgroup ma_nt" style="width: 0px;">
																				<col class="grid-colgroup dien_giai" style="width: 250px;">
																				<col class="grid-colgroup status" style="width: 150px;display:none;">
																				<col class="grid-colgroup unit_id" style="width: 120px;display:none;">
																				<col class="grid-colgroup ma_unit" style="width: 100px;display:none;">
																				<col class="grid-colgroup id" style="width: 0px;display:none;">
																			</colgroup>
																			<thead>
																				<tr>
																					<th style="position: relative; z-index: 10;"></th>
																					<th class="grid-column aria-controls="DIR_s41_Di" so_ct C col-has-focus" style="">
																						<div class="btn-header-options"></div>
																						<div class="col-header-resize"></div>
																						<span>Số c/từ</span></th>
																					<th class="grid-column aria-controls="DIR_s41_Di" ngay_ct D col-has-focus" style="">
																						<div class="btn-header-options"></div>
																						<div class="col-header-resize"></div>
																						<span>Ngày c/từ</span></th>
																					<th class="grid-column aria-controls="DIR_s41_Di" ma_gd C col-has-focus" style="display:none;">
																						<div class="btn-header-options"></div>
																						<div class="col-header-resize"></div>
																						<span>Giao dịch</span></th>
																					<th class="grid-column aria-controls="DIR_s41_Di" ma_ngv C col-has-focus" style="display:none;">
																						<div class="btn-header-options"></div>
																						<div class="col-header-resize"></div>
																						<span>Loại hàng hóa</span></th>
																					<th class="grid-column aria-controls="DIR_s41_Di" ma_kh C col-has-focus" style="">
																						<div class="btn-header-options"></div>
																						<div class="col-header-resize"></div>
																						<span>Mã khách hàng</span>
																					</th>
																					<th class="grid-column aria-controls="DIR_s41_Di" ten_kh C" style="">
																						<div class="col-header-resize"></div>
																						<span>Tên khách hàng</span>
																					</th>
																					<th class="grid-column aria-controls="DIR_s41_Di" ma_noi_di C col-has-focus" style="">
																						<div class="btn-header-options"></div>
																						<div class="col-header-resize"></div>
																						<span>Nơi đi</span>
																					</th>
																					<th class="grid-column aria-controls="DIR_s41_Di" ten_noi_di C" style="">
																						<div class="col-header-resize"></div>
																						<span>Nơi đi </span>
																					</th>
																					<th class="grid-column aria-controls="DIR_s41_Di" ma_noi_den C col-has-focus" style=""><div class="btn-header-options"></div><div class="col-header-resize"></div><span>Nơi đến</span></th>
																					<th class="grid-column aria-controls="DIR_s41_Di" ten_noi_den C" style=""><div class="col-header-resize"></div><span>Nơi đến </span></th>
																					<th class="grid-column aria-controls="DIR_s41_Di" ma_hang C col-has-focus" style=""><div class="btn-header-options"></div><div class="col-header-resize"></div><span>Hãng tàu</span></th>
																					<th class="grid-column aria-controls="DIR_s41_Di" ten_hang C" style=""><div class="col-header-resize"></div><span>Hãng tàu</span></th>
																					<th class="grid-column aria-controls="DIR_s41_Di" ngay_hl D col-has-focus" style=""><div class="btn-header-options"></div><div class="col-header-resize"></div><span>Ngày hiệu lực</span></th>
																					<th class="grid-column aria-controls="DIR_s41_Di" ngay_hld D col-has-focus" style=""><div class="btn-header-options"></div><div class="col-header-resize"></div><span>Ngày hiệu lực đến</span></th>
																					<th class="grid-column aria-controls="DIR_s41_Di" ma_nt C col-has-focus" style=""><div class="btn-header-options"></div><div class="col-header-resize"></div><span>Ngoại tệ</span></th>
																					<th class="grid-column aria-controls="DIR_s41_Di" dien_giai C col-has-focus" style=""><div class="btn-header-options"></div><div class="col-header-resize"></div><span>Diễn giải</span></th>
																					<th class="grid-column aria-controls="DIR_s41_Di" status C col-has-focus" style="display:none;"><div class="btn-header-options"></div><div class="col-header-resize"></div><span>Trạng thái</span></th>
																					<th class="grid-column aria-controls="DIR_s41_Di" unit_id I col-has-focus" style="display:none;"><div class="btn-header-options"></div><div class="col-header-resize"></div><span>Unit ID</span></th>
																					<th class="grid-column aria-controls="DIR_s41_Di" ma_unit C" style="display:none;"><div class="col-header-resize"></div><span>Đơn vị</span></th>
																					<th class="grid-column aria-controls="DIR_s41_Di" id N col-has-focus" style="display:none;"><div class="btn-header-options"></div><div class="col-header-resize"></div><span></span></th>
																				</tr>
																			</thead>
																			<tbody id="BODY_FCL_0" class="data">
																				
																			</tbody>
																		</table>
																	</div>
																</div>
															</div>
														</div>
													</div>
												</div>
												

											</form>
										</div>
										
										<div class="tab-panel" id="tabs-profile3">

											<form method="post" class="form-horizontal">
												<div class="form-group">
													<div class="col-xs-24 col-120">
														<label class="control-label ma_kh">Cảng đi</label>
													</div>
													<div class="col-xs-24 col-120">
														<input value="" id="fq_fromLCL" name="fq_fromLCL" spellcheck="false" type="text" class="input-field ma_kh C Lookup form-control materail-input C" style="text-transform: uppercase;" maxlength="32" tabindex="96">
														<span class="icon-lookup btn-lookup" data-toggle="modal"></span>
													</div>
													<div class="col-xs-24 col-fill-240">
														<input value="" spellcheck="false" id="fq_TextfromLCL" type="text" class="input-field ten_kh C  form-control materail-input C" tabstop="0" style="" readonly="" disabled="" tabindex="97">
													</div>
												</div>
												<div class="form-group">
													<div class="col-xs-24 col-120">
														<label class="control-label ma_kh">Cảng đến</label>
													</div>
													<div class="col-xs-24 col-120">
														<input value="" id="fq_toLCL" name="fq_toLCL" spellcheck="false" type="text" class="input-field ma_kh C Lookup form-control materail-input C" style="text-transform: uppercase;" maxlength="32" tabindex="96">
														<span class="icon-lookup btn-lookup" data-toggle="modal"></span>
													</div>
													<div class="col-xs-24 col-fill-240">
														<input value="" spellcheck="false" id="fq_TexttoLCL" type="text" class="input-field ten_kh C  form-control materail-input C" tabstop="0" style="" readonly="" disabled="" tabindex="97">
													</div>
												</div>	


												<div class="form-group">
													<div class="col-xs-24 col-120">
														<label class="control-label ma_kh">Trọng lượng</label>
													</div>
													<div class="col-xs-24 col-120">
														<input value="" id="fq_weightLCL" name="fq_weightLCL" placeholder="0" spellcheck="false" type="number" class="input-field ma_kh C Lookup form-control materail-input C" style="text-transform: uppercase;" maxlength="32" tabindex="96">
														<span class="icon-lookup btn-lookup" data-toggle="modal"></span>
													</div>
													<div class="col-xs-24 col-120">
														<label class="control-label ma_kh">Tổng khối</label>
													</div>
													<div class="col-xs-24 col-120">
														<input value="" id="fq_volumeLCL" name="fq_volumeLCL" placeholder="0" spellcheck="false" type="number" class="input-field ma_kh C Lookup form-control materail-input C" style="text-transform: uppercase;" maxlength="32" tabindex="96">
														<span class="icon-lookup btn-lookup" data-toggle="modal"></span>
													</div>
												</div>											

												<div class="form-group">
													<div class="col-xs-24 col-120">
														<label class="control-label ma_kh">Thời gian đi - đến</label>
													</div>
													<div class="col-xs-24 col-180">
														<input value="" id="cf-FromLCL" placeholder="dd/mm/yyyy" spellcheck="false" type="text" class="datepicker px-3 input-field ma_kh C Lookup form-control materail-input C" style="text-transform: uppercase;" maxlength="32" tabindex="96">
														<span class="icon-lookup btn-lookup" data-toggle="modal"></span>
													</div>
													<div class="col-xs-24 col-fill-300">
														<input value="" id="cf-ToLCL" placeholder="dd/mm/yyyy" spellcheck="false" type="text" class="datepicker px-3 input-field ma_kh C Lookup form-control materail-input C" style="text-transform: uppercase;" maxlength="32" tabindex="96">
														<span class="icon-lookup btn-lookup" data-toggle="modal"></span>
													</div>
												</div>
											
												<div class="form-group">
													<div class="col-xs-24 col-80">
														<label class="control-label ma_kh">Nhập khẩu</label>
													</div>
													<div class="col-xs-24 col-80">
														<label class="switch">
															<input type="checkbox" name="switchLCL">
															<span class="slider round"></span>
														</label>	
													</div>
													<div class="col-xs-24 col-fill-360">
														<label class="control-label ma_kh">Xuất khẩu</label>
													</div>
												</div>									
									   
												<div class="form-group text-center">
													<input type="submit" class="btn btn-primary text-white py-2 px-4" style="margin-right: auto; margin-left: auto;" id="btnSchemaLCL" value="Thực hiện" />
												</div>
												
												<div class="form-group">
													<div id="msg_LCL">&nbsp;&nbsp;&nbsp;</div>
													<div class="form-horizontal dis-none" id="container_table_LCL">
														<div class="row">
															<div class="table-detail">
																<div class="table-scroll-horizontal">
																	<div class="table-bottom">
																		<table id="TABLE_LCL_0" grid-index="0" class="table">
																			<colgroup>
																				<col style="width: auto;">
																				<col class="grid-colgroup so_ct" style="width: 100px;">
																				<col class="grid-colgroup ngay_ct" style="width: 120px;">
																				<col class="grid-colgroup ma_gd" style="width: 100px;display:none;">
																				<col class="grid-colgroup ma_ngv" style="width: 100px;display:none;">
																				<col class="grid-colgroup ma_kh" style="width: 0px;">
																				<col class="grid-colgroup ten_kh" style="width: 250px;">
																				<col class="grid-colgroup ma_noi_di" style="width: 0px;">
																				<col class="grid-colgroup ten_noi_di" style="width: 250px;">
																				<col class="grid-colgroup ma_noi_den" style="width: 0px;">
																				<col class="grid-colgroup ten_noi_den" style="width: 250px;">
																				<col class="grid-colgroup ma_hang" style="width: 0px;">
																				<col class="grid-colgroup ten_hang" style="width: 250px;display:none;">
																				<col class="grid-colgroup ngay_hl" style="width: 120px;">
																				<col class="grid-colgroup ngay_hld" style="width: 120px;">
																				<col class="grid-colgroup ma_nt" style="width: 0px;">
																				<col class="grid-colgroup dien_giai" style="width: 250px;">
																				<col class="grid-colgroup status" style="width: 150px;display:none;">
																				<col class="grid-colgroup unit_id" style="width: 120px;display:none;">
																				<col class="grid-colgroup ma_unit" style="width: 100px;display:none;">
																				<col class="grid-colgroup id" style="width: 0px;display:none;">
																			</colgroup>
																			<thead>
																				<tr>
																					<th style="position: relative; z-index: 10;"></th>
																					<th class="grid-column aria-controls="DIR_s41_Di" so_ct C col-has-focus" style="">
																						<div class="btn-header-options"></div>
																						<div class="col-header-resize"></div>
																						<span>Số c/từ</span></th>
																					<th class="grid-column aria-controls="DIR_s41_Di" ngay_ct D col-has-focus" style="">
																						<div class="btn-header-options"></div>
																						<div class="col-header-resize"></div>
																						<span>Ngày c/từ</span></th>
																					<th class="grid-column aria-controls="DIR_s41_Di" ma_gd C col-has-focus" style="display:none;">
																						<div class="btn-header-options"></div>
																						<div class="col-header-resize"></div>
																						<span>Giao dịch</span></th>
																					<th class="grid-column aria-controls="DIR_s41_Di" ma_ngv C col-has-focus" style="display:none;">
																						<div class="btn-header-options"></div>
																						<div class="col-header-resize"></div>
																						<span>Loại hàng hóa</span></th>
																					<th class="grid-column aria-controls="DIR_s41_Di" ma_kh C col-has-focus" style="">
																						<div class="btn-header-options"></div>
																						<div class="col-header-resize"></div>
																						<span>Mã khách hàng</span>
																					</th>
																					<th class="grid-column aria-controls="DIR_s41_Di" ten_kh C" style="">
																						<div class="col-header-resize"></div>
																						<span>Tên khách hàng</span>
																					</th>
																					<th class="grid-column aria-controls="DIR_s41_Di" ma_noi_di C col-has-focus" style="">
																						<div class="btn-header-options"></div>
																						<div class="col-header-resize"></div>
																						<span>Nơi đi</span>
																					</th>
																					<th class="grid-column aria-controls="DIR_s41_Di" ten_noi_di C" style="">
																						<div class="col-header-resize"></div>
																						<span>Nơi đi </span>
																					</th>
																					<th class="grid-column aria-controls="DIR_s41_Di" ma_noi_den C col-has-focus" style=""><div class="btn-header-options"></div><div class="col-header-resize"></div><span>Nơi đến</span></th>
																					<th class="grid-column aria-controls="DIR_s41_Di" ten_noi_den C" style=""><div class="col-header-resize"></div><span>Nơi đến </span></th>
																					<th class="grid-column aria-controls="DIR_s41_Di" ma_hang C col-has-focus" style=""><div class="btn-header-options"></div><div class="col-header-resize"></div><span>Hãng tàu</span></th>
																					<th class="grid-column aria-controls="DIR_s41_Di" ten_hang C" style=""><div class="col-header-resize"></div><span>Hãng tàu</span></th>
																					<th class="grid-column aria-controls="DIR_s41_Di" ngay_hl D col-has-focus" style=""><div class="btn-header-options"></div><div class="col-header-resize"></div><span>Ngày hiệu lực</span></th>
																					<th class="grid-column aria-controls="DIR_s41_Di" ngay_hld D col-has-focus" style=""><div class="btn-header-options"></div><div class="col-header-resize"></div><span>Ngày hiệu lực đến</span></th>
																					<th class="grid-column aria-controls="DIR_s41_Di" ma_nt C col-has-focus" style=""><div class="btn-header-options"></div><div class="col-header-resize"></div><span>Ngoại tệ</span></th>
																					<th class="grid-column aria-controls="DIR_s41_Di" dien_giai C col-has-focus" style=""><div class="btn-header-options"></div><div class="col-header-resize"></div><span>Diễn giải</span></th>
																					<th class="grid-column aria-controls="DIR_s41_Di" status C col-has-focus" style="display:none;"><div class="btn-header-options"></div><div class="col-header-resize"></div><span>Trạng thái</span></th>
																					<th class="grid-column aria-controls="DIR_s41_Di" unit_id I col-has-focus" style="display:none;"><div class="btn-header-options"></div><div class="col-header-resize"></div><span>Unit ID</span></th>
																					<th class="grid-column aria-controls="DIR_s41_Di" ma_unit C" style="display:none;"><div class="col-header-resize"></div><span>Đơn vị</span></th>
																					<th class="grid-column aria-controls="DIR_s41_Di" id N col-has-focus" style="display:none;"><div class="btn-header-options"></div><div class="col-header-resize"></div><span></span></th>
																				</tr>
																			</thead>
																			<tbody id="BODY_LCL_0" class="data">
																				
																			</tbody>
																		</table>
																	</div>
																</div>
															</div>
														</div>
													</div>
												</div>

											</form>
										</div>
										<div class="tab-panel" id="tabs-messages3">
											<form method="post" class="form-horizontal">
												<div class="form-group">
													<div class="col-xs-24 col-120">
														<label class="control-label ma_kh">Cảng đi</label>
													</div>
													<div class="col-xs-24 col-120">
														<input value="" id="fq_fromAIR" name="fq_fromAIR" spellcheck="false" type="text" class="input-field ma_kh C Lookup form-control materail-input C" style="text-transform: uppercase;" maxlength="32" tabindex="96">
														<span class="icon-lookup btn-lookup" data-toggle="modal"></span>
													</div>
													<div class="col-xs-24 col-fill-240">
														<input value="" spellcheck="false" id="fq_TextfromAIR" type="text" class="input-field ten_kh C  form-control materail-input C" tabstop="0" style="" readonly="" disabled="" tabindex="97">
													</div>
												</div>
												<div class="form-group">
													<div class="col-xs-24 col-120">
														<label class="control-label ma_kh">Cảng đến</label>
													</div>
													<div class="col-xs-24 col-120">
														<input value="" id="fq_toAIR" name="fq_toAIR" spellcheck="false" type="text" class="input-field ma_kh C Lookup form-control materail-input C" style="text-transform: uppercase;" maxlength="32" tabindex="96">
														<span class="icon-lookup btn-lookup" data-toggle="modal"></span>
													</div>
													<div class="col-xs-24 col-fill-240">
														<input value="" spellcheck="false" id="fq_TexttoAIR" type="text" class="input-field ten_kh C  form-control materail-input C" tabstop="0" style="" readonly="" disabled="" tabindex="97">
													</div>
												</div>	
											
												<div class="form-group">
													<div class="col-xs-24 col-120">
														<label class="control-label ma_kh">Trọng lượng</label>
													</div>
													<div class="col-xs-24 col-120">
														<input value="" id="fq_weightAIR" name="fq_weightAIR" placeholder="0" spellcheck="false" type="number" class="input-field ma_kh C Lookup form-control materail-input C" style="text-transform: uppercase;" maxlength="32" tabindex="96">
														<span class="icon-lookup btn-lookup" data-toggle="modal"></span>
													</div>
													<div class="col-xs-24 col-120">
														<label class="control-label ma_kh">Tổng khối</label>
													</div>
													<div class="col-xs-24 col-120">
														<input value="" id="fq_volumeAIR" name="fq_volumeAIR" placeholder="0" spellcheck="false" type="number" class="input-field ma_kh C Lookup form-control materail-input C" style="text-transform: uppercase;" maxlength="32" tabindex="96">
														<span class="icon-lookup btn-lookup" data-toggle="modal"></span>
													</div>
												</div>	

												<div class="form-group">
													<div class="col-xs-24 col-120">
														<label class="control-label ma_kh">Thời gian đi - đến</label>
													</div>
													<div class="col-xs-24 col-180">
														<input value="" id="cf-FromAIR" placeholder="dd/mm/yyyy" spellcheck="false" type="text" class="datepicker px-3 input-field ma_kh C Lookup form-control materail-input C" style="text-transform: uppercase;" maxlength="32" tabindex="96">
														<span class="icon-lookup btn-lookup" data-toggle="modal"></span>
													</div>
													<div class="col-xs-24 col-fill-300">
														<input value="" id="cf-ToAIR" placeholder="dd/mm/yyyy" spellcheck="false" type="text" class="datepicker px-3 input-field ma_kh C Lookup form-control materail-input C" style="text-transform: uppercase;" maxlength="32" tabindex="96">
														<span class="icon-lookup btn-lookup" data-toggle="modal"></span>
													</div>
												</div>
												
												<div class="form-group">
													<div class="col-xs-24 col-80">
														<label class="control-label ma_kh">Nhập khẩu</label>
													</div>
													<div class="col-xs-24 col-80">
														<label class="switch">
															<input type="checkbox" name="switchAIR">
															<span class="slider round"></span>
														</label>	
													</div>
													<div class="col-xs-24 col-fill-360">
														<label class="control-label ma_kh">Xuất khẩu</label>
													</div>
												</div>	
									   
												<div class="form-group text-center">
													<input type="submit" class="btn btn-primary text-white py-2 px-4" style="margin-right: auto; margin-left: auto;" id="btnSchemaAIR" value="Thực hiện" />
												</div>
												
												<div class="form-group">
													<div id="msg_AIR">&nbsp;&nbsp;&nbsp;</div>
													<div class="form-horizontal dis-none" id="container_table_AIR">
														<div class="row">
															<div class="table-detail">
																<div class="table-scroll-horizontal">
																	<div class="table-bottom">
																		<table id="TABLE_AIR_0" grid-index="0" class="table">
																			<colgroup>
																				<col style="width: auto;">
																				<col class="grid-colgroup so_ct" style="width: 100px;">
																				<col class="grid-colgroup ngay_ct" style="width: 120px;">
																				<col class="grid-colgroup ma_gd" style="width: 100px;display:none;">
																				<col class="grid-colgroup ma_ngv" style="width: 100px;display:none;">
																				<col class="grid-colgroup ma_kh" style="width: 0px;">
																				<col class="grid-colgroup ten_kh" style="width: 250px;">
																				<col class="grid-colgroup ma_noi_di" style="width: 0px;">
																				<col class="grid-colgroup ten_noi_di" style="width: 250px;">
																				<col class="grid-colgroup ma_noi_den" style="width: 0px;">
																				<col class="grid-colgroup ten_noi_den" style="width: 250px;">
																				<col class="grid-colgroup ma_hang" style="width: 0px;">
																				<col class="grid-colgroup ten_hang" style="width: 250px;display:none;">
																				<col class="grid-colgroup ngay_hl" style="width: 120px;">
																				<col class="grid-colgroup ngay_hld" style="width: 120px;">
																				<col class="grid-colgroup ma_nt" style="width: 0px;">
																				<col class="grid-colgroup dien_giai" style="width: 250px;">
																				<col class="grid-colgroup status" style="width: 150px;display:none;">
																				<col class="grid-colgroup unit_id" style="width: 120px;display:none;">
																				<col class="grid-colgroup ma_unit" style="width: 100px;display:none;">
																				<col class="grid-colgroup id" style="width: 0px;display:none;">
																			</colgroup>
																			<thead>
																				<tr>
																					<th style="position: relative; z-index: 10;"></th>
																					<th class="grid-column aria-controls="DIR_s41_Di" so_ct C col-has-focus" style="">
																						<div class="btn-header-options"></div>
																						<div class="col-header-resize"></div>
																						<span>Số c/từ</span></th>
																					<th class="grid-column aria-controls="DIR_s41_Di" ngay_ct D col-has-focus" style="">
																						<div class="btn-header-options"></div>
																						<div class="col-header-resize"></div>
																						<span>Ngày c/từ</span></th>
																					<th class="grid-column aria-controls="DIR_s41_Di" ma_gd C col-has-focus" style="display:none;">
																						<div class="btn-header-options"></div>
																						<div class="col-header-resize"></div>
																						<span>Giao dịch</span></th>
																					<th class="grid-column aria-controls="DIR_s41_Di" ma_ngv C col-has-focus" style="display:none;">
																						<div class="btn-header-options"></div>
																						<div class="col-header-resize"></div>
																						<span>Loại hàng hóa</span></th>
																					<th class="grid-column aria-controls="DIR_s41_Di" ma_kh C col-has-focus" style="">
																						<div class="btn-header-options"></div>
																						<div class="col-header-resize"></div>
																						<span>Mã khách hàng</span>
																					</th>
																					<th class="grid-column aria-controls="DIR_s41_Di" ten_kh C" style="">
																						<div class="col-header-resize"></div>
																						<span>Tên khách hàng</span>
																					</th>
																					<th class="grid-column aria-controls="DIR_s41_Di" ma_noi_di C col-has-focus" style="">
																						<div class="btn-header-options"></div>
																						<div class="col-header-resize"></div>
																						<span>Nơi đi</span>
																					</th>
																					<th class="grid-column aria-controls="DIR_s41_Di" ten_noi_di C" style="">
																						<div class="col-header-resize"></div>
																						<span>Nơi đi </span>
																					</th>
																					<th class="grid-column aria-controls="DIR_s41_Di" ma_noi_den C col-has-focus" style=""><div class="btn-header-options"></div><div class="col-header-resize"></div><span>Nơi đến</span></th>
																					<th class="grid-column aria-controls="DIR_s41_Di" ten_noi_den C" style=""><div class="col-header-resize"></div><span>Nơi đến </span></th>
																					<th class="grid-column aria-controls="DIR_s41_Di" ma_hang C col-has-focus" style=""><div class="btn-header-options"></div><div class="col-header-resize"></div><span>Hãng tàu</span></th>
																					<th class="grid-column aria-controls="DIR_s41_Di" ten_hang C" style=""><div class="col-header-resize"></div><span>Hãng tàu</span></th>
																					<th class="grid-column aria-controls="DIR_s41_Di" ngay_hl D col-has-focus" style=""><div class="btn-header-options"></div><div class="col-header-resize"></div><span>Ngày hiệu lực</span></th>
																					<th class="grid-column aria-controls="DIR_s41_Di" ngay_hld D col-has-focus" style=""><div class="btn-header-options"></div><div class="col-header-resize"></div><span>Ngày hiệu lực đến</span></th>
																					<th class="grid-column aria-controls="DIR_s41_Di" ma_nt C col-has-focus" style=""><div class="btn-header-options"></div><div class="col-header-resize"></div><span>Ngoại tệ</span></th>
																					<th class="grid-column aria-controls="DIR_s41_Di" dien_giai C col-has-focus" style=""><div class="btn-header-options"></div><div class="col-header-resize"></div><span>Diễn giải</span></th>
																					<th class="grid-column aria-controls="DIR_s41_Di" status C col-has-focus" style="display:none;"><div class="btn-header-options"></div><div class="col-header-resize"></div><span>Trạng thái</span></th>
																					<th class="grid-column aria-controls="DIR_s41_Di" unit_id I col-has-focus" style="display:none;"><div class="btn-header-options"></div><div class="col-header-resize"></div><span>Unit ID</span></th>
																					<th class="grid-column aria-controls="DIR_s41_Di" ma_unit C" style="display:none;"><div class="col-header-resize"></div><span>Đơn vị</span></th>
																					<th class="grid-column aria-controls="DIR_s41_Di" id N col-has-focus" style="display:none;"><div class="btn-header-options"></div><div class="col-header-resize"></div><span></span></th>
																				</tr>
																			</thead>
																			<tbody id="BODY_AIR_0" class="data">
																				
																			</tbody>
																		</table>
																	</div>
																</div>
															</div>
														</div>
													</div>
												</div>																		
											</form>
										</div>
									</div>
								</div>
								
							</div>
						</div>
					</div>
				</div>
				<div class="dhxlayout_sep dhxlayout_sep_resize_v"></div>
			</div>
			<div id="mainContent" style="width: 100%; overflow: auto;"></div>
			<div id="subcontent" style="position: fixed; z-index: 1500;">
				<div id="DIR_FCL_Dir" class="dir modal" role="dialog" style="display: block; visibility: hidden;">
					<div class="modal-dialog modal-dialog-lg ui-draggable" id="draggable_FCL" role="document" style="transform: translate(0%, -50%); position: absolute; text-align: center; top: 50%;">
						<div class="modal-content">
							<div class="modal-header ui-draggable-handle">
								<button type="button" btnid="cancel" id="btnCancel" onclick='closeOverlay("DIR_FCL_Dir")' class="btn-close-form">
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
										<div class="modal-body-header" id='Body_Header_FCL'>
											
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
												<div class="tab-content">
													<div id="s41_1" class="tab-pane tab-grid in active" style="height: 200px;">
														<div style="padding-top: 3px;width: 100%;height: 30px;">
															<div class="grid-menubar grid-parent" style="display: none;">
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
														<div class="table-detail" >
															<div class="table-scroll-horizontal">
																<table id="TABLE_FCL_1" grid-index="0" class="table">
																	<colgroup>
																		<col style="width: auto;">
																		<col class="grid-colgroup id" style="width: 0px;display:none;">
																		<col class="grid-colgroup line" style="width: 0px;display:none;">
																		<col class="grid-colgroup ma_phi" style="width: 80px;">
																		<col class="grid-colgroup ten_phi" style="width: 200px;">
																		<col class="grid-colgroup ma_cong" style="width: 100px;">
																		<col class="grid-colgroup ten_cong" style="width: 0px;display:none;">
																		<col class="grid-colgroup ma_dk_phi" style="width: 0px;display:none;">
																		<col class="grid-colgroup ma_dvt" style="width: 80px;">
																		<col class="grid-colgroup ten_dvt" style="width: 0px;display:none;">
																		<col class="grid-colgroup so_luong" style="width: 100px;">
																		<col class="grid-colgroup ct_km" style="width: 100px;display:none;">
																		<col class="grid-colgroup gia_nt1" style="width: 0px;display:none;">
																		<col class="grid-colgroup tien_nt1" style="width: 0px;display:none;">
																		<col class="grid-colgroup gia_nt2" style="width: 100px;">
																		<col class="grid-colgroup tien_nt2" style="width: 100px;">
																		<col class="grid-colgroup tl_ck" style="width: 0px;display:none;">
																		<col class="grid-colgroup ck_nt" style="width: 0px;display:none;">
																		<col class="grid-colgroup ma_nt" style="width: 70px;">
																		<col class="grid-colgroup ten_nt" style="width: 0px;display:none;">
																		<col class="grid-colgroup ty_gia" style="width: 100px;display:none;">
																		<col class="grid-colgroup gia1" style="width: 100px;display:none;">
																		<col class="grid-colgroup gia2" style="width: 0px;display:none;">
																		<col class="grid-colgroup tien1" style="width: 100px;display:none;">
																		<col class="grid-colgroup tien2" style="width: 100px;display:none;">
																		<col class="grid-colgroup ck" style="width: 100px;display:none;">
																		<col class="grid-colgroup thue_suat" style="width: 60px;">
																		<col class="grid-colgroup thue_nt" style="width: 100px;display:none;">
																		<col class="grid-colgroup thue" style="width: 100px;display:none;">
																		<col class="grid-colgroup tc_tien2" style="width: 100px;display:none;">
																		<col class="grid-colgroup tc_tien_nt2" style="width: 100px;display:none;">
																		<col class="grid-colgroup tt" style="width: 100px;">
																		<col class="grid-colgroup tt_nt" style="width: 100px;display:none;">
																		<col class="grid-colgroup tien_ln" style="width: 100px;display:none;">
																		<col class="grid-colgroup dien_giai" style="width: 200px;">
																	</colgroup>
																	<thead>
																		<tr>
																			<th style="position: relative; z-index: 10;"></th>
																			<th class="grid-column id N" style="display:none;"><div class="col-header-resize"></div><span>Id</span></th>
																			<th class="grid-column line I" style="display:none;"><div class="col-header-resize"></div><span>Dòng</span></th>
																			<th class="grid-column ma_phi C" style=""><div class="col-header-resize"></div><span>Mã phí</span></th>
																			<th class="grid-column ten_phi C" style=""><div class="col-header-resize"></div><span>Tên phí</span></th>
																			<th class="grid-column ma_cong C" style=""><div class="col-header-resize"></div><span>Container</span></th>
																			<th class="grid-column ten_cong C" style="display:none;"><div class="col-header-resize"></div><span>Tên container</span></th>
																			<th class="grid-column ma_dk_phi C" style="display:none;"><div class="col-header-resize"></div><span>Loại phí</span></th>
																			<th class="grid-column ma_dvt C" style=""><div class="col-header-resize"></div><span>Đơn vị</span></th>
																			<th class="grid-column ten_dvt C" style="display:none;"><div class="col-header-resize"></div><span>Tên đơn vị</span></th>
																			<th class="grid-column so_luong N" style=""><div class="col-header-resize"></div><span>Số lượng</span></th>
																			<th class="grid-column ct_km C" style="display:none;"><div class="col-header-resize"></div><span>Loại hàng</span></th>
																			<th class="grid-column gia_nt1 N" style="display:none;"><div class="col-header-resize"></div><span>Giá mua </span></th>
																			<th class="grid-column tien_nt1 N" style="display:none;"><div class="col-header-resize"></div><span>Tiền mua</span></th>
																			<th class="grid-column gia_nt2 N" style=""><div class="col-header-resize"></div><span>Giá bán</span></th>
																			<th class="grid-column tien_nt2 N" style=""><div class="col-header-resize"></div><span>Tiền bán</span></th>
																			<th class="grid-column tl_ck N" style="display:none;"><div class="col-header-resize"></div><span>Tl ck(%)</span></th>
																			<th class="grid-column ck_nt N" style="display:none;"><div class="col-header-resize"></div><span>Ch.khấu </span></th>
																			<th class="grid-column ma_nt C" style=""><div class="col-header-resize"></div><span>Mã NT</span></th>
																			<th class="grid-column ten_nt C" style="display:none;"><div class="col-header-resize"></div><span>Tên phí</span></th>
																			<th class="grid-column ty_gia N" style="display:none;"><div class="col-header-resize"></div><span>Tỷ giá</span></th>
																			<th class="grid-column gia1 N" style="display:none;"><div class="col-header-resize"></div><span>Giá chuẩn</span></th>
																			<th class="grid-column gia2 N" style="display:none;"><div class="col-header-resize"></div><span>Giá bán</span></th>
																			<th class="grid-column tien1 N" style="display:none;"><div class="col-header-resize"></div><span>Chi phí</span></th>
																			<th class="grid-column tien2 N" style="display:none;"><div class="col-header-resize"></div><span>Doanh thu</span></th>
																			<th class="grid-column ck N" style="display:none;"><div class="col-header-resize"></div><span>Chiết khấu</span></th>
																			<th class="grid-column thue_suat N" style=""><div class="col-header-resize"></div><span>VAT(%)</span></th>
																			<th class="grid-column thue_nt N" style="display:none;"><div class="col-header-resize"></div><span>Thuế %s</span></th>
																			<th class="grid-column thue N" style="display:none;"><div class="col-header-resize"></div><span>Thuế</span></th>
																			<th class="grid-column tc_tien2 N" style="display:none;"><div class="col-header-resize"></div><span></span></th>
																			<th class="grid-column tc_tien_nt2 N" style="display:none;"><div class="col-header-resize"></div><span></span></th>
																			<th class="grid-column tt N" style=""><div class="col-header-resize"></div><span>Tổng cộng</span></th>
																			<th class="grid-column tt_nt N" style="display:none;"><div class="col-header-resize"></div><span>Tổng tiền NT</span></th>
																			<th class="grid-column tien_ln N" style="display:none;"><div class="col-header-resize"></div><span>Lợi nhuận</span></th>
																			<th class="grid-column dien_giai C" style=""><div class="col-header-resize"></div><span>Diễn giải</span></th>
																		</tr>
																	</thead>
																	<tbody id="BODY_FCL_1" class="data">
																		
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
																<table id="TABLE_LCL_1" grid-index="1" class="table">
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
																		<label class="control-label ma_nv">Mã nhân viên</label>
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
												<div class="form-group form-group-hidden">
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
													<input value="0.00" id="t_tien_nt2_FCL" spellcheck="false" type="text" class="input-field t_tien_nt2 N  txt-right form-control materail-input N" style="font-weight: bold;" disabled="" maxlength="13" tabindex="204">
												</div>
												<div class="col-xs-24 col-100">
													<input value="0" id="t_tien2_FCL" spellcheck="false" type="text" class="input-field t_tien2 N  txt-right form-control materail-input N" tabstop="0" style="font-weight: bold;" disabled="" maxlength="13" tabindex="205">
												</div>
												<div class="col-xs-24 col-100">
													<input value="0" id="t_tt_FCL" spellcheck="false" type="text" class="input-field t_tt N  txt-right form-control materail-input N" style="font-weight: bold;" disabled="" maxlength="13" tabindex="206">
												</div>
												<div class="col-xs-24 col-80">
													<label class="control-label t_tl_ln">% Lợi nhuận</label>
												</div>
												<div class="col-xs-24 col-60">
													<input value="0.00" id="t_tl_ln" spellcheck="false" type="text" class="input-field t_tl_ln N  txt-right form-control materail-input N" style="" disabled="" maxlength="13" tabindex="207">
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
							<button type="button" title="Thêm" btnid="save" id="btnLuuFCL" class="btn btn-default" tabindex="216">Lưu</button>
							<!--
							<button type="button" title="" btnid="printForm" class="btn btn-default" tabindex="213">In</button>
							<button type="button" title="" btnid="deleteForm" class="btn btn-default" tabindex="214">Xóa</button>
							<button type="button" title="Sửa (Ctrl + E, Alt + E)" btnid="editForm" class="btn btn-default" tabindex="215">Sửa</button>
							<button type="button" title="Hủy (ESC)" btnid="cancel" class="btn btn-default" tabindex="216">Hủy</button>
							-->
						</div>
					</div>
				</div>
				
				
				<div id="DIR_LCL_Dir" class="dir modal" role="dialog" style="display: block; visibility: hidden;">
					<div class="modal-dialog modal-dialog-lg ui-draggable" id="draggable_LCL" role="document" style="transform: translate(-50%, -50%); position: absolute; text-align: center; top: 50%;">
						<div class="modal-content">
							<div class="modal-header ui-draggable-handle">
								<button type="button" btnid="cancel" id="btnCancel" onclick='closeOverlay("DIR_LCL_Dir")' class="btn-close-form">
									<span class="icon-close-form">✖</span>
								</button>
								<button type="button" btnid="zoom" class="btn-close-form mobile-hide">
									<span class="icon-close-form" style="font-size: 20px;">□</span>
								</button>
								<button type="button" btnid="@info" class="btn-close-form">
									<span class="icon-close-form" style="font-size: 20px;">𝒾</span>
								</button>
								<p class="text-title-form">Báo giá vận chuyển hàng biển LCL</p>
							</div>
							<div class="modal-body" style="min-height: 0px;">
								<div class="form-horizontal">
									<div class="row">
										<div class="modal-body-header" id='Body_Header_LCL'>
											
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
												<div class="tab-content">
													<div id="s41_1" class="tab-pane tab-grid in active" style="height: 200px;">
														<div style="padding-top: 3px;width: 100%;height: 30px;">
															<div class="grid-menubar grid-parent" style="display: none;">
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
														<div class="table-detail" >
															<div class="table-scroll-horizontal">
																<table id="TABLE_LCL_1" grid-index="0" class="table">
																	<colgroup>
																		<col style="width: auto;">
																		<col class="grid-colgroup id" style="width: 0px;display:none;">
																		<col class="grid-colgroup line" style="width: 0px;display:none;">
																		<col class="grid-colgroup ma_phi" style="width: 80px;">
																		<col class="grid-colgroup ten_phi" style="width: 200px;">
																		<col class="grid-colgroup ma_cong" style="width: 0px;">
																		<col class="grid-colgroup ten_cong" style="width: 0px;">
																		<col class="grid-colgroup ma_dk_phi" style="width: 120px;display:none;">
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
																		<col class="grid-colgroup ty_gia" style="width: 100px;display:none;">
																		<col class="grid-colgroup gia1" style="width: 100px;display:none;">
																		<col class="grid-colgroup gia2" style="width: 0px;display:none;">
																		<col class="grid-colgroup tien1" style="width: 100px;display:none;">
																		<col class="grid-colgroup tien2" style="width: 100px;display:none;">
																		<col class="grid-colgroup ck" style="width: 100px;display:none;">
																		<col class="grid-colgroup thue_suat" style="width: 60px;">
																		<col class="grid-colgroup thue_nt" style="width: 100px;display:none;">
																		<col class="grid-colgroup thue" style="width: 100px;display:none;">
																		<col class="grid-colgroup tc_tien2" style="width: 100px;display:none;">
																		<col class="grid-colgroup tc_tien_nt2" style="width: 100px;display:none;">
																		<col class="grid-colgroup tt" style="width: 100px;">
																		<col class="grid-colgroup tt_nt" style="width: 100px;display:none;">
																		<col class="grid-colgroup tien_ln" style="width: 100px;display:none;">
																		<col class="grid-colgroup dien_giai" style="width: 200px;">
																	</colgroup>
																	<thead>
																		<tr>
																			<th style="position: relative; z-index: 10;"></th>
																			<th class="grid-column id N" style="display:none;"><div class="col-header-resize"></div><span></span></th>
																			<th class="grid-column line I" style="display:none;"><div class="col-header-resize"></div><span>Dòng</span></th>
																			<th class="grid-column ma_phi C" style=""><div class="col-header-resize"></div><span>Mã phí</span></th>
																			<th class="grid-column ten_phi C" style=""><div class="col-header-resize"></div><span>Tên phí</span></th>
																			<th class="grid-column ma_cong C" style=""><div class="col-header-resize"></div><span>Trọng lượng</span></th>
																			<th class="grid-column ten_cong C" style=""><div class="col-header-resize"></div><span>Tỷ khối</span></th>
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
																	<tbody id="BODY_LCL_1" class="data">
																		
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
																		<label class="control-label ma_nv">Mã nhân viên</label>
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
												<div class="form-group form-group-hidden">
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
													<input value="0.00" id="t_tien_nt2_LCL" spellcheck="false" type="text" class="input-field t_tien_nt2 N  txt-right form-control materail-input N" style="font-weight: bold;" disabled="" maxlength="13" tabindex="204">
												</div>
												<div class="col-xs-24 col-100">
													<input value="0" id="t_tien2_LCL" spellcheck="false" type="text" class="input-field t_tien2 N  txt-right form-control materail-input N" tabstop="0" style="font-weight: bold;" disabled="" maxlength="13" tabindex="205">
												</div>
												<div class="col-xs-24 col-100">
													<input value="0" id="t_tt_LCL" spellcheck="false" type="text" class="input-field t_tt N  txt-right form-control materail-input N" style="font-weight: bold;" disabled="" maxlength="13" tabindex="206">
												</div>
												<div class="col-xs-24 col-80">
													<label class="control-label t_tl_ln">% Lợi nhuận</label>
												</div>
												<div class="col-xs-24 col-60">
													<input value="0.00" id="t_tl_ln" spellcheck="false" type="text" class="input-field t_tl_ln N  txt-right form-control materail-input N" style="" disabled="" maxlength="13" tabindex="207">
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
							<button type="button" title="Thêm" btnid="save" id="btnLuuLCL" class="btn btn-default" tabindex="216">Lưu</button>
							<!--
							<button type="button" title="" btnid="printForm" class="btn btn-default" tabindex="213">In</button>
							<button type="button" title="" btnid="deleteForm" class="btn btn-default" tabindex="214">Xóa</button>
							<button type="button" title="Sửa (Ctrl + E, Alt + E)" btnid="editForm" class="btn btn-default" tabindex="215">Sửa</button>
							<button type="button" title="Hủy (ESC)" btnid="cancel" class="btn btn-default" tabindex="216">Hủy</button>
							-->
						</div>
					</div>
				</div>
				
				<div id="DIR_AIR_Dir" class="dir modal" role="dialog" style="display: block; visibility: hidden;">
					<div class="modal-dialog modal-dialog-lg ui-draggable" id="draggable_AIR" role="document" style="transform: translate(-50%, -50%); position: absolute; text-align: center; top: 50%;">
						<div class="modal-content">
							<div class="modal-header ui-draggable-handle">
								<button type="button" btnid="cancel" id="btnCancel" onclick='closeOverlay("DIR_AIR_Dir")' class="btn-close-form">
									<span class="icon-close-form">✖</span>
								</button>
								<button type="button" btnid="zoom" class="btn-close-form mobile-hide">
									<span class="icon-close-form" style="font-size: 20px;">□</span>
								</button>
								<button type="button" btnid="@info" class="btn-close-form">
									<span class="icon-close-form" style="font-size: 20px;">𝒾</span>
								</button>
								<p class="text-title-form">Báo giá vận chuyển hàng không AIR</p>
							</div>
							<div class="modal-body" style="min-height: 0px;">
								<div class="form-horizontal">
									<div class="row">
										<div class="modal-body-header" id='Body_Header_AIR'>
											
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
												<div class="tab-content">
													<div id="s41_1" class="tab-pane tab-grid in active" style="height: 200px;">
														<div style="padding-top: 3px;width: 100%;height: 30px;">
															<div class="grid-menubar grid-parent" style="display: none;">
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
														<div class="table-detail" >
															<div class="table-scroll-horizontal">
																<table id="TABLE_AIR_1" grid-index="0" class="table">
																	<colgroup>
																		<col style="width: auto;">
																		<col class="grid-colgroup id" style="width: 0px;display:none;">
																		<col class="grid-colgroup line" style="width: 0px;display:none;">
																		<col class="grid-colgroup ma_phi" style="width: 80px;">
																		<col class="grid-colgroup ten_phi" style="width: 200px;">
																		<col class="grid-colgroup ma_cong" style="width: 0px;">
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
																			<th class="grid-column id N" style="display:none;"><div class="col-header-resize"></div><span></span></th>
																			<th class="grid-column line I" style="display:none;"><div class="col-header-resize"></div><span>Dòng</span></th>
																			<th class="grid-column ma_phi C" style=""><div class="col-header-resize"></div><span>Mã phí</span></th>
																			<th class="grid-column ten_phi C" style=""><div class="col-header-resize"></div><span>Tên phí</span></th>
																			<th class="grid-column ma_cong C" style=""><div class="col-header-resize"></div><span>Trọng lượng</span></th>
																			<th class="grid-column ten_cong C" style=""><div class="col-header-resize"></div><span>Tỷ khối</span></th>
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
																	<tbody id="BODY_AIR_1" class="data">
																		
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
																		<label class="control-label ma_nv">Mã nhân viên</label>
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
												<div class="form-group form-group-hidden">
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
													<input value="0.00" id="t_tien_nt2_AIR" spellcheck="false" type="text" class="input-field t_tien_nt2 N  txt-right form-control materail-input N" style="font-weight: bold;" disabled="" maxlength="13" tabindex="204">
												</div>
												<div class="col-xs-24 col-100">
													<input value="0" id="t_tien2_AIR" spellcheck="false" type="text" class="input-field t_tien2 N  txt-right form-control materail-input N" tabstop="0" style="font-weight: bold;" disabled="" maxlength="13" tabindex="205">
												</div>
												<div class="col-xs-24 col-100">
													<input value="0" id="t_tt_AIR" spellcheck="false" type="text" class="input-field t_tt N  txt-right form-control materail-input N" style="font-weight: bold;" disabled="" maxlength="13" tabindex="206">
												</div>
												<div class="col-xs-24 col-80">
													<label class="control-label t_tl_ln">% Lợi nhuận</label>
												</div>
												<div class="col-xs-24 col-60">
													<input value="0.00" id="t_tl_ln" spellcheck="false" type="text" class="input-field t_tl_ln N  txt-right form-control materail-input N" style="" disabled="" maxlength="13" tabindex="207">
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
							<button type="button" title="Thêm" btnid="save" id="btnLuuAIR" class="btn btn-default" tabindex="216">Lưu</button>
							<!--
							<button type="button" title="" btnid="printForm" class="btn btn-default" tabindex="213">In</button>
							<button type="button" title="" btnid="deleteForm" class="btn btn-default" tabindex="214">Xóa</button>
							<button type="button" title="Sửa (Ctrl + E, Alt + E)" btnid="editForm" class="btn btn-default" tabindex="215">Sửa</button>
							<button type="button" title="Hủy (ESC)" btnid="cancel" class="btn btn-default" tabindex="216">Hủy</button>
							-->
						</div>
					</div>
				</div>
			</div>
        </div>
    </header>
	
	<section class="section-services">
		<div class="container">
			<div class="row justify-content-center text-center">
				<div class="col-fill-60">
					<div class="header-section">
						<h2 class="title">Exclusive <span>Services</span></h2>
						<p class="description">There are many variations of passages of Lorem Ipsum available but the majority have suffered alteration in some injected humour</p>
					</div>
				</div>
			</div>
			<div class="row">
				<!-- Start Single Service -->
				<div class="col-md-6 col-lg-7" style="margin: 0 1.666662%;">
					<div class="single-service">
						<div class="part-1">
							<i class="fab fa-500px"></i>
							<h3 class="title">Express delivery innovative Design service</h3>
						</div>
						<div class="part-2">
							<p class="description">Express delivery inno service effective logistics solution for delivery of small cargo delivery service.</p>
							<a href="#"><i class="fas fa-arrow-circle-right"></i>Read More</a>
						</div>
					</div>
				</div>
				<!-- / End Single Service -->
				<!-- Start Single Service -->
				<div class="col-md-6 col-lg-7" style="margin: 0 1.666662%;">
					<div class="single-service">
						<div class="part-1">
							<i class="fab fa-angellist"></i>
							<h3 class="title">Online chat may refer to any kind communication</h3>
						</div>
						<div class="part-2">
							<p class="description">Express delivery inno service effective logistics solution for delivery of small cargo delivery service.</p>
							<a href="#"><i class="fas fa-arrow-circle-right"></i>Read More</a>
						</div>
					</div>
				</div>
				<!-- / End Single Service -->
				<!-- Start Single Service -->
				<div class="col-md-6 col-lg-7" style="margin: 0 1.666662%;">
					<div class="single-service">
						<div class="part-1">
							<i class="fas fa-award"></i>
							<h3 class="title">Service provider provide organizations consulting</h3>
						</div>
						<div class="part-2">
							<p class="description">Express delivery inno service effective logistics solution for delivery of small cargo delivery service.</p>
							<a href="#"><i class="fas fa-arrow-circle-right"></i>Read More</a>
						</div>
					</div>
				</div>
				<!-- / End Single Service -->
				<!-- Start Single Service -->
				<div class="col-md-6 col-lg-7" style="margin: 0 1.666662%;">
					<div class="single-service">
						<div class="part-1">
							<i class="fab fa-asymmetrik"></i>
							<h3 class="title">Express delivery innovative Design service</h3>
						</div>
						<div class="part-2">
							<p class="description">Express delivery inno service effective logistics solution for delivery of small cargo delivery service.</p>
							<a href="#"><i class="fas fa-arrow-circle-right"></i>Read More</a>
						</div>
					</div>
				</div>
				<!-- / End Single Service -->
				<!-- Start Single Service -->
				<div class="col-md-6 col-lg-7" style="margin: 0 1.666662%;">
					<div class="single-service">
						<div class="part-1">
							<i class="fas fa-broadcast-tower"></i>
							<h3 class="title">Provide solutions and services to end users</h3>
						</div>
						<div class="part-2">
							<p class="description">Express delivery inno service effective logistics solution for delivery of small cargo delivery service.</p>
							<a href="#"><i class="fas fa-arrow-circle-right"></i>Read More</a>
						</div>
					</div>
				</div>
				<!-- / End Single Service -->
				<!-- Start Single Service -->
				<div class="col-md-6 col-lg-7" style="margin: 0 1.666662%;">
					<div class="single-service">
						<div class="part-1">
							<i class="fab fa-canadian-maple-leaf"></i>
							<h3 class="title">This broad term incorporates all IT</h3>
						</div>
						<div class="part-2">
							<p class="description">Express delivery inno service effective logistics solution for delivery of small cargo delivery service.</p>
							<a href="#"><i class="fas fa-arrow-circle-right"></i>Read More</a>
						</div>
					</div>
				</div>
				<!-- / End Single Service -->
			</div>
		</div>
	</section>


    <!-- Skills section -->
    <section id="skills">
        <div class="skills-container">
            <!-- article -->
            <article class="skills-item">
                <i class="fa fa-code fa-3x"></i>
                <h1>Code</h1>
                <p>Lorem ipsum dolor, sit amet consectetur adipisicing elit. Exercitationem quod odit magnam quam officia nihil, laboriosam vel omnis laudantium, mollitia, eligendi iusto perspiciatis eaque officiis nisi. Reprehenderit temporibus mollitia suscipit.</p>
            </article>
            <!-- end of article -->

            <!-- article -->
            <article class="skills-item">
                <i class="fa fa-file-text-o fa-3x"></i>
                <h1>Documented</h1>
                <p>Lorem ipsum dolor, sit amet consectetur adipisicing elit. Exercitationem quod odit magnam quam officia nihil, laboriosam vel omnis laudantium, mollitia, eligendi iusto perspiciatis eaque officiis nisi. Reprehenderit temporibus mollitia suscipit.</p>
            </article>
            <!-- end of article -->

            <!-- article -->
            <article class="skills-item">
                <i class="fa fa-map-o fa-3x"></i>
                <h1>Optimized</h1>
                <p>Lorem ipsum dolor, sit amet consectetur adipisicing elit. Exercitationem quod odit magnam quam officia nihil, laboriosam vel omnis laudantium, mollitia, eligendi iusto perspiciatis eaque officiis nisi. Reprehenderit temporibus mollitia suscipit.</p>
            </article>
            <!-- end of article -->

            <!-- article -->
            <article class="skills-item">
                <i class="fa fa-desktop fa-3x"></i>
                <h1>Retina</h1>
                <p>Lorem ipsum dolor, sit amet consectetur adipisicing elit. Exercitationem quod odit magnam quam officia nihil, laboriosam vel omnis laudantium, mollitia, eligendi iusto perspiciatis eaque officiis nisi. Reprehenderit temporibus mollitia suscipit.</p>
            </article>
            <!-- end of article -->

        </div>
    </section>
    <!-- end of section -->

    <!-- services section -->
    <section id="services">
        <!-- title -->
        <div class="title">
            <div class="title-text">
                <h1>Services</h1>
            </div>
            <div class="title-underline"></div>
        </div>
        <!-- end of title -->

        <div class="services-container">
            <!-- article -->
            <article class="service-item service-item-black">
                <div class="front-text">
                    <i class="fa fa-gears fa-3x"></i>
                    <h1>Web Development</h1>
                </div>

                <div class="back-text">
                    <h1>Web Development</h1>
                    <p>Lorem ipsum dolor sit amet consectetur adipisicing elit. Facilis aliquid debitis eaque placeat expedita ipsam, nihil et pariatur.</p>
                    <button type="button">Read More</button>
                </div>
            </article>
            <!-- end of article -->

            <!-- article -->
            <article class="service-item service-item-white">
                <div class="front-text">
                    <i class="fa fa-pencil-square-o fa-3x"></i>
                    <h1>Design & Branding</h1>
                </div>

                <div class="back-text">
                    <h1>Design & Branding</h1>
                    <p>Lorem ipsum dolor sit amet consectetur adipisicing elit. Facilis aliquid debitis eaque placeat expedita ipsam, nihil et pariatur.</p>
                    <button type="button">Read More</button>
                </div>
            </article>
            <!-- end of article -->

            <!-- article -->
            <article class="service-item service-item-black">
                <div class="front-text">
                    <i class="fa fa-pie-chart fa-3x"></i>
                    <h1>Analytics</h1>
                </div>

                <div class="back-text">
                    <h1>Analytics</h1>
                    <p>Lorem ipsum dolor sit amet consectetur adipisicing elit. Facilis aliquid debitis eaque placeat expedita ipsam, nihil et pariatur.</p>
                    <button type="button">Read More</button>
                </div>
            </article>
            <!-- end of article -->

            <!-- article -->
            <article class="service-item service-item-white">
                <div class="front-text">
                    <i class="fa fa-line-chart fa-3x"></i>
                    <h1>SEO & Smm</h1>
                </div>

                <div class="back-text">
                    <h1>SEO & Smm</h1>
                    <p>Lorem ipsum dolor sit amet consectetur adipisicing elit. Facilis aliquid debitis eaque placeat expedita ipsam, nihil et pariatur.</p>
                    <button type="button">Read More</button>
                </div>
            </article>
            <!-- end of article -->
        </div>
    </section>
    <!-- end of services section -->

    <!-- Project section -->
    <section id="projects">
        <!-- title -->
        <div class="title">
            <div class="title-text">
                <h1>Projects</h1>
            </div>
            <div class="title-underline"></div>
        </div>
        <!-- end of title -->
        <div class="projects-container">
            <!-- project item -->
            <article class="projects-item">
                <img src="https://s20.postimg.cc/8c67l6wml/coffee.jpg" alt="coffee">
                <div class="img-text">
                    <h1>Project 1</h1>
                    <h6>Design, Web Development</h6>
                </div>
                <div class="img-footer">
                    <i class="fa fa-comment-o"></i> 10
                    <div class="footer-date">December 18, 2017</div>
                </div>
            </article>
            <!-- end of project item -->
            <!-- project item -->
            <article class="projects-item">
                <img src="https://s20.postimg.cc/wfwz9gcil/robot-2759.jpg" alt="coffee">
                <div class="img-text">
                    <h1>Project 2</h1>
                    <h6>Design, Web Development</h6>
                </div>
                <div class="img-footer">
                    <i class="fa fa-comment-o"></i> 15
                    <div class="footer-date">December 18, 2017</div>
                </div>
            </article>
            <!-- end of project item -->
            <!-- project item -->
            <article class="projects-item">
                <img src="https://s20.postimg.cc/ppgi00hn1/laptop.jpg" alt="coffee">
                <div class="img-text">
                    <h1>Project 3</h1>
                    <h6>Design, Web Development</h6>
                </div>
                <div class="img-footer">
                    <i class="fa fa-comment-o"></i> 6
                    <div class="footer-date">December 18, 2017</div>
                </div>
            </article>
            <!-- end of project item -->
        </div>
    </section>
    <!-- end of project section  -->

    <!-- filler section -->
    <section id="filler-contact">
        <h1>We Are Professional</h1>
        <button type="button">Contact Us</button>
    </section>
    <!-- end of filler section -->
	
	<section class="we-offer-area text-center bg-gray">
        <div class="container">
            <div class="row">
                <div class="col-fill-60">
                    <div class="site-heading text-center">
                        <h2>What we <span>Offer</span></h2>
                        <h4>Lorem Ipsum is simply dummy text</h4>
                    </div>
                </div>
            </div>
                <div class="row our-offer-items less-carousel">
                    <!-- Single Item -->
                    <div class="col-md-7 col-sm-6 equal-height" style="margin: 0 1.666662%;">
                        <div class="item">
                            <i class="fas fa-pen-fancy"></i>
                            <h4>Project creation</h4>
                            <p>
                                Lorem Ipsum is simply dummy text of the printing and typesetting industry. 
                            </p>
                        </div>
                    </div>
                    <!-- End Single Item -->

                    <!-- Single Item -->
                    <div class="col-md-7 col-sm-6 equal-height" style="margin: 0 1.666662%;">
                        <div class="item">
                            <i class="fas fa-dharmachakra"></i>
                            <h4>Software Development</h4>
                            <p>
                                Lorem Ipsum is simply dummy text of the printing and typesetting industry. 
                            </p>
                        </div>
                    </div>
                    <!-- End Single Item -->

                    <!-- Single Item -->
                    <div class="col-md-7 col-sm-6 equal-height" style="margin: 0 1.666662%;">
                        <div class="item">
                            <i class="fas fa-tasks"></i>
                            <h4>Porject Management</h4>
                            <p>
                                Lorem Ipsum is simply dummy text of the printing and typesetting industry. 
                            </p>
                        </div>
                    </div>
                    <!-- End Single Item -->

                    <!-- Single Item -->
                    <div class="col-md-7 col-sm-6 equal-height" style="margin: 0 1.666662%;">
                        <div class="item">
                            <i class="fas fa-tachometer-alt"></i>
                            <h4>Porject Impliment</h4>
                            <p>
                                Lorem Ipsum is simply dummy text of the printing and typesetting industry. 
                            </p>
                        </div>
                    </div>
                    <!-- End Single Item -->

                    <!-- Single Item -->
                    <div class="col-md-7 col-sm-6 equal-height" style="margin: 0 1.666662%;">
                        <div class="item">
                            <i class="fas fa-recycle"></i>
                            <h4>Software Update</h4>
                            <p>
                                Lorem Ipsum is simply dummy text of the printing and typesetting industry. 
                            </p>
                        </div>
                    </div>
                    <!-- End Single Item -->

                    <!-- Single Item -->
                    <div class="col-md-7 col-sm-6 equal-height" style="margin: 0 1.666662%;">
                        <div class="item">
                            <i class="fas fa-headset"></i>
                            <h4>24/7 Support</h4>
                            <p>
                                Lorem Ipsum is simply dummy text of the printing and typesetting industry. 
                            </p>
                        </div>
                    </div>
                    <!-- End Single Item -->
                </div>
        </div>
    </section>

    <!-- post section -->
    <section id="posts">
        <!-- title -->
        <div class="title">
            <div class="title-text">
                <h1>Recent posts</h1>
            </div>
            <div class="title-underline"></div>
        </div>
        <!-- end of title -->
        <div class="post-container">
            <!-- post item -->
            <article class="post-item">
                <!-- card -->
                <div class="img-container">
                    <img src="https://s20.postimg.cc/91ozxj2b1/angular.jpg" alt="angular">
                    <a href="https://blog.angular.io/" target="_blank"><i class="fa fa-search fa-3x"></i></a>
                </div>
                <div class="text-container">
					<div class="block-item-text">
						<input type="checkbox" hidden class="read-more-state" id="read-more">
						<div class="read-more-wrap">
							<p>
								Build better Joomla website with essential Joomla components. We recommend useful components to make editing easier, website faster and SEO-friendly and always backed up.<br>
							<i>Note:</i> Installation of the template is not included into this service.
							</p>
							<p class="read-more-target">
								1) Advanced content editor (similar to Word).<br>
								2) Preview of the article before publishing.<br>
								3) Backup component. – Quick search for backend.<br>
								4) Plugin which helps to clean and resolve front and back end issues when using instances of jQuery.<br>
								5) CSS, Javascript and Image Compression to increase speed of the website.<br>
								6) SEO plugin which automatically generates description meta tags by pulling text from the content to help with SEO.
							</p>
						</div>
						<label for="read-more" class="read-more-trigger_closed">Read More</label>
						<label for="read-more" class="read-more-trigger_opened">Read Less</label>
					</div>
				
					<!--
                    <h1>Angular</h1>
                    <p>Lorem ipsum dolor sit, amet consectetur adipisicing elit. Nam aliquid aut sequi at sed optio consequuntur nobis, nihil saepe similique vel iusto nesciunt explicabo aspernatur repudiandae in voluptatibus! Accusantium, quae!</p>
                    <a href="https://blog.angular.io/" target="_blank">Read More</a>
					-->
                </div>
            </article>
            <!-- end of post item -->

            <!-- post item -->
            <article class="post-item">
                <!-- card -->
                <div class="img-container">
                    <img src="https://s20.postimg.cc/tyl825xr1/react.jpg" alt="react">
                    <a href="https://reactjs.org/blog/2017/12/15/improving-the-repository-infrastructure.html" target="_blank"><i class="fa fa-search fa-3x"></i></a>
                </div>
                <div class="text-container">
                    <h1>React</h1>
                    <p>Lorem ipsum dolor sit, amet consectetur adipisicing elit. Nam aliquid aut sequi at sed optio consequuntur nobis, nihil saepe similique vel iusto nesciunt explicabo aspernatur repudiandae in voluptatibus! Accusantium, quae!</p>
                    <a href="https://reactjs.org/blog/2017/12/15/improving-the-repository-infrastructure.html" target="_blank">Read More</a>
                </div>
            </article>
            <!-- end of post item -->

            <!-- post item -->
            <article class="post-item">
                <!-- card -->
                <div class="img-container">
                    <img src="https://s20.postimg.cc/6kd8q8njh/javascript.png" alt="javascript">
                    <a href="http://jsfeeds.com/" target="_blank"><i class="fa fa-search fa-3x"></i></a>
                </div>
                <div class="text-container">
                    <h1>JavaScript</h1>
                    <p>Lorem ipsum dolor sit, amet consectetur adipisicing elit. Nam aliquid aut sequi at sed optio consequuntur nobis, nihil saepe similique vel iusto nesciunt explicabo aspernatur repudiandae in voluptatibus! Accusantium, quae!</p>
                    <a href="http://jsfeeds.com/" target="_blank">Read More</a>
                </div>
            </article>
            <!-- end of post item -->
        </div>
    </section>
    <!-- end of post section -->

	<script src="../Js/Schema/chosen/chosen.jquery.js"></script>
	<script src="//code.jquery.com/ui/1.12.1/jquery-ui.js"></script>
	<script src="//maxcdn.bootstrapcdn.com/bootstrap/3.2.0/js/bootstrap.min.js"></script>
	<script src="//cdnjs.cloudflare.com/ajax/libs/bootstrap-datepicker/1.3.0/js/bootstrap-datepicker.js"></script>
    <script src="../Js/Schema/js/jquery-ui.js"></script>


	<script>
		$(document).ready(function () {
		
		
			dmcong();	
			
			
			// Make the DIV element draggable:
			dragElement(document.getElementById("draggable_FCL"));
			dragElement(document.getElementById("draggable_LCL"));
			dragElement(document.getElementById("draggable_AIR"));
			

			// 3 Capitalize string every 1st chacter of word to uppercase
			$('#fq_fromFCL').keyup(function() 
			{
				var str = $('#fq_fromFCL').val();
				var spart = str.split(" ");
				for ( var i = 0; i < spart.length; i++ )
				{
					var j = spart[i].charAt(0).toUpperCase();
					spart[i] = j + spart[i].substr(1);
				}
				$('#fq_fromFCL').val(spart.join(" "));
			});
			$('#fq_toFCL').keyup(function() 
			{
				var str = $('#fq_toFCL').val();
				var spart = str.split(" ");
				for ( var i = 0; i < spart.length; i++ )
				{
					var j = spart[i].charAt(0).toUpperCase();
					spart[i] = j + spart[i].substr(1);
				}
				$('#fq_toFCL').val(spart.join(" "));
			});
			
			$("#fq_fromFCL").autocomplete({
				source: function(request, response) {
					var m = new Memvars();
					var p = window.location.href.toString();
					p = p.substring(0, p.indexOf("Main/")) + 'AppService/EService.asmx/' + "GetData";//GetValue	
					var controller = 'KHO2'; 
					m.val('ten_kho','C', $("#fq_fromFCL").val());
					$.ajax({
						type: "POST",
						url: p,
						header: '',
						data: JSON.stringify({ controller: controller, oMemvar: m.val()}),
						contentType: "application/json; charset=utf-8",
						dataType: "json",
						timeout: 30000,
						success: function (msg, s) {
							// ket qua o day
							response($.map(msg.d, function (item) {							
								return { label: item.ten_kho, value: item.ma_kho };
							}));
						},
						complete: function() {
							//console.log(array);
						},
						error: function (e) {
						// loi o day
							console.log(e);
						}
					})
				},
				select: function(event, ui) { 
					$("#fq_TextfromFCL").val(ui.item.label);
				}
			});
			
			$("#fq_toFCL").autocomplete({
				source: function(request, response) {
					var m = new Memvars();
					var p = window.location.href.toString();
					p = p.substring(0, p.indexOf("Main/")) + 'AppService/EService.asmx/' + "GetData";//GetValue	
					var controller = 'KHO2'; 
					m.val('ten_kho','C', $("#fq_toFCL").val());
					$.ajax({
						type: "POST",
						url: p,
						header: '',
						data: JSON.stringify({ controller: controller, oMemvar: m.val() }),
						contentType: "application/json; charset=utf-8",
						dataType: "json",
						timeout: 30000,
						success: function (msg, s) {
							// ket qua o day
							response($.map(msg.d, function (item) {
								$("#fq_TexttoFCL").val(item.ten_kho);
								return { label: item.ten_kho, value: item.ma_kho };
							}));
						},
						complete: function() {
							//console.log(array);
						},
						error: function (e) {
						// loi o day
							console.log(e);
						}
					})
				},
				select: function(event, ui) { 
					$("#fq_TexttoFCL").val(ui.item.label);
				}
			});
			
			$('#fq_fromLCL').keyup(function() 
			{
				var str = $('#fq_fromLCL').val();
				var spart = str.split(" ");
				for ( var i = 0; i < spart.length; i++ )
				{
					var j = spart[i].charAt(0).toUpperCase();
					spart[i] = j + spart[i].substr(1);
				}
				$('#fq_fromLCL').val(spart.join(" "));
			});
			$('#fq_toLCL').keyup(function() 
			{
				var str = $('#fq_toLCL').val();
				var spart = str.split(" ");
				for ( var i = 0; i < spart.length; i++ )
				{
					var j = spart[i].charAt(0).toUpperCase();
					spart[i] = j + spart[i].substr(1);
				}
				$('#fq_toLCL').val(spart.join(" "));
			});
			
			$("#fq_fromLCL").autocomplete({
				source: function(request, response) {
					var m = new Memvars();
					var p = window.location.href.toString();
					p = p.substring(0, p.indexOf("Main/")) + 'AppService/EService.asmx/' + "GetData";//GetValue	
					var controller = 'KHO2'; 
					m.val('ten_kho','C', $("#fq_fromLCL").val());
					$.ajax({
						type: "POST",
						url: p,
						header: '',
						data: JSON.stringify({ controller: controller, oMemvar: m.val()}),
						contentType: "application/json; charset=utf-8",
						dataType: "json",
						timeout: 30000,
						success: function (msg, s) {
							// ket qua o day
							var result = [];
							response($.map(msg.d, function (item) {
								return { label: item.ten_kho, value: item.ma_kho };
							}));
						},
						complete: function() {
							//console.log(array);
						},
						error: function (e) {
						// loi o day
							console.log(e);
						}
					})
				},
				select: function(event, ui) { 
					$("#fq_TextfromLCL").val(ui.item.label);
				}
			});
			
			$("#fq_toLCL").autocomplete({
				source: function(request, response) {
					var m = new Memvars();
					var p = window.location.href.toString();
					p = p.substring(0, p.indexOf("Main/")) + 'AppService/EService.asmx/' + "GetData";//GetValue	
					var controller = 'KHO2'; 
					m.val('ten_kho','C', $("#fq_toLCL").val());
					$.ajax({
						type: "POST",
						url: p,
						header: '',
						data: JSON.stringify({ controller: controller, oMemvar: m.val() }),
						contentType: "application/json; charset=utf-8",
						dataType: "json",
						timeout: 30000,
						success: function (msg, s) {
							// ket qua o day
							response($.map(msg.d, function (item) {
								return { label: item.ten_kho, value: item.ma_kho };
							}));
						},
						complete: function() {
							//console.log(array);
						},
						error: function (e) {
						// loi o day
							console.log(e);
						}
					})
				},
				select: function(event, ui) { 
					$("#fq_TexttoLCL").val(ui.item.label);
				}
			});
			
			$('#fq_fromAIR').keyup(function() 
			{
				var str = $('#fq_fromAIR').val();
				var spart = str.split(" ");
				for ( var i = 0; i < spart.length; i++ )
				{
					var j = spart[i].charAt(0).toUpperCase();
					spart[i] = j + spart[i].substr(1);
				}
				$('#fq_fromAIR').val(spart.join(" "));
			});
			$('#fq_toAIR').keyup(function() 
			{
				var str = $('#fq_toAIR').val();
				var spart = str.split(" ");
				for ( var i = 0; i < spart.length; i++ )
				{
					var j = spart[i].charAt(0).toUpperCase();
					spart[i] = j + spart[i].substr(1);
				}
				$('#fq_toAIR').val(spart.join(" "));
			});
			
			$("#fq_fromAIR").autocomplete({
				source: function(request, response) {
					var m = new Memvars();
					var p = window.location.href.toString();
					p = p.substring(0, p.indexOf("Main/")) + 'AppService/EService.asmx/' + "GetData";//GetValue	
					var controller = 'KHO2'; 
					m.val('ten_kho','C', $("#fq_fromAIR").val());
					$.ajax({
						type: "POST",
						url: p,
						header: '',
						data: JSON.stringify({ controller: controller, oMemvar: m.val()}),
						contentType: "application/json; charset=utf-8",
						dataType: "json",
						timeout: 30000,
						success: function (msg, s) {
							// ket qua o day
							var result = [];
							response($.map(msg.d, function (item) {
								return { label: item.ten_kho + " ( " + item.ma_kho + " )", value: item.ma_kho };
							}));
						},
						complete: function() {
							//console.log(array);
						},
						error: function (e) {
						// loi o day
							console.log(e);
						}
					})
				},
				select: function(event, ui) { 
					$("#fq_TextfromAIR").val(ui.item.label);
				}
			});
			
			$("#fq_toAIR").autocomplete({
				source: function(request, response) {
					var m = new Memvars();
					var p = window.location.href.toString();
					p = p.substring(0, p.indexOf("Main/")) + 'AppService/EService.asmx/' + "GetData";//GetValue	
					var controller = 'KHO2'; 
					m.val('ten_kho','C', $("#fq_toAIR").val());
					$.ajax({
						type: "POST",
						url: p,
						header: '',
						data: JSON.stringify({ controller: controller, oMemvar: m.val() }),
						contentType: "application/json; charset=utf-8",
						dataType: "json",
						timeout: 30000,
						success: function (msg, s) {
							// ket qua o day
							response($.map(msg.d, function (item) {
								return { label: item.ten_kho + " ( " + item.ma_kho + " )", value: item.ma_kho };
							}));
						},
						complete: function() {
							//console.log(array);
						},
						error: function (e) {
						// loi o day
							console.log(e);
						}
					})
				},
				select: function(event, ui) { 
					$("#fq_TexttoAIR").val(ui.item.label);
				}
			});
			
			var checkFCL = "NK";
			var titleCheckFCL = "Nhập khẩu";
			$('[name="switchFCL"]').change(function(){
				if($('[name="switchFCL"]:checked').is(":checked")){
					checkFCL = "XK";
					titleCheckFCL = "Xuất khẩu";
					console.log(checkFCL);
				}else{
					checkFCL = "NK";
					titleCheckFCL = "Nhập khẩu";
					console.log(checkFCL);
				}
			});
			var checkLCL = "NK";
			var titleCheckLCL = "Nhập khẩu";
			$('[name="switchLCL"]').change(function(){
				if($('[name="switchLCL"]:checked').is(":checked")){
					checkLCL = "XK";
					titleCheckLCL = "Xuất khẩu";
					console.log(checkLCL);
				}else{
					checkLCL = "NK";
					titleCheckLCL = "Nhập khẩu";
					console.log(checkLCL);
				}
			});
			var checkAIR = "NK";
			var titleCheckAIR = "Nhập khẩu";
			$('[name="switchAIR"]').change(function(){
				if($('[name="switchAIR"]:checked').is(":checked")){
					checkAIR = "XK";
					titleCheckAIR = "Xuất khẩu";
					console.log(checkAIR);
				}else{
					checkAIR = "NK";
					titleCheckAIR = "Nhập khẩu";
					console.log(checkAIR);
				}
			});
			
			
			$('#btnSchemaFCL').click(function(e) {
				e.preventDefault();
				document.getElementById("BODY_FCL_0").innerHTML = "";
				document.getElementById("msg_FCL").innerHTML = " ";
				document.getElementById("container_table_FCL").classList.remove("dis-none");
								
				
				var m = new Memvars();	
				var p = window.location.href.toString();
				p = p.substring(0, p.indexOf("Main/")) + 'AppService/EService.asmx/' + "GetData";//GetValue		
				
				
				var controller = "st_loading_qoute_master_FCL";
				var str = "";
                str = ($('#multi-cong').val()).toString();
				var cangDi, cangDen, tgDi, tgDen, timeNow; 
                cangDi = ($('#fq_fromFCL').val()).toString();
                cangDen = ($('#fq_toFCL').val()).toString();
                tgDi = $('#cf-FromFCL').val().toString();
                tgDen = $('#cf-ToFCL').val().toString();
				var curDate = new Date();
				var curDay = curDate.getDate();
				var curMonth = curDate.getMonth() + 1;
				var curYear = curDate.getFullYear();
				timeNow = (curMonth + "/" + curDay + "/" + curYear).toString();
				
				
				m.val('ngay_ct1', 'C', tgDi);
				m.val('ngay_ct2','C', tgDen);
				m.val('ngay_ct','C', timeNow);
				m.val('ma_noi_di','C', cangDi);
				m.val('ma_noi_den','C', cangDen);
				m.val('ds_cong','C', str);
				m.val('ifreight','C', checkFCL);


				if (str.length > 0) {
					$.ajax({
						type: "POST",
						url: p,
						header: '',
						data: JSON.stringify({ controller: controller, oMemvar: m.val() }),
						contentType: "application/json; charset=utf-8",
						dataType: "json",
						timeout: 30000,
						success: function (msg, s) {
							// ket qua o day
							console.log(msg.d);
							var row = "";
							var id, line, unitId;
							var i = 1;
							if ((msg.d).length > 0) {
								for (let item of (msg.d)) {
									/*Table row*/	
									
									
									var status = (item.status == 4) ? "Treo" : (item.status == 5) ? "Lập báo giá" : (item.status == 7) ? "Đã duyệt" : "Hủy"
									
									
									row += 	'<tr class="rowEditData" onclick="var s = this.parentNode.querySelector(`tr.selected`); s && s.classList.remove(`selected`); this.classList.add(`selected`);">' +
												'<td class="txt-right" style="position: relative; z-index: 9;">'+i+'</td>' + //0
												'<td class="grid-cell so_ct C canfocus" style="" tabindex="1">'+item.so_ct+'</td>' + //1
												'<td class="grid-cell ngay_ct D canfocus" style="" tabindex="2">'+$.datepicker.formatDate('dd/mm/yy', new Date(Date(item.ngay_ct)))+'</td>' + //2
												'<td class="grid-cell ma_gd C canfocus" style="display:none;" tabstop="0" tabindex="3">' + //3
													'<select class="grid-input-field ma_gd C Combobox txt-center" disabled="" undefined="" tabstop="0" tabindex="4">' +
														'<option value="BQ" selected="">Tạo phiếu mới</option>' +
														'<option value="BG">Lấy từ báo giá</option>' +
													'</select>' +
												'</td>' +
												'<td class="grid-cell ma_ngv C canfocus" style="display:none;" tabstop="0" tabindex="5">' + //4
													'<select class="grid-input-field ma_ngv C Combobox txt-center" disabled="" undefined="" tabstop="0" tabindex="6">' +
														'<option value="1" selected="">Xuất khẩu</option>' +
														'<option value="2">Nhập khẩu</option>' +
													'</select>' +
												'</td>' +
												'<td class="grid-cell ma_kh C canfocus" style="" tabindex="7">'+item.ma_kh+'</td>' + //5
												'<td class="grid-cell ten_kh C canfocus" style="" tabindex="8">'+item.ten_kh+'</td>' + //6
												'<td class="grid-cell ma_noi_di C canfocus" style="" tabindex="9">'+item.ma_noi_di+'</td>' + //7
												'<td class="grid-cell ten_noi_di C canfocus" style="" tabindex="10">'+item.ten_noi_di+'</td>' + //8
												'<td class="grid-cell ma_noi_den C canfocus" style="" tabindex="11">'+item.ma_noi_den+'</td>' + //9
												'<td class="grid-cell ten_noi_den C canfocus" style="" tabindex="12">'+item.ten_noi_den+'</td>' + //10
												'<td class="grid-cell ma_hang C canfocus" style="" tabindex="13"></td>' + //11
												'<td class="grid-cell ten_hang C canfocus" style="" tabindex="14"></td>' + //12
												'<td class="grid-cell ngay_hl D canfocus" style="" tabindex="15">' + $.datepicker.formatDate('dd/mm/yy', new Date(Date(item.ngay_hl))) + '</td>' + //13
												'<td class="grid-cell ngay_hld D canfocus" style="" tabindex="16">' + $.datepicker.formatDate('dd/mm/yy', new Date(Date(item.ngay_hld))) + '</td>' + //14
												'<td class="grid-cell ma_nt C canfocus" style="" tabindex="17">'+item.ma_nt+'</td>' + //15
												'<td class="grid-cell dien_giai C canfocus" style="" tabindex="18">'+item.dien_giai+'</td>' + //16
												'<td class="grid-cell status C canfocus" style="" tabstop="0" tabindex="19">' + status +  //17
													/*
													'<select class="grid-input-field status C Combobox txt-center" disabled="" undefined="" tabstop="0" tabindex="20">' +
														'<option value="4">Treo</option><option value="5" selected="">Lập báo giá</option>' +
														'<option value="7">Đã duyệt</option><option value="9">Hủy</option>' +
													'</select>' +
													*/
												'</td>' +
												'<td class="grid-cell unit_id I txt-right canfocus" style="display:none;" tabstop="0" tabindex="21">'+item.unit_id+'</td>' + //18
												'<td class="grid-cell ma_unit C canfocus" style="display:none;" tabindex="22">CTY</td>' + //19
												'<td class="grid-cell id N txt-right canfocus" style="display:none;" tabstop="0" tabindex="23">'+item.id+'</td>' + //20
												'<td class="grid-cell line N txt-right canfocus" style="display:none;" tabstop="0" tabindex="24">'+item.line+'</td>' + //21
												'<td class="grid-cell ds_ngay N txt-right canfocus" style="display:none;" tabstop="0" tabindex="25">'+item.ds_ngay+'</td>' + //22
												'<td class="grid-cell ty_gia N txt-right canfocus" style="display:none;" tabstop="0" tabindex="26">'+item.ty_gia+'</td>' + //23
												'<td class="grid-cell so_ngay_vc N txt-right canfocus" style="display:none;" tabstop="0" tabindex="27">'+item.so_ngay_vc+'</td>' + //24
											'</tr>';
											
											
									i++;
								};
									

								// get the current table body html as a string, and append the new row
								var html = document.getElementById("BODY_FCL_0").innerHTML + row;
								// set the table body to the new html code
								document.getElementById("BODY_FCL_0").innerHTML = html;
								// show row data to be edited or view single row							
								
								
								$(".rowEditData").click(function() {
									var m = new Memvars();	
									var p = window.location.href.toString();
									p = p.substring(0, p.indexOf("Main/")) + 'AppService/EService.asmx/' + "GetData";//GetValue		
									
									document.getElementById("Body_Header_FCL").innerHTML = "";
									var controller = "st_loading_qoute_detail_FCL";

									
									m.val('ngay_ct1', 'C', tgDi);
									m.val('ngay_ct2','C', tgDen);
									m.val('ngay_ct','C', timeNow);
									m.val('ma_noi_di','C', cangDi);
									m.val('ma_noi_den','C', cangDen);
									m.val('id','I', parseInt($(this).find('td').eq(20).html()));
									m.val('line','I', parseInt($(this).find('td').eq(21).html()));
									m.val('unit_id','I', parseInt($(this).find('td').eq(18).html()));
									m.val('ds_cong','C', str);
									m.val('ma_ngv','C', checkFCL);
																		
									
									var content = '<div class="modal-left-240">' +
													'<div class="form-group form-group-hidden">' +
														'<div class="col-xs-24 col-120">' +
															'<label class="control-label ma_gd">Giao dịch</label>' +
														'</div>' +
														'<div class="col-xs-24 col-120 invisible">' +
															'<label class="control-label tt">' +
																'<a onclick="getRequest(this);">(Từ báo giá)</a>' +
															'</label>' +
														'</div>' +
														'<div class="col-xs-24 col-100">' +
															'<label class="control-label ma_ngv">Loại hàng hóa</label>' +
														'</div>' +
														'<div class="col-xs-24 col-120">' +
															'<input value="'+ status +'" spellcheck="false" type="text" class="input-field ma_kh C Lookup form-control materail-input C" style="text-transform: uppercase;" disabled="" maxlength="32" tabindex="96">' +
															'<span class="icon-lookup btn-lookup" data-toggle="modal"></span>' +														
														'</div>' +
													'</div>' +
													'<div class="form-group form-group-hidden">' +
														'<div class="col-xs-24 col-120">' +
															'<label class="control-label ma_kh">Mã khách hàng</label>' +
														'</div>' +
														'<div class="col-xs-24 col-120">' +
															'<input value="'+$(this).find('td').eq(5).html()+'" spellcheck="false" type="text" class="input-field ma_kh C Lookup form-control materail-input C" style="text-transform: uppercase;" disabled="" maxlength="32" tabindex="96">' +
															'<span class="icon-lookup btn-lookup" data-toggle="modal"></span>' +
														'</div>' +
														'<div class="col-xs-24 col-fill-240">' +
															'<input value="'+$(this).find('td').eq(6).html()+'" spellcheck="false" type="text" class="input-field ten_kh C  form-control materail-input C" tabstop="0" style="" readonly="" disabled="" tabindex="97">' +
														'</div>' +
													'</div>' +
													'<div class="form-group form-group-hidden">' +
														'<div class="col-xs-24 col-120">' +
															'<label class="control-label ma_noi_di">Nơi đi</label>' +
														'</div>' +
														'<div class="col-xs-24 col-120">' +
															'<input value="'+$(this).find('td').eq(7).html()+'" spellcheck="false" type="text" class="input-field ma_noi_di C Lookup form-control materail-input C" style="text-transform: uppercase;" maxlength="32" tabindex="98">' +
															'<span class="icon-lookup btn-lookup" data-toggle="modal"></span>' +
														'</div>' +
														'<div class="col-xs-24 col-150">' +
															'<input value="'+$(this).find('td').eq(8).html()+'" spellcheck="false" type="text" class="input-field ten_noi_di C  form-control materail-input C" tabstop="0" style="" readonly="" disabled="" tabindex="99">' +
														'</div>' +
														'<div class="col-xs-24 col-120">' +
															'<label class="control-label ma_dk_gh">Điều kiện giao hàng</label>' +
														'</div>' +
														'<div class="col-xs-24 col-70">' +
														'</div>' +
													'</div>' +
													'<div class="form-group form-group-hidden">' +
														'<div class="col-xs-24 col-120">' +
															'<label class="control-label ma_noi_den">Nơi đến</label>' +
														'</div>' +
														'<div class="col-xs-24 col-120">' +
															'<input value="'+$(this).find('td').eq(9).html()+'" spellcheck="false" type="text" class="input-field ma_noi_den C Lookup form-control materail-input C" style="text-transform: uppercase;" maxlength="32" tabindex="101">' +
															'<span class="icon-lookup btn-lookup" data-toggle="modal"></span>' +
														'</div>' +
														'<div class="col-xs-24 col-150">' +
															'<input value="'+$(this).find('td').eq(10).html()+'" spellcheck="false" type="text" class="input-field ten_noi_den C  form-control materail-input C" tabstop="0" style="" readonly="" disabled="" tabindex="102">' +
														'</div>' +
														'<div class="col-xs-24 col-120">' +
															'<label class="control-label ma_dk_nh">Điều kiện nhận hàng</label>' +
														'</div>' +
														'<div class="col-xs-24 col-70">' +
														'</div>' +
													'</div>' +
													'<div class="form-group">' +
														'<div class="col-xs-24 col-120 text-left">' +
															'<label class="control-label ds_cong">Container</label>' +
														'</div>' +
														'<div class="col-xs-24 col-fill-120">' +
															'<input value="'+str+'" spellcheck="false" type="text" class="input-field ds_cong C Lookup form-control materail-input C" style="text-transform: uppercase;" maxlength="500" tabindex="104">' +
															'<span class="icon-lookup btn-lookup" data-toggle="modal"></span>' +
														'</div>' +
													'</div>' +
													'<div class="form-group form-group-hidden">' +
														'<div class="col-xs-24 col-350">' +
															'<label class="control-label tt2">Thông tin vận chuyển' +
																'<a onclick="getRequest2(this);">(Lấy số liệu)</a>' +
															'</label>' +
														'</div>' +
														'<div class="col-xs-24 col-50">' +
															'<input value="" spellcheck="false" type="text" class="input-field tt2 C  form-control materail-input C" tabstop="0" style="" readonly="" disabled="" tabindex="105">' +
														'</div>' +
													'</div>' +
													'<div class="form-group form-group-hidden">' +
														'<div class="col-xs-24 col-120">' +
															'<label class="control-label ma_hang">Hãng tàu/ Đại lý</label>' +
														'</div>' +
														'<div class="col-xs-24 col-120">' +
															'<input value="" spellcheck="false" type="text" class="input-field ma_hang C Lookup form-control materail-input C" style="text-transform: uppercase;" disabled="" maxlength="32" tabindex="106">' +
															'<span class="icon-lookup btn-lookup" data-toggle="modal"></span>' +
														'</div>' +
														'<div class="col-xs-24 col-fill-240">' +
															'<input value="" spellcheck="false" type="text" class="input-field ten_hang C  form-control materail-input C" tabstop="0" style="" readonly="" disabled="" tabindex="107">' +
														'</div>' +
													'</div>' +
													'<div class="form-group">' +
														'<div class="col-xs-24 col-120 text-left">' +
															'<label class="control-label ds_ngay">Lịch vận chuyển</label>' +
														'</div>' +
														'<div class="col-xs-24 col-120">' +
															'<input value="'+$(this).find('td').eq(22).html()+'" spellcheck="false" type="text" class="input-field ds_ngay C Lookup form-control materail-input C" style="text-transform: uppercase;" disabled="" maxlength="500" tabindex="108">' +
															'<span class="icon-lookup btn-lookup" data-toggle="modal"></span>' +
														'</div>' +
														'<div class="col-xs-24 col-100 text-left">' +
															'<label class="control-label ngay_hl">Hiệu lực từ/ đến:</label>' +
														'</div>' +
														'<div class="col-xs-24 col-120">' +
															'<input value="'+$(this).find('td').eq(13).html()+'" spellcheck="false" type="text" class="input-field ngay_hl D  form-control materail-input D" style="" disabled="" tabindex="109">' +
															'<span class="btn-lookup btn-calendar"></span>' +
														'</div>' +
														'<div class="col-xs-24 col-120">' +
															'<input value="'+$(this).find('td').eq(14).html()+'" spellcheck="false" type="text" class="input-field ngay_hld D  form-control materail-input D" style="" disabled="" tabindex="110">' +
															'<span class="btn-lookup btn-calendar"></span>' +
														'</div>' +
													'</div>' +
													'<div class="form-group text-left">' +
														'<div class="col-xs-24 col-120">' +
															'<label class="control-label dien_giai">Diễn giải</label>' +
														'</div>' +
														'<div class="col-xs-24 col-fill-120">' +
															'<input value="'+$(this).find('td').eq(16).html()+'" spellcheck="false" type="text" class="input-field dien_giai C  form-control materail-input C" style="" disabled="" maxlength="256" tabindex="111">' +
														'</div>' +
													'</div>' +
													'<div class="form-group form-group-hidden">' +
														'<div class="col-xs-24 col-120">' +
															'<label class="control-label id"></label>' +
														'</div>' +
														'<div class="col-xs-24 col-120">' +
															'<input value="'+$(this).find('td').eq(20).html()+'" spellcheck="false" type="text" class="input-field id N  txt-right form-control materail-input N" tabstop="0" style="" disabled="" tabindex="112">' +
														'</div>' +
													'</div>' +
													'<div class="form-group form-group-hidden">' +
														'<div class="col-xs-24 col-120">' +
															'<label class="control-label id_yc"></label>' +
														'</div>' +
														'<div class="col-xs-24 col-120">' +
															'<input value="0" spellcheck="false" type="text" class="input-field id_yc N  txt-right form-control materail-input N" style="" disabled="" tabindex="113">' +
														'</div>' +
													'</div>' +
												'</div>' +
												'<div class="modal-right-240">' +
													'<div class="form-group form-group-hidden">' +
														'<div class="col-xs-24 col-60">' +
															'<label class="control-label unit_id">Đơn vị</label>' +
														'</div>' +
													'</div>' +
													'<div class="form-group form-group-hidden">' +
														'<div class="col-xs-24 col-60">' +
															'<label class="control-label i_so_ct">Số tăng</label>' +
														'</div>' +
														'<div class="col-xs-24 col-60">' +
															'<input value="143" spellcheck="false" type="text" class="input-field i_so_ct C  form-control materail-input C" tabstop="0" style="" disabled="" tabindex="115">' +
														'</div>' +
													'</div>' +
													'<div class="form-group form-group-hidden">' +
														'<div class="col-xs-24 col-60">' +
															'<label class="control-label ma_nk">Quyển/Số ct</label>' +
														'</div>' +
														'<div class="col-xs-24 col-60">' +
															'<input value="" spellcheck="false" type="text" class="input-field ma_nk C Lookup form-control materail-input C" tabstop="0" style="text-transform: uppercase;" disabled="" maxlength="32" tabindex="116">' +
															'<span class="icon-lookup btn-lookup" data-toggle="modal"></span>' +
														'</div>' +
														'<div class="col-xs-24 col-100">' +
															'<input value="" spellcheck="false" type="text" class="input-field ten_nk C  form-control materail-input C" tabstop="0" style="" readonly="" disabled="" tabindex="117">' +
														'</div>' +
													'</div>' +
													'<div class="form-group form-group-hidden">' +
														'<div class="col-xs-24 col-120">' +
															'<label class="control-label so_ct">Số c/từ</label>' +
														'</div>' +
														'<div class="col-xs-24 col-120">' +
															'<input value="'+$(this).find('td').eq(1).html()+'" spellcheck="false" type="text" class="input-field so_ct C  form-control materail-input C" style="text-transform: uppercase;" disabled="" maxlength="32" tabindex="118">' +
														'</div>' +
													'</div>' +
													'<div class="form-group form-group-hidden">' +
														'<div class="col-xs-24 col-120">' +
															'<label class="control-label ngay_ct">Ngày chứng từ</label>' +
														'</div>' +
														'<div class="col-xs-24 col-120">' +
															'<input value="'+$(this).find('td').eq(2).html()+'" spellcheck="false" type="text" class="input-field ngay_ct D  form-control materail-input D" style="" disabled="disabled" tabindex="119" tabstop="0">' +
															'<span class="btn-lookup btn-calendar"></span>' +
														'</div>' +
													'</div>' +
													'<div class="form-group form-group-hidden">' +
														'<div class="col-xs-24 col-120">' +
															'<label class="control-label ngay_lct">Ngày lập ct</label>' +
														'</div>' +
														'<div class="col-xs-24 col-120">' +
															'<input value="24/05/2023" spellcheck="false" type="text" class="input-field ngay_lct D  form-control materail-input D" tabstop="0" style="" disabled="" tabindex="120">' +
															'<span class="btn-lookup btn-calendar"></span>' +
														'</div>' +
													'</div>' +
													'<div class="form-group">' +
														'<div class="col-xs-24 col-60 text-left">' +
															'<label class="control-label ma_nt">Tỷ giá</label>' +
														'</div>' +
														'<div class="col-xs-24 col-60">' + 
															'<input value="' + $(this).find('td').eq(15).html() + '" spellcheck="false" type="text" class="input-field ty_gia N  txt-right form-control materail-input N" tabstop="0" style="" disabled="disabled" maxlength="11" tabindex="122">' +
														'</div>' +
														'<div class="col-xs-24 col-120">' +
															'<input value="'+ $(this).find('td').eq(23).html() + '" spellcheck="false" type="text" class="input-field ty_gia N  txt-right form-control materail-input N" tabstop="0" style="" disabled="disabled" maxlength="11" tabindex="122">' +
														'</div>' +
													'</div>' +
													'<div class="form-group">' +
														'<div class="col-xs-24 col-60 text-left">' +
															'<label class="control-label status">Trạng thái</label>' +
														'</div>' +
														'<div class="col-xs-24 col-180">' + 
															'<input value="' + status + '" spellcheck="false" type="text" class="input-field ty_gia N  txt-right form-control materail-input N" tabstop="0" style="" disabled="disabled" maxlength="11" tabindex="122">' +
														'</div>' +
													'</div>' +
													'<div class="form-group form-group-hidden">' +
														'<div class="col-xs-24 col-250">' +
															'<label class="control-label tt3">|-|-|-|-|-|-|-|-|-|-|-|-|-|-|-|-|-|-|-|-|-|-|-|-|-|-|-|-|-|-|-|-|-|-|-|-|-|-|-|-|-|</label>' +
														'</div>' +
													'</div>' +
													'<div class="form-group form-group-hidden">' +
														'<div class="col-xs-24 col-120">' +
															'<label class="control-label ma_dk_vc">Đi thẳng/Chuyển tải</label>' +
														'</div>' +
														'<div class="col-xs-24 col-120">' +
															'<select class="input-field ma_dk_vc C form-control materail-input" disabled="" style="" tabindex="124">' +
																'<option value="1" selected="">Đi thẳng</option>' +
																'<option value="2">Chuyển tải</option>' +
															'</select>' +
														'</div>' +
														'<div class="col-xs-24 col-90">' +
															'<label class="control-label ma_cuoc">Loại cước</label>' +
														'</div>' +
														'<div class="col-xs-24 col-150">' +
															'<select class="input-field ma_cuoc C form-control materail-input" disabled="" style="" tabindex="125">' +
																'<option value="1" selected="">Cước trả tại nơi đi</option>' +
																'<option value="2">Cước trả tại nơi đến</option>' +
															'</select>' +
														'</div>' +
													'</div>' +
													'<div class="form-group">' +
														'<div class="col-xs-24 col-140 text-left">' +
															'<label class="control-label so_ngay_vc">T.Gian v.chuyển (ngày)</label>' +
														'</div>' +
														'<div class="col-xs-24 col-100">' +
															'<input value="'+ $(this).find('td').eq(24).html() +'" spellcheck="false" type="text" class="input-field so_ngay_vc N  txt-right form-control materail-input N" style="" disabled="" tabindex="126">' +
														'</div>' +
													'</div>' +
												'</div>';
											
											// get the current table body html as a string, and append the new row
											var html = document.getElementById("Body_Header_FCL").innerHTML + content;
											// set the table body to the new html code
											document.getElementById("Body_Header_FCL").innerHTML = html;
											// show row data to be edited or view single row			


											openOverlay("DIR_FCL_Dir");
											

									$.ajax({
										type: "POST",
										url: p,
										header: '',
										data: JSON.stringify({ controller: controller, oMemvar: m.val() }),
										contentType: "application/json; charset=utf-8",
										dataType: "json",
										timeout: 30000,
										success: function (msg, s) {
											// ket qua o day
											var rows = "";											
											var i = 1;
											var t_tien_nt2_fcl = 0;
											var t_tien2_fcl = 0;
											var t_tt_fcl = 0;										
											console.log(msg.d);
											
											
											for (var item of (msg.d)) {										
												var loai_phi = (item.ma_dk_phi == "1") ? "Cước vận chuyển" : (item.ma_dk_phi == "2") ? "Phí nhập khẩu" : "Phí xuất khẩu";
												
												
												rows += '<tr>' +
															'<td class="txt-right" style="position: relative; z-index: 9;">'+i+'</td>' +
															'<td class="grid-cell id N txt-right canfocus" style="display:none;" tabstop="0" tabindex="127">'+item.id+'</td>' +
															'<td class="grid-cell line I txt-right canfocus" style="display:none;" tabstop="0" tabindex="128">'+item.line_bg+'</td>' +
															'<td class="grid-cell ma_phi C canfocus" style="" tabindex="129">'+item.ma_phi+'</td>' +
															'<td class="grid-cell ten_phi C canfocus" style="" tabstop="0" tabindex="130">'+item.ten_phi+'</td>' +
															'<td class="grid-cell ma_cong C canfocus" style="" tabindex="131">'+item.ma_cong+'</td>' +
															'<td class="grid-cell ten_cong C canfocus" style="display:none;" tabstop="0" tabindex="132">'+item.ten_cong+'</td>' +
															'<td class="grid-cell ma_dk_phi C canfocus" style="display:none;" tabindex="133">' + item.ma_dk_phi +'</td>' +
															'<td class="grid-cell ma_dvt C canfocus" style="" tabindex="135">'+item.ma_dvt+'</td>' +
															'<td class="grid-cell ten_dvt C canfocus" style="display:none;" tabstop="0" tabindex="136">'+item.ten_dvt+'</td>' +
															'<td class="grid-cell so_luong N txt-right canfocus" style="" tabindex="137">'+item.so_luong+'</td>' +
															'<td class="grid-cell gia_nt1 N txt-right canfocus" style="display:none;" tabindex="140">'+item.gia_nt1+'</td>' +
															'<td class="grid-cell tien_nt1 N txt-right canfocus" style="display:none;" tabindex="141">'+item.tien_nt1+'</td>' +
															'<td class="grid-cell gia_nt2 N txt-right canfocus" style="" tabindex="142">'+item.gia_nt2+'</td>' +
															'<td class="grid-cell tien_nt2 N txt-right canfocus" style="" tabindex="143">'+item.tien_nt2+'</td>' +
															'<td class="grid-cell tl_ck N txt-right canfocus" style="display:none;" tabstop="0" tabindex="144"></td>' +
															'<td class="grid-cell ck_nt N txt-right canfocus" style="display:none;" tabstop="0" tabindex="145"></td>' +
															'<td class="grid-cell ma_nt C canfocus" style="" tabindex="146">'+item.ma_nt+'</td>' +
															'<td class="grid-cell ten_nt C canfocus" style="display:none;" tabstop="0" tabindex="147">'+item.ten_nt+'</td>' +
															'<td class="grid-cell ty_gia N txt-right canfocus" style="display:none;" tabindex="148">'+item.ty_gia+'</td>' +
															'<td class="grid-cell gia1 N txt-right canfocus" style="display:none;" tabstop="0" tabindex="149">'+item.gia1+'</td>' +
															'<td class="grid-cell gia2 N txt-right canfocus" style="display:none;" tabstop="0" tabindex="150">'+item.gia2+'</td>' +
															'<td class="grid-cell tien1 N txt-right canfocus" style="display:none;" tabstop="0" tabindex="151">'+item.tien1+'</td>' +
															'<td class="grid-cell tien2 N txt-right canfocus" style="display:none;" tabstop="0" tabindex="152">'+item.tien2+'</td>' +
															'<td class="grid-cell ck N txt-right canfocus" style="display:none;" tabstop="0" tabindex="153"></td>' +
															'<td class="grid-cell thue_suat N txt-right canfocus" style="" tabindex="154">'+item.thue_suat+'</td>' +
															'<td class="grid-cell thue_nt N txt-right canfocus" style="display:none;" tabstop="0" tabindex="155">'+item.thue_nt+'</td>' +
															'<td class="grid-cell thue N txt-right canfocus" style="display:none;" tabstop="0" tabindex="156">'+item.thue+'</td>' +
															'<td class="grid-cell tc_tien2 N txt-right canfocus" style="display:none;" tabstop="0" tabindex="157">'+item.tc_tien2+'</td>' +
															'<td class="grid-cell tc_tien_nt2 N txt-right canfocus" style="display:none;" tabstop="0" tabindex="158">'+item.tc_tien_nt2+'</td>' +
															'<td class="grid-cell tt N txt-right canfocus" style="" tabindex="159">'+item.tt+'</td>' +
															'<td class="grid-cell tt_nt N txt-right canfocus" style="display:none;" tabstop="0" tabindex="160">'+item.tt_nt+'</td>' +
															'<td class="grid-cell tien_ln N txt-right canfocus" style="display:none;" tabindex="161">'+item.tien_ln+'</td>' +
															'<td class="grid-cell dien_giai C canfocus" style="" tabstop="0" tabindex="162">'+((item.dien_giai) == undefined ? " " : item.dien_giai) +'</td>' +
														'</tr>';
														
														
												i++;
												t_tien_nt2_fcl = t_tien_nt2_fcl + parseFloat(item.tien_nt2);
												t_tien2_fcl = t_tien2_fcl + parseFloat(item.tien2);
												t_tt_fcl = t_tt_fcl + parseFloat(item.tt);
											};
											
											
											$('#t_tien_nt2_FCL').val(t_tien_nt2_fcl);
											$('#t_tien2_FCL').val(Intl.NumberFormat('vi-VN', { style: 'currency', currency: 'VND' }).format(t_tien2_fcl));
											$('#t_tt_FCL').val(Intl.NumberFormat('vi-VN', { style: 'currency', currency: 'VND' }).format(t_tt_fcl));
											
											
											// show row data to be edited or view single row
											document.getElementById("BODY_FCL_1").innerHTML = "";
											// get the current table body html as a string, and append the new row
											var html = document.getElementById("BODY_FCL_1").innerHTML + rows;
											// set the table body to the new html code
											document.getElementById("BODY_FCL_1").innerHTML = html;

											
											addRowHandlers('BODY_FCL_1');
												
												
											function addRowHandlers(tableId) {
												if(document.getElementById(tableId)!=null){
													var table = document.getElementById(tableId);
													var rows = table.getElementsByTagName('tr');
													var stt = '';
													var ma_phi = '';
													var ten_phi = '';
													var container = '';
													var loai_phi = '';
													var don_vi = '';
													var so_luong = '';
													var gia_mua = '';
													var tien_mua = '';
													var gia_ban = '';
													var tien_ban = '';
													var ma_nt = '';
													var ty_gia = '';
													var chi_phi = '';
													var doanh_thu = '';
													var vat = '';
													var tong_cong = '';
													var loi_nhuan = '';
													var dien_giai = '';														
													for ( var i = 1; i < rows.length; i++) {																										
														rows[i].i = i;
														rows[i].onclick = function() {																																
															stt = table.rows[this.i].cells[0].innerHTML;				
															ma_phi = table.rows[this.i].cells[1].innerHTML;
															ten_phi = table.rows[this.i].cells[2].innerHTML;
															container = table.rows[this.i].cells[3].innerHTML;
															loai_phi = table.rows[this.i].cells[4].innerHTML;
															don_vi = table.rows[this.i].cells[5].innerHTML;			
															so_luong = table.rows[this.i].cells[6].innerHTML;
															gia_mua = table.rows[this.i].cells[7].innerHTML;
															tien_mua = table.rows[this.i].cells[8].innerHTML;
															gia_ban = table.rows[this.i].cells[9].innerHTML;
															tien_ban = table.rows[this.i].cells[10].innerHTML;				
															ma_nt = table.rows[this.i].cells[11].innerHTML;
															ty_gia = table.rows[this.i].cells[12].innerHTML;
															chi_phi = table.rows[this.i].cells[13].innerHTML;
															doanh_thu = table.rows[this.i].cells[14].innerHTML;
															vat = table.rows[this.i].cells[15].innerHTML;				
															tong_cong = table.rows[this.i].cells[16].innerHTML;
															loi_nhuan = table.rows[this.i].cells[17].innerHTML;
															dien_giai = table.rows[this.i].cells[18].innerHTML;
															
															
															console.log('STT: '+stt+', Mã phí: '+ma_phi+', Tên phí: '+ten_phi+', Container: '+container+', Loại phí: '+loai_phi +
															', Đơn vị: '+don_vi+', Số lượng: '+so_luong+', Giá mua: '+gia_mua+', Tiền mua: '+tien_mua+', Giá bán: '+gia_ban +
															', Tiền bán: '+tien_ban+', Mã NT: '+ma_nt+', Tỷ giá: '+ty_gia+', Chi phí: '+chi_phi+', Doanh thu: '+doanh_thu +
															', VAT(%): '+vat+', Tổng cộng: '+tong_cong+', Lợi nhuận: '+loi_nhuan+', Diễn giải: '+dien_giai);
														};
													}
												}
											}
											
											
											saveNewRowData = function () {
												console.log($('#editableTableDiv').find('input').eq(0).val()); 
												console.log($('#editableTableDiv').find('input').eq(1).val()); //makh
												console.log($('#editableTableDiv').find('input').eq(2).val()); //ten kh
												console.log($('#editableTableDiv').find('input').eq(3).val()); //soct
												console.log($('#editableTableDiv').find('input').eq(4).val()); //ma noi di
												console.log($('#editableTableDiv').find('input').eq(5).val()); //ten noi di
												console.log($('#editableTableDiv').find('input').eq(6).val()); //ngay ct
												console.log($('#editableTableDiv').find('input').eq(7).val()); //ma noi den
												console.log($('#editableTableDiv').find('input').eq(8).val()); //ten noi den
												console.log($('#editableTableDiv').find('input').eq(9).val()); //ty gia
												console.log($('#editableTableDiv').find('input').eq(10).val()); //ten ngoai te
												console.log($('#editableTableDiv').find('input').eq(11).val()); //container
												//console.log($('#editableTableDiv').find('input').eq(12).val()); //tổng tỷ khối
												console.log($('#editableTableDiv').find('input').eq(12).val()); //status
												console.log($('#editableTableDiv').find('input').eq(13).val()); //ngày vận chuyển
												console.log($('#editableTableDiv').find('input').eq(14).val()); //ngày hiệu lực
												console.log($('#editableTableDiv').find('input').eq(15).val()); //ngày hết hiệu lực
												console.log($('#editableTableDiv').find('input').eq(16).val()); //loại hàng hóa
												console.log($('#editableTableDiv').find('input').eq(17).val()); //ngày vc
												console.log($('#editableTableDiv').find('input').eq(18).val()); //dien giải


												//$('#table_FCL tr').each(function(){
													//$(this).find('td').each(function( data ){
														//do your stuff, you can use $(this) to get current cell
														//console.log(data);
													//})
												//})
											};
										}
									});	
								});
								/*
								$(document).on('click', '#editableTableDiv input', function() {
									$("#pageOverlay").hide();
								})
								*/
							} else {	
								// set the table body to the new html code
								document.getElementById("container_table_FCL").classList.add("dis-none");
								document.getElementById("msg_FCL").innerHTML = "Không có kết quả phù hợp!";
							}
						},
						complete: function() {
							//console.log();
						},
						error: function (e) {
						// loi o day
							console.log(e);
						}
					});
                }
			});
			
			
			$('#btnSchemaLCL').click(function(e) {
				e.preventDefault();
				document.getElementById("BODY_LCL_0").innerHTML = "";
				document.getElementById("msg_LCL").innerHTML = " ";
				document.getElementById("container_table_LCL").classList.remove("dis-none");
				

				var m = new Memvars();	
				var p = window.location.href.toString();
				p = p.substring(0, p.indexOf("Main/")) + 'AppService/EService.asmx/' + "GetData";//GetValue		
				
				
				var controller = "st_loading_qoute_master_LCL";
				var cangDi, cangDen, tgDi, tgDen, timeNow, tTrLuong, tTyKhoi;
                cangDi = ($('#fq_fromLCL').val()).toString();
                cangDen = ($('#fq_toLCL').val()).toString();
                tgDi = $('#cf-FromLCL').val().toString();
                tgDen = $('#cf-ToLCL').val().toString();
				tTrLuong = $('#fq_weightLCL').val().toString();
                tTyKhoi = $('#fq_volumeLCL').val().toString();
				var curDate = new Date();
				var curDay = curDate.getDate();
				var curMonth = curDate.getMonth() + 1;
				var curYear = curDate.getFullYear();
				timeNow = (curMonth + "/" + curDay + "/" + curYear).toString();
				m.val('ngay_ct1', 'C', tgDi);
				m.val('ngay_ct2','C', tgDen);
				m.val('ngay_ct','C', timeNow);
				m.val('ma_noi_di','C', cangDi);
				m.val('ma_noi_den','C', cangDen);
				m.val('ifreight','C',checkLCL);


				$.ajax({
					type: "POST",
					url: p,
					header: '',
					data: JSON.stringify({ controller: controller, oMemvar: m.val() }),
					contentType: "application/json; charset=utf-8",
					dataType: "json",
					timeout: 30000,
					success: function (msg, s) {
						// ket qua o day
						console.log(msg.d);
						var row = "";
						var id, line, unitId;
						var i = 1;
						if ((msg.d).length > 0) {
							for (let item of (msg.d)) {
								/*Table row*/	
								
								
								var status = (item.status == 4) ? "Treo" : (item.status == 5) ? "Lập báo giá" : (item.status == 7) ? "Đã duyệt" : "Hủy"
								
								
								row += 	'<tr class="rowEditData" onclick="var s = this.parentNode.querySelector(`tr.selected`); s && s.classList.remove(`selected`); this.classList.add(`selected`);">' +
											'<td class="txt-right" style="position: relative; z-index: 9;">'+i+'</td>' + //0
											'<td class="grid-cell so_ct C canfocus" style="" tabindex="1">'+item.so_ct+'</td>' + //1
											'<td class="grid-cell ngay_ct D canfocus" style="" tabindex="2">'+$.datepicker.formatDate('dd/mm/yy', new Date(Date(item.ngay_ct)))+'</td>' + //2
											'<td class="grid-cell ma_gd C canfocus" style="display:none;" tabstop="0" tabindex="3">' + //3
												'<select class="grid-input-field ma_gd C Combobox txt-center" disabled="" undefined="" tabstop="0" tabindex="4">' +
													'<option value="BQ" selected="">Tạo phiếu mới</option>' +
													'<option value="BG">Lấy từ báo giá</option>' +
												'</select>' +
											'</td>' +
											'<td class="grid-cell ma_ngv C canfocus" style="display:none;" tabstop="0" tabindex="5">' + //4
												'<select class="grid-input-field ma_ngv C Combobox txt-center" disabled="" undefined="" tabstop="0" tabindex="6">' +
													'<option value="1" selected="">Xuất khẩu</option>' +
													'<option value="2">Nhập khẩu</option>' +
												'</select>' +
											'</td>' +
											'<td class="grid-cell ma_kh C canfocus" style="" tabindex="7">'+item.ma_kh+'</td>' + //5
											'<td class="grid-cell ten_kh C canfocus" style="" tabindex="8">'+item.ten_kh+'</td>' + //6
											'<td class="grid-cell ma_noi_di C canfocus" style="" tabindex="9">'+item.ma_noi_di+'</td>' + //7
											'<td class="grid-cell ten_noi_di C canfocus" style="" tabindex="10">'+item.ten_noi_di+'</td>' + //8
											'<td class="grid-cell ma_noi_den C canfocus" style="" tabindex="11">'+item.ma_noi_den+'</td>' + //9
											'<td class="grid-cell ten_noi_den C canfocus" style="" tabindex="12">'+item.ten_noi_den+'</td>' + //10
											'<td class="grid-cell ma_hang C canfocus" style="" tabindex="13"></td>' + //11
											'<td class="grid-cell ten_hang C canfocus" style="" tabindex="14"></td>' + //12
											'<td class="grid-cell ngay_hl D canfocus" style="" tabindex="15">' + $.datepicker.formatDate('dd/mm/yy', new Date(Date(item.ngay_hl))) + '</td>' + //13
											'<td class="grid-cell ngay_hld D canfocus" style="" tabindex="16">' + $.datepicker.formatDate('dd/mm/yy', new Date(Date(item.ngay_hld))) + '</td>' + //14
											'<td class="grid-cell ma_nt C canfocus" style="" tabindex="17">'+item.ma_nt+'</td>' + //15
											'<td class="grid-cell dien_giai C canfocus" style="" tabindex="18">'+item.dien_giai+'</td>' + //16
											'<td class="grid-cell status C canfocus" style="" tabstop="0" tabindex="19">' + status +  //17
												/*
												'<select class="grid-input-field status C Combobox txt-center" disabled="" undefined="" tabstop="0" tabindex="20">' +
													'<option value="4">Treo</option><option value="5" selected="">Lập báo giá</option>' +
													'<option value="7">Đã duyệt</option><option value="9">Hủy</option>' +
												'</select>' +
												*/
											'</td>' +
											'<td class="grid-cell unit_id I txt-right canfocus" style="display:none;" tabstop="0" tabindex="21">'+item.unit_id+'</td>' + //18
											'<td class="grid-cell ma_unit C canfocus" style="display:none;" tabindex="22">CTY</td>' + //19
											'<td class="grid-cell id N txt-right canfocus" style="display:none;" tabstop="0" tabindex="23">'+item.id+'</td>' + //20
											'<td class="grid-cell line N txt-right canfocus" style="display:none;" tabstop="0" tabindex="24">'+item.line+'</td>' + //21
											'<td class="grid-cell ds_ngay N txt-right canfocus" style="display:none;" tabstop="0" tabindex="25">'+item.ds_ngay+'</td>' + //22
											'<td class="grid-cell ty_gia N txt-right canfocus" style="display:none;" tabstop="0" tabindex="26">'+item.ty_gia+'</td>' + //23
											'<td class="grid-cell so_ngay_vc N txt-right canfocus" style="display:none;" tabstop="0" tabindex="27">'+item.so_ngay_vc+'</td>' + //24
										'</tr>';
										
										
								i++;
							};
								

							// get the current table body html as a string, and append the new row
							var html = document.getElementById("BODY_LCL_0").innerHTML + row;
							// set the table body to the new html code
							document.getElementById("BODY_LCL_0").innerHTML = html;
							// show row data to be edited or view single row												
							
							
							$(".rowEditData").click(function() {
								var m = new Memvars();	
								var p = window.location.href.toString();
								p = p.substring(0, p.indexOf("Main/")) + 'AppService/EService.asmx/' + "GetData";//GetValue		
								
								document.getElementById("Body_Header_LCL").innerHTML = "";
								var controller = "st_loading_qoute_detail_LCL";

								
								m.val('ngay_ct1', 'C', tgDi);
								m.val('ngay_ct2','C', tgDen);
								m.val('ngay_ct','C', timeNow);
								m.val('ma_noi_di','C', cangDi);
								m.val('ma_noi_den','C', cangDen);
								m.val('id','I', parseInt($(this).find('td').eq(20).html()));
								m.val('line','I', parseInt($(this).find('td').eq(21).html()));
								m.val('unit_id','I', parseInt($(this).find('td').eq(18).html()));
								m.val('t_trong_luong','I', parseInt(tTrLuong));
								m.val('t_ty_khoi','I', parseFloat(tTyKhoi));
								m.val('ma_ngv','C', checkLCL);
																	
								
								var content = '<div class="modal-left-240">' +
												'<div class="form-group form-group-hidden">' +
													'<div class="col-xs-24 col-120">' +
														'<label class="control-label ma_gd">Giao dịch</label>' +
													'</div>' +
													'<div class="col-xs-24 col-120">' +
														/*
														'<select class="input-field ma_gd C form-control materail-input" disabled="disabled" style="" tabindex="94" tabstop="0">' +
															'<option value="BQ" selected="">Tạo phiếu mới</option>' +
															'<option value="BG">Lấy từ báo giá</option>' +
														'</select>' +
														*/
													'</div>' +
													'<div class="col-xs-24 col-120 invisible">' +
														'<label class="control-label tt">' +
															'<a onclick="getRequest(this);">(Từ báo giá)</a>' +
														'</label>' +
													'</div>' +
													'<div class="col-xs-24 col-100">' +
														'<label class="control-label ma_ngv">Loại hàng hóa</label>' +
													'</div>' +
													'<div class="col-xs-24 col-120">' +
														'<input value="'+ status +'" spellcheck="false" type="text" class="input-field ma_kh C Lookup form-control materail-input C" style="text-transform: uppercase;" disabled="" maxlength="32" tabindex="96">' +
														'<span class="icon-lookup btn-lookup" data-toggle="modal"></span>' +														
														/*
														'<select class="input-field ma_ngv C form-control materail-input" disabled="disabled" style="" tabindex="95" tabstop="0">' +
															'<option value="1" selected="">Xuất khẩu</option>' +
															'<option value="2">Nhập khẩu</option>' +
														'</select>' +
														*/
													'</div>' +
												'</div>' +
												'<div class="form-group form-group-hidden">' +
													'<div class="col-xs-24 col-120">' +
														'<label class="control-label ma_kh">Mã khách hàng</label>' +
													'</div>' +
													'<div class="col-xs-24 col-120">' +
														'<input value="'+$(this).find('td').eq(5).html()+'" spellcheck="false" type="text" class="input-field ma_kh C Lookup form-control materail-input C" style="text-transform: uppercase;" disabled="" maxlength="32" tabindex="96">' +
														'<span class="icon-lookup btn-lookup" data-toggle="modal"></span>' +
													'</div>' +
													'<div class="col-xs-24 col-fill-240">' +
														'<input value="'+$(this).find('td').eq(6).html()+'" spellcheck="false" type="text" class="input-field ten_kh C  form-control materail-input C" tabstop="0" style="" readonly="" disabled="" tabindex="97">' +
													'</div>' +
												'</div>' +
												'<div class="form-group form-group-hidden">' +
													'<div class="col-xs-24 col-120">' +
														'<label class="control-label ma_noi_di">Nơi đi</label>' +
													'</div>' +
													'<div class="col-xs-24 col-120">' +
														'<input value="'+$(this).find('td').eq(7).html()+'" spellcheck="false" type="text" class="input-field ma_noi_di C Lookup form-control materail-input C" style="text-transform: uppercase;" maxlength="32" tabindex="98">' +
														'<span class="icon-lookup btn-lookup" data-toggle="modal"></span>' +
													'</div>' +
													'<div class="col-xs-24 col-150">' +
														'<input value="'+$(this).find('td').eq(8).html()+'" spellcheck="false" type="text" class="input-field ten_noi_di C  form-control materail-input C" tabstop="0" style="" readonly="" disabled="" tabindex="99">' +
													'</div>' +
													'<div class="col-xs-24 col-120">' +
														'<label class="control-label ma_dk_gh">Điều kiện giao hàng</label>' +
													'</div>' +
													'<div class="col-xs-24 col-70">' +
														/*
														'<select class="input-field ma_dk_gh C form-control materail-input" disabled="" style="" tabindex="100">' +
															'<option value="1" selected="">CFS</option><option value="2">CY</option>' +
															'<option value="3">DOOR</option>' +
														'</select>' +
														*/
													'</div>' +
												'</div>' +
												'<div class="form-group form-group-hidden">' +
													'<div class="col-xs-24 col-120">' +
														'<label class="control-label ma_noi_den">Nơi đến</label>' +
													'</div>' +
													'<div class="col-xs-24 col-120">' +
														'<input value="'+$(this).find('td').eq(9).html()+'" spellcheck="false" type="text" class="input-field ma_noi_den C Lookup form-control materail-input C" style="text-transform: uppercase;" maxlength="32" tabindex="101">' +
														'<span class="icon-lookup btn-lookup" data-toggle="modal"></span>' +
													'</div>' +
													'<div class="col-xs-24 col-150">' +
														'<input value="'+$(this).find('td').eq(10).html()+'" spellcheck="false" type="text" class="input-field ten_noi_den C  form-control materail-input C" tabstop="0" style="" readonly="" disabled="" tabindex="102">' +
													'</div>' +
													'<div class="col-xs-24 col-120">' +
														'<label class="control-label ma_dk_nh">Điều kiện nhận hàng</label>' +
													'</div>' +
													'<div class="col-xs-24 col-70">' +
														/*
														'<select class="input-field ma_dk_nh C form-control materail-input" disabled="" style="" tabindex="103">' +
															'<option value="1" selected="">CFS</option>' +
															'<option value="2">CY</option>' +
															'<option value="3">DOOR</option>' +
														'</select>' +
														*/
													'</div>' +
												'</div>' +
												'<div class="form-group">' +
													'<div class="col-xs-24 col-120 text-left">' +
														'<label class="control-label ds_cong">Trọng lượng</label>' +
													'</div>' +
													'<div class="col-xs-24 col-120">' +
														'<input value="'+tTrLuong+'" spellcheck="false" type="text" class="input-field ds_cong C Lookup form-control materail-input C" style="text-transform: uppercase;" maxlength="500" tabindex="104">' +
														'<span class="icon-lookup btn-lookup" data-toggle="modal"></span>' +
													'</div>' +
													'<div class="col-xs-24 col-100 text-left">' +
														'<label class="control-label ds_cong">Tỷ khối</label>' +
													'</div>' +
													'<div class="col-xs-24 col-120">' +
														'<input value="'+tTyKhoi+'" spellcheck="false" type="text" class="input-field ds_cong C Lookup form-control materail-input C" style="text-transform: uppercase;" maxlength="500" tabindex="104">' +
														'<span class="icon-lookup btn-lookup" data-toggle="modal"></span>' +
													'</div>' +
												'</div>' +
												'<div class="form-group form-group-hidden">' +
													'<div class="col-xs-24 col-350">' +
														'<label class="control-label tt2">Thông tin vận chuyển' +
															'<a onclick="getRequest2(this);">(Lấy số liệu)</a>' +
														'</label>' +
													'</div>' +
													'<div class="col-xs-24 col-50">' +
														'<input value="" spellcheck="false" type="text" class="input-field tt2 C  form-control materail-input C" tabstop="0" style="" readonly="" disabled="" tabindex="105">' +
													'</div>' +
												'</div>' +
												'<div class="form-group form-group-hidden">' +
													'<div class="col-xs-24 col-120">' +
														'<label class="control-label ma_hang">Hãng tàu/ Đại lý</label>' +
													'</div>' +
													'<div class="col-xs-24 col-120">' +
														'<input value="" spellcheck="false" type="text" class="input-field ma_hang C Lookup form-control materail-input C" style="text-transform: uppercase;" disabled="" maxlength="32" tabindex="106">' +
														'<span class="icon-lookup btn-lookup" data-toggle="modal"></span>' +
													'</div>' +
													'<div class="col-xs-24 col-fill-240">' +
														'<input value="" spellcheck="false" type="text" class="input-field ten_hang C  form-control materail-input C" tabstop="0" style="" readonly="" disabled="" tabindex="107">' +
													'</div>' +
												'</div>' +
												'<div class="form-group">' +
													'<div class="col-xs-24 col-120 text-left">' +
														'<label class="control-label ds_ngay">Lịch vận chuyển</label>' +
													'</div>' +
													'<div class="col-xs-24 col-120">' +
														'<input value="'+$(this).find('td').eq(22).html()+'" spellcheck="false" type="text" class="input-field ds_ngay C Lookup form-control materail-input C" style="text-transform: uppercase;" disabled="" maxlength="500" tabindex="108">' +
														'<span class="icon-lookup btn-lookup" data-toggle="modal"></span>' +
													'</div>' +
													'<div class="col-xs-24 col-100">' +
														'<label class="control-label ngay_hl">Hiệu lực từ/ đến:</label>' +
													'</div>' +
													'<div class="col-xs-24 col-120">' +
														'<input value="'+$(this).find('td').eq(13).html()+'" spellcheck="false" type="text" class="input-field ngay_hl D  form-control materail-input D" style="" disabled="" tabindex="109">' +
														'<span class="btn-lookup btn-calendar"></span>' +
													'</div>' +
													'<div class="col-xs-24 col-120">' +
														'<input value="'+$(this).find('td').eq(14).html()+'" spellcheck="false" type="text" class="input-field ngay_hld D  form-control materail-input D" style="" disabled="" tabindex="110">' +
														'<span class="btn-lookup btn-calendar"></span>' +
													'</div>' +
												'</div>' +
												'<div class="form-group">' +
													'<div class="col-xs-24 col-120 text-left">' +
														'<label class="control-label dien_giai text-left">Diễn giải</label>' +
													'</div>' +
													'<div class="col-xs-24 col-fill-120">' +
														'<input value="'+$(this).find('td').eq(16).html()+'" spellcheck="false" type="text" class="input-field dien_giai C  form-control materail-input C" style="" disabled="" maxlength="256" tabindex="111">' +
													'</div>' +
												'</div>' +
												'<div class="form-group form-group-hidden">' +
													'<div class="col-xs-24 col-120">' +
														'<label class="control-label id"></label>' +
													'</div>' +
													'<div class="col-xs-24 col-120">' +
														'<input value="'+$(this).find('td').eq(20).html()+'" spellcheck="false" type="text" class="input-field id N  txt-right form-control materail-input N" tabstop="0" style="" disabled="" tabindex="112">' +
													'</div>' +
												'</div>' +
												'<div class="form-group form-group-hidden">' +
													'<div class="col-xs-24 col-120">' +
														'<label class="control-label id_yc"></label>' +
													'</div>' +
													'<div class="col-xs-24 col-120">' +
														'<input value="0" spellcheck="false" type="text" class="input-field id_yc N  txt-right form-control materail-input N" style="" disabled="" tabindex="113">' +
													'</div>' +
												'</div>' +
											'</div>' +
											'<div class="modal-right-240">' +
												'<div class="form-group form-group-hidden">' +
													'<div class="col-xs-24 col-60">' +
														'<label class="control-label unit_id">Đơn vị</label>' +
													'</div>' +
													'<div class="col-xs-24 col-180">' +
														/*
														'<select class="input-field unit_id I form-control materail-input" tabstop="0" disabled="disabled" style="" tabindex="114">' +
															'<option value="1" selected="">Văn Phòng Công Ty</option>' +
															'<option value="2">Trạm An Sương</option>' +
															'<option value="3">Trạm Tỉnh Lộ 8</option>' +
															'<option value="4">Trạm Long An</option>' +
														'</select>' +
														*/
													'</div>' +
												'</div>' +
												'<div class="form-group form-group-hidden">' +
													'<div class="col-xs-24 col-60">' +
														'<label class="control-label i_so_ct">Số tăng</label>' +
													'</div>' +
													'<div class="col-xs-24 col-60">' +
														'<input value="143" spellcheck="false" type="text" class="input-field i_so_ct C  form-control materail-input C" tabstop="0" style="" disabled="" tabindex="115">' +
													'</div>' +
												'</div>' +
												'<div class="form-group form-group-hidden">' +
													'<div class="col-xs-24 col-60">' +
														'<label class="control-label ma_nk">Quyển/Số ct</label>' +
													'</div>' +
													'<div class="col-xs-24 col-60">' +
														'<input value="" spellcheck="false" type="text" class="input-field ma_nk C Lookup form-control materail-input C" tabstop="0" style="text-transform: uppercase;" disabled="" maxlength="32" tabindex="116">' +
														'<span class="icon-lookup btn-lookup" data-toggle="modal"></span>' +
													'</div>' +
													'<div class="col-xs-24 col-100">' +
														'<input value="" spellcheck="false" type="text" class="input-field ten_nk C  form-control materail-input C" tabstop="0" style="" readonly="" disabled="" tabindex="117">' +
													'</div>' +
												'</div>' +
												'<div class="form-group form-group-hidden">' +
													'<div class="col-xs-24 col-120">' +
														'<label class="control-label so_ct">Số c/từ</label>' +
													'</div>' +
													'<div class="col-xs-24 col-120">' +
														'<input value="'+$(this).find('td').eq(1).html()+'" spellcheck="false" type="text" class="input-field so_ct C  form-control materail-input C" style="text-transform: uppercase;" disabled="" maxlength="32" tabindex="118">' +
													'</div>' +
												'</div>' +
												'<div class="form-group form-group-hidden">' +
													'<div class="col-xs-24 col-120">' +
														'<label class="control-label ngay_ct">Ngày chứng từ</label>' +
													'</div>' +
													'<div class="col-xs-24 col-120">' +
														'<input value="'+$(this).find('td').eq(2).html()+'" spellcheck="false" type="text" class="input-field ngay_ct D  form-control materail-input D" style="" disabled="disabled" tabindex="119" tabstop="0">' +
														'<span class="btn-lookup btn-calendar"></span>' +
													'</div>' +
												'</div>' +
												'<div class="form-group form-group-hidden">' +
													'<div class="col-xs-24 col-120">' +
														'<label class="control-label ngay_lct">Ngày lập ct</label>' +
													'</div>' +
													'<div class="col-xs-24 col-120">' +
														'<input value="24/05/2023" spellcheck="false" type="text" class="input-field ngay_lct D  form-control materail-input D" tabstop="0" style="" disabled="" tabindex="120">' +
														'<span class="btn-lookup btn-calendar"></span>' +
													'</div>' +
												'</div>' +
												'<div class="form-group">' +
													'<div class="col-xs-24 col-60 text-left">' +
														'<label class="control-label ma_nt">Tỷ giá</label>' +
													'</div>' +
													'<div class="col-xs-24 col-60">' + 
														'<input value="' + $(this).find('td').eq(15).html() + '" spellcheck="false" type="text" class="input-field ty_gia N  txt-right form-control materail-input N" tabstop="0" style="" disabled="disabled" maxlength="11" tabindex="122">' +
														/*
														'<select class="input-field ma_nt C form-control materail-input" disabled="disabled" style="" tabindex="121" tabstop="0">' +
															'<option value="VND" selected="">VND</option>' +
															'<option value="USD">USD</option>' +
															'<option value="JPY">JPY</option>' +
															'<option value="THB">THB</option>' +
														'</select>' +
														*/
													'</div>' +
													'<div class="col-xs-24 col-120">' +
														'<input value="'+ $(this).find('td').eq(23).html() + '" spellcheck="false" type="text" class="input-field ty_gia N  txt-right form-control materail-input N" tabstop="0" style="" disabled="disabled" maxlength="11" tabindex="122">' +
													'</div>' +
												'</div>' +
												'<div class="form-group">' +
													'<div class="col-xs-24 col-60 text-left">' +
														'<label class="control-label status">Trạng thái</label>' +
													'</div>' +
													'<div class="col-xs-24 col-180">' + 
														'<input value="' + status + '" spellcheck="false" type="text" class="input-field ty_gia N  txt-right form-control materail-input N" tabstop="0" style="" disabled="disabled" maxlength="11" tabindex="122">' +
														/*
														'<select class="input-field status C form-control materail-input" tabstop="0" disabled="" style="" tabindex="123">' +
															'<option value="4">Treo</option>' +
															'<option value="5" selected="">Lập báo giá</option>' +
															'<option value="7">Đã duyệt</option>' +
															'<option value="9">Hủy</option>' +
														'</select>' +
														*/
													'</div>' +
												'</div>' +
												'<div class="form-group form-group-hidden">' +
													'<div class="col-xs-24 col-250">' +
														'<label class="control-label tt3">|-|-|-|-|-|-|-|-|-|-|-|-|-|-|-|-|-|-|-|-|-|-|-|-|-|-|-|-|-|-|-|-|-|-|-|-|-|-|-|-|-|</label>' +
													'</div>' +
												'</div>' +
												'<div class="form-group form-group-hidden">' +
													'<div class="col-xs-24 col-120">' +
														'<label class="control-label ma_dk_vc">Đi thẳng/Chuyển tải</label>' +
													'</div>' +
													'<div class="col-xs-24 col-120">' +
														'<select class="input-field ma_dk_vc C form-control materail-input" disabled="" style="" tabindex="124">' +
															'<option value="1" selected="">Đi thẳng</option>' +
															'<option value="2">Chuyển tải</option>' +
														'</select>' +
													'</div>' +
													'<div class="col-xs-24 col-90">' +
														'<label class="control-label ma_cuoc">Loại cước</label>' +
													'</div>' +
													'<div class="col-xs-24 col-150">' +
														'<select class="input-field ma_cuoc C form-control materail-input" disabled="" style="" tabindex="125">' +
															'<option value="1" selected="">Cước trả tại nơi đi</option>' +
															'<option value="2">Cước trả tại nơi đến</option>' +
														'</select>' +
													'</div>' +
												'</div>' +
												'<div class="form-group">' +
													'<div class="col-xs-24 col-140 text-left">' +
														'<label class="control-label so_ngay_vc">T.Gian v.chuyển (ngày)</label>' +
													'</div>' +
													'<div class="col-xs-24 col-100">' +
														'<input value="'+ $(this).find('td').eq(24).html() +'" spellcheck="false" type="text" class="input-field so_ngay_vc N  txt-right form-control materail-input N" style="" disabled="" tabindex="126">' +
													'</div>' +
												'</div>' +
											'</div>';
										
										// get the current table body html as a string, and append the new row
										var html = document.getElementById("Body_Header_LCL").innerHTML + content;
										// set the table body to the new html code
										document.getElementById("Body_Header_LCL").innerHTML = html;
										// show row data to be edited or view single row		


										openOverlay("DIR_LCL_Dir");			
										

								$.ajax({
									type: "POST",
									url: p,
									header: '',
									data: JSON.stringify({ controller: controller, oMemvar: m.val() }),
									contentType: "application/json; charset=utf-8",
									dataType: "json",
									timeout: 30000,
									success: function (msg, s) {
										// ket qua o day
										var rows = "";											
										var i = 1;
										var t_tien_nt2_lcl = 0;
										var t_tien2_lcl = 0;
										var t_tt_lcl = 0;										
										console.log(msg.d);
										
										
										for (var item of (msg.d)) {										
											var loai_phi = (item.ma_dk_phi == "1") ? "Cước vận chuyển" : (item.ma_dk_phi == "2") ? "Phí nhập khẩu" : "Phí xuất khẩu";
											
											
											rows += '<tr>' +
														'<td class="txt-right" style="position: relative; z-index: 9;">'+i+'</td>' +
														'<td class="grid-cell id N txt-right canfocus" style="display:none;" tabstop="0" tabindex="127">'+item.id+'</td>' +
														'<td class="grid-cell line I txt-right canfocus" style="display:none;" tabstop="0" tabindex="128">'+item.line_bg+'</td>' +
														'<td class="grid-cell ma_phi C canfocus" style="" tabindex="129">'+item.ma_phi+'</td>' +
														'<td class="grid-cell ten_phi C canfocus" style="" tabstop="0" tabindex="130">'+item.ten_phi+'</td>' +
														'<td class="grid-cell ma_cong C canfocus" style="" tabindex="131">'+item.so_luong+'</td>' +
														'<td class="grid-cell ten_cong C canfocus" style="" tabstop="0" tabindex="132">'+item.so_luong0+'</td>' +
														'<td class="grid-cell ma_dk_phi C canfocus" style="" tabindex="133">' + item.ma_dk_phi +
															/*
															'<select class="grid-input-field ma_dk_phi C Combobox txt-center" disabled="" undefined="" tabindex="134">' +
																'<option value="1" selected="">Cước vận chuyển</option>' +
																'<option value="2">Phí nhập khẩu</option>' +
																'<option value="3">Phí xuất khẩu</option>' +
																'<option value="4">Phụ phí</option>' +
															'</select>' +
															*/
														'</td>' +
														'<td class="grid-cell ma_dvt C canfocus" style="" tabindex="135">'+item.ma_dvt+'</td>' +
														'<td class="grid-cell ten_dvt C canfocus" style="" tabstop="0" tabindex="136">'+item.ten_dvt+'</td>' +
														'<td class="grid-cell so_luong N txt-right canfocus" style="" tabindex="137">'+item.so_luong+'</td>' +
														'<td class="grid-cell ct_km C canfocus" style="display:none;" tabstop="0" tabindex="138">' +
															'<select class="grid-input-field ct_km C Combobox txt-center" disabled="" undefined="" tabstop="0" tabindex="139">' +
																'<option value="0" selected="">Hàng bán</option>' +
																'<option value="1">Hàng KM</option>' +
															'</select>' +
														'</td>' +
														'<td class="grid-cell gia_nt1 N txt-right canfocus" style="" tabindex="140">'+item.gia_nt1+'</td>' +
														'<td class="grid-cell tien_nt1 N txt-right canfocus" style="" tabindex="141">'+item.tien_nt1+'</td>' +
														'<td class="grid-cell gia_nt2 N txt-right canfocus" style="" tabindex="142">'+item.gia_nt2+'</td>' +
														'<td class="grid-cell tien_nt2 N txt-right canfocus" style="" tabindex="143">'+item.tien_nt2+'</td>' +
														'<td class="grid-cell tl_ck N txt-right canfocus" style="display:none;" tabstop="0" tabindex="144"></td>' +
														'<td class="grid-cell ck_nt N txt-right canfocus" style="display:none;" tabstop="0" tabindex="145"></td>' +
														'<td class="grid-cell ma_nt C canfocus" style="" tabindex="146">'+item.ma_nt+'</td>' +
														'<td class="grid-cell ten_nt C canfocus" style="" tabstop="0" tabindex="147">'+item.ten_nt+'</td>' +
														'<td class="grid-cell ty_gia N txt-right canfocus" style="" tabindex="148">'+item.ty_gia+'</td>' +
														'<td class="grid-cell gia1 N txt-right canfocus" style="display:none;" tabstop="0" tabindex="149">'+item.gia1+'</td>' +
														'<td class="grid-cell gia2 N txt-right canfocus" style="" tabstop="0" tabindex="150">'+item.gia2+'</td>' +
														'<td class="grid-cell tien1 N txt-right canfocus" style="" tabstop="0" tabindex="151">'+item.tien1+'</td>' +
														'<td class="grid-cell tien2 N txt-right canfocus" style="" tabstop="0" tabindex="152">'+item.tien2+'</td>' +
														'<td class="grid-cell ck N txt-right canfocus" style="display:none;" tabstop="0" tabindex="153"></td>' +
														'<td class="grid-cell thue_suat N txt-right canfocus" style="" tabindex="154">'+item.thue_suat+'</td>' +
														'<td class="grid-cell thue_nt N txt-right canfocus" style="display:none;" tabstop="0" tabindex="155">'+item.thue_nt+'</td>' +
														'<td class="grid-cell thue N txt-right canfocus" style="display:none;" tabstop="0" tabindex="156">'+item.thue+'</td>' +
														'<td class="grid-cell tc_tien2 N txt-right canfocus" style="display:none;" tabstop="0" tabindex="157">'+item.tc_tien2+'</td>' +
														'<td class="grid-cell tc_tien_nt2 N txt-right canfocus" style="display:none;" tabstop="0" tabindex="158">'+item.tc_tien_nt2+'</td>' +
														'<td class="grid-cell tt N txt-right canfocus" style="" tabindex="159">'+item.tt+'</td>' +
														'<td class="grid-cell tt_nt N txt-right canfocus" style="display:none;" tabstop="0" tabindex="160">'+item.tt_nt+'</td>' +
														'<td class="grid-cell tien_ln N txt-right canfocus" style="" tabindex="161">'+item.tien_ln+'</td>' +
														'<td class="grid-cell dien_giai C canfocus" style="" tabstop="0" tabindex="162">'+((item.dien_giai) == undefined ? " " : item.dien_giai) +'</td>' +
													'</tr>';
													
													
											i++;
											t_tien_nt2_lcl = t_tien_nt2_lcl + parseFloat(item.tien_nt2);
											t_tien2_lcl = t_tien2_lcl + parseFloat(item.tien2);
											t_tt_lcl = t_tt_lcl + parseFloat(item.tt);
										};
										
										
										$('#t_tien_nt2_LCL').val(t_tien_nt2_lcl);
										$('#t_tien2_LCL').val(Intl.NumberFormat('vi-VN', { style: 'currency', currency: 'VND' }).format(t_tien2_lcl));
										$('#t_tt_LCL').val(Intl.NumberFormat('vi-VN', { style: 'currency', currency: 'VND' }).format(t_tt_lcl));
										
										
										// show row data to be edited or view single row
										document.getElementById("BODY_LCL_1").innerHTML = "";
										// get the current table body html as a string, and append the new row
										var html = document.getElementById("BODY_LCL_1").innerHTML + rows;
										// set the table body to the new html code
										document.getElementById("BODY_LCL_1").innerHTML = html;

										
										addRowHandlers('BODY_LCL_1');
											
											
										function addRowHandlers(tableId) {
											if(document.getElementById(tableId)!=null){
												var table = document.getElementById(tableId);
												var rows = table.getElementsByTagName('tr');
												var stt = '';
												var ma_phi = '';
												var ten_phi = '';
												var container = '';
												var loai_phi = '';
												var don_vi = '';
												var so_luong = '';
												var gia_mua = '';
												var tien_mua = '';
												var gia_ban = '';
												var tien_ban = '';
												var ma_nt = '';
												var ty_gia = '';
												var chi_phi = '';
												var doanh_thu = '';
												var vat = '';
												var tong_cong = '';
												var loi_nhuan = '';
												var dien_giai = '';														
												for ( var i = 1; i < rows.length; i++) {																										
													rows[i].i = i;
													rows[i].onclick = function() {																																
														stt = table.rows[this.i].cells[0].innerHTML;				
														ma_phi = table.rows[this.i].cells[1].innerHTML;
														ten_phi = table.rows[this.i].cells[2].innerHTML;
														container = table.rows[this.i].cells[3].innerHTML;
														loai_phi = table.rows[this.i].cells[4].innerHTML;
														don_vi = table.rows[this.i].cells[5].innerHTML;			
														so_luong = table.rows[this.i].cells[6].innerHTML;
														gia_mua = table.rows[this.i].cells[7].innerHTML;
														tien_mua = table.rows[this.i].cells[8].innerHTML;
														gia_ban = table.rows[this.i].cells[9].innerHTML;
														tien_ban = table.rows[this.i].cells[10].innerHTML;				
														ma_nt = table.rows[this.i].cells[11].innerHTML;
														ty_gia = table.rows[this.i].cells[12].innerHTML;
														chi_phi = table.rows[this.i].cells[13].innerHTML;
														doanh_thu = table.rows[this.i].cells[14].innerHTML;
														vat = table.rows[this.i].cells[15].innerHTML;				
														tong_cong = table.rows[this.i].cells[16].innerHTML;
														loi_nhuan = table.rows[this.i].cells[17].innerHTML;
														dien_giai = table.rows[this.i].cells[18].innerHTML;
														
														
														console.log('STT: '+stt+', Mã phí: '+ma_phi+', Tên phí: '+ten_phi+', Container: '+container+', Loại phí: '+loai_phi +
														', Đơn vị: '+don_vi+', Số lượng: '+so_luong+', Giá mua: '+gia_mua+', Tiền mua: '+tien_mua+', Giá bán: '+gia_ban +
														', Tiền bán: '+tien_ban+', Mã NT: '+ma_nt+', Tỷ giá: '+ty_gia+', Chi phí: '+chi_phi+', Doanh thu: '+doanh_thu +
														', VAT(%): '+vat+', Tổng cộng: '+tong_cong+', Lợi nhuận: '+loi_nhuan+', Diễn giải: '+dien_giai);
													};
												}
											}
										}
										
										
										saveNewRowData = function () {
											console.log($('#editableTableDiv').find('input').eq(0).val()); 
											console.log($('#editableTableDiv').find('input').eq(1).val()); //makh
											console.log($('#editableTableDiv').find('input').eq(2).val()); //ten kh
											console.log($('#editableTableDiv').find('input').eq(3).val()); //soct
											console.log($('#editableTableDiv').find('input').eq(4).val()); //ma noi di
											console.log($('#editableTableDiv').find('input').eq(5).val()); //ten noi di
											console.log($('#editableTableDiv').find('input').eq(6).val()); //ngay ct
											console.log($('#editableTableDiv').find('input').eq(7).val()); //ma noi den
											console.log($('#editableTableDiv').find('input').eq(8).val()); //ten noi den
											console.log($('#editableTableDiv').find('input').eq(9).val()); //ty gia
											console.log($('#editableTableDiv').find('input').eq(10).val()); //ten ngoai te
											console.log($('#editableTableDiv').find('input').eq(11).val()); //container
											//console.log($('#editableTableDiv').find('input').eq(12).val()); //tổng tỷ khối
											console.log($('#editableTableDiv').find('input').eq(12).val()); //status
											console.log($('#editableTableDiv').find('input').eq(13).val()); //ngày vận chuyển
											console.log($('#editableTableDiv').find('input').eq(14).val()); //ngày hiệu lực
											console.log($('#editableTableDiv').find('input').eq(15).val()); //ngày hết hiệu lực
											console.log($('#editableTableDiv').find('input').eq(16).val()); //loại hàng hóa
											console.log($('#editableTableDiv').find('input').eq(17).val()); //ngày vc
											console.log($('#editableTableDiv').find('input').eq(18).val()); //dien giải


											//$('#table_FCL tr').each(function(){
												//$(this).find('td').each(function( data ){
													//do your stuff, you can use $(this) to get current cell
													//console.log(data);
												//})
											//})
										};
									}
								});	
							});
							/*
							$(document).on('click', '#editableTableDiv input', function() {
								$("#pageOverlay").hide();
							})
							*/
						} else {	
							document.getElementById("container_table_LCL").classList.add("dis-none");
							// set the table body to the new html code
							document.getElementById("msg_LCL").innerHTML = "Không có kết quả phù hợp!";
						}
					},
					complete: function() {
						//console.log();
					},
					error: function (e) {
					// loi o day
						console.log(e);
					}
				});            
			});
			
			
			$('#btnSchemaAIR').click(function(e) {
				e.preventDefault();
				document.getElementById("BODY_AIR_0").innerHTML = "";
				document.getElementById("msg_AIR").innerHTML = " ";
				document.getElementById("container_table_AIR").classList.remove("dis-none");
				

				var m = new Memvars();	
				var p = window.location.href.toString();
				p = p.substring(0, p.indexOf("Main/")) + 'AppService/EService.asmx/' + "GetData";//GetValue		
				var controller = "st_loading_qoute_master_AIR";


				var cangDi, cangDen, tgDi, tgDen, timeNow, tTrLuong, tTyKhoi;
                cangDi = ($('#fq_fromAIR').val()).toString();
                cangDen = ($('#fq_toAIR').val()).toString();
                tgDi = $('#cf-FromAIR').val().toString();
                tgDen = $('#cf-ToAIR').val().toString();
				var curDate = new Date();
				var curDay = curDate.getDate();
				var curMonth = curDate.getMonth() + 1;
				var curYear = curDate.getFullYear();
				tTrLuong = $('#fq_weightAIR').val().toString();
                tTyKhoi = $('#fq_volumeAIR').val().toString();
				timeNow = (curMonth + "/" + curDay + "/" + curYear).toString();
				m.val('ngay_ct1', 'C', tgDi);
				m.val('ngay_ct2','C', tgDen);
				m.val('ngay_ct','C', timeNow);
				m.val('ma_noi_di','C', cangDi);
				m.val('ma_noi_den','C', cangDen);
				m.val('t_tong_trong','I', parseInt(tTrLuong));
				m.val('ifreight','C', checkAIR);


				$.ajax({
					type: "POST",
					url: p,
					header: '',
					data: JSON.stringify({ controller: controller, oMemvar: m.val() }),
					contentType: "application/json; charset=utf-8",
					dataType: "json",
					timeout: 30000,
					success: function (msg, s) {
						// ket qua o day
						console.log(msg.d);
						var row = "";
						var id, line, unitId;
						var i = 1;
						if ((msg.d).length > 0) {
							for (let item of (msg.d)) {
								/*Table row*/	
								
								
								var status = (item.status == 4) ? "Treo" : (item.status == 5) ? "Lập báo giá" : (item.status == 7) ? "Đã duyệt" : "Hủy"
								
								
								row += 	'<tr class="rowEditData" onclick="var s = this.parentNode.querySelector(`tr.selected`); s && s.classList.remove(`selected`); this.classList.add(`selected`);">' +
											'<td class="txt-right" style="position: relative; z-index: 9;">'+i+'</td>' + //0
											'<td class="grid-cell so_ct C canfocus" style="" tabindex="1">'+item.so_ct+'</td>' + //1
											'<td class="grid-cell ngay_ct D canfocus" style="" tabindex="2">'+$.datepicker.formatDate('dd/mm/yy', new Date(Date(item.ngay_ct)))+'</td>' + //2
											'<td class="grid-cell ma_gd C canfocus" style="display:none;" tabstop="0" tabindex="3">' + //3
												'<select class="grid-input-field ma_gd C Combobox txt-center" disabled="" undefined="" tabstop="0" tabindex="4">' +
													'<option value="BQ" selected="">Tạo phiếu mới</option>' +
													'<option value="BG">Lấy từ báo giá</option>' +
												'</select>' +
											'</td>' +
											'<td class="grid-cell ma_ngv C canfocus" style="display:none;" tabstop="0" tabindex="5">' + //4
												'<select class="grid-input-field ma_ngv C Combobox txt-center" disabled="" undefined="" tabstop="0" tabindex="6">' +
													'<option value="1" selected="">Xuất khẩu</option>' +
													'<option value="2">Nhập khẩu</option>' +
												'</select>' +
											'</td>' +
											'<td class="grid-cell ma_kh C canfocus" style="" tabindex="7">'+item.ma_kh+'</td>' + //5
											'<td class="grid-cell ten_kh C canfocus" style="" tabindex="8">'+item.ten_kh+'</td>' + //6
											'<td class="grid-cell ma_noi_di C canfocus" style="" tabindex="9">'+item.ma_noi_di+'</td>' + //7
											'<td class="grid-cell ten_noi_di C canfocus" style="" tabindex="10">'+item.ten_noi_di+'</td>' + //8
											'<td class="grid-cell ma_noi_den C canfocus" style="" tabindex="11">'+item.ma_noi_den+'</td>' + //9
											'<td class="grid-cell ten_noi_den C canfocus" style="" tabindex="12">'+item.ten_noi_den+'</td>' + //10
											'<td class="grid-cell ma_hang C canfocus" style="" tabindex="13"></td>' + //11
											'<td class="grid-cell ten_hang C canfocus" style="" tabindex="14"></td>' + //12
											'<td class="grid-cell ngay_hl D canfocus" style="" tabindex="15">' + $.datepicker.formatDate('dd/mm/yy', new Date(Date(item.ngay_hl))) + '</td>' + //13
											'<td class="grid-cell ngay_hld D canfocus" style="" tabindex="16">' + $.datepicker.formatDate('dd/mm/yy', new Date(Date(item.ngay_hld))) + '</td>' + //14
											'<td class="grid-cell ma_nt C canfocus" style="" tabindex="17">'+item.ma_nt+'</td>' + //15
											'<td class="grid-cell dien_giai C canfocus" style="" tabindex="18">'+item.dien_giai+'</td>' + //16
											'<td class="grid-cell status C canfocus" style="" tabstop="0" tabindex="19">' + status +  //17
												/*
												'<select class="grid-input-field status C Combobox txt-center" disabled="" undefined="" tabstop="0" tabindex="20">' +
													'<option value="4">Treo</option><option value="5" selected="">Lập báo giá</option>' +
													'<option value="7">Đã duyệt</option><option value="9">Hủy</option>' +
												'</select>' +
												*/
											'</td>' +
											'<td class="grid-cell unit_id I txt-right canfocus" style="display:none;" tabstop="0" tabindex="21">'+item.unit_id+'</td>' + //18
											'<td class="grid-cell ma_unit C canfocus" style="display:none;" tabindex="22">CTY</td>' + //19
											'<td class="grid-cell id N txt-right canfocus" style="display:none;" tabstop="0" tabindex="23">'+item.id+'</td>' + //20
											'<td class="grid-cell line N txt-right canfocus" style="display:none;" tabstop="0" tabindex="24">'+item.line+'</td>' + //21
											'<td class="grid-cell ds_ngay N txt-right canfocus" style="display:none;" tabstop="0" tabindex="25">'+item.ds_ngay+'</td>' + //22
											'<td class="grid-cell ty_gia N txt-right canfocus" style="display:none;" tabstop="0" tabindex="26">'+item.ty_gia+'</td>' + //23
											'<td class="grid-cell so_ngay_vc N txt-right canfocus" style="display:none;" tabstop="0" tabindex="27">'+item.so_ngay_vc+'</td>' + //24
										'</tr>';
										
										
								i++;
							};
								

							// get the current table body html as a string, and append the new row
							var html = document.getElementById("BODY_AIR_0").innerHTML + row;
							// set the table body to the new html code
							document.getElementById("BODY_AIR_0").innerHTML = html;
							// show row data to be edited or view single row							
							
							
							$(".rowEditData").click(function() {
								var m = new Memvars();	
								var p = window.location.href.toString();
								p = p.substring(0, p.indexOf("Main/")) + 'AppService/EService.asmx/' + "GetData";//GetValue		
								
								document.getElementById("Body_Header_AIR").innerHTML = "";
								var controller = "st_loading_qoute_detail_AIR";

								
								m.val('ngay_ct1', 'C', tgDi);
								m.val('ngay_ct2','C', tgDen);
								m.val('ngay_ct','C', timeNow);
								m.val('ma_noi_di','C', cangDi);
								m.val('ma_noi_den','C', cangDen);
								m.val('id','I', parseInt($(this).find('td').eq(20).html()));
								m.val('line','I', parseInt($(this).find('td').eq(21).html()));
								m.val('unit_id','I', parseInt($(this).find('td').eq(18).html()));
								m.val('t_trong_luong','I', parseInt(tTrLuong));
								m.val('t_ty_khoi','I', parseFloat(tTyKhoi));
								m.val('ma_ngv','C', checkAIR);
																	
								
								var content = '<div class="modal-left-240">' +
												'<div class="form-group form-group-hidden">' +
													'<div class="col-xs-24 col-120">' +
														'<label class="control-label ma_gd">Giao dịch</label>' +
													'</div>' +
													'<div class="col-xs-24 col-120">' +
														/*
														'<select class="input-field ma_gd C form-control materail-input" disabled="disabled" style="" tabindex="94" tabstop="0">' +
															'<option value="BQ" selected="">Tạo phiếu mới</option>' +
															'<option value="BG">Lấy từ báo giá</option>' +
														'</select>' +
														*/
													'</div>' +
													'<div class="col-xs-24 col-120 invisible">' +
														'<label class="control-label tt">' +
															'<a onclick="getRequest(this);">(Từ báo giá)</a>' +
														'</label>' +
													'</div>' +
													'<div class="col-xs-24 col-100">' +
														'<label class="control-label ma_ngv">Loại hàng hóa</label>' +
													'</div>' +
													'<div class="col-xs-24 col-120">' +
														'<input value="'+ status +'" spellcheck="false" type="text" class="input-field ma_kh C Lookup form-control materail-input C" style="text-transform: uppercase;" disabled="" maxlength="32" tabindex="96">' +
														'<span class="icon-lookup btn-lookup" data-toggle="modal"></span>' +														
														/*
														'<select class="input-field ma_ngv C form-control materail-input" disabled="disabled" style="" tabindex="95" tabstop="0">' +
															'<option value="1" selected="">Xuất khẩu</option>' +
															'<option value="2">Nhập khẩu</option>' +
														'</select>' +
														*/
													'</div>' +
												'</div>' +
												'<div class="form-group form-group-hidden">' +
													'<div class="col-xs-24 col-120">' +
														'<label class="control-label ma_kh">Mã khách hàng</label>' +
													'</div>' +
													'<div class="col-xs-24 col-120">' +
														'<input value="'+$(this).find('td').eq(5).html()+'" spellcheck="false" type="text" class="input-field ma_kh C Lookup form-control materail-input C" style="text-transform: uppercase;" disabled="" maxlength="32" tabindex="96">' +
														'<span class="icon-lookup btn-lookup" data-toggle="modal"></span>' +
													'</div>' +
													'<div class="col-xs-24 col-fill-240">' +
														'<input value="'+$(this).find('td').eq(6).html()+'" spellcheck="false" type="text" class="input-field ten_kh C  form-control materail-input C" tabstop="0" style="" readonly="" disabled="" tabindex="97">' +
													'</div>' +
												'</div>' +
												'<div class="form-group form-group-hidden">' +
													'<div class="col-xs-24 col-120">' +
														'<label class="control-label ma_noi_di">Nơi đi</label>' +
													'</div>' +
													'<div class="col-xs-24 col-120">' +
														'<input value="'+$(this).find('td').eq(7).html()+'" spellcheck="false" type="text" class="input-field ma_noi_di C Lookup form-control materail-input C" style="text-transform: uppercase;" maxlength="32" tabindex="98">' +
														'<span class="icon-lookup btn-lookup" data-toggle="modal"></span>' +
													'</div>' +
													'<div class="col-xs-24 col-150">' +
														'<input value="'+$(this).find('td').eq(8).html()+'" spellcheck="false" type="text" class="input-field ten_noi_di C  form-control materail-input C" tabstop="0" style="" readonly="" disabled="" tabindex="99">' +
													'</div>' +
													'<div class="col-xs-24 col-120">' +
														'<label class="control-label ma_dk_gh">Điều kiện giao hàng</label>' +
													'</div>' +
													'<div class="col-xs-24 col-70">' +
														/*
														'<select class="input-field ma_dk_gh C form-control materail-input" disabled="" style="" tabindex="100">' +
															'<option value="1" selected="">CFS</option><option value="2">CY</option>' +
															'<option value="3">DOOR</option>' +
														'</select>' +
														*/
													'</div>' +
												'</div>' +
												'<div class="form-group form-group-hidden">' +
													'<div class="col-xs-24 col-120">' +
														'<label class="control-label ma_noi_den">Nơi đến</label>' +
													'</div>' +
													'<div class="col-xs-24 col-120">' +
														'<input value="'+$(this).find('td').eq(9).html()+'" spellcheck="false" type="text" class="input-field ma_noi_den C Lookup form-control materail-input C" style="text-transform: uppercase;" maxlength="32" tabindex="101">' +
														'<span class="icon-lookup btn-lookup" data-toggle="modal"></span>' +
													'</div>' +
													'<div class="col-xs-24 col-150">' +
														'<input value="'+$(this).find('td').eq(10).html()+'" spellcheck="false" type="text" class="input-field ten_noi_den C  form-control materail-input C" tabstop="0" style="" readonly="" disabled="" tabindex="102">' +
													'</div>' +
													'<div class="col-xs-24 col-120">' +
														'<label class="control-label ma_dk_nh">Điều kiện nhận hàng</label>' +
													'</div>' +
													'<div class="col-xs-24 col-70">' +
														/*
														'<select class="input-field ma_dk_nh C form-control materail-input" disabled="" style="" tabindex="103">' +
															'<option value="1" selected="">CFS</option>' +
															'<option value="2">CY</option>' +
															'<option value="3">DOOR</option>' +
														'</select>' +
														*/
													'</div>' +
												'</div>' +
												'<div class="form-group">' +
													'<div class="col-xs-24 col-120">' +
														'<label class="control-label ds_cong">Trọng lượng</label>' +
													'</div>' +
													'<div class="col-xs-24 col-120">' +
														'<input value="'+tTrLuong+'" spellcheck="false" type="text" class="input-field ds_cong C Lookup form-control materail-input C" style="text-transform: uppercase;" maxlength="500" tabindex="104">' +
														'<span class="icon-lookup btn-lookup" data-toggle="modal"></span>' +
													'</div>' +
													'<div class="col-xs-24 col-100">' +
														'<label class="control-label ds_cong">Tỷ khối</label>' +
													'</div>' +
													'<div class="col-xs-24 col-120">' +
														'<input value="'+tTyKhoi+'" spellcheck="false" type="text" class="input-field ds_cong C Lookup form-control materail-input C" style="text-transform: uppercase;" maxlength="500" tabindex="104">' +
														'<span class="icon-lookup btn-lookup" data-toggle="modal"></span>' +
													'</div>' +
												'</div>' +
												'<div class="form-group form-group-hidden">' +
													'<div class="col-xs-24 col-350">' +
														'<label class="control-label tt2">Thông tin vận chuyển' +
															'<a onclick="getRequest2(this);">(Lấy số liệu)</a>' +
														'</label>' +
													'</div>' +
													'<div class="col-xs-24 col-50">' +
														'<input value="" spellcheck="false" type="text" class="input-field tt2 C  form-control materail-input C" tabstop="0" style="" readonly="" disabled="" tabindex="105">' +
													'</div>' +
												'</div>' +
												'<div class="form-group form-group-hidden">' +
													'<div class="col-xs-24 col-120">' +
														'<label class="control-label ma_hang">Hãng tàu/ Đại lý</label>' +
													'</div>' +
													'<div class="col-xs-24 col-120">' +
														'<input value="" spellcheck="false" type="text" class="input-field ma_hang C Lookup form-control materail-input C" style="text-transform: uppercase;" disabled="" maxlength="32" tabindex="106">' +
														'<span class="icon-lookup btn-lookup" data-toggle="modal"></span>' +
													'</div>' +
													'<div class="col-xs-24 col-fill-240">' +
														'<input value="" spellcheck="false" type="text" class="input-field ten_hang C  form-control materail-input C" tabstop="0" style="" readonly="" disabled="" tabindex="107">' +
													'</div>' +
												'</div>' +
												'<div class="form-group">' +
													'<div class="col-xs-24 col-120">' +
														'<label class="control-label ds_ngay">Lịch vận chuyển</label>' +
													'</div>' +
													'<div class="col-xs-24 col-120">' +
														'<input value="'+$(this).find('td').eq(22).html()+'" spellcheck="false" type="text" class="input-field ds_ngay C Lookup form-control materail-input C" style="text-transform: uppercase;" disabled="" maxlength="500" tabindex="108">' +
														'<span class="icon-lookup btn-lookup" data-toggle="modal"></span>' +
													'</div>' +
													'<div class="col-xs-24 col-100">' +
														'<label class="control-label ngay_hl">Hiệu lực từ/ đến:</label>' +
													'</div>' +
													'<div class="col-xs-24 col-120">' +
														'<input value="'+$(this).find('td').eq(13).html()+'" spellcheck="false" type="text" class="input-field ngay_hl D  form-control materail-input D" style="" disabled="" tabindex="109">' +
														'<span class="btn-lookup btn-calendar"></span>' +
													'</div>' +
													'<div class="col-xs-24 col-120">' +
														'<input value="'+$(this).find('td').eq(14).html()+'" spellcheck="false" type="text" class="input-field ngay_hld D  form-control materail-input D" style="" disabled="" tabindex="110">' +
														'<span class="btn-lookup btn-calendar"></span>' +
													'</div>' +
												'</div>' +
												'<div class="form-group">' +
													'<div class="col-xs-24 col-120">' +
														'<label class="control-label dien_giai">Diễn giải</label>' +
													'</div>' +
													'<div class="col-xs-24 col-fill-120">' +
														'<input value="'+$(this).find('td').eq(16).html()+'" spellcheck="false" type="text" class="input-field dien_giai C  form-control materail-input C" style="" disabled="" maxlength="256" tabindex="111">' +
													'</div>' +
												'</div>' +
												'<div class="form-group form-group-hidden">' +
													'<div class="col-xs-24 col-120">' +
														'<label class="control-label id"></label>' +
													'</div>' +
													'<div class="col-xs-24 col-120">' +
														'<input value="'+$(this).find('td').eq(20).html()+'" spellcheck="false" type="text" class="input-field id N  txt-right form-control materail-input N" tabstop="0" style="" disabled="" tabindex="112">' +
													'</div>' +
												'</div>' +
												'<div class="form-group form-group-hidden">' +
													'<div class="col-xs-24 col-120">' +
														'<label class="control-label id_yc"></label>' +
													'</div>' +
													'<div class="col-xs-24 col-120">' +
														'<input value="0" spellcheck="false" type="text" class="input-field id_yc N  txt-right form-control materail-input N" style="" disabled="" tabindex="113">' +
													'</div>' +
												'</div>' +
											'</div>' +
											'<div class="modal-right-240">' +
												'<div class="form-group form-group-hidden">' +
													'<div class="col-xs-24 col-60">' +
														'<label class="control-label unit_id">Đơn vị</label>' +
													'</div>' +
													'<div class="col-xs-24 col-180">' +
														/*
														'<select class="input-field unit_id I form-control materail-input" tabstop="0" disabled="disabled" style="" tabindex="114">' +
															'<option value="1" selected="">Văn Phòng Công Ty</option>' +
															'<option value="2">Trạm An Sương</option>' +
															'<option value="3">Trạm Tỉnh Lộ 8</option>' +
															'<option value="4">Trạm Long An</option>' +
														'</select>' +
														*/
													'</div>' +
												'</div>' +
												'<div class="form-group form-group-hidden">' +
													'<div class="col-xs-24 col-60">' +
														'<label class="control-label i_so_ct">Số tăng</label>' +
													'</div>' +
													'<div class="col-xs-24 col-60">' +
														'<input value="143" spellcheck="false" type="text" class="input-field i_so_ct C  form-control materail-input C" tabstop="0" style="" disabled="" tabindex="115">' +
													'</div>' +
												'</div>' +
												'<div class="form-group form-group-hidden">' +
													'<div class="col-xs-24 col-60">' +
														'<label class="control-label ma_nk">Quyển/Số ct</label>' +
													'</div>' +
													'<div class="col-xs-24 col-60">' +
														'<input value="" spellcheck="false" type="text" class="input-field ma_nk C Lookup form-control materail-input C" tabstop="0" style="text-transform: uppercase;" disabled="" maxlength="32" tabindex="116">' +
														'<span class="icon-lookup btn-lookup" data-toggle="modal"></span>' +
													'</div>' +
													'<div class="col-xs-24 col-100">' +
														'<input value="" spellcheck="false" type="text" class="input-field ten_nk C  form-control materail-input C" tabstop="0" style="" readonly="" disabled="" tabindex="117">' +
													'</div>' +
												'</div>' +
												'<div class="form-group form-group-hidden">' +
													'<div class="col-xs-24 col-120">' +
														'<label class="control-label so_ct">Số c/từ</label>' +
													'</div>' +
													'<div class="col-xs-24 col-120">' +
														'<input value="'+$(this).find('td').eq(1).html()+'" spellcheck="false" type="text" class="input-field so_ct C  form-control materail-input C" style="text-transform: uppercase;" disabled="" maxlength="32" tabindex="118">' +
													'</div>' +
												'</div>' +
												'<div class="form-group form-group-hidden">' +
													'<div class="col-xs-24 col-120">' +
														'<label class="control-label ngay_ct">Ngày chứng từ</label>' +
													'</div>' +
													'<div class="col-xs-24 col-120">' +
														'<input value="'+$(this).find('td').eq(2).html()+'" spellcheck="false" type="text" class="input-field ngay_ct D  form-control materail-input D" style="" disabled="disabled" tabindex="119" tabstop="0">' +
														'<span class="btn-lookup btn-calendar"></span>' +
													'</div>' +
												'</div>' +
												'<div class="form-group form-group-hidden">' +
													'<div class="col-xs-24 col-120">' +
														'<label class="control-label ngay_lct">Ngày lập ct</label>' +
													'</div>' +
													'<div class="col-xs-24 col-120">' +
														'<input value="24/05/2023" spellcheck="false" type="text" class="input-field ngay_lct D  form-control materail-input D" tabstop="0" style="" disabled="" tabindex="120">' +
														'<span class="btn-lookup btn-calendar"></span>' +
													'</div>' +
												'</div>' +
												'<div class="form-group">' +
													'<div class="col-xs-24 col-60">' +
														'<label class="control-label ma_nt">Tỷ giá</label>' +
													'</div>' +
													'<div class="col-xs-24 col-60">' + 
														'<input value="' + $(this).find('td').eq(15).html() + '" spellcheck="false" type="text" class="input-field ty_gia N  txt-right form-control materail-input N" tabstop="0" style="" disabled="disabled" maxlength="11" tabindex="122">' +
														/*
														'<select class="input-field ma_nt C form-control materail-input" disabled="disabled" style="" tabindex="121" tabstop="0">' +
															'<option value="VND" selected="">VND</option>' +
															'<option value="USD">USD</option>' +
															'<option value="JPY">JPY</option>' +
															'<option value="THB">THB</option>' +
														'</select>' +
														*/
													'</div>' +
													'<div class="col-xs-24 col-120">' +
														'<input value="'+ $(this).find('td').eq(23).html() + '" spellcheck="false" type="text" class="input-field ty_gia N  txt-right form-control materail-input N" tabstop="0" style="" disabled="disabled" maxlength="11" tabindex="122">' +
													'</div>' +
												'</div>' +
												'<div class="form-group">' +
													'<div class="col-xs-24 col-60">' +
														'<label class="control-label status">Trạng thái</label>' +
													'</div>' +
													'<div class="col-xs-24 col-180">' + 
														'<input value="' + status + '" spellcheck="false" type="text" class="input-field ty_gia N  txt-right form-control materail-input N" tabstop="0" style="" disabled="disabled" maxlength="11" tabindex="122">' +
														/*
														'<select class="input-field status C form-control materail-input" tabstop="0" disabled="" style="" tabindex="123">' +
															'<option value="4">Treo</option>' +
															'<option value="5" selected="">Lập báo giá</option>' +
															'<option value="7">Đã duyệt</option>' +
															'<option value="9">Hủy</option>' +
														'</select>' +
														*/
													'</div>' +
												'</div>' +
												'<div class="form-group form-group-hidden">' +
													'<div class="col-xs-24 col-250">' +
														'<label class="control-label tt3">|-|-|-|-|-|-|-|-|-|-|-|-|-|-|-|-|-|-|-|-|-|-|-|-|-|-|-|-|-|-|-|-|-|-|-|-|-|-|-|-|-|</label>' +
													'</div>' +
												'</div>' +
												'<div class="form-group form-group-hidden">' +
													'<div class="col-xs-24 col-120">' +
														'<label class="control-label ma_dk_vc">Đi thẳng/Chuyển tải</label>' +
													'</div>' +
													'<div class="col-xs-24 col-120">' +
														'<select class="input-field ma_dk_vc C form-control materail-input" disabled="" style="" tabindex="124">' +
															'<option value="1" selected="">Đi thẳng</option>' +
															'<option value="2">Chuyển tải</option>' +
														'</select>' +
													'</div>' +
													'<div class="col-xs-24 col-90">' +
														'<label class="control-label ma_cuoc">Loại cước</label>' +
													'</div>' +
													'<div class="col-xs-24 col-150">' +
														'<select class="input-field ma_cuoc C form-control materail-input" disabled="" style="" tabindex="125">' +
															'<option value="1" selected="">Cước trả tại nơi đi</option>' +
															'<option value="2">Cước trả tại nơi đến</option>' +
														'</select>' +
													'</div>' +
												'</div>' +
												'<div class="form-group">' +
													'<div class="col-xs-24 col-140">' +
														'<label class="control-label so_ngay_vc">T.Gian v.chuyển (ngày)</label>' +
													'</div>' +
													'<div class="col-xs-24 col-100">' +
														'<input value="'+ $(this).find('td').eq(24).html() +'" spellcheck="false" type="text" class="input-field so_ngay_vc N  txt-right form-control materail-input N" style="" disabled="" tabindex="126">' +
													'</div>' +
												'</div>' +
											'</div>';
										
										// get the current table body html as a string, and append the new row
										var html = document.getElementById("Body_Header_AIR").innerHTML + content;
										// set the table body to the new html code
										document.getElementById("Body_Header_AIR").innerHTML = html;
										// show row data to be edited or view single row	


										openOverlay("DIR_AIR_Dir");
							

								$.ajax({
									type: "POST",
									url: p,
									header: '',
									data: JSON.stringify({ controller: controller, oMemvar: m.val() }),
									contentType: "application/json; charset=utf-8",
									dataType: "json",
									timeout: 30000,
									success: function (msg, s) {
										// ket qua o day
										var rows = "";											
										var i = 1;
										var t_tien_nt2_air = 0;
										var t_tien2_air = 0;
										var t_tt_air = 0;										
										console.log(msg.d);
										
										
										for (var item of (msg.d)) {										
											var loai_phi = (item.ma_dk_phi == "1") ? "Cước vận chuyển" : (item.ma_dk_phi == "2") ? "Phí nhập khẩu" : "Phí xuất khẩu";
											
											
											rows += '<tr>' +
														'<td class="txt-right" style="position: relative; z-index: 9;">'+i+'</td>' +
														'<td class="grid-cell id N txt-right canfocus" style="display:none;" tabstop="0" tabindex="127">'+item.id+'</td>' +
														'<td class="grid-cell line I txt-right canfocus" style="display:none;" tabstop="0" tabindex="128">'+item.line_bg+'</td>' +
														'<td class="grid-cell ma_phi C canfocus" style="" tabindex="129">'+item.ma_phi+'</td>' +
														'<td class="grid-cell ten_phi C canfocus" style="" tabstop="0" tabindex="130">'+item.ten_phi+'</td>' +
														'<td class="grid-cell ma_cong C canfocus" style="" tabindex="131">'+item.so_luong+'</td>' +
														'<td class="grid-cell ten_cong C canfocus" style="" tabstop="0" tabindex="132">'+item.so_luong0+'</td>' +
														'<td class="grid-cell ma_dk_phi C canfocus" style="" tabindex="133">' + item.ma_dk_phi +
															/*
															'<select class="grid-input-field ma_dk_phi C Combobox txt-center" disabled="" undefined="" tabindex="134">' +
																'<option value="1" selected="">Cước vận chuyển</option>' +
																'<option value="2">Phí nhập khẩu</option>' +
																'<option value="3">Phí xuất khẩu</option>' +
																'<option value="4">Phụ phí</option>' +
															'</select>' +
															*/
														'</td>' +
														'<td class="grid-cell ma_dvt C canfocus" style="" tabindex="135">'+item.ma_dvt+'</td>' +
														'<td class="grid-cell ten_dvt C canfocus" style="" tabstop="0" tabindex="136">'+item.ten_dvt+'</td>' +
														'<td class="grid-cell so_luong N txt-right canfocus" style="" tabindex="137">'+item.so_luong+'</td>' +
														'<td class="grid-cell ct_km C canfocus" style="display:none;" tabstop="0" tabindex="138">' +
															'<select class="grid-input-field ct_km C Combobox txt-center" disabled="" undefined="" tabstop="0" tabindex="139">' +
																'<option value="0" selected="">Hàng bán</option>' +
																'<option value="1">Hàng KM</option>' +
															'</select>' +
														'</td>' +
														'<td class="grid-cell gia_nt1 N txt-right canfocus" style="" tabindex="140">'+item.gia_nt1+'</td>' +
														'<td class="grid-cell tien_nt1 N txt-right canfocus" style="" tabindex="141">'+item.tien_nt1+'</td>' +
														'<td class="grid-cell gia_nt2 N txt-right canfocus" style="" tabindex="142">'+item.gia_nt2+'</td>' +
														'<td class="grid-cell tien_nt2 N txt-right canfocus" style="" tabindex="143">'+item.tien_nt2+'</td>' +
														'<td class="grid-cell tl_ck N txt-right canfocus" style="display:none;" tabstop="0" tabindex="144"></td>' +
														'<td class="grid-cell ck_nt N txt-right canfocus" style="display:none;" tabstop="0" tabindex="145"></td>' +
														'<td class="grid-cell ma_nt C canfocus" style="" tabindex="146">'+item.ma_nt+'</td>' +
														'<td class="grid-cell ten_nt C canfocus" style="" tabstop="0" tabindex="147">'+item.ten_nt+'</td>' +
														'<td class="grid-cell ty_gia N txt-right canfocus" style="" tabindex="148">'+item.ty_gia+'</td>' +
														'<td class="grid-cell gia1 N txt-right canfocus" style="display:none;" tabstop="0" tabindex="149">'+item.gia1+'</td>' +
														'<td class="grid-cell gia2 N txt-right canfocus" style="" tabstop="0" tabindex="150">'+item.gia2+'</td>' +
														'<td class="grid-cell tien1 N txt-right canfocus" style="" tabstop="0" tabindex="151">'+item.tien1+'</td>' +
														'<td class="grid-cell tien2 N txt-right canfocus" style="" tabstop="0" tabindex="152">'+item.tien2+'</td>' +
														'<td class="grid-cell ck N txt-right canfocus" style="display:none;" tabstop="0" tabindex="153"></td>' +
														'<td class="grid-cell thue_suat N txt-right canfocus" style="" tabindex="154">'+item.thue_suat+'</td>' +
														'<td class="grid-cell thue_nt N txt-right canfocus" style="display:none;" tabstop="0" tabindex="155">'+item.thue_nt+'</td>' +
														'<td class="grid-cell thue N txt-right canfocus" style="display:none;" tabstop="0" tabindex="156">'+item.thue+'</td>' +
														'<td class="grid-cell tc_tien2 N txt-right canfocus" style="display:none;" tabstop="0" tabindex="157">'+item.tc_tien2+'</td>' +
														'<td class="grid-cell tc_tien_nt2 N txt-right canfocus" style="display:none;" tabstop="0" tabindex="158">'+item.tc_tien_nt2+'</td>' +
														'<td class="grid-cell tt N txt-right canfocus" style="" tabindex="159">'+item.tt+'</td>' +
														'<td class="grid-cell tt_nt N txt-right canfocus" style="display:none;" tabstop="0" tabindex="160">'+item.tt_nt+'</td>' +
														'<td class="grid-cell tien_ln N txt-right canfocus" style="" tabindex="161">'+item.tien_ln+'</td>' +
														'<td class="grid-cell dien_giai C canfocus" style="" tabstop="0" tabindex="162">'+((item.dien_giai) == undefined ? " " : item.dien_giai) +'</td>' +
													'</tr>';
													
													
											i++;
											t_tien_nt2_air = t_tien_nt2_air + parseFloat(item.tien_nt2);
											t_tien2_air = t_tien2_air + parseFloat(item.tien2);
											t_tt_air = t_tt_air + parseFloat(item.tt);
										};
										
										
										$('#t_tien_nt2_AIR').val(t_tien_nt2_air);
										$('#t_tien2_AIR').val(Intl.NumberFormat('vi-VN', { style: 'currency', currency: 'VND' }).format(t_tien2_air));
										$('#t_tt_AIR').val(Intl.NumberFormat('vi-VN', { style: 'currency', currency: 'VND' }).format(t_tt_air));
										
										
										// show row data to be edited or view single row
										document.getElementById("BODY_AIR_1").innerHTML = "";
										// get the current table body html as a string, and append the new row
										var html = document.getElementById("BODY_AIR_1").innerHTML + rows;
										// set the table body to the new html code
										document.getElementById("BODY_AIR_1").innerHTML = html;

										
										addRowHandlers('BODY_AIR_1');
											
											
										function addRowHandlers(tableId) {
											if(document.getElementById(tableId)!=null){
												var table = document.getElementById(tableId);
												var rows = table.getElementsByTagName('tr');
												var stt = '';
												var ma_phi = '';
												var ten_phi = '';
												var container = '';
												var loai_phi = '';
												var don_vi = '';
												var so_luong = '';
												var gia_mua = '';
												var tien_mua = '';
												var gia_ban = '';
												var tien_ban = '';
												var ma_nt = '';
												var ty_gia = '';
												var chi_phi = '';
												var doanh_thu = '';
												var vat = '';
												var tong_cong = '';
												var loi_nhuan = '';
												var dien_giai = '';														
												for ( var i = 1; i < rows.length; i++) {																										
													rows[i].i = i;
													rows[i].onclick = function() {																																
														stt = table.rows[this.i].cells[0].innerHTML;				
														ma_phi = table.rows[this.i].cells[1].innerHTML;
														ten_phi = table.rows[this.i].cells[2].innerHTML;
														container = table.rows[this.i].cells[3].innerHTML;
														loai_phi = table.rows[this.i].cells[4].innerHTML;
														don_vi = table.rows[this.i].cells[5].innerHTML;			
														so_luong = table.rows[this.i].cells[6].innerHTML;
														gia_mua = table.rows[this.i].cells[7].innerHTML;
														tien_mua = table.rows[this.i].cells[8].innerHTML;
														gia_ban = table.rows[this.i].cells[9].innerHTML;
														tien_ban = table.rows[this.i].cells[10].innerHTML;				
														ma_nt = table.rows[this.i].cells[11].innerHTML;
														ty_gia = table.rows[this.i].cells[12].innerHTML;
														chi_phi = table.rows[this.i].cells[13].innerHTML;
														doanh_thu = table.rows[this.i].cells[14].innerHTML;
														vat = table.rows[this.i].cells[15].innerHTML;				
														tong_cong = table.rows[this.i].cells[16].innerHTML;
														loi_nhuan = table.rows[this.i].cells[17].innerHTML;
														dien_giai = table.rows[this.i].cells[18].innerHTML;
														
														
														console.log('STT: '+stt+', Mã phí: '+ma_phi+', Tên phí: '+ten_phi+', Container: '+container+', Loại phí: '+loai_phi +
														', Đơn vị: '+don_vi+', Số lượng: '+so_luong+', Giá mua: '+gia_mua+', Tiền mua: '+tien_mua+', Giá bán: '+gia_ban +
														', Tiền bán: '+tien_ban+', Mã NT: '+ma_nt+', Tỷ giá: '+ty_gia+', Chi phí: '+chi_phi+', Doanh thu: '+doanh_thu +
														', VAT(%): '+vat+', Tổng cộng: '+tong_cong+', Lợi nhuận: '+loi_nhuan+', Diễn giải: '+dien_giai);
													};
												}
											}
										}
										
										
										saveNewRowData = function () {
											console.log($('#editableTableDiv').find('input').eq(0).val()); 
											console.log($('#editableTableDiv').find('input').eq(1).val()); //makh
											console.log($('#editableTableDiv').find('input').eq(2).val()); //ten kh
											console.log($('#editableTableDiv').find('input').eq(3).val()); //soct
											console.log($('#editableTableDiv').find('input').eq(4).val()); //ma noi di
											console.log($('#editableTableDiv').find('input').eq(5).val()); //ten noi di
											console.log($('#editableTableDiv').find('input').eq(6).val()); //ngay ct
											console.log($('#editableTableDiv').find('input').eq(7).val()); //ma noi den
											console.log($('#editableTableDiv').find('input').eq(8).val()); //ten noi den
											console.log($('#editableTableDiv').find('input').eq(9).val()); //ty gia
											console.log($('#editableTableDiv').find('input').eq(10).val()); //ten ngoai te
											console.log($('#editableTableDiv').find('input').eq(11).val()); //container
											//console.log($('#editableTableDiv').find('input').eq(12).val()); //tổng tỷ khối
											console.log($('#editableTableDiv').find('input').eq(12).val()); //status
											console.log($('#editableTableDiv').find('input').eq(13).val()); //ngày vận chuyển
											console.log($('#editableTableDiv').find('input').eq(14).val()); //ngày hiệu lực
											console.log($('#editableTableDiv').find('input').eq(15).val()); //ngày hết hiệu lực
											console.log($('#editableTableDiv').find('input').eq(16).val()); //loại hàng hóa
											console.log($('#editableTableDiv').find('input').eq(17).val()); //ngày vc
											console.log($('#editableTableDiv').find('input').eq(18).val()); //dien giải


											//$('#table_FCL tr').each(function(){
												//$(this).find('td').each(function( data ){
													//do your stuff, you can use $(this) to get current cell
													//console.log(data);
												//})
											//})
										};
									}
								});	
							});
							/*
							$(document).on('click', '#editableTableDiv input', function() {
								$("#pageOverlay").hide();
							})
							*/
						} else {	
							document.getElementById("container_table_AIR").classList.add("dis-none");
							// set the table body to the new html code
							document.getElementById("msg_AIR").innerHTML = "Không có kết quả phù hợp!";
						}
					},
					complete: function() {
						//console.log();
					},
					error: function (e) {
					// loi o day
						console.log(e);
					}
				});
			});
		});
	</script>
	
	<script>
		/*------------------------------------CONTINUE-------------------------------------------*/
		function Memvars(a) {
            this.obj = []; //{ Name: [0], DataType: [1], Value: [2], Extend: [3] }
            this.add(a);
        }
        Memvars.prototype = {
            val: function (n, t, v, e) {
                if ($.type(n) == 'undefined') return this.obj;
                var i = this.index(n);
                if ($.type(v) == 'undefined') {
                    if (i != -1)
                        return this.obj[i].Value
                    else
                        return null
                }
                else {
                    if ($.type(e) == 'undefined') e = null;
                    if (t == "D" && v != null) v = $.date(v, "yymmdd");
                    if (i != -1)
                        this.obj[i] = { Name: n, DataType: t, Value: v, Extend: e }
                    else
                        this.obj.push({ Name: n, DataType: t, Value: v, Extend: e })
                    return this;
                }
                return 1;
            },
            index: function (n) {
                for (var i = 0; i < this.obj.length; i++) {
                    if (this.obj[i].Name == n) return i;
                }
                return -1;
            },
            get: function (n) {
                var i = this.index(n);
                if (i != -1)
                    return this.obj[i];
                else
                    return null
            },
            remove: function (n) {
                var i = this.index(n);
                if (i != -1) this.obj.splice(i, 1);
            },
            add: function (a) {
                if (!a) return;
                var m = this;
                if ($.type(a[0]) != 'array') {
                    if (a[1] == 'D' && $.type(a[2]) == 'date')
                        a[2] = $.offsetDate(a[2]);
                    m.val(a[0], a[1], a[2], a[3]);
                }
                else $.each(a, function (i, v) {
                    if (v[1] == 'D' && $.type(a[2]) == 'date')
                        v[2] = $.offsetDate(v[2]);
                    m.val(v[0], v[1], v[2], v[3]);
                });
            },
            push: function (m) {
                var a = m.val();
                for (var i = 0; i < a.length; i++) this.obj.push(a[i]);
                return this;
            }
        };
	</script>
	
	<script>
		const tabs = document.querySelectorAll('[data-role="tab"]'),
			tabContents = document.querySelectorAll(".tab-panel");

		tabs.forEach((tab) => {
			tab.addEventListener("click", () => {
				const target = document.querySelector(tab.dataset.target);

				tabContents.forEach((tc) => {
					tc.classList.remove("is-active");
				});
				target.classList.add("is-active");

				tabs.forEach((t) => {
					t.classList.remove("is-active");
				});
				tab.classList.add("is-active");
			});
		});

	</script>

	<script>
		function dmcong() {
			var m = new Memvars();	
			var p = window.location.href.toString();
			p = p.substring(0, p.indexOf("Main/")) + 'AppService/EService.asmx/' + "GetData";//GetValue			
			var controller = 'dmcong';
			
			$.ajax({
				type: "POST",
				url: p,
				header: '',
				data: JSON.stringify({ controller: controller, oMemvar: m.val() }),
				contentType: "application/json; charset=utf-8",
				dataType: "json",
				timeout: 30000,
				success: function (msg, s) {
					// ket qua o day
					console.log(msg.d);
					for (let item of msg.d) {
						/*Table row*/
						var row = "";
						row += "<option value='"+item.ma_cong+"'>" + item.ten_cong + "</option>";

						// get the current table body html as a string, and append the new row
						var html = document.getElementById("multi-cong").innerHTML + row;

						// set the table body to the new html code
						document.getElementById("multi-cong").innerHTML = html;					
					}	
					document.getElementById('output').innerHTML = location.search;
					$(".chosen-select").chosen();
				},
				complete: function() {
					 
				},
				error: function (e) {
				// loi o day
					console.log(e);
				}
			});			 
		};			
	
		
		// overlay functions
		function openOverlay(id, container){
			//document.getElementById("pageOverlay").style.visibility = "visible";
			//document.getElementById("DIR_FCL_Dir").style.display = "block";
			debugger;
			document.getElementById(id).style.visibility = "visible";
			document.body.style.overflow = "hidden";
		}
		function closeOverlay(id){
			//document.getElementById("pageOverlay").style.visibility = "hidden";
			document.getElementById(id).style.visibility = "hidden";
			document.body.style.overflow = "auto";
			$(".rowEditData").removeClass("selected");
		}
		$(function () {
			$("#cf-FromFCL").datepicker({ 
				autoclose: true, 
				todayHighlight: true
			}).datepicker('update', new Date());
		});
		$(function () {
			$("#cf-ToFCL").datepicker({ 
				autoclose: true, 
				todayHighlight: true
			}).datepicker('update', new Date());
		});
		$(function () {
			$("#cf-FromLCL").datepicker({ 
				autoclose: true, 
				todayHighlight: true
			}).datepicker('update', new Date());
		});
		$(function () {
			$("#cf-ToLCL").datepicker({ 
				autoclose: true, 
				todayHighlight: true
			}).datepicker('update', new Date());
		});
		$(function () {
			$("#cf-FromAIR").datepicker({ 
				autoclose: true, 
				todayHighlight: true
			}).datepicker('update', new Date());
		});
		$(function () {
			$("#cf-ToAIR").datepicker({ 
				autoclose: true, 
				todayHighlight: true
			}).datepicker('update', new Date());
		});
		

		function dragElement(elmnt) {
		  var pos1 = 0, pos2 = 0, pos3 = 0, pos4 = 0;
		  if (document.getElementById(elmnt.id + "header")) {
			// if present, the header is where you move the DIV from:
			document.getElementById(elmnt.id + "header").onmousedown = dragMouseDown;
		  } else {
			// otherwise, move the DIV from anywhere inside the DIV:
			elmnt.onmousedown = dragMouseDown;
		  }

		  function dragMouseDown(e) {
			e = e || window.event;
			e.preventDefault();
			// get the mouse cursor position at startup:
			pos3 = e.clientX;
			pos4 = e.clientY;
			document.onmouseup = closeDragElement;
			// call a function whenever the cursor moves:
			document.onmousemove = elementDrag;
		  }

		  function elementDrag(e) {
			e = e || window.event;
			e.preventDefault();
			// calculate the new cursor position:
			pos1 = pos3 - e.clientX;
			pos2 = pos4 - e.clientY;
			pos3 = e.clientX;
			pos4 = e.clientY;
			// set the element's new position:
			elmnt.style.top = (elmnt.offsetTop - pos2) + "px";
			elmnt.style.left = (elmnt.offsetLeft - pos1) + "px";
		  }

		  function closeDragElement() {
			// stop moving when mouse button is released:
			document.onmouseup = null;
			document.onmousemove = null;
		  }
		}
	</script>
</asp:Content>