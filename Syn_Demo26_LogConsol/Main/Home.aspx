<%@ Page Title="" Language="vb" AutoEventWireup="false" MasterPageFile="~/Main/MasterPageDemo.Master" Inherits="ISWIFT.Sys.Web.APage" %>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentHeader" runat="server">
	<script src="https://cdn.jsdelivr.net/npm/fuse.js@7.0.0"></script>
	<script src="https://cdn.tailwindcss.com"></script>
	<style>
		.search-property-1 .col-md:nth-child(4) .form-group {
			border-left: none;
		}
		.search-property-1 .form-group .form-control {
			padding-left: 0px !important;
		}
		.error {
			border-bottom: 1px solid red !important;
		}

		.error-message {
			color: red;
		}
		
		/*Popup*/
		.popup {
			display: none;
			position: fixed;
			top: 0;
			left: 0;
			width: 100%;
			height: 100%;
			background-color: rgba(0, 0, 0, 0.5);
			z-index: 999;
		}

		.popup-content {
			position: absolute;
			top: 50%;
			left: 50%;
			transform: translate(-50%, -50%);
			background-color: #fff;
			padding: 20px;
			max-width: 80%;
			max-height: 80%;
			width: 400px;
			height: 400px;
			overflow: hidden;
			border-radius: 5px;
		}

		.close {
			position: absolute;
			top: 10px;
			right: 10px;
			cursor: pointer;
		}
		#toastAlert .close {
			position: absolute;
			top: 5px;
			right: 7px;
			cursor: pointer;
		}
		#toastAlert small, #toastAlert .small {
			font-size: 80%;
			font-weight: 400;
			margin-right: 30px;
		}

		.scrollable-list {
			max-height: 100%; /* Adjust this value as needed */
			overflow: hidden;
			margin: 10px 0 15px 0;
		}

		.item-list {
			list-style: none;
			padding: 0;
		}

		#itemsList li {
			margin-bottom: 10px;
		}
		
		ul#containerItemsList {
			list-style-type: none;
			margin: 15px 0;
			padding: 0;
			height: 210px;
			overflow: auto;
		}
		ul#containerItemsList li input {
			margin: 0 10px;
		}
		
		ul#kienItemsList {
			list-style-type: none;
			margin: 15px 0;
			padding: 0;
			height: 210px;
			overflow: auto;
		}
		ul#kienItemsList li input {
			margin: 0 10px;
		}
		
		#popupModalList.modal {
			z-index: 1100 !important;
		}
		#statusErrorsModal.modal {
			z-index: 1099 !important;
		}
		#statusSuccessModal.modal {
			z-index: 1099 !important;
		}
		
		ul#portItemsList {
			list-style-type: none;
			margin: 15px 0;
			padding: 0;
			height: 210px;
			overflow: auto;
		}
		ul#portItemsList li input {
			margin: 0 10px;
		}
		
		#saveBtn {
			float: right;
		}
		
		.item-selected {
			font-weight: bold;
			background-color: #ccc;
		}
		
		.table {
			overflow: auto;
		}
		
		table {
			border-collapse: collapse;
		}
		
		.table th, .table td {
			font-size: 15px;
			padding: 0.2rem 0.5rem;
			border: 1px solid lightgrey;
		}
		
		#ftco-loader-quote.fullscreen {
			padding: 0;
			left: 0;
			top: 0;
			width: 100%;
			height: 100%;
			-webkit-transform: none;
			-ms-transform: none;
			transform: none;
			background-color: #fff;
			border-radius: 0;
			-webkit-box-shadow: none;
			box-shadow: none;
		}
		#ftco-loader-quote {
			position: absolute;
			width: 96px;
			height: 96px;
			left: 50%;
			top: 50%;
			-webkit-transform: translate(-50%, -50%);
			-ms-transform: translate(-50%, -50%);
			transform: translate(-50%, -50%);
			background-color: rgba(255, 255, 255, 0.9);
			-webkit-box-shadow: 0px 24px 64px rgba(0, 0, 0, 0.24);
			box-shadow: 0px 24px 64px rgba(0, 0, 0, 0.24);
			border-radius: 16px;
			opacity: 0;
			visibility: hidden;
			-webkit-transition: opacity .2s ease-out, visibility 0s linear .2s;
			-o-transition: opacity .2s ease-out, visibility 0s linear .2s;
			transition: opacity .2s ease-out, visibility 0s linear .2s;
			z-index: 1000;
		}
		#ftco-loader-quote .circular {
			-webkit-animation: loader-rotate 2s linear infinite;
			animation: loader-rotate 2s linear infinite;
			position: absolute;
			left: calc(50% - 24px);
			top: calc(50% - 24px);
			display: block;
			-webkit-transform: rotate(0deg);
			-ms-transform: rotate(0deg);
			transform: rotate(0deg);
		}
		#ftco-loader-quote.show {
			-webkit-transition: opacity .4s ease-out, visibility 0s linear 0s;
			-o-transition: opacity .4s ease-out, visibility 0s linear 0s;
			transition: opacity .4s ease-out, visibility 0s linear 0s;
			visibility: visible;
			opacity: 1; 
		 }

		#ftco-loader-quote .circular {
			-webkit-animation: loader-rotate 2s linear infinite;
			animation: loader-rotate 2s linear infinite;
			position: absolute;
			left: calc(50% - 24px);
			top: calc(50% - 24px);
			display: block;
			-webkit-transform: rotate(0deg);
			-ms-transform: rotate(0deg);
			transform: rotate(0deg); 
		}

		#ftco-loader-quote .path {
			stroke-dasharray: 1, 200;
			stroke-dashoffset: 0;
			-webkit-animation: loader-dash 1.5s ease-in-out infinite;
			animation: loader-dash 1.5s ease-in-out infinite;
			stroke-linecap: round; 
		}
		section#quoteTableContainer {
			position: relative;
		}
		
		#userInputForm {
			min-height: 500px;
			height: 500px;
			max-height: 720px;
			overflow-y: auto;
			overflow-x: hidden;			
		}
		#userInputForm * {
			font-size: 13px !important;
		}
		
		#btnSearch {
		    border-radius: 5px;
			margin: 0px;
			padding: 0px;
		}
		#btnSearch:hover {
		    border: 1px solid #00918d;
			background: transparent;
			color: #00918d; 
		}
		
		.materail-input {
			border: none;
			background-color: transparent !important;
			border-bottom: 1px solid #ddd;
			border-radius: 0;
			box-shadow: none;
			padding-left: 2px;
			padding-right: 2px;
			font-size: 14px;
			color: #333 !important;
			padding: 0;
			height: 23px !important;
		}

		.materail-input:focus {
			outline: 0;
			box-shadow: none;
			border-color: #66afe9;
			outline: 0;
			-webkit-box-shadow: inset 0 1px 1px rgba(0,0,0,.075), 0 0 8px rgba(102,175,233,.6);
			box-shadow: inset 0 1px 1px rgba(0,0,0,.075), 0 0 8px rgba(102,175,233,.6);
		}
		
		label.control-label {
			margin-bottom: 0;
			display: inline-block;
			font-weight: 400;
			-webkit-touch-callout: none;
			-webkit-user-select: none;
			-khtml-user-select: none;
			-moz-user-select: none;
			-ms-user-select: none;
			user-select: none;
			cursor: default;
			display: inline-block;
			max-width: 100%;
			font-size: 14px;
		}
		
		.control-label {
			white-space: nowrap;
			text-align: left;
			overflow: hidden;
		}
		
		.col-md-25 {
			position: relative;
			width: 100%;
			padding-right: 15px;
			padding-left: 15px; 
		}
		.col-md-40 {
			position: relative;
			width: 100%;
			padding-right: 15px;
			padding-left: 15px; 
		}
		

		/* Tùy chỉnh CSS cho table */
		#shippingTable, #shippingTableDetail {
			width: 100%;
			table-layout: fixed;
		}
		
		table#shippingTableDetail tr, table#shippingTable tr {
			padding: 0;
			margin: 0;
			line-height: 1.6rem;
			font-size: 15px;
			font-weight: 500;
		}

		/* Tùy chỉnh CSS cho ô của table */
		#shippingTable td, #shippingTable th, #shippingTableDetail td, #shippingTableDetail th {
			white-space: nowrap; /* Ngăn chặn từ bị tràn dòng */
			overflow: hidden; /* Ẩn phần vượt ra ngoài khung của ô */
			text-overflow: ellipsis; /* Hiển thị dấu ba chấm (...) cho nội dung tràn ra */
			vertical-align: middle; /* Căn giữa nội dung trong ô */
		}

		/* Kéo và thay đổi kích thước cột */
		#shippingTable th, #shippingTableDetail th {
			position: relative; /* Cho phép sử dụng các thuộc tính tương đối */
			cursor: pointer; /* Đổi con trỏ chuột thành biểu tượng chỉ vào */
		}

		/* Thay đổi kích thước cột */
		#shippingTable th::after, #shippingTableDetail th::after {
			content: ""; /* Thêm nội dung vào phần tử */
			position: absolute; /* Cho phép sử dụng các thuộc tính tương đối */
			top: 0; /* Căn đỉnh của phần tử */
			right: 0; /* Căn phải của phần tử */
			bottom: 0; /* Căn dưới của phần tử */
			width: 10px; /* Độ rộng của phần tử */
			background-color: transparent; /* Màu nền của phần tử */
			z-index: 1; /* Xác định vị trí xếp chồng của phần tử */
		}

		/* Thay đổi kích thước cột khi di chuột vào */
		#shippingTable th:hover::after, #shippingTableDetail th:hover::after {
			background-color: rgba(0, 0, 0, 0.1); /* Màu nền của phần tử khi di chuột vào */
			width: 100%; /* Độ rộng của phần tử khi di chuột vào */
			cursor: col-resize; /* Đổi con trỏ chuột thành biểu tượng chỉ vào */
		}

		/* Thay đổi kích thước cột khi được kéo */
		#shippingTable th:active::after, #shippingTableDetail th:active::after {
			background-color: rgba(0, 0, 0, 0.2); /* Màu nền của phần tử khi được kéo */
		}
		#tableContainer {
			height: 240px;
			overflow: auto;
		}
		.form-group {
			margin-bottom: 0.5rem;
			line-height: 1.5;
		}
		
		#filterOptions {
			display: flex; /* Sử dụng flexbox */
			flex-direction: row; /* Sắp xếp các phần tử theo hàng ngang */
			padding: 5px 0;
		}

		#filterOptions input[type="checkbox"] {
			margin-right: 10px; /* Để lại một khoảng cách giữa các hộp kiểm */
		}

		#filterOptions label {
			margin-right: 20px; /* Để lại một khoảng cách giữa các nhãn */
			margin-bottom: 0px;
		}
		
		#iconTaxCode.icon {
			position: absolute;
			top: 40%;
			right: 5px;
			font-size: 16px;
			-webkit-transform: translateY(-50%);
			-ms-transform: translateY(-50%);
			transform: translateY(-50%);
			color: rgba(0, 0, 0, 0.1);
		}
		#iconTaxCode.icon:hover {
			cursor: pointer;
			color: #333;
		}
		
		.modal-header {
			padding: 0.5rem;
		}
		.modal-footer {
			padding: 0.3rem;
		}
		.left {
			flex: 0 0 33.333%;
			margin-right: 10px;
		}
		.middle {
			flex: 0 0 33.333%;
			margin-right: 10px;
		}
		.right {
			flex: 0 0 33.333%;
		}
		.th-add-row {
			position: relative;
		}
		.btn-add-row {
			position: absolute;
			top: 50%;
			left: 50%;
			transform: translate(-50%, -50%);
			z-index: 1000;
		}
		.modal-footer  > [data-dismiss="modal"] {
			margin-left:5px;
		}
		
		.rwd-table {
			margin: auto;
			min-width: 300px;
			max-width: 100%;
			border-collapse: collapse;
		}

		.rwd-table thead tr:first-child {
			border-top: none;
			background: #00918d;
			color: #fff;
		}

		.rwd-table tr {
			border-top: 1px solid #ddd;
			border-bottom: 1px solid #ddd;
			background-color: #f5f9fc;
		}

		.rwd-table tr:nth-child(odd):not(:first-child) {
			background-color: #ebf3f9;
		}

		.rwd-table th {
			display: none;
		}

		.rwd-table td {
			display: block;
		}

		.rwd-table td:first-child {
			margin-top: .5em;
		}

		.rwd-table td:last-child {
			margin-bottom: .5em;
		}

		.rwd-table td:before {
			content: attr(data-th) ": ";
			font-weight: bold;
			width: 120px;
			display: inline-block;
			color: #000;
		}

		.rwd-table th,
		.rwd-table td {
			text-align: left;
		}

		.rwd-table {
			color: #333;
			border-radius: .4em;
			overflow: hidden;
		}

		.rwd-table tr {
			border-color: #bfbfbf;
		}

		.rwd-table th,
		.rwd-table td {
			padding: .5em 1em;
		}

		/* THE END OF THE IMPORTANT STUFF */

		/* Basic Styling 
		body {
			background: #4B79A1;
			background: -webkit-linear-gradient(to left, #4B79A1 , #283E51);
			background: linear-gradient(to left, #4B79A1 , #283E51);        
		}
		h1.subheading {
			text-align: center;
			font-size: 2.4em;
			color: #f2f2f2;
		}
		.container {
			display: block;
			text-align: center;
		}
		*/
		h3.subheading {
			display: inline-block;
			position: relative;
			text-align: center;
			font-size: 1.5em;
			color: #cecece;
		}
		h3.subheading:before {
			content: "\25C0";
			position: absolute;
			left: -50px;
			-webkit-animation: leftRight 2s linear infinite;
			animation: leftRight 2s linear infinite;
		}
		h3.subheading:after {
			content: "\25b6";
			position: absolute;
			right: -50px;
			-webkit-animation: leftRight 2s linear infinite reverse;
			animation: leftRight 2s linear infinite reverse;
		}
		@-webkit-keyframes leftRight {
			0%    { -webkit-transform: translateX(0)}
			25%   { -webkit-transform: translateX(-10px)}
			75%   { -webkit-transform: translateX(10px)}
			100%  { -webkit-transform: translateX(0)}
		}
		@keyframes leftRight {
			0%    { transform: translateX(0)}
			25%   { transform: translateX(-10px)}
			75%   { transform: translateX(10px)}
			100%  { transform: translateX(0)}
		}

		/*
			Don't look at this last part. It's unnecessary. I was just playing with pixel gradients... Don't judge.
		*/
		/*
		@media screen and (max-width: 601px) {
			.rwd-table tr {
				background-image: -webkit-linear-gradient(left, #428bca 137px, #f5f9fc 1px, #f5f9fc 100%);
				background-image: -moz-linear-gradient(left, #428bca 137px, #f5f9fc 1px, #f5f9fc 100%);
				background-image: -o-linear-gradient(left, #428bca 137px, #f5f9fc 1px, #f5f9fc 100%);
				background-image: -ms-linear-gradient(left, #428bca 137px, #f5f9fc 1px, #f5f9fc 100%);
				background-image: linear-gradient(left, #428bca 137px, #f5f9fc 1px, #f5f9fc 100%);
			}
			.rwd-table tr:nth-child(odd) {
				background-image: -webkit-linear-gradient(left, #428bca 137px, #ebf3f9 1px, #ebf3f9 100%);
				background-image: -moz-linear-gradient(left, #428bca 137px, #ebf3f9 1px, #ebf3f9 100%);
				background-image: -o-linear-gradient(left, #428bca 137px, #ebf3f9 1px, #ebf3f9 100%);
				background-image: -ms-linear-gradient(left, #428bca 137px, #ebf3f9 1px, #ebf3f9 100%);
				background-image: linear-gradient(left, #428bca 137px, #ebf3f9 1px, #ebf3f9 100%);
			}
		}*/
		#dynamicFields {
			padding: 10px;
			border-radius: 10px;
			background-color: #f2f2f27a;
		}
		#dynamicFields input {
			background: none !important;
		}
		#staticFieldsSearch, #staticFieldsQuote {
			padding: 0px 10px;
		}
		#dynamicFields label, #staticFieldsSearch label, #staticFieldsQuote label {
			font-weight: 500;
			color: #13837f;
		}
		@media (max-width: 576px) {
			.minw-100 {
				min-width: 1% !important;
				width: 100% !important;
			}
			.minw-125 {
				min-width: 1% !important;
				width: 100% !important;
			}
			.minw-130 {
				min-width: 1% !important;
				width: 100% !important;
			}
			.minw-140 {
				min-width: 1% !important;
				width: 100% !important;
			}
			.modal-custom {
				height: -webkit-fill-available;
			}
			.search-quote-1 {
				display: block !important;
			}
			.ftco-section-detail {
				padding: 1.5em 0;
			}
			.rwd-table td:before {
				content: attr(data-th) ": ";
				font-weight: bold;
				width: 120px !important;
				display: inline-block !important;
				color: #000;
				text-overflow: ellipsis;
				overflow: hidden;
				white-space: nowrap;
			}
			#popupModalList .modal-dialog {
				top: 0;
				left: 0;
				transform: translate(0%, 0%);
				margin: 0 0 auto;
				height: 100%;
			}
			#popupModalDetail .modal-dialog {
				top: 0;
				left: 0;
				transform: translate(0%, 0%);
				margin: 0 0 auto;
				height: 100%;
			}
			table th {
				min-width: 100px;
				width: 100px;
			}
		}
		@media screen and (max-width: 601px) {
			.rwd-table tr:nth-child(2) {
				border-top: none;
			}
			.rwd-table td:before {
				content: attr(data-th) ": ";
				font-weight: bold;
				width: 120px !important;
				display: inline-block !important;
				color: #000;
				text-overflow: ellipsis;
				overflow: hidden;
				white-space: nowrap;
			}
			#popupModalList .modal-dialog {
				top: 0;
				left: 0;
				transform: translate(0%, 0%);
				margin: 0 0 auto;
				height: 100%;
			}
			#popupModalDetail .modal-dialog {
				top: 0;
				left: 0;
				transform: translate(0%, 0%);
				margin: 0 0 auto;
				height: 100%;
			}
			table th {
				min-width: 100px;
				width: 100px;
			}
		}
		@media screen and (min-width: 600px) {
			.rwd-table tr:hover:not(:first-child) {
				background-color: #d8e7f3;
			}
			.rwd-table td:before {
				display: none;
			}
			.rwd-table th,
			.rwd-table td {
				display: table-cell;
				padding: .25em .5em;
			}
			.rwd-table th:first-child,
			.rwd-table td:first-child {
				padding-left: 0;
			}
			.rwd-table th:last-child,
			.rwd-table td:last-child {
				padding-right: 0;
			}
			.rwd-table th,
			.rwd-table td {
				padding: 0.75rem 0.25rem !important;
				text-align: left !important;
			}
			.ftco-section-detail {
				padding: 1.5em 0;
			}
		}

		@media (min-width: 768px) {
			.col-md-25 {
				-webkit-box-flex: 0;
				-ms-flex: 0 0 20%;
				flex: 0 0 20%;
				max-width: 20%;
			}
			.col-md-40 {
				-webkit-box-flex: 0;
				-ms-flex: 0 0 40%;
				flex: 0 0 40%;
				max-width: 40%;
			}
			.modal-custom {
				height: -webkit-fill-available;
			}
			.search-quote-1 {
				display: block;
			}
			.rwd-table th,
			.rwd-table td {
				text-align: left !important;
			}
			.ftco-section-detail {
				padding: 1.5em 0;
			}
			table th {
				min-width: 100px;
				width: 100px;
			}
		}
		@media (max-width: 768px) { 
			.w-50 {
				min-width: 1% !important;
				width: 100% !important;
			}
			.minw-100 {
				min-width: 1% !important;
				width: 100% !important;
			}
			.minw-125 {
				min-width: 1% !important;
				width: 100% !important;
			}
			.minw-130 {
				min-width: 1% !important;
				width: 100% !important;
			}
			.minw-140 {
				min-width: 1% !important;
				width: 100% !important;
			}			
			.modal-custom {
				height: -webkit-fill-available;
			}
			.search-quote-1 {
				display: block !important;
			}
			.rwd-table th,
			.rwd-table td {
				text-align: left !important;
			}
			.ftco-section-detail {
				padding: 1.5em 0;
			}
			#popupModalList .modal-dialog {
				top: 0;
				left: 0;
				transform: translate(0%, 0%);
				margin: 0 0 auto;
				height: 100%;
			}
			#popupModalDetail .modal-dialog {
				top: 0;
				left: 0;
				transform: translate(0%, 0%);
				margin: 0 0 auto;
				height: 100%;
			}
			table th {
				min-width: 100px;
				width: 100px;
			}
		}
		@media (max-width: 992px) {
			.w-50 {
				min-width: 1% !important;
				width: 100% !important;
			}
			.minw-100 {
				min-width: 1% !important;
				width: 100% !important;
			}
			.minw-125 {
				min-width: 1% !important;
				width: 100% !important;
			}
			.minw-130 {
				min-width: 1% !important;
				width: 100% !important;
			}
			.minw-140 {
				min-width: 1% !important;
				width: 100% !important;
			}
			.modal-custom {
				height: -webkit-fill-available;
			}
			#popupModalList .modal-dialog {
				top: 0;
				left: 0;
				transform: translate(0%, 0%);
				margin: 0 0 auto;
				bottom: 0;
				height: 100%;
			}
			.ftco-section-detail {
				padding: 1.5em 0;
			}
			.modal-content {
				height: auto;
				min-height: 100%;
			}
			.modal {
				top: 0 !important;
				left: 0 !important;
				left: 0 !important;
				right: 0 !important;
			}
		}
		@media (min-width: 1200px) {
			.w-50 {
				width: 50% !important;
			}
			.minw-100 {
				min-width: 100px !important;
			}
			.minw-125 {
				min-width: 125px !important;
			}
			.minw-130 {
				min-width: 130px !important;
			}
			.minw-140 {
				min-width: 140px !important;
			}
			.modal-custom {
				height: auto;
			}
			.search-quote-1 {
				display: flex !important;
			}
			#popupModalDetail .modal-dialog {
				top: 50%;
				left: 50%;
				transform: translate(-50%, -50%);
				margin: 0 0 auto;
				height: 100%;
			}
			.ftco-section-detail {
				padding: 1.5em 0;
			}
		}
		.ftco-section-detail {
			padding: 1.5em 0;
		}
		.modal-custom {
			height: auto;
		}
		.search-quote-1 {
			display: flex;
		}
		
		.field-warning {
			color: red !important;
		}
		#filterOptions label {
			color: #00918d;
			font-weight: 500;
		}
		.red h3 {
            color: red;
        }

        .blue h3 {
            color: blue;
        }

        .green h3 {
            color: green;
        }
		.selected {
			background-color: #f0f0f0; /* Màu nền */
			font-weight: bold; /* In đậm văn bản */
		}
		.search-property-1 .form-group .icon {
			left: calc(100% - 30px) !important;
		}
		
		/*the container must be positioned relative:*/
		.autocomplete {
			position: relative;
			display: inline-block;
		}

		.autocomplete-items {
			position: absolute;
			border: 1px solid #d4d4d4;
			border-bottom: none;
			border-top: none;
			z-index: 99;
			/*position the autocomplete items to be the same width as the container:*/
			top: 100%;
			left: 0;
			right: 0;
			overflow: auto;
			height: auto;
			max-height: 300px;
		}

		.autocomplete-items div {
			padding: 10px;
			cursor: pointer;
			background-color: #fff; 
			border-bottom: 1px solid #d4d4d4; 
		}

		/*when hovering an item:*/
		.autocomplete-items div:hover {
			background-color: #e9e9e9; 
		}

		/*when navigating through the items using the arrow keys:*/
		.autocomplete-active {
			background-color: DodgerBlue !important; 
			color: #ffffff; 
		}			

		.noselect {
			-webkit-touch-callout: none;
			-webkit-user-select: none;
			 -khtml-user-select: none;
			   -moz-user-select: none;
				-ms-user-select: none;
					user-select: none;
		}

		.multiselect {
			width: 170px;
			font-size: 15px;
			padding-bottom: 4px;
			border-radius: 3px;
			border: 1px solid rgba(0, 0, 0, 0.1);
			transition: 0.2s;
			outline: none;
		}

		.multiselect:hover {
			border: 1px solid rgba(0, 0, 0, 0.3);
		}

		.multiselect.active {
			border-bottom-left-radius: 0px;
			border-bottom-right-radius: 0px;
			border-bottom: 1px solid transparent;
		}

		.multiselect > .title {
			cursor: pointer;
			height: 24px;
		}

		.multiselect > .title > .text {
			max-width: calc(100% - 40px);
			max-height: 25px;
			display: block;
			float: left;
			overflow: hidden;
			line-height: 1.3em;
		}

		.multiselect > .title > .expand-icon,
		.multiselect > .title > .close-icon {
			float: right;
			border-radius: 30%;
			padding: 0 4px;
			border: 1px solid rgba(0, 0, 0, 0.1);
			font-weight: 700;
			transition: 0.2s;
			display: none;
			height: 20px;
			line-height: 1.3;
		}

		.multiselect.selection > .title > .expand-icon {
			display: none;
		}

		.multiselect > .title > .expand-icon,
		.multiselect.selection > .title > .close-icon {
			display: block;
		}

		.multiselect > .title > .close-icon:hover {
			border: 1px solid rgba(0, 0, 0, 0.3);
			background: rgb(203, 32, 32);
			color: #fff;
		}

		.multiselect > .container {
			max-height: 200px;
			overflow: auto;
			margin-top: 4px;
			margin-left: -1px;
			width: calc(100% - 65px);
			transition: 0.2s;
			position: absolute;
			z-index: 99;
			background: #fff;
		}

		.multiselect.active > .container {
			border: 1px solid rgba(0, 0, 0, 0.1);
			border-bottom-left-radius: 3px;
			border-bottom-right-radius: 3px;
			border-top: 0;
		}

		.multiselect:hover > .container {
			border-top-color: rgba(0, 0, 0, 0.3);
		}

		.multiselect.active:hover > .container {
			border-color: rgba(0, 0, 0, 0.3);
		}

		.multiselect > .container > option {
			display: none;
			padding: 5px;
			cursor: pointer;
			transition: 0.2s;
			border-top: 1px solid transparent;
			border-bottom: 1px solid transparent;
		}

		.multiselect > .container > option.selected {
			background: rgb(122, 175, 233);
			border-top: 1px solid rgba(0, 0, 0, 0.1);
			border-bottom: 1px solid rgba(0, 0, 0, 0.1);
			color: #fff;
		}

		.multiselect > .container > option:hover {
			background: rgba(0, 0, 0, 0.1);
			color: #000;
		}

		.multiselect.active > .container > option {
			display: block;
		}	

		.btn-primary, .btn-primary:hover, .btn-info, .btn-info:hover, .btn-success, .btn-success:hover, .btn-warning, .btn-warning:hover, .btn-danger, .btn-danger:hover, .btn-inverse, .btn-inverse:hover {
			color: #fff;
		}

		.btn:active {
			position: relative;
			top: 3px;
			border: none;
		}
		input[type="date"] {
			display:block;
			position:relative;
			padding:1rem 3.5rem 1rem 0.75rem;

			font-size:1rem;
			font-family:monospace;

			border:1px solid #8292a2;
			border-radius:0.25rem;
			background:
			white
			url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' width='20' height='22' viewBox='0 0 20 22'%3E%3Cg fill='none' fill-rule='evenodd' stroke='%23688EBB' stroke-linecap='round' stroke-linejoin='round' stroke-width='2' transform='translate(1 1)'%3E%3Crect width='18' height='18' y='2' rx='2'/%3E%3Cpath d='M13 0L13 4M5 0L5 4M0 8L18 8'/%3E%3C/g%3E%3C/svg%3E")
			right 1rem
			center
			no-repeat;

			cursor:pointer;
		}
		input[type="date"]:focus {
			outline:none;
			border-color:#3acfff;
			box-shadow:0 0 0 0.25rem rgba(0, 120, 250, 0.1);
		}

		::-webkit-datetime-edit {}
		::-webkit-datetime-edit-fields-wrapper {}
		::-webkit-datetime-edit-month-field:hover,
		::-webkit-datetime-edit-day-field:hover,
		::-webkit-datetime-edit-year-field:hover {
			background:rgba(0, 120, 250, 0.1);
		}
		::-webkit-datetime-edit-text {
			opacity:0;
		}
		::-webkit-clear-button,
		::-webkit-inner-spin-button {
			display:none;
		}
		::-webkit-calendar-picker-indicator {
			position:absolute;
			width:2.5rem;
			height:100%;
			top:0;
			right:0;
			bottom:0;

			opacity:0;
			cursor:pointer;

			color:rgba(0, 120, 250, 1);
			background:rgba(0, 120, 250, 1);

		}

		input[type="date"]:hover::-webkit-calendar-picker-indicator { opacity:0.05; }
		input[type="date"]:hover::-webkit-calendar-picker-indicator:hover { opacity:0.15; }
		
		.collapse {
			visibility: visible !important;
		}
	</style>

</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentBody" runat="server">


<script src="https://cdn.jsdelivr.net/npm/@popperjs/core@2.5.4/dist/umd/popper.min.js"></script>


<div aria-live="polite" aria-atomic="true" style="position: relative;">
	<div style="position: fixed; top: 100px; right: 20px; z-index: 2000; min-width: 250px;">
		<div class="toast" role="alert" aria-live="assertive" aria-atomic="true" data-autohide="true" data-delay="10000" id="toastAlert">
			<div class="toast-header">
				<strong class="mr-auto">Notification</strong>
				<small>Just now</small>
				<button type="button" class="ml-2 mb-1 close" data-dismiss="toast" aria-label="Close">
					<span aria-hidden="true">&times;</span>
				</button>
			</div>
			<div class="toast-body" id="toastAlertText"></div>
		</div>
	</div>
</div>

<div class="modal fade" id="statusErrorsModal" tabindex="-1" role="dialog" data-bs-backdrop="static" data-bs-keyboard="false">
	<div class="modal-dialog modal-dialog-centered modal-sm" role="document">
		<div class="modal-content">
			<div class="modal-body text-center p-lg-4">
				<svg version="1.1" xmlns="http://www.w3.org/2000/svg" viewBox="0 0 130.2 130.2">
					<circle class="path circle" fill="none" stroke="#db3646" stroke-width="6" stroke-miterlimit="10" cx="65.1" cy="65.1" r="62.1" />
					<line class="path line" fill="none" stroke="#db3646" stroke-width="6" stroke-linecap="round" stroke-miterlimit="10" x1="34.4" y1="37.9" x2="95.8" y2="92.3" />
					<line class="path line" fill="none" stroke="#db3646" stroke-width="6" stroke-linecap="round" stroke-miterlimit="10" x1="95.8" y1="38" X2="34.4" y2="92.2" />
				</svg>
				<h4 class="text-danger mt-3">Notification!</h4>
				<p class="mt-3" id="txtErrorsModal">This email is already registered, please login.</p>
				<button type="button" class="btn btn-sm mt-3 btn-danger" data-bs-dismiss="modal" onclick="cleanField('statusErrorsModal');">Confirm</button>
			</div>
		</div>
	</div>
</div>
<div class="modal fade" id="statusSuccessModal" tabindex="-1" role="dialog" data-bs-backdrop="static" data-bs-keyboard="false">
	<div class="modal-dialog modal-dialog-centered modal-sm" role="document">
		<div class="modal-content">
			<div class="modal-body text-center p-lg-4">
				<svg version="1.1" xmlns="http://www.w3.org/2000/svg" viewBox="0 0 130.2 130.2">
					<circle class="path circle" fill="none" stroke="#198754" stroke-width="6" stroke-miterlimit="10" cx="65.1" cy="65.1" r="62.1" />
					<polyline class="path check" fill="none" stroke="#198754" stroke-width="6" stroke-linecap="round" stroke-miterlimit="10" points="100.2,40.2 51.5,88.8 29.8,67.5 " />
				</svg>
				<h4 class="text-success mt-3">Notification!</h4>
				<p class="mt-3" id="txtSuccessModal">You have successfully registered and logged in.</p>
				<button type="button" class="btn btn-sm mt-3 btn-success" data-bs-dismiss="modal" onclick="cleanField('statusSuccessModal');">Confirm</button>
			</div>
		</div>
	</div>
</div>


<div class="hero-wrap js-fullheight" style="background-image: url('/Template/images/bg_5.jpg');">
	<div class="overlay"></div>
	<div class="container">
		<div class="row no-gutters slider-text js-fullheight align-items-center" data-scrollax-parent="true">
			<div class="col-md-7 ftco-animate">
				<span class="subheading">Welcome to</span>
				<h1 class="mb-4">WINWAYLOG</h1>
				<p class="caps">We always encourage and promote creativity in learning, using new technology in work</p>
			</div>
			<a href="https://www.youtube.com/watch?v=V81GNM5lb8o" class="icon-video popup-vimeo d-flex align-items-center justify-content-center mb-4" style="display: none !important;">
				<span class="fa fa-play"></span>
			</a>
		</div>
	</div>
</div>	


<!-- Popup Modal -->
<div class="modal fade" id="popupModalList" tabindex="-1" role="dialog" aria-labelledby="popupModalListLabel" aria-hidden="true" data-draggable="true">
	<div class="modal-dialog modal-lg modal-custom" role="document">
		<div class="modal-content" id="modalContentList">
			<div class="modal-header">
				<h5 class="modal-title" id="popupModalListLabel">Selection list</h5>
				<button type="button" class="close" data-dismiss="modal" aria-label="Close">
					<span aria-hidden="true">&times;</span>
				</button>
			</div>
			<div class="modal-body">
				<div id="portListUl" class="scrollable-list search-property-1 m-0">
					<form id="filtersPort" class="max-w-3xl mx-auto flex justify-center p-2">
						<div class="grid sm:grid-cols-3 sm:grid-rows-1 grid-rows-3 gap-4 w-full sm:w-auto">
							<input type="text" name="keyword-port" class="border p-2 focus:outline-none" placeholder="Search by keyword...">
							<select name="type-port" id="typePort" class="border p-2 focus:outline-none w-100">
								<option value="" selected>Choose Type</option>
							</select>
							<button class="bg-indigo-700 text-white px-4 py-2 font-semibold focus:outline-none">Search</button>
						</div>
					</form>
					<div class="wrapper-port max-w-3xl mx-auto px-4" id="portItemsList"></div>
					<div class="pagination-port flex justify-center my-2"></div>				
				</div>
				<div id="containerListUl" class="scrollable-list search-property-1 m-0">
					<form id="filtersContainer" class="max-w-3xl mx-auto flex justify-center p-2">
						<div class="grid sm:grid-cols-3 sm:grid-rows-1 grid-rows-3 gap-4 w-full sm:w-auto">
							<input type="text" name="keyword-container" class="border p-2 focus:outline-none" placeholder="Search by keyword...">
							<select name="type-container" id="typeContainer" class="border p-2 focus:outline-none w-100">
								<option value="" selected>Choose Type</option>
							</select>
							<button class="bg-indigo-700 text-white px-4 py-2 font-semibold focus:outline-none">Search</button>
						</div>
					</form>
					<div class="wrapper-container max-w-3xl mx-auto px-4" id="containerItemsList"></div>
					<div class="pagination-container flex justify-center my-2"></div>						
				</div>
				<div id="kienListUl" class="scrollable-list search-property-1 m-0">
					<form id="filtersKien" class="max-w-3xl mx-auto flex justify-center p-2">
						<div class="grid sm:grid-cols-3 sm:grid-rows-1 grid-rows-3 gap-4 w-full sm:w-auto">
							<input type="text" name="keyword-kien" class="border p-2 focus:outline-none" placeholder="Search by keyword...">
							<select name="type-kien" id="typeKien" class="border p-2 focus:outline-none w-100">
								<option value="" selected>Choose Type</option>
							</select>
							<button class="bg-indigo-700 text-white px-4 py-2 font-semibold focus:outline-none">Search</button>
						</div>
					</form>
					<div class="wrapper-kien max-w-3xl mx-auto px-4" id="kienItemsList"></div>
					<div class="pagination-kien flex justify-center my-2"></div>											
				</div>
			</div>
			<div class="modal-footer">
				<button type="button" class="btn btn-secondary" data-dismiss="modal">Close</button>
				<button id="portGoSaveBtn" class="btn btn-info" onclick="setDataInPopup('GO', '', '')">Select</button>
				<button id="portArriveSaveBtn" class="btn btn-info" onclick="setDataInPopup('ARRIVE', '', '')">Select</button>
				<button id="containerSaveBtn" class="btn btn-info" onclick="setDataInPopup('CONTAINER', '', '')">Select</button>
				<button id="kienSaveBtn" class="btn btn-info">Select</button>
			</div>
		</div>
	</div>
</div>
<script>
	var wrapperPort = document.querySelector(".wrapper-port");
	var wrapperContainer = document.querySelector(".wrapper-container");
	var wrapperKien = document.querySelector(".wrapper-kien");
	var paginationPort = document.querySelector(".pagination-port");
	var paginationContainer = document.querySelector(".pagination-container");
	var paginationKien = document.querySelector(".pagination-kien");
	let currPagePort = 1;
	let currPageContainer = 1;
	let currPageKien = 1;

	function paginate(totalItems, currentPage = 1, pageSize = 5, maxPages = 3) {
		let totalPages = Math.ceil(totalItems / pageSize);
		if (currentPage < 1) {
			currentPage = 1;
		} else if (currentPage > totalPages) {
			currentPage = totalPages;
		}

		let startPage, endPage;
		if (totalPages <= maxPages) {
			startPage = 1;
			endPage = totalPages;
		} else {
			let maxPagesBeforeCurrentPage = Math.floor(maxPages / 2);
			let maxPagesAfterCurrentPage = Math.ceil(maxPages / 2) - 1;
			if (currentPage <= maxPagesBeforeCurrentPage) {
				startPage = 1;
				endPage = maxPages;
			} else if (currentPage + maxPagesAfterCurrentPage >= totalPages) {
				startPage = totalPages - maxPages + 1;
				endPage = totalPages;
			} else {
				startPage = currentPage - maxPagesBeforeCurrentPage;
				endPage = currentPage + maxPagesAfterCurrentPage;
			}
		}

		let startIndex = (currentPage - 1) * pageSize;
		let endIndex = Math.min(startIndex + pageSize - 1, totalItems - 1);

		let pages = Array.from(Array(endPage + 1 - startPage).keys()).map(
			(i) => startPage + i
		);

		return {
			totalItems: totalItems,
			currentPage: currentPage,
			pageSize: pageSize,
			totalPages: totalPages,
			startPage: startPage,
			endPage: endPage,
			startIndex: startIndex,
			endIndex: endIndex,
			pages: pages
		};
	}

	function setHTML(items, name) {
		if (name === "PORT") {
			wrapperPort.innerHTML = "";
			paginationPort.innerHTML = "";
			var {
				totalItems,
				currentPage,
				pageSize,
				totalPages,
				startPage,
				endPage,
				startIndex,
				endIndex,
				pages
			} = paginate(items.length, currPagePort, 5, 3);

			var nav = document.createElement("nav");
			nav.classList.add(
				...[
				  "relative",
				  "z-0",
				  "inline-flex",
				  "rounded-md",
				  "shadow-sm",
				  "-space-x-px"
				]
			);

			let paginationHTML = "";
			paginationHTML += '<button ' + (currentPage === 1 && "disabled") + ' class="' + (currentPage === 1 ? "cursor-not-allowed" : "prev-port") + ' relative inline-flex items-center px-2 py-2 rounded-l-md border border-gray-300 bg-white text-sm font-medium text-gray-500 hover:bg-gray-50"><i class="fa fa-chevron-left" aria-hidden="true"></i></button>';

			pages.forEach((page) => {
				if (currentPage === page) {
					paginationHTML += '<button class="z-10 bg-indigo-50 border-indigo-500 text-indigo-600 relative inline-flex items-center px-4 py-2 border text-sm font-medium" page="' + page + '" ' + (currentPage === page && "disabled") + ' >' + page + '</button>';
				} else {
					paginationHTML += '<button class="page-port bg-white border-gray-300 text-gray-500 hover:bg-gray-50 relative inline-flex items-center px-4 py-2 border text-sm font-medium" page="' + page + '" ' + (currentPage === page && "disabled") + ' >' + page + '</button>';
				}
			});

			paginationHTML += '<button ' + (currentPage === endPage && "disabled") + ' class="' + (currentPage === endPage ? "cursor-not-allowed" : "next-port") + ' relative inline-flex items-center px-2 py-2 rounded-r-md border border-gray-300 bg-white text-sm font-medium text-gray-500 hover:bg-gray-50"><i class="fa fa-chevron-right" aria-hidden="true"></i></button>';

			nav.innerHTML = paginationHTML;
			paginationPort.append(nav);

			var start = (currentPage - 1) * pageSize, end = currentPage * pageSize;
			items.slice(start, end).forEach((el) => {
				wrapperPort.append(el);
			});
		} else if (name === "CONTAINER") {
			wrapperContainer.innerHTML = "";
			paginationContainer.innerHTML = "";
			var {
				totalItems,
				currentPage,
				pageSize,
				totalPages,
				startPage,
				endPage,
				startIndex,
				endIndex,
				pages
			} = paginate(items.length, currPageContainer, 5, 3);

			var nav = document.createElement("nav");
			nav.classList.add(
				...[
				  "relative",
				  "z-0",
				  "inline-flex",
				  "rounded-md",
				  "shadow-sm",
				  "-space-x-px"
				]
			);

			let paginationHTML = "";
			paginationHTML += '<button ' + (currentPage === 1 && "disabled") + ' class="' + (currentPage === 1 ? "cursor-not-allowed" : "prev-container") + ' relative inline-flex items-center px-2 py-2 rounded-l-md border border-gray-300 bg-white text-sm font-medium text-gray-500 hover:bg-gray-50"><i class="fa fa-chevron-left" aria-hidden="true"></i></button>';

			pages.forEach((page) => {
				if (currentPage === page) {
					paginationHTML += '<button class="z-10 bg-indigo-50 border-indigo-500 text-indigo-600 relative inline-flex items-center px-4 py-2 border text-sm font-medium" page="' + page + '" ' + (currentPage === page && "disabled") + ' >' + page + '</button>';
				} else {
					paginationHTML += '<button class="page-container bg-white border-gray-300 text-gray-500 hover:bg-gray-50 relative inline-flex items-center px-4 py-2 border text-sm font-medium" page="' + page + '" ' + (currentPage === page && "disabled") + ' >' + page + '</button>';
				}
			});

			paginationHTML += '<button ' + (currentPage === endPage && "disabled") + ' class="' + (currentPage === endPage ? "cursor-not-allowed" : "next-container") + ' relative inline-flex items-center px-2 py-2 rounded-r-md border border-gray-300 bg-white text-sm font-medium text-gray-500 hover:bg-gray-50"><i class="fa fa-chevron-right" aria-hidden="true"></i></button>';

			nav.innerHTML = paginationHTML;
			paginationContainer.append(nav);

			var start = (currentPage - 1) * pageSize, end = currentPage * pageSize;
			items.slice(start, end).forEach((el) => {
				wrapperContainer.append(el);
			});
		} else if (name === "KIEN") {
			wrapperKien.innerHTML = "";
			paginationKien.innerHTML = "";
			var {
				totalItems,
				currentPage,
				pageSize,
				totalPages,
				startPage,
				endPage,
				startIndex,
				endIndex,
				pages
			} = paginate(items.length, currPageKien, 5, 3);

			var nav = document.createElement("nav");
			nav.classList.add(
				...[
				  "relative",
				  "z-0",
				  "inline-flex",
				  "rounded-md",
				  "shadow-sm",
				  "-space-x-px"
				]
			);

			let paginationHTML = "";
			paginationHTML += '<button ' + (currentPage === 1 && "disabled") + ' class="' + (currentPage === 1 ? "cursor-not-allowed" : "prev-kien") + ' relative inline-flex items-center px-2 py-2 rounded-l-md border border-gray-300 bg-white text-sm font-medium text-gray-500 hover:bg-gray-50"><i class="fa fa-chevron-left" aria-hidden="true"></i></button>';

			pages.forEach((page) => {
				if (currentPage === page) {
					paginationHTML += '<button class="z-10 bg-indigo-50 border-indigo-500 text-indigo-600 relative inline-flex items-center px-4 py-2 border text-sm font-medium" page="' + page + '" ' + (currentPage === page && "disabled") + ' >' + page + '</button>';
				} else {
					paginationHTML += '<button class="page-kien bg-white border-gray-300 text-gray-500 hover:bg-gray-50 relative inline-flex items-center px-4 py-2 border text-sm font-medium" page="' + page + '" ' + (currentPage === page && "disabled") + ' >' + page + '</button>';
				}
			});

			paginationHTML += '<button ' + (currentPage === endPage && "disabled") + ' class="' + (currentPage === endPage ? "cursor-not-allowed" : "next-kien") + ' relative inline-flex items-center px-2 py-2 rounded-r-md border border-gray-300 bg-white text-sm font-medium text-gray-500 hover:bg-gray-50"><i class="fa fa-chevron-right" aria-hidden="true"></i></button>';

			nav.innerHTML = paginationHTML;
			paginationKien.append(nav);

			var start = (currentPage - 1) * pageSize, end = currentPage * pageSize;
			items.slice(start, end).forEach((el) => {
				wrapperKien.append(el);
			});
		} else {}
	}
	
	/*
	//sorting
	items.sort((a, b) => {
		const textA = a.querySelector('.title').textContent.trim();
		const textB = b.querySelector('.title').textContent.trim();
		return document.querySelector(".sort").value === 'asc' ? textA.localeCompare(textB) : textB.localeCompare(textA);
	});
	*/
	
	function removeDiacritics(str) {
		return str.normalize("NFD").replace(/[\u0300-\u036f]/g, "");
	}
	function autocomplete(inp, arr) {
		var currentFocus;
		var previousValue = "";
		var searchTimeout;

		inp.addEventListener("input", function(e) {
			var val = removeDiacritics(this.value).toUpperCase(); // Chuyển đổi giá trị tìm kiếm thành chữ hoa và không dấu
			closeAllLists();
			if (val !== previousValue) {
				previousValue = val;
				clearTimeout(searchTimeout);
				searchTimeout = setTimeout(function() {
					currentFocus = -1;
					var a = document.createElement("DIV");
					a.setAttribute("id", inp.id + "autocomplete-list");
					a.setAttribute("class", "autocomplete-items");
					inp.parentNode.appendChild(a);
					
					for (var i = 0; i < arr.length; i++) {
						var pos_ma_kho = removeDiacritics(arr[i].ma_kho).toUpperCase().indexOf(val);
						var pos_ten_kho = removeDiacritics(arr[i].ten_kho).toUpperCase().indexOf(val);
						if (pos_ma_kho > -1 || pos_ten_kho > -1) {
							var b = document.createElement("DIV");
							if (pos_ma_kho > -1) {
								b.innerHTML += arr[i].ten_kho + " [" + arr[i].ma_kho + "]";
								if (pos_ten_kho > -1) {
									b.innerHTML += " - ";
								}
							}
							if (pos_ten_kho > -1) {
								b.innerHTML += arr[i].ten_kho + " [" + arr[i].ma_kho + "]";
							}
							b.innerHTML += "<input type='hidden' value='" + arr[i].ma_kho + "'>";
							
							b.addEventListener("click", function(e) {
								inp.value = this.getElementsByTagName("input")[0].value;
								closeAllLists();
							});
							a.appendChild(b);
						}
					}
				}, 500); // Thời gian chờ trước khi thực hiện tìm kiếm (300 milliseconds)
			}
		});

		inp.addEventListener("keydown", function(e) {
			var x = document.getElementById(inp.id + "autocomplete-list");
			if (x) x = x.getElementsByTagName("div");
			if (e.keyCode == 40) {
				currentFocus++;
				addActive(x);
			} else if (e.keyCode == 38) { 
				currentFocus--;
				addActive(x);
			} else if (e.keyCode == 13) {
				e.preventDefault();
				if (currentFocus > -1) {
					if (x) x[currentFocus].click();
				}
			}
		});

		function addActive(x) {
			if (!x) return false;
			removeActive(x);
			if (currentFocus >= x.length) currentFocus = 0;
			if (currentFocus < 0) currentFocus = (x.length - 1);
			x[currentFocus].classList.add("autocomplete-active");
		}

		function removeActive(x) {
			for (var i = 0; i < x.length; i++) {
				x[i].classList.remove("autocomplete-active");
			}
		}

		function closeAllLists(elmnt) {
			var x = document.getElementsByClassName("autocomplete-items");
			for (var i = 0; i < x.length; i++) {
				if (elmnt != x[i] && elmnt != inp) {
					x[i].parentNode.removeChild(x[i]);
				}
			}
		}

		document.addEventListener("click", function (e) {
			if (e.target != inp) {
				closeAllLists(e.target);
				previousValue = inp.value;
			}
		});

		inp.addEventListener("focus", function(e) {
			previousValue = inp.value;
		});
	}


	// Created by @conmarap.

	Array.prototype.search = function (elem) {
		for (var i = 0; i < this.length; i++) {
			if (this[i] == elem) return i;
		}

		return -1;
	};

	var Multiselect = function (selector) {
		if (!$(selector)) {
			console.error("ERROR: Element %s does not exist.", selector);
			return;
		}

		this.selector = selector;
		this.selections = [];

		(function (that) {
			that.events();
		})(this);
	};

	Multiselect.prototype = {
		open: function (that) {
			var target = $(that).parent().attr("data-target");

			// If we are not keeping track of this one's entries, then
			// start doing so.
			if (!this.selections) {
				this.selections = [];
			}

			$(this.selector + ".multiselect").toggleClass("active");
		},

		close: function () {
			$(this.selector + ".multiselect").removeClass("active");
		},

		events: function () {
			var that = this;

			$(document).on("click", that.selector + ".multiselect > .title",
				function (e) {
					if (e.target.className.indexOf("close-icon") < 0) {
						that.open();
					}
				}
			);

			$(document).on("click", that.selector + ".multiselect option",
				function (e) {
					var selection = $(this).attr("value");
					var target = $(this).parent().parent().attr("data-target");

					var io = that.selections.search(selection);

					if (io < 0) that.selections.push(selection);
					else that.selections.splice(io, 1);

					that.selectionStatus();
					that.setSelectionsString();
				}
			);

			$(document).on("click", that.selector + ".multiselect > .title > .close-icon",
				function (e) {
					that.clearSelections();
				}
			);

			$(document).click(function (e) {
				if (e.target.className.indexOf("title") < 0) {
					if (e.target.className.indexOf("text") < 0) {
						if (e.target.className.indexOf("-icon") < 0) {
							if (e.target.className.indexOf("selected") < 0 || e.target.localName != "option") {
								that.close();
							}
						}
					}
				}
			});
		},

		selectionStatus: function () {
			var obj = $(this.selector + ".multiselect");

			if (this.selections.length) obj.addClass("selection");
			else obj.removeClass("selection");
		},

		clearSelections: function () {
			this.selections = [];
			this.selectionStatus();
			this.setSelectionsString();
		},

		getSelections: function () {
			return this.selections;
		},

		setSelectionsString: function () {
			var selects = this.getSelectionsString().split(", ");
			$(this.selector + ".multiselect > .title").attr("title", selects);
			
			console.log(selects);
			document.getElementById("checkContainerList").value = selects;

			var opts = $(this.selector + ".multiselect option");

			if (selects.length > 6) {
				var _selects = this.getSelectionsString().split(", ");
				_selects = _selects.splice(0, 6);
				$(this.selector + ".multiselect > .title > .text").text(
					_selects + " [...]"
				);
			} else {
				$(this.selector + ".multiselect > .title > .text").text(selects);
			}

			for (var i = 0; i < opts.length; i++) {
				$(opts[i]).removeClass("selected");
			}

			for (var j = 0; j < selects.length; j++) {
				var select = selects[j];

				for (var i = 0; i < opts.length; i++) {
					if ($(opts[i]).attr("value") == select) {
						$(opts[i]).addClass("selected");
						break;
					}
				}
			}
		},

		getSelectionsString: function () {
			if (this.selections.length > 0) return this.selections.join(", ");
			else return "Select";
		},

		setSelections: function (arr) {
			if (!arr[0]) {
				error("ERROR: This does not look like an array.");
				return;
			}

			this.selections = arr;
			this.selectionStatus();
			this.setSelectionsString();
		}
	};
	
	function handleInputClick(name) {
		// Kiểm tra kích thước màn hình
		if (window.innerWidth <= 768) { // Giả sử 768px là kích thước của màn hình mobile
			if (name === 'GO') {
				mobileFunction(name); // Gọi hàm thực hiện các hành động cho màn hình mobile
			} else if (name === 'ARRIVE') {
				mobileFunction(name);
			} else if (name === 'CONTAINER') {
				mobileFunction(name);
				document.getElementById("containerList").style.display = "none";
			} else {}
		} else {
			// Nếu không phải màn hình mobile, cho phép nhập vào input
			// Không cần thêm mã JavaScript ở đây vì mặc định người dùng có thể nhập vào input trên máy tính
			if (name === 'CONTAINER') {
				document.getElementById("containerList").style.display = "block";
			}
		}
	}

	function mobileFunction(name) {
		// Thực hiện các hành động khác khi click vào input trên màn hình mobile
		// Ví dụ: Mở hộp thoại, chuyển hướng, hoặc thực hiện các tác vụ khác
		getDataInPopup(name);
	}

</script>


<section class="ftco-section ftco-no-pb ftco-no-pt">
	<div class="container">
		<div class="row">
			<div class="col-md-12">
				<div class="ftco-search d-flex justify-content-center">
					<div class="row">
						<div class="col-md-12 nav-link-wrap">
							<div class="nav nav-pills text-center" id="v-pills-tab" role="tablist" aria-orientation="vertical">
								<a class="nav-link active mr-md-1" data-toggle="pill" role="tab" aria-selected="true" data-tab-type="FCL" onclick="showElements('FCL')">FCL quote</a>
								<a class="nav-link mr-md-1" data-toggle="pill" role="tab" aria-selected="false" data-tab-type="LCL" onclick="showElements('LCL')">LCL quote</a>
								<a class="nav-link mr-md-1" data-toggle="pill" role="tab" aria-selected="false" data-tab-type="AIR" onclick="showElements('AIR')">AIR quote</a>
							</div>
						</div>
						<div class="col-md-12 tab-wrap">
							<div class="tab-content" id="v-pills-tabContent">
								<div class="tab-pane fade show active" id="v-pills-1" role="tabpanel" aria-labelledby="v-pills-1-tab">
									<form action="" class="search-property-1 search-quote-1" onsubmit="return event.preventDefault();">
										<div class="row no-gutters col-md-9">
											<div class="col-md-4">
												<div class="row no-gutters">
													<div class="col-md-12 d-flex">
														<!-- Phần tử 1 -->
														<div class="form-group p-4 border-0">
															<label for="#">Departure</label>
															<div class="form-field">
																<div class="icon" onclick="getDataInPopup('GO');"><span class="fa fa-search"></span></div>
																<!--<input type="text" class="form-control" placeholder="Search place" id="checkDeparture" onclick="disableInput('checkDeparture')" autocomplete="off">-->
																<input type="text" class="form-control border-bottom" placeholder="Search place" id="checkDeparture" autocomplete="off" onclick="handleInputClick('GO')">
															</div>
														</div>
													</div>												
													<div class="col-md-12 d-flex">
														<!-- Phần tử 3 -->
														<div class="form-group p-4 border-0">
															<label for="#">Destination</label>
															<div class="form-field">
																<div class="icon" onclick="getDataInPopup('ARRIVE');"><span class="fa fa-search"></span></div>
																<input type="text" class="form-control border-bottom" placeholder="Search place" id="checkDestination" autocomplete="off" onclick="handleInputClick('ARRIVE')">
															</div>
														</div>
													</div>
												</div>
											</div>
											<div class="col-md-4">
												<div class="row no-gutters">
													<div class="col-md-12 d-flex">
														<!-- Phần tử 2 -->
														<div class="form-group p-4">
															<label for="#">Check-in date</label>
															<div class="form-field">
																<div class="icon"><span class="fa fa-calendar"></span></div>
																<input type="date" value="2017-01-01" min="1900-01-01" max="2050-01-01" class="form-control border-bottom" placeholder="" id="checkInDate" autocomplete="off">
																<!--<input type="text" class="form-control checkin_date border-bottom" placeholder="MM/dd/yyyy" id="checkInDate" autocomplete="off" onkeyup="autoFillDate(this)" onkeypress="return preventEnterSubmit(event)">-->
															</div>
														</div>
													</div>
													<div class="col-md-12 d-flex">
														<!-- Phần tử 4 -->
														<div class="form-group p-4">
															<label for="#">Check-out date</label>
															<div class="form-field">
																<div class="icon"><span class="fa fa-calendar"></span></div>
																<input type="date" value="2017-01-01" min="1900-01-01" max="2050-01-01" class="form-control border-bottom" placeholder="" id="checkOutDate" autocomplete="off">
																<!--<input type="text" class="form-control checkout_date border-bottom" placeholder="MM/dd/yyyy" id="checkOutDate" autocomplete="off" onkeyup="autoFillDate(this)" onkeypress="return preventEnterSubmit(event)">-->
															</div>
														</div>
													</div>
												</div>
											</div>
											<div class="col-md-4">
												<div class="row no-gutters">
													<div class="col-md-12 d-flex" id="containerListDiv" style="display: block !important;">
														<!-- Phần tử 3 -->
														<div class="form-group p-4">
															<label for="#">Container List</label>
															<div class="form-field">
																<div class="select-wrap">
																	<div class="icon" onclick="getDataInPopup('CONTAINER')" style="left: calc(100% + 10px) !important;"><span class="fa fa-chevron-down"></span></div>
																	<input type="text" class="form-control container_list d-none" placeholder="Select" id="checkContainerList" autocomplete="off" readonly>
																	<div class="multiselect container_list form-control p-0 border-bottom" id="autoContainerList" multiple="multiple" data-target="multi-0" style="position: relative;" onclick="handleInputClick('CONTAINER')">
																		<div class="title noselect">
																			<span class="text">Select</span>
																			<span class="close-icon">&times;</span>
																			<span class="expand-icon">&plus;</span>
																		</div>
																		<div class="container w-100" id="containerList" style="position: absolute;top: 30px;left: 0;right: 0;z-index: 2001;"></div>
																	</div>
																</div>
															</div>
														</div>
													</div>
													<div class="col-md-12 d-flex" id="weightLimitDiv" style="display: none !important;">
														<!-- Phần tử 3 -->
														<div class="form-group p-4">
															<label for="#">Weight Limit</label>
															<div class="form-field">
																<div class="select-wrap">
																	<input type="text" class="form-control weight_limit border-bottom" placeholder="0" id="checkWeightLimit" autocomplete="off">
																</div>
															</div>
														</div>		
													</div>
													<div class="col-md-12 d-flex" id="priceLimitDiv" style="display: none !important;">
														<!-- Phần tử 6 -->
														<div class="form-group p-4">
															<label for="#">Volume Limit</label>
															<div class="form-field">
																<div class="select-wrap">
																	<input type="text" class="form-control price_limit border-bottom" placeholder="0" id="checkVolumeLimit" autocomplete="off">
																	<!--
																	<select name="" id="" class="form-control">
																		<option value="">$100</option>
																		<option value="">$10,000</option>
																		<option value="">$50,000</option>
																		<option value="">$100,000</option>
																		<option value="">$200,000</option>
																		<option value="">$300,000</option>
																		<option value="">$400,000</option>
																		<option value="">$500,000</option>
																		<option value="">$600,000</option>
																		<option value="">$700,000</option>
																		<option value="">$800,000</option>
																		<option value="">$900,000</option>
																		<option value="">$1,000,000</option>
																		<option value="">$2,000,000</option>
																	</select>
																	-->
																</div>
															</div>
														</div>
													</div>
												</div>
											</div>
										</div>
										
										<div class="row no-gutters col-md-3 text-center">
											<div class="col-md-12 m-auto">
												<div class="row no-gutters">
													<div class="col-md-12 d-flex">
														<!-- Phần tử 1 -->
														<div class="form-group m-2 border-0">
															<p class="mb-0" id="btnSearch"><a class="btn btn-primary px-4 py-4 w-full">Search</a></p>
														</div>
													</div>
													<div class="col-md-12 d-flex">
														<!-- Phần tử 3 -->
														<div class="form-group m-2 border-0">
															<p class="mb-0" id="btnQuoteNow"><a class="btn btn-success px-4 py-3 w-50 bg-warning" style="border-color: unset; color: #fff !important;">Quote now</a></p>
														</div>
													</div>
												</div>
											</div>
										</div>
									</form>
								</div>
							</div>
						</div>
						
						<script>		
							document.addEventListener('DOMContentLoaded', function() {
								draggableModal('popupModalDetail', 'modalContentDetail');
								draggableModal('popupModalList', 'modalContentList');
								$('#toastAlert').toast('hide');
								// Lấy ngày hiện tại
								var currentDate = new Date().toISOString().split('T')[0];
								// Gán giá trị ngày hiện tại cho input
								document.getElementById("checkInDate").value = currentDate;
								document.getElementById("checkOutDate").value = currentDate;
							});	
							
							
							function showToast(text) {
								$('#toastAlert').toast('show');
								$('#toastAlertText').text(text);
							}


							$(function() {
								var pressed = false;
								var start = undefined;
								var startX, startWidth;
								
								$("table th").mousedown(function(e) {
									start = $(this);
									pressed = true;
									startX = e.pageX;
									startWidth = $(this).width();
									$(start).addClass("resizing");
								});
								
								$(document).mousemove(function(e) {
									if(pressed) {
										$(start).width(startWidth+(e.pageX-startX));
									}
								});
								
								$(document).mouseup(function() {
									if(pressed) {
										$(start).removeClass("resizing");
										pressed = false;
									}
								});				
							});	
							
							
							function validateDate(input) {
								var dateRegex = /^(0[1-9]|1[0-2])\/(0[1-9]|[1-2][0-9]|3[0-1])\/\d{4}$/; // MM/dd/yyyy
								if (!dateRegex.test(input.value)) {
									//alert("Please enter a date in the format MM/dd/yyyy.");
									input.value = ""; // Clear the input field
									input.focus(); // Set focus back to the input field
								}
							}
							function autoFillDate(input) {
								var dateString = input.value.replace(/\D/g, ''); // Loại bỏ tất cả các ký tự không phải số
								if (dateString.length >= 2 && dateString.length < 4) {
									// Nếu đã nhập 2 ký tự thì thêm '/'
									dateString = dateString.replace(/(\d{2})(\d{0,2})/, '$1/$2');
								} else if (dateString.length >= 4) {
									// Nếu đã nhập 4 ký tự thì thêm '/' tiếp theo
									dateString = dateString.replace(/(\d{2})(\d{2})(\d{0,4})/, '$1/$2/$3');
								}
								// Update the input value
								input.value = dateString;
							}

							function preventEnterSubmit(event) {
								if (event.keyCode === 13) {
									event.preventDefault();
									return false;
								}
							}


							function cleanField(name) {
								$('#' + name).modal('hide');								
							}


							function setPopupAlert(text, status, type) {
								if (type === 'success') {
									if (status === 'show') {
										$('#statusSuccessModal').modal('show');	
										document.getElementById('txtSuccessModal').innerHTML = text;
										$('#popupModalDetail').modal('hide');
										resetField();
									} else {
										$('#statusSuccessModal').modal('show');	
										document.getElementById('txtSuccessModal').innerHTML = 'ERROR';									
									}
								} else {
									if (status === 'show') {
										$('#statusErrorsModal').modal('show');	
										document.getElementById('txtErrorsModal').innerHTML = text;
										$('#popupModalDetail').modal('hide');
										resetField();
									} else {
										$('#statusErrorsModal').modal('show');	
										document.getElementById('txtErrorsModal').innerHTML = 'ERROR';
									}
								}
							}
							
							
							function selectAllCheckboxes() {
								var checkboxes = document.querySelectorAll('input[name="feeType"]');
								checkboxes.forEach(function(checkbox) {
									checkbox.checked = true;
								});
							}

							
							function getDateFunction() {
								var now = new Date();
								var options = { month: '2-digit', day: '2-digit', year: 'numeric' }; // Định dạng MM/dd/yyyy
								var dateString = now.toLocaleDateString('en-US', options);
								//console.log("Ngày hiện tại: " + dateString);
								return dateString;
							}
						
							function getTaxCode(e) {									
								if (event.keyCode === 13) {
									getTax(e);
								}
							}
							
							// Hàm để cập nhật việc ẩn/hiện các hàng và tính toán tổng tương ứng
							function updateRowsAndCalculateTotals() {
								document.querySelectorAll('input[name="feeType"]').forEach(function(checkbox) {
									var feeType = checkbox.value;
									var rows = document.querySelectorAll('#shippingTableDetail tbody tr');
									rows.forEach(function(row) {
										var cell = row.querySelector('td:nth-child(3)'); // Lấy ô trong cột "Fee type"
										if (cell.textContent.trim() === feeType) {
											// Nếu ô chứa giá trị giống với lựa chọn, hiển thị hàng
											row.style.display = checkbox.checked ? '' : 'none';
										}
									});
								});
								var tabType = getSelectedTabType();	
								// Tính toán lại các tổng tương ứng sau khi ẩn/hiện các hàng
								calculateTotals(tabType);
							}
							
							function resetField() {
								// Lấy phần tử filterOptions
								var filterOptions = document.getElementById('filterOptions');

								// Kiểm tra nếu style display của phần tử là khác "none"
								if (filterOptions.style.display !== "none") {
									// Thực hiện các thao tác khi style display khác "none" ở đây
									// Gọi hàm selectAllCheckboxes khi cần chọn tất cả các checkbox
									selectAllCheckboxes();

									// Gọi hàm updateRowsAndCalculateTotals sau khi đã chọn tất cả các checkbox
									updateRowsAndCalculateTotals();
								}
							
								$('#taxCode').val('');							
								$('#numberPhone').val('');
								$('#customerEmail').val('');
								$('#customerContact').val('');
								$('#customerName').val('');
								$('#internationalName').val('');
								$('#customerAddress').val('');
							}						
							
							function getTax() {
								var taxCode = $('#taxCode').val();
								var url = '/AppService/WService.asmx/GetTax';

								$.ajax({
									type: 'POST',
									url: url,
									data: JSON.stringify({ taxCode: taxCode }),
									contentType: 'application/json; charset=utf-8',
									dataType: 'json',
									success: function (response) {
										var data = JSON.parse(response.d);
										if (data) {
											// Gắn dữ liệu vào các ô tương ứng
											$('#numberPhone').val(data.Telephone);
											if ($('#numberPhone').val() != '') {											
												// Kiểm tra xem input có class "error" không
												if (document.getElementById('numberPhone').classList.contains('error')) {
													// Nếu có, loại bỏ class "error"
													document.getElementById('numberPhone').classList.remove('error');
												}
											}
											
											$('#customerEmail').val(data.Email);
											$('#customerContact').val(data.Contact);
											$('#customerName').val(data.Name);
											$('#internationalName').val(data.Other);
											$('#customerAddress').val(data.Address);
										} else {
											console.log('Data not found.');
											$('#taxCode').focus();
										}
									},
									error: function (xhr, status, error) {
										console.log(xhr.responseText);
									}
								});
							}

							function checkNumberInput(id) {
								// Lấy đối tượng input
								var inputElement = document.getElementById(id);
															
								// Thêm sự kiện keyup để kiểm tra dữ liệu sau khi người dùng nhập
								inputElement.addEventListener("keyup", function(event) {
									// Lấy dữ liệu nhập vào
									var inputValue = inputElement.value;
									// Loại bỏ dấu phẩy trong chuỗi nhập liệu
									var strippedValue = inputValue.replace(/,/g, "");
									// Kiểm tra xem giá trị nhập liệu có phải là số
									if (strippedValue === "") {
										inputElement.value = ""; // Gán giá trị 0 nếu chuỗi là rỗng
									} else if (!isNaN(strippedValue)) {
										// Biến đổi giá trị thành chuỗi với dấu phân cách
										var formattedValue = formatNumber(parseFloat(strippedValue));
										// Gán giá trị đã được chuyển đổi lại cho input
										inputElement.value = formattedValue;
									} else {
										// Nếu không phải là số, loại bỏ các ký tự không hợp lệ từ cuối chuỗi
										inputElement.value = strippedValue.replace(/[^0-9.]/g, "").replace(/(\..*)\./g, '$1');
									}
								});
							}
							
							// Hàm chuyển đổi số sang chuỗi với dấu phân cách
							function formatNumber(number) {
								return number.toString().replace(/\B(?=(\d{3})+(?!\d))/g, ",");
							}
					
							function disableInput(id) {
								document.getElementById(id).blur(); // Unfocus the input field
							}
							
							checkNumberInput("checkWeightLimit");
							checkNumberInput("checkVolumeLimit");							
							
							var arrayKien = [];
							function insertKien() {	
								var m = new Memvars();	
								var p = window.location.href.toString();
								p = p.substring(0, p.indexOf("Main/")) + 'AppService/EService.asmx/' + "GetData";//GetValue			
								var controller = 'dmkien';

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
										arrayKien = (msg.d);

										var wrapper = document.getElementById('typeKien');
										arrayKien.forEach(data => {
											//console.log(data);
											// Tạo phần tử div mới
											var newItem = document.createElement('option');

											// Tạo tiêu đề h3 và thêm nội dung
											newItem.value = data.ma_kien.trim();
											newItem.innerText = data.ten_kien;

											// Thêm phần tử mới vào trong div wrapper
											wrapper.appendChild(newItem);
										});

										// Thêm các phần tử mới vào trong div wrapper
										var wrapper = document.getElementById('kienItemsList');
										arrayKien.forEach(data => {
											// Tạo phần tử div mới
											var newItem = document.createElement('div');
											// Loại bỏ khoảng trắng HTML từ chuỗi token
											var cleanedToken = data.ma_kien.replace(/\s/g, '');

											newItem.classList.add('item', cleanedToken, 'my-2', 'p-2', 'border');

											// Tạo tiêu đề h3 và thêm nội dung
											var h3 = document.createElement('h3');
											h3.classList.add('font-semibold', 'ma_kien');
											h3.innerText = data.ma_kien; // Tên kho từ dữ liệu mới
											newItem.appendChild(h3);

											// Tạo đoạn văn bản p và thêm nội dung
											var p = document.createElement('p');
											p.classList.add('ten_kien');
											p.innerText = 'Package name: ' + data.ten_kien; // Mã kho từ dữ liệu mới
											newItem.appendChild(p);

											// Thêm phần tử mới vào trong div wrapper
											wrapper.appendChild(newItem);
										});

										// Lấy tất cả các phần tử .item bên trong div có id="listTest"
										var items = Array.from(document.querySelectorAll("#kienItemsList .item"));
										var filteredItems = items;
										// Sau khi thêm phần tử mới, thực hiện lại tìm kiếm và phân trang
										let searching = false; // Biến kiểm soát trạng thái tìm kiếm
										// Hàm thực hiện tìm kiếm và phân trang
										function performSearchAndPagination() {
											if (searching) return; // Nếu đang tìm kiếm thì không thực hiện lại

											searching = true; // Đánh dấu bắt đầu tìm kiếm

											// Lấy thông tin từ form
											var keyword = document.querySelector("input[name=keyword-kien]").value;
											var type = document.querySelector("select[name=type-kien]").value;

											// Lọc dữ liệu
											if (keyword && type) {
												filteredItems = items.filter((el) => {
													const normalizedKeyword = normalizeString(keyword);
													const ma_kien = normalizeString(el.querySelector(".ma_kien").innerText);
													const ten_kien = normalizeString(el.querySelector(".ten_kien").innerText);
													return (
														el.classList.contains(type) &&
														(ma_kien.includes(normalizedKeyword) || ten_kien.includes(normalizedKeyword))
													);
												});
											} else if (!keyword && type) {
												filteredItems = items.filter((el) => {
													return el.classList.contains(type);
												});
											} else if (keyword && !type) {
												filteredItems = items.filter((el) => {
													const normalizedKeyword = normalizeString(keyword);
													const ma_kien = normalizeString(el.querySelector(".ma_kien").innerText);
													const ten_kien = normalizeString(el.querySelector(".ten_kien").innerText);
													return (ma_kien.includes(normalizedKeyword) || ten_kien.includes(normalizedKeyword));
												});
											} else {
												filteredItems = items;
											}

											function normalizeString(str) {
												return str.toLowerCase().normalize("NFD").replace(/[\u0300-\u036f]/g, "");
											}
											currPageKien = 1;

											// Hiển thị kết quả
											if (filteredItems.length !== 0) {
												paginationKien.style.display = "flex";
												setHTML(filteredItems, 'KIEN');
											} else {
												paginationKien.style.display = "none";
												wrapperKien.innerHTML = "<p>No Data Found.</p>";
											}

											searching = false; // Đánh dấu kết thúc tìm kiếm
										}
										
										// Sự kiện khi submit form
										filtersKien.addEventListener("submit", (e) => {
											e.preventDefault();
											performSearchAndPagination(); // Gọi hàm tìm kiếm và phân trang
										});

										document.body.addEventListener("change", function (e) {
											performSearchAndPagination(); // Gọi hàm tìm kiếm và phân trang
										});
										
										document.addEventListener("click", function (e) {
											var thiss = e.target;
											var parentButton = null;

											// Nếu phần tử hiện tại không phải là button, thì lấy phần tử cha là button bao quanh nó
											if (thiss.tagName.toLowerCase() !== 'button') {
												parentButton = thiss.closest("button");
											} else {
												parentButton = thiss;
											}

											if (parentButton && parentButton.classList.contains("page-kien")) {
												currPageKien = parseInt(parentButton.getAttribute("page"));
												setHTML(filteredItems, 'KIEN');
											}
											if (parentButton && parentButton.classList.contains("next-kien")) {
												currPageKien += 1;
												setHTML(filteredItems, 'KIEN');
											}
											if (parentButton && parentButton.classList.contains("prev-kien")) {
												currPageKien -= 1;
												setHTML(filteredItems, 'KIEN');
											}
										});
										setHTML(filteredItems, 'KIEN');
	

										items.forEach(item => {
											item.addEventListener("click", function() {
												// Kiểm tra xem phần tử đã có lớp 'selected' hay chưa
												var isSelected = this.classList.contains('selected');

												// Nếu đã có lớp 'selected', loại bỏ nó đi và thoát khỏi hàm
												if (isSelected) {
													this.classList.remove('selected');
													kienSelectedItems = [];
													return;
												}

												// Nếu chưa có lớp 'selected', loại bỏ lớp 'selected' từ tất cả các phần tử .item
												items.forEach(item => {
													item.classList.remove('selected');
												});

												// Thêm lớp 'selected' cho phần tử được click
												this.classList.add('selected');

												// Lấy giá trị và văn bản của phần tử được click
												var value = this.querySelector('h3').innerText;
												var text = this.querySelector('p').innerText;

												kienSelectedItems = [{ma_kien: value, ten_kien: text}];

												// Hiển thị giá trị và văn bản của phần tử được click
												console.log(kienSelectedItems);
											});
										});
									},
									error: function (e) {
										console.log(e);
									}
								});
							}
							insertKien();
							
							function insertQG() {
								var m = new Memvars();
								var p = window.location.href.toString();
								p = p.substring(0, p.indexOf("Main/")) + 'AppService/EService.asmx/' + "GetData";
								var controller = "loaddulieutable";
								m.val('query', 'C', "SELECT * FROM dmquocgia where status = 1");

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
										//console.log(msg.d);
										var data = (msg.d);
										
										var wrapper = document.getElementById('typePort');
										data.forEach(data => {
											//console.log(data);
											// Tạo phần tử div mới
											var newItem = document.createElement('option');

											// Tạo tiêu đề h3 và thêm nội dung
											newItem.value = data.ma_qg.trim();
											newItem.innerText = data.ten_qg;

											// Thêm phần tử mới vào trong div wrapper
											wrapper.appendChild(newItem);
										});
									},
									error: function (e) {
										console.log(e);
									}
								});
							}
							insertQG();
							
							function insertLoai() {
								var m = new Memvars();
								var p = window.location.href.toString();
								p = p.substring(0, p.indexOf("Main/")) + 'AppService/EService.asmx/' + "GetData";
								var controller = "loaddulieutable";
								m.val('query', 'C', "SELECT * FROM dmloaicong where status = 1");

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
										//console.log(msg.d);
										var data = (msg.d);
										
										var wrapper = document.getElementById('typeContainer');
										data.forEach(data => {
											//console.log(data);
											// Tạo phần tử div mới
											var newItem = document.createElement('option');

											// Tạo tiêu đề h3 và thêm nội dung
											newItem.value = data.ma_loai.trim();
											newItem.innerText = data.ten_loai;

											// Thêm phần tử mới vào trong div wrapper
											wrapper.appendChild(newItem);
										});
									},
									error: function (e) {
										console.log(e);
									}
								});
							}
							insertLoai();
						
							var arrayPort = [];
							function insertPort() {
								var m = new Memvars();
								var p = window.location.href.toString();
								p = p.substring(0, p.indexOf("Main/")) + 'AppService/EService.asmx/' + "GetData";
								var controller = 'KHO3';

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
										//console.log(msg.d);
										arrayPort = (msg.d);
										
										// Thêm các phần tử mới vào trong div wrapper
										var wrapper = document.getElementById('portItemsList');
										arrayPort.forEach(data => {
											// Tạo phần tử div mới
											var newItem = document.createElement('div');
											// Loại bỏ khoảng trắng HTML từ chuỗi token
											var cleanedToken = data.ma_qg.replace(/\s/g, '');

											newItem.classList.add('item', cleanedToken, 'my-2', 'p-2', 'border');

											// Tạo tiêu đề h3 và thêm nội dung
											var h3 = document.createElement('h3');
											h3.classList.add('font-semibold', 'ma_kho');
											h3.innerText = data.ma_kho; // Tên kho từ dữ liệu mới
											newItem.appendChild(h3);

											// Tạo đoạn văn bản p và thêm nội dung
											var p = document.createElement('p');
											p.classList.add("ten_kho");
											p.innerText = 'Port name: ' + data.ten_kho; // Mã kho từ dữ liệu mới
											newItem.appendChild(p);

											// Thêm phần tử mới vào trong div wrapper
											wrapper.appendChild(newItem);
										});

										// Lấy tất cả các phần tử .item bên trong div có id="listTest"
										var items = Array.from(document.querySelectorAll("#portItemsList .item"));
										var filteredItems = items;
										// Sau khi thêm phần tử mới, thực hiện lại tìm kiếm và phân trang
										let searching = false; // Biến kiểm soát trạng thái tìm kiếm
										// Hàm thực hiện tìm kiếm và phân trang
										function performSearchAndPagination() {
											if (searching) return; // Nếu đang tìm kiếm thì không thực hiện lại

											searching = true; // Đánh dấu bắt đầu tìm kiếm

											// Lấy thông tin từ form
											var keyword = document.querySelector("input[name=keyword-port]").value;
											var type = document.querySelector("select[name=type-port]").value;

											if (keyword && type) {
												filteredItems = items.filter((el) => {
													const normalizedKeyword = normalizeString(keyword);
													const ma_kho = normalizeString(el.querySelector(".ma_kho").innerText);
													const ten_kho = normalizeString(el.querySelector(".ten_kho").innerText);
													return (
														el.classList.contains(type) &&
														(ma_kho.includes(normalizedKeyword) || ten_kho.includes(normalizedKeyword))
													);
												});
											} else if (!keyword && type) {
												filteredItems = items.filter((el) => {
													return el.classList.contains(type);
												});
											} else if (keyword && !type) {
												filteredItems = items.filter((el) => {
													const normalizedKeyword = normalizeString(keyword);
													const ma_kho = normalizeString(el.querySelector(".ma_kho").innerText);
													const ten_kho = normalizeString(el.querySelector(".ten_kho").innerText);
													return (ma_kho.includes(normalizedKeyword) || ten_kho.includes(normalizedKeyword));
												});
											} else {
												filteredItems = items;
											}

											function normalizeString(str) {
												return str.toLowerCase().normalize("NFD").replace(/[\u0300-\u036f]/g, "");
											}
											currPagePort = 1;

											// Hiển thị kết quả
											if (filteredItems.length !== 0) {
												paginationPort.style.display = "flex";
												setHTML(filteredItems, 'PORT');
											} else {
												paginationPort.style.display = "none";
												wrapperPort.innerHTML = "<p>No Data Found.</p>";
											}

											searching = false; // Đánh dấu kết thúc tìm kiếm
										}

										
										// Sự kiện khi submit form
										filtersPort.addEventListener("submit", (e) => {
											e.preventDefault();
											performSearchAndPagination(); // Gọi hàm tìm kiếm và phân trang
										});

										document.body.addEventListener("change", function (e) {
											performSearchAndPagination(); // Gọi hàm tìm kiếm và phân trang
										});
										
										document.addEventListener("click", function (e) {
											var thiss = e.target;
											var parentButton = null;

											// Nếu phần tử hiện tại không phải là button, thì lấy phần tử cha là button bao quanh nó
											if (thiss.tagName.toLowerCase() !== 'button') {
												parentButton = thiss.closest("button");
											} else {
												parentButton = thiss;
											}

											if (parentButton && parentButton.classList.contains("page-port")) {
												currPagePort = parseInt(parentButton.getAttribute("page"));
												setHTML(filteredItems, 'PORT');
											}
											if (parentButton && parentButton.classList.contains("next-port")) {
												currPagePort += 1;
												setHTML(filteredItems, 'PORT');
											}
											if (parentButton && parentButton.classList.contains("prev-port")) {
												currPagePort -= 1;
												setHTML(filteredItems, 'PORT');
											}
										});
										setHTML(filteredItems, 'PORT');
	

										items.forEach(item => {
											item.addEventListener("click", function() {
												// Kiểm tra xem phần tử đã có lớp 'selected' hay chưa
												var isSelected = this.classList.contains('selected');

												// Nếu đã có lớp 'selected', loại bỏ nó đi và thoát khỏi hàm
												if (isSelected) {
													this.classList.remove('selected');
													portSelectedItems = [];
													return;
												}

												// Nếu chưa có lớp 'selected', loại bỏ lớp 'selected' từ tất cả các phần tử .item
												items.forEach(item => {
													item.classList.remove('selected');
												});

												// Thêm lớp 'selected' cho phần tử được click
												this.classList.add('selected');

												// Lấy giá trị và văn bản của phần tử được click
												var value = this.querySelector('h3').innerText;
												var text = this.querySelector('p').innerText;

												portSelectedItems = [{ma_kho: value, ten_kho: text}];
												
												if (clickPort === "GO") {
													// Lấy phần tử button cần click
													var button = document.getElementById('portGoSaveBtn');

													// Thực hiện sự kiện click trên button
													button.click();
												} else {
													// Lấy phần tử button cần click
													var button = document.getElementById('portArriveSaveBtn');

													// Thực hiện sự kiện click trên button
													button.click();
												}
											});
										});
										/*initiate the autocomplete function on the "myInput" element, and pass along the countries array as possible autocomplete values:*/
										autocomplete(document.getElementById("checkDeparture"), arrayPort);
										autocomplete(document.getElementById("checkDestination"), arrayPort);
									},
									error: function (e) {
										console.log(e);
									}
								});
							}
							insertPort();						
							
							var arrayContainer = [];
							function insertContainer() {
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
										//console.log(msg.d);										
										arrayContainer = (msg.d);

										// Thêm các phần tử mới vào trong div wrapper
										var wrapper = document.getElementById('containerItemsList');
										var wrapper2 = document.getElementById('containerList');
										arrayContainer.forEach(data => {
											// Tạo phần tử div mới
											var newItem = document.createElement('div');
											var optionItem = document.createElement('option');
											// Loại bỏ khoảng trắng HTML từ chuỗi token
											var cleanedToken = data.ma_loai.replace(/\s/g, '');

											newItem.classList.add('item', cleanedToken, 'my-2', 'p-2', 'border');

											// Tạo tiêu đề h3 và thêm nội dung
											var h3 = document.createElement('h3');
											h3.classList.add('font-semibold', 'ma_cong');
											h3.innerText = data.ma_cong; // Tên kho từ dữ liệu mới
											newItem.appendChild(h3);

											optionItem.innerText = data.ten_cong;
											optionItem.value = data.ma_cong;

											// Tạo đoạn văn bản p và thêm nội dung
											var p = document.createElement('p');
											p.classList.add("ten_cong");
											p.innerText = 'Container name: ' + data.ten_cong; // Mã kho từ dữ liệu mới
											newItem.appendChild(p);

											// Thêm phần tử mới vào trong div wrapper
											wrapper.appendChild(newItem);
											wrapper2.appendChild(optionItem);
										});

										// Lấy tất cả các phần tử .item bên trong div có id="listTest"
										var items = Array.from(document.querySelectorAll("#containerItemsList .item"));
										var filteredItems = items;
										// Sau khi thêm phần tử mới, thực hiện lại tìm kiếm và phân trang
										let searching = false; // Biến kiểm soát trạng thái tìm kiếm
										// Hàm thực hiện tìm kiếm và phân trang
										function performSearchAndPagination() {
											if (searching) return; // Nếu đang tìm kiếm thì không thực hiện lại

											searching = true; // Đánh dấu bắt đầu tìm kiếm

											// Lấy thông tin từ form
											var keyword = document.querySelector("input[name=keyword-container]").value;
											var type = document.querySelector("select[name=type-container]").value;

											// Lọc dữ liệu
											if (keyword && type) {
												filteredItems = items.filter((el) => {
													const normalizedKeyword = normalizeString(keyword);
													const ma_cong = normalizeString(el.querySelector(".ma_cong").innerText);
													const ten_cong = normalizeString(el.querySelector(".ten_cong").innerText);
													return (
														el.classList.contains(type) &&
														(ma_cong.includes(normalizedKeyword) || ten_cong.includes(normalizedKeyword))
													);
												});
											} else if (!keyword && type) {
												filteredItems = items.filter((el) => {
													return el.classList.contains(type);
												});
											} else if (keyword && !type) {
												filteredItems = items.filter((el) => {
													const normalizedKeyword = normalizeString(keyword);
													const ma_cong = normalizeString(el.querySelector(".ma_cong").innerText);
													const ten_cong = normalizeString(el.querySelector(".ten_cong").innerText);
													return (ma_cong.includes(normalizedKeyword) || ten_cong.includes(normalizedKeyword));
												});
											} else {
												filteredItems = items;
											}

											function normalizeString(str) {
												return str.toLowerCase().normalize("NFD").replace(/[\u0300-\u036f]/g, "");
											}
											currPageContainer = 1;

											// Hiển thị kết quả
											if (filteredItems.length !== 0) {
												paginationContainer.style.display = "flex";
												setHTML(filteredItems, 'CONTAINER');
											} else {
												paginationContainer.style.display = "none";
												wrapperContainer.innerHTML = "<p>No Data Found.</p>";
											}

											searching = false; // Đánh dấu kết thúc tìm kiếm
										}
										
										// Sự kiện khi submit form
										filtersContainer.addEventListener("submit", (e) => {
											e.preventDefault();
											performSearchAndPagination(); // Gọi hàm tìm kiếm và phân trang
										});

										document.body.addEventListener("change", function (e) {
											performSearchAndPagination(); // Gọi hàm tìm kiếm và phân trang
										});
										
										document.addEventListener("click", function (e) {
											var thiss = e.target;
											var parentButton = null;

											// Nếu phần tử hiện tại không phải là button, thì lấy phần tử cha là button bao quanh nó
											if (thiss.tagName.toLowerCase() !== 'button') {
												parentButton = thiss.closest("button");
											} else {
												parentButton = thiss;
											}

											if (parentButton && parentButton.classList.contains("page-container")) {
												currPageContainer = parseInt(parentButton.getAttribute("page"));
												setHTML(filteredItems, 'CONTAINER');
											}
											if (parentButton && parentButton.classList.contains("next-container")) {
												currPageContainer += 1;
												setHTML(filteredItems, 'CONTAINER');
											}
											if (parentButton && parentButton.classList.contains("prev-container")) {
												currPageContainer -= 1;
												setHTML(filteredItems, 'CONTAINER');
											}
										});
										setHTML(filteredItems, 'CONTAINER');									
										
										document.querySelector(".noselect").addEventListener("click", function() {
											items.forEach(item => {
												// Kiểm tra xem phần tử đã có lớp 'selected' hay chưa
												var isSelected = item.classList.contains('selected');

												// Nếu phần tử đã được chọn trước đó, loại bỏ lớp 'selected' và loại bỏ phần tử khỏi mảng các phần tử đã chọn
												if (isSelected) {
													item.classList.remove('selected');
												}
											});
											console.log(".noselect");
											
											containerSelectedItems = [];
										});

										items.forEach(item => {
											item.addEventListener("click", function() {
												// Kiểm tra xem phần tử đã có lớp 'selected' hay chưa
												var isSelected = this.classList.contains('selected');

												// Nếu phần tử đã được chọn trước đó, loại bỏ lớp 'selected' và loại bỏ phần tử khỏi mảng các phần tử đã chọn
												if (isSelected) {
													this.classList.remove('selected');

													// Lấy giá trị và văn bản của phần tử được click
													var value = this.querySelector('h3').innerText;
													var text = this.querySelector('p').innerText;

													// Loại bỏ phần tử đã chọn khỏi mảng các phần tử đã chọn
													containerSelectedItems = containerSelectedItems.filter(item => {
														return item.ma_cong !== value || item.ten_cong !== text;
													});
												} else {
													// Nếu phần tử chưa được chọn trước đó, thêm lớp 'selected' cho phần tử và thêm phần tử vào mảng các phần tử đã chọn
													this.classList.add('selected');

													// Lấy giá trị và văn bản của phần tử được click
													var value = this.querySelector('h3').innerText;
													var text = this.querySelector('p').innerText;

													// Thêm phần tử vào mảng các phần tử đã chọn
													containerSelectedItems.push({ma_cong: value, ten_cong: text});
												}
											});																					
										});	
										var multi = new Multiselect("#autoContainerList");							
									},
									error: function (e) {
									// loi o day
										console.log(e);
									}
								});	
							}																			
							insertContainer();							
						
							let portSelectedItems = [];
							let portGoSelectedItems = "";
							let portArriveSelectedItems = "";
							let kienSelectedItems = "";
							let containerSelectedItems = [];
							
							function getDataInPopup(name) {
								var popup = $('#popupModalList');
								var portItemsList = document.querySelectorAll('#portItemsList input[type="checkbox"]');							
								var containerItemsList = document.querySelectorAll('#containerItemsList input[type="checkbox"]');							

								popup.modal('show');
								
								if (name == 'GO') {
									clickPort = 'GO';
									var containerUl = document.getElementById('portListUl'); 
									containerUl.style.display = 'block';
									var portUl = document.getElementById('containerListUl'); 
									portUl.style.display = 'none';
									var kienUl = document.getElementById('kienListUl'); 
									kienUl.style.display = 'none';
									var portGo = document.getElementById('portGoSaveBtn');
									portGo.style.display = 'block';
									var portArrive = document.getElementById('portArriveSaveBtn'); 
									portArrive.style.display = 'none';
									var containerBtn = document.getElementById('containerSaveBtn'); 
									containerBtn.style.display = 'none';
									var kienBtn = document.getElementById('kienSaveBtn'); 
									kienBtn.style.display = 'none';
								} else if (name == 'ARRIVE') {
									clickPort = 'ARRIVE';
									var containerUl = document.getElementById('portListUl'); 
									containerUl.style.display = 'block';
									var portUl = document.getElementById('containerListUl'); 
									portUl.style.display = 'none';
									var kienUl = document.getElementById('kienListUl'); 
									kienUl.style.display = 'none';
									var portGo = document.getElementById('portGoSaveBtn');
									portGo.style.display = 'none';
									var portArrive = document.getElementById('portArriveSaveBtn'); 
									portArrive.style.display = 'block';
									var containerBtn = document.getElementById('containerSaveBtn'); 
									containerBtn.style.display = 'none';
									var kienBtn = document.getElementById('kienSaveBtn'); 
									kienBtn.style.display = 'none';
								} else if (name == 'CONTAINER') {
									document.querySelector(".close-icon").click();
									var containerUl = document.getElementById('portListUl'); 
									containerUl.style.display = 'none';
									var portUl = document.getElementById('containerListUl'); 
									portUl.style.display = 'block';
									var kienUl = document.getElementById('kienListUl'); 
									kienUl.style.display = 'none';
									var portGo = document.getElementById('portGoSaveBtn');
									portGo.style.display = 'none';
									var portArrive = document.getElementById('portArriveSaveBtn'); 
									portArrive.style.display = 'none';
									var containerBtn = document.getElementById('containerSaveBtn'); 
									containerBtn.style.display = 'block';
									var kienBtn = document.getElementById('kienSaveBtn'); 
									kienBtn.style.display = 'none';
								} else if (name == 'KIEN') {
									var containerUl = document.getElementById('portListUl'); 
									containerUl.style.display = 'none';
									var portUl = document.getElementById('containerListUl'); 
									portUl.style.display = 'none';
									var kienUl = document.getElementById('kienListUl'); 
									kienUl.style.display = 'block';
									var portGo = document.getElementById('portGoSaveBtn');
									portGo.style.display = 'none';
									var portArrive = document.getElementById('portArriveSaveBtn'); 
									portArrive.style.display = 'none';
									var containerBtn = document.getElementById('containerSaveBtn'); 
									containerBtn.style.display = 'none';
									var kienBtn = document.getElementById('kienSaveBtn'); 
									kienBtn.style.display = 'block';
								} else {}													
							}
							
							function setDataInPopup(type, code, name) {							
								if (type == 'GO') {									
									var selectedItem = portSelectedItems;
									if (selectedItem.length > 0) {
										var selectedValue = selectedItem[0].ma_kho;
										document.getElementById('checkDeparture').value = selectedValue;
										portGoSelectedItems = selectedValue;
										$('#popupModalList').modal('hide');
									} else {
										console.log("Please select an item.");
										showToast("Please select an item.");
										// Thêm mã để thông báo cho người dùng rằng họ cần phải chọn một mục trước khi tiếp tục.
									}
								} else if (type == 'ARRIVE') {										
									var selectedItem = portSelectedItems;
									if (selectedItem.length > 0) {
										var selectedValue = selectedItem[0].ma_kho;
										document.getElementById('checkDestination').value = selectedValue;
										$('#popupModalList').modal('hide');
										portArriveSelectedItems = selectedValue;
									} else {
										console.log("Please select an item.");
										showToast("Please select an item.");
										// Thêm mã để thông báo cho người dùng rằng họ cần phải chọn một mục trước khi tiếp tục.
									}
								} else if (type == 'KIEN') {										
									var selectedItem = kienSelectedItems;
									if (selectedItem.length > 0) {
										var selectedValue = selectedItem[0].ma_kien;
										// Lấy nội dung văn bản của phần tử li được chọn
										var selectedLabel = selectedItem[0].ten_kien;
										//console.log(selectedValue, selectedLabel);
										document.getElementById(code).value = selectedValue;
										document.getElementById(name).value = selectedLabel;
										document.getElementById(code).classList.remove('error');
										$('#popupModalList').modal('hide');
									} else {
										console.log("Please select an item.");
										showToast("Please select an item.");
										// Thêm mã để thông báo cho người dùng rằng họ cần phải chọn một mục trước khi tiếp tục.
									}
								} else {										
									var selectedItems = containerSelectedItems;
									console.log(selectedItems);
									if (selectedItems.length > 0) {
										var selectedItemsString = [];
										selectedItems.forEach(item => {
											console.log(item);
											selectedItemsString.push(item.ma_cong);
										});
										selectedItemsString = selectedItemsString.join(",");
										document.getElementById('checkContainerList').value = selectedItemsString;
										document.querySelector(".noselect .text").innerText = selectedItemsString;
										document.querySelector(".noselect").setAttribute("title", selectedItemsString);
										$('#popupModalList').modal('hide');
									} else {
										console.log("You have not selected any item yet.");
										showToast("You have not selected any item yet.");
									}									
								}
							}
						
							var tabCache = "";
							// Hàm ẩn hiện elements
							function showElements(tabType) {
								var containerListDiv = document.getElementById('containerListDiv');
								var weightListDiv = document.getElementById('weightLimitDiv');
								var priceLimitDiv = document.getElementById('priceLimitDiv');
								var quoteTableContainer = document.getElementById('quoteTableContainer');

								if (tabType === 'FCL') {
									containerListDiv.style.display = 'block';
									priceLimitDiv.style.display = 'none';
									priceLimitDiv.style.setProperty('display', 'none', 'important');
									weightListDiv.style.display = 'none';
									weightListDiv.style.setProperty('display', 'none', 'important');
									if (tabCache === 'FCL') {
										quoteTableContainer.style.display = 'block';
									} else {
										quoteTableContainer.style.display = 'none';
									}
								} else {
									containerListDiv.style.display = 'none';
									priceLimitDiv.style.display = 'block';
									weightListDiv.style.display = 'block';
									containerListDiv.style.setProperty('display', 'none', 'important');
									if (tabType === 'LCL') {
										if (tabCache === 'LCL') {
											quoteTableContainer.style.display = 'block';
										} else {
											quoteTableContainer.style.display = 'none';
										}
									} else if (tabType === 'AIR') {
										if (tabCache === 'AIR') {
											quoteTableContainer.style.display = 'block';
										} else {
											quoteTableContainer.style.display = 'none';
										}
									} else {}
								}
							}
							
							function draggableModal(popup, content) {
								// Get the modal
								var modal = document.getElementById(popup);

								// Get the modal-content
								var modalContent = document.getElementById(content);

								// Get the initial mouse position
								var initialX;
								var initialY;

								modalContent.addEventListener('mousedown', function(e) {
									// Check if the mouse is pressed on an input field or column name
									if (!e.target.tagName.toLowerCase().match(/input|th/)) {
										// Get the initial mouse position
										initialX = e.clientX;
										initialY = e.clientY;

										// Set modal-content to be draggable
										document.addEventListener('mousemove', dragModal);
										document.addEventListener('mouseup', stopDragging);
									}
								});

								function dragModal(e) {
									// Calculate the distance moved
									var dx = e.clientX - initialX;
									var dy = e.clientY - initialY;

									// Set the new position of modal-content
									modal.style.top = (modal.offsetTop + dy) + 'px';
									modal.style.left = (modal.offsetLeft + dx) + 'px';

									// Update initial mouse position
									initialX = e.clientX;
									initialY = e.clientY;
								}

								function stopDragging() {
									// Remove the mousemove event listener
									document.removeEventListener('mousemove', dragModal);
								}
							}				
							
							// Hàm này lấy tab hiện tại được chọn
							function getSelectedTabType() {
								var tabLinks = document.querySelectorAll('.nav-link');
								for (var i = 0; i < tabLinks.length; i++) {
									if (tabLinks[i].classList.contains('active')) {
										var tabType = tabLinks[i].getAttribute('data-tab-type');
										return tabType;
									}
								}
								return null;
							}
							
							// Hàm chuyển đổi ngày từ dạng timestamp
							function formatDate1(timestamp) {
								var match = timestamp.match(/\d+/);
								if (match) {
									var date = new Date(parseInt(match[0]));
									return date.toLocaleDateString();
								}
								return "Invalid Date";
							}
							
							function formatDate(timestamp) {
								var match = timestamp.match(/\d+/);
								if (match) {
									var date = new Date(parseInt(match[0]));
									return date.toLocaleDateString('en-US');
								}
								showToast("Invalid Date.");
								return "Invalid Date";							
							}

							// Hàm xử lý dữ liệu của cột ngày tháng
							function formatData(data) {
								return data.map(item => {
									return {
										...item,
										ngay_ct: formatDate(item.ngay_ct),
										ngay_hl: formatDate(item.ngay_hl),
										ngay_hld: formatDate(item.ngay_hld)
									};
								});
							}
							
							var masterData = [];
							var detailData = [];
							// Function to populate table with data
							function populateTable(data, table, columnOrder, fieldMap, tableType) {
								while (table.firstChild) {
									table.removeChild(table.firstChild);
								}					


								// Populate table body with data
								var tbody = table.createTBody(); // Tạo một phần tbody mới
								if (data.length > 0) {
									// Generate table header
									var thead = table.createTHead(); // Tạo một phần thead mới
									var headerRow = thead.insertRow(); // Tạo một hàng mới trong thead

									// Thêm các tiêu đề vào hàng trong thead
									columnOrder.forEach(header => {
										var th = document.createElement('th');
										th.setAttribute('data-th', header);
										th.textContent = header;
										headerRow.appendChild(th);
									});
									data.forEach(item => {
										detailData.push(item);
										var row = tbody.insertRow(); // Tạo một hàng mới trong tbody
										columnOrder.forEach(header => {
											var cell = row.insertCell(); // Tạo một ô mới trong hàng
											cell.setAttribute('data-th', header);
											if (item.hasOwnProperty(header)) {
												if (header === 't_tien_tong') {
													cell.textContent = formatNumberComma(item[header]);
												} else if (header === 't_tien_cuoc') { 
													cell.textContent = formatNumberComma(item[header]);
												} else if (header === 't_tien_nhap') {
													cell.textContent = formatNumberComma(item[header]);
												} else if (header === 't_tien_xuat') {
													cell.textContent = formatNumberComma(item[header]);
												} else if (header === 't_tien_phu') {
													cell.textContent = formatNumberComma(item[header]);
												} else {
													cell.textContent = item[header];
												}
											} else {
												cell.style.display = 'none'; // Ẩn ô nếu cột không tồn tại trong columnOrder
											}
										});
										row.addEventListener('click', () => {
											masterData = item;
											if (tableType === 'FCL') {
												// Lấy dữ liệu từ item và đổ vào các trường tương ứng
												populatePopup(item, fieldMap, tableType, 'Search');
											} else if (tableType === 'LCL' || tableType === 'AIR') {
												populatePopup(item, fieldMap, tableType, 'Search');
												// Lấy dữ liệu từ item và đổ vào các trường tương ứng									
											} else {}
										});
									});
									
									var pressed = false;
									var start = undefined;
									var startX, startWidth;
									
									$("table th").mousedown(function(e) {
										start = $(this);
										pressed = true;
										startX = e.pageX;
										startWidth = $(this).width();
										$(start).addClass("resizing");
									});
									
									$(document).mousemove(function(e) {
										if(pressed) {
											$(start).width(startWidth+(e.pageX-startX));
										}
									});
									
									$(document).mouseup(function() {
										if(pressed) {
											$(start).removeClass("resizing");
											pressed = false;
										}
									});

									loaderHidden();	
								} else {
									// Thêm một dòng vào tbody chứa thông báo "Không có dữ liệu"
									var row = tbody.insertRow(); // Tạo một hàng mới trong tbody
									var cell = row.insertCell(); // Tạo một ô mới trong hàng
									cell.colSpan = columnOrder.length; // Thiết lập chiều rộng của ô bằng số lượng cột
									cell.textContent = "Không có dữ liệu";
									cell.classList.add("d-flex", "align-items-center", "justify-content-center", "m-4", "border-0");
									cell.addEventListener('click', () => {
										if (tableType === 'FCL') {
											// Lấy dữ liệu từ item và đổ vào các trường tương ứng
											populatePopup(arrayContainer, fieldMap, tableType, 'Quote');
										} else if (tableType === 'LCL' || tableType === 'AIR') {
											populatePopup(arrayKien, fieldMap, tableType, 'Quote');
											// Lấy dữ liệu từ item và đổ vào các trường tương ứng									
										} else {}
									});
									
									loaderHidden();	
								}
							}
							
							function addButton(classes, event, text) {
								// Tạo một đối tượng button
								var button = document.createElement("button");

								// Thêm class và onclick function vào button
								button.setAttribute("type", "button");
								button.setAttribute("class", classes);
								button.setAttribute("onclick", event);

								// Đặt nội dung của button
								button.innerHTML = text;

								// Lấy đối tượng div có id là "footerBtnRight"
								var footerBtnRight = document.getElementById("footerBtnRight");
								
								// Kiểm tra nếu có nút button trong div thì xóa đi trước khi thêm nút button mới
								if (footerBtnRight.firstChild) {
									footerBtnRight.removeChild(footerBtnRight.firstChild);
								}

								// Thêm button vào div
								footerBtnRight.appendChild(button);
							}
							
							function combinedDataFunction(table, data, type) {
								if (type === 'FCL') {
									// Kiểm tra cảng đi, cảng đến, ngày đi và ngày đến
									if (numberPhone.value.trim() === '') {
										numberPhone.classList.add('error');
										numberPhone.focus();
										return false;
									} else {
										numberPhone.classList.remove('error');
								
										// Khởi tạo mảng để lưu trữ các hàng
										var combinedData = [];

										// Truy xuất tất cả các hàng trong bảng
										var table = document.getElementById(table);
										var tbody = table.querySelector('tbody');
										var rows = tbody.querySelectorAll('tr');

										// Duyệt qua từng hàng trong bảng
										for (var i = 0; i < rows.length; i++) {
											var row = rows[i];
											var maCong = row.cells[0].textContent;

											var matchedData = data.find(item => item.ma_cong === maCong);

											if (matchedData) {
												var combinedRow = {};

												for (var j = 0; j < row.cells.length; j++) {
													var cell = row.cells[j];
													var columnHeader = table.rows[0].cells[j].getAttribute('name');
													var input = cell.querySelector('input[name="' + columnHeader.toLowerCase().replace(/\s+/g, '_') + '"]');
													
													// Kiểm tra nếu là ô chứa checkbox
													if (input && input.type === 'checkbox') {
														// Gán giá trị của checkbox (true nếu được chọn, false nếu không)
														combinedRow[columnHeader] = input.checked === true ? 1 : 0;
													} else if (input) {
														// Kiểm tra nếu là ô chứa input
														if (input.tagName.toLowerCase() === 'select') {
															// Nếu là ô chứa select và có một lựa chọn được chọn
															combinedRow[columnHeader] = input.selectedIndex !== -1 ? input.options[input.selectedIndex].value : ''; // Kiểm tra xem đã chọn một option hay chưa
														} else {
															// Nếu là ô chứa input khác (nếu có)
															combinedRow[columnHeader] = input.value;
														}
													} else {
														// Nếu không phải là ô chứa input
														combinedRow[columnHeader] = cell.textContent;
													}
												}

												for (var key in matchedData) {
													if (!combinedRow.hasOwnProperty(key)) {
														combinedRow[key] = matchedData[key];
													}
												}

												combinedData.push(combinedRow);
												//return combinedData;
											}
										}

										// In ra mảng dữ liệu kết hợp
										console.log(combinedData);
										var cangDi = document.getElementById('codeDeparture');	
										var cangDen = document.getElementById('codeDestination');	
										var ngayhl = document.getElementById('effectiveFromDate');	
										var ngayhhl = document.getElementById('validUntilDate');	
										var ngayct = getDateFunction();		
										var msthue = document.getElementById('taxCode');		
										var dienthoai = document.getElementById('numberPhone');
										var email = document.getElementById('customerEmail');
										var nguoilh = document.getElementById('customerContact');
										var tenkh = document.getElementById('customerName');
										var tenkh2 = document.getElementById('internationalName');
										var diachi = document.getElementById('customerAddress');
										var str = document.getElementById('checkContainerList');
										var status = "1";
										var diengiai = document.getElementById('explainQuote');
										var t_tien2 = 0;
										var t_tien_nt2 = 0;
										var mant = "";
										var tygia = 0;
										var madvt = "";
										var madkphi = "";
										var maphi = "";
										var lvc = 0;
										var tgvc = 0;
										var makh = "";
										var unitid = 1;
										var tsoluong = 0;
										var ttongtrongluong = 0;
										var mact = 'YG1';
										var strMaster = "";
											
											
										var strDetail = "";
										combinedData.forEach((input, index) => {
											var macong = input['ma_cong'];
											var tencong = input['ten_cong'];
											var tenloai = input['ten_loai'];
											var soluong = input['so_luong'];
											tsoluong += parseFloat(soluong);
											var trongluong = input['trong_luong'];
											var tongtrongluong = input['tong_trong_luong'];
											ttongtrongluong += parseFloat(tongtrongluong);
											var soc = input['soc_yn'];									
											var mota = input['dien_giai'];
											var maloai = input['ma_loai'];
											
											var cmd = "insert into v11(id, line, unit_id, ma_kh, ma_noi_di, ma_noi_den, ma_nt, " + 
											"ngay_ct, so_ct, dien_giai, ma_cong, dvt, ma_dvt, soc_yn, " + 
											"ma_loai, ma_vt, ma_kho, ma_lo, ma_vi_tri, he_so, so_luong, " + 
											"ty_trong, tong_trong, ct_km, gia, gia_nt, tien, tien_nt, " + 
											"gia1, gia_nt1, gia2, gia_nt2, tien2, tien_nt2, tl_ck, " + 
											"ck, ck_nt, thue_suat, thue_nt, thue, ma_bp, ma_vv, " +
											"status) " +
											
											
											"select @id, " + index + ", 1, '', '" + cangDi + "', '" + cangDen + "', '', " +
											"'" + getDateFunction() + "', @so_ct, N'" + mota + "', '" + macong + "', '', '', " + soc + ", " +
											"'" + maloai + "', '', '', '', '', 0, " + soluong + ", " +
											trongluong + ", " + tongtrongluong + ", 1, 0, 0, 0, 0, " +
											"0, 0, 0, 0, 0, 0, 0, " +
											"0, 0, 0, 0, 0, '', '', " +
											"'" + status + "';"
											strDetail += cmd;				
										});
										
										
										strMaster = "insert into s11(id, unit_id, ma_ct, ngay_ct, ngay_lct, i_so_ct, so_ct, " + 
										"ten_kh, ten_kh2, ma_so_thue, nguoi_lh, dia_chu, dien_thoai, email, " +
										"ma_nk, ma_ngv, ma_gd, ma_tt, ma_nt, ty_gia, ma_cong, " + 
										"ma_loai, ma_noi_di, ma_noi_den, ma_dk_gh, ma_dk_nh, ma_qg, ma_ttp, " + 
										"ma_hang, ma_kh, ma_phi, ngay_hl, ngay_hld, status, ong_ba, " + 
										"dien_giai, ma_nvbh, ma_dc, ma_ptvc, ma_pttt, ma_ptgh, dia_chi, " + 
										"cvc_yn, xk_yn, nk_yn, pp_yn, t_so_luong, t_tien_nt, t_tien, " + 
										"t_tien_nt2, t_tien2, t_ck_nt, t_ck, t_hh_nt, t_hh, t_tong_trong, " + 
										"t_thue_nt, t_thue, t_tt_nt, t_tt, user_id0, user_id2, datetime0, datetime2) " +
										
										
										"select @id, 1, '" + mact + "', '" + getDateFunction() + "', '" + getDateFunction() + "', @i_so_ct, @so_ct, " + 
										"N'" + tenkh.value + "', N'" + tenkh2.value + "', '" + msthue.value + "', N'" + nguoilh.value + "', N'', '" + dienthoai.value + "', '" + email.value + "', " +
										"'', 1, '', '', '', 1, '" + str.value + "', " + 
										"'', '" + cangDi.value + "', '" + cangDen.value + "', '', '', '', '', " +
										"'', '', '', '" + ngayhl.value + "', '" + ngayhhl.value + "', '" + status + "', '', " +
										"N'" + diengiai.value + "', '', '', '', '', '', N'" + diachi.value + "', " +
										"1, 1, 1, 1, " + tsoluong + ", 0, 0, " +
										"0, 0, 0, 0, 0, 0, " + ttongtrongluong + ", " +
										"0, 0, 0, 0, @user_id0, @user_id2, '" + getDateFunction() + "', '" + getDateFunction() + "';"

										
										console.log(strMaster);
										console.log(strDetail);
										
										
										var m = new Memvars();	
										var p = window.location.href.toString();
										p = p.substring(0, p.indexOf("Main/")) + 'AppService/EService.asmx/' + "GetData";//GetValue		
										var controller = "st_Insert_MDetail_YCBG";
										
										
										m.val('vouchercode', 'C', mact);
										m.val('table', 'C', 's11');
										m.val('master', 'C', strMaster);
										m.val('detail', 'C', strDetail);
										
										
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
												console.log(msg);		
												setPopupAlert('Thành công YCBG', 'show', 'success');										
											},
											error: function (e) {
											// loi o day
												console.log(e);	
												setPopupAlert('Thất bại YCBG', 'hide', 'error');
											}
										});
									}
									//return null;
								} else if (type === 'LCL') {
									// Kiểm tra cảng đi, cảng đến, ngày đi và ngày đến
									if (numberPhone.value.trim() === '') {
										numberPhone.classList.add('error');
										numberPhone.focus();
										return false;
									} else {
										numberPhone.classList.remove('error');
								
										// Khởi tạo mảng để lưu trữ các hàng
										var combinedData = [];

										// Truy xuất tất cả các hàng trong bảng
										var table = document.getElementById(table);
										var tbody = table.querySelector('tbody');
										var rows = tbody.querySelectorAll('tr');

										// Duyệt qua từng hàng trong bảng
										for (var i = 0; i < rows.length; i++) {
											var row = rows[i];
											var maKien = row.cells[0].querySelector('input'); // Truy xuất ô nhập liệu trong ô hàng đầu tiên
											var maKienValue = maKien.value; // Lấy giá trị của ô nhập liệu
											// Kiểm tra cảng đi, cảng đến, ngày đi và ngày đến
											if (maKien.value.trim() === '') {
												maKien.classList.add('error');
												maKien.focus();
												return false;
											} else {
												maKien.classList.remove('error');

												var matchedData = data.find(item => item.ma_kien === maKienValue);										

												if (matchedData) {
													var combinedRow = {};

													for (var j = 0; j < row.cells.length - 1; j++) {
														var cell = row.cells[j];
														var columnHeader = table.rows[0].cells[j].getAttribute('name');
														var input = cell.querySelector('input[name="' + columnHeader.toLowerCase().replace(/\s+/g, '_') + '"]');
														
														// Kiểm tra nếu là ô chứa checkbox
														if (input && input.type === 'checkbox') {
															// Gán giá trị của checkbox (true nếu được chọn, false nếu không)
															combinedRow[columnHeader] = input.checked === true ? 1 : 0;
														} else if (input) {
															// Kiểm tra nếu là ô chứa input
															combinedRow[columnHeader] = input.value;
														} else {
															// Nếu không phải là ô chứa input, có thể là ô chứa select
															var select = cell.querySelector('select[name="' + columnHeader.toLowerCase().replace(/\s+/g, '_') + '"]');
															if (select) {
																// Nếu là ô chứa select và có một lựa chọn được chọn
																combinedRow[columnHeader] = select.selectedIndex !== -1 ? select.options[select.selectedIndex].value : ''; // Kiểm tra xem đã chọn một option hay chưa
															} else {
																// Nếu không phải là ô chứa input hoặc select
																combinedRow[columnHeader] = cell.textContent.trim();
															}
														}
													}

													for (var key in matchedData) {
														if (!combinedRow.hasOwnProperty(key)) {
															combinedRow[key] = matchedData[key];
														}
													}

													combinedData.push(combinedRow);
													//return combinedData;
												}
											}
										}
										
										console.log(combinedData);
										
										var ngayhl = document.getElementById('effectiveFromDate');	
										var ngayhhl = document.getElementById('validUntilDate');
										var cangDi = document.getElementById('codeDeparture');	
										var cangDen = document.getElementById('codeDestination');										
										var ngayct = getDateFunction();		
										var msthue = document.getElementById('taxCode');		
										var dienthoai = document.getElementById('numberPhone');
										var email = document.getElementById('customerEmail');
										var nguoilh = document.getElementById('customerContact');
										var tenkh = document.getElementById('customerName');
										var tenkh2 = document.getElementById('internationalName');
										var diachi = document.getElementById('customerAddress');
										var str = document.getElementById('checkContainerList');
										var status = "1";
										var diengiai = document.getElementById('explainQuote');
										var t_tien2 = 0;
										var t_tien_nt2 = 0;
										var mant = "";
										var tygia = 0;
										var madvt = "";
										var madkphi = "";
										var maphi = "";
										var lvc = 0;
										var tgvc = 0;
										var makh = "";
										var unitid = 1;
										var tsoluong = 0;
										var ttongtrongluong = 0;
										var ttongtykhoi = 0;
										var mact = 'YG2';
										var strMaster = "";								

							
										var strDetail = "";
										combinedData.forEach((input, index) => {
											var makien = input['ma_kien'];
											var tenkien = input['ten_cong'];
											var nhomhang = input['ma_nhomhang'];
											var soluong = input['so_luong'];
											tsoluong += parseFloat(soluong);
											var trongluong = input['trong_luong'];
											var tongtrongluong = input['tong_trong_luong'];
											ttongtrongluong += parseFloat(tongtrongluong);
											var tykhoi = input['ty_khoi'];
											var tongtykhoi = input['tong_ty_khoi'];
											ttongtykhoi += parseFloat(tongtykhoi);
											var ttimo = input['tt_imo'];									
											var soun = input['so_un'];									
											var mota = input['dien_giai'];
								
											var cmd = "insert into v12(id, line, unit_id, ma_kh, ma_nt, " + 
											"ngay_ct, so_ct, dien_giai, ma_noi_di, ma_noi_den, ma_kien, " +
											"ty_khoi, tong_khoi, so_kien, ma_nhomhang, tt_imo, so_un, ma_cong, " +
											"dvt, ma_dvt, soc_yn, ma_vt, ma_kho, ma_lo, ma_vi_tri, he_so, so_luong, " +
											"ty_trong, tong_trong, ct_km, gia, gia_nt, tien, tien_nt, " + 
											"gia1, gia_nt1, gia2, gia_nt2, tien2, tien_nt2, tl_ck, " + 
											"ck, ck_nt, thue_suat, thue_nt, thue, ma_bp, ma_vv, status) " +
											
											"select @id, " + index + ", 1, '', '', " +
											"'" + getDateFunction() + "', @so_ct, N'" + mota + "', '" + cangDi.value + "', '" + cangDen.value + "', '" + makien + "', " +
											tykhoi + ", " + tongtykhoi + ", 1, N'" + nhomhang + "', N'" + ttimo + "', N'" + soun + "', '', " + 
											"'', '', 1, '', '', '', '', 0, " + soluong + ", " +
											trongluong + ", " + tongtrongluong + ", 1, 0, 0, 0, 0, " +
											"0, 0, 0, 0, 0, 0, 0, " +
											"0, 0, 0, 0, 0, '', '', '" + status + "';"
											strDetail += cmd;				
										});		


										strMaster = "insert into s12(id, unit_id, ma_ct, ngay_ct, ngay_lct, i_so_ct, so_ct, " + 												
												"ma_nk, ma_ngv, ma_gd, ma_tt, ma_nt, ty_gia, t_tong_khoi, " + 
												"ten_kh, ten_kh2, ma_so_thue, nguoi_lh, dia_chu, dien_thoai, email, " +
												"ma_noi_di, ma_noi_den, ma_dk_gh, ma_dk_nh, " + 
												"ma_hang, ma_kh, ngay_hl, ngay_hld, status, ong_ba, " + 
												"dien_giai, ma_nvbh, ma_dc, ma_ptvc, ma_pttt, ma_ptgh, dia_chi, " + 
												"cvc_yn, xk_yn, nk_yn, pp_yn, t_so_luong, t_tien_nt, t_tien, " + 
												"t_tien_nt2, t_tien2, t_ck_nt, t_ck, t_tong_trong, " + 
												"t_thue_nt, t_thue, t_tt_nt, t_tt, user_id0, user_id2, datetime0, datetime2, t_phi) " +
												
												
												"select @id, 1, '" + mact + "', '" + getDateFunction() + "', '" + getDateFunction() + "', @i_so_ct, @so_ct, " + 
												"'', 1, '', '', '', 1, " + ttongtykhoi + ", " + 
												"N'" + tenkh.value + "', N'" + tenkh2.value + "', '" + msthue.value + "', N'" + nguoilh.value + "', N'', '" + dienthoai.value + "', '" + email.value + "', " +
												"'" + cangDi.value + "', '" + cangDen.value + "', '', '', " +
												"'', '', '" + ngayhl.value + "', '" + ngayhhl.value + "', '" + status + "', '', " +
												"N'" + diengiai.value + "', '', '', '', '', '', N'" + diachi.value + "', " +
												"1, 1, 1, 1, " + tsoluong + ", 0, 0, " +
												"0, 0, 0, 0, " + ttongtrongluong + ", " +
												"0, 0, 0, 0, @user_id0, @user_id2, '" + getDateFunction() + "', '" + getDateFunction() + "', 0;"										
						
						
										console.log(strMaster);
										console.log(strDetail);
						
						
										var m = new Memvars();	
										var p = window.location.href.toString();
										p = p.substring(0, p.indexOf("Main/")) + 'AppService/EService.asmx/' + "GetData";//GetValue		
										var controller = "st_Insert_MDetail_YCBG";
										
										
										m.val('vouchercode', 'C', mact);
										m.val('table', 'C', 's12');
										m.val('master', 'C', strMaster);
										m.val('detail', 'C', strDetail);								
										
										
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
												setPopupAlert('Thành công YCBG', 'show', 'success');												
											},
											error: function (e) {
												// loi o day
												console.log(e);
												setPopupAlert('Thất bại YCBG', 'hide', 'error');
											}
										});
										//return null;
									}
								} else if (type === 'AIR') {
									console.log("Báo giá AIR");
									// Kiểm tra cảng đi, cảng đến, ngày đi và ngày đến
									if (numberPhone.value.trim() === '') {
										numberPhone.classList.add('error');
										numberPhone.focus();
										return false;
									} else {
										numberPhone.classList.remove('error');
								
										// Khởi tạo mảng để lưu trữ các hàng
										var combinedData = [];

										// Truy xuất tất cả các hàng trong bảng
										var table = document.getElementById(table);
										var tbody = table.querySelector('tbody');
										var rows = tbody.querySelectorAll('tr');

										// Duyệt qua từng hàng trong bảng
										for (var i = 0; i < rows.length; i++) {
											var row = rows[i];
											var maKien = row.cells[0].querySelector('input'); // Truy xuất ô nhập liệu trong ô hàng đầu tiên
											var maKienValue = maKien.value; // Lấy giá trị của ô nhập liệu
											// Kiểm tra cảng đi, cảng đến, ngày đi và ngày đến
											if (maKien.value.trim() === '') {
												maKien.classList.add('error');
												maKien.focus();
												return false;
											} else {
												maKien.classList.remove('error');

												var matchedData = data.find(item => item.ma_kien === maKienValue);										

												if (matchedData) {
													var combinedRow = {};

													for (var j = 0; j < row.cells.length - 1; j++) {
														var cell = row.cells[j];
														var columnHeader = table.rows[0].cells[j].getAttribute('name');
														var input = cell.querySelector('input[name="' + columnHeader.toLowerCase().replace(/\s+/g, '_') + '"]');
														
														// Kiểm tra nếu là ô chứa checkbox
														if (input && input.type === 'checkbox') {
															// Gán giá trị của checkbox (true nếu được chọn, false nếu không)
															combinedRow[columnHeader] = input.checked === true ? 1 : 0;
														} else if (input) {
															// Kiểm tra nếu là ô chứa input
															combinedRow[columnHeader] = input.value;
														} else {
															// Nếu không phải là ô chứa input, có thể là ô chứa select
															var select = cell.querySelector('select[name="' + columnHeader.toLowerCase().replace(/\s+/g, '_') + '"]');
															if (select) {
																// Nếu là ô chứa select và có một lựa chọn được chọn
																combinedRow[columnHeader] = select.selectedIndex !== -1 ? select.options[select.selectedIndex].value : ''; // Kiểm tra xem đã chọn một option hay chưa
															} else {
																// Nếu không phải là ô chứa input hoặc select
																combinedRow[columnHeader] = cell.textContent.trim();
															}
														}
													}

													for (var key in matchedData) {
														if (!combinedRow.hasOwnProperty(key)) {
															combinedRow[key] = matchedData[key];
														}
													}

													combinedData.push(combinedRow);
													//return combinedData;
												}
											}
										}
										
										console.log(combinedData);
										
										var ngayhl = document.getElementById('effectiveFromDate');	
										var ngayhhl = document.getElementById('validUntilDate');
										var cangDi = document.getElementById('codeDeparture');	
										var cangDen = document.getElementById('codeDestination');										
										var ngayct = getDateFunction();		
										var msthue = document.getElementById('taxCode');		
										var dienthoai = document.getElementById('numberPhone');
										var email = document.getElementById('customerEmail');
										var nguoilh = document.getElementById('customerContact');
										var tenkh = document.getElementById('customerName');
										var tenkh2 = document.getElementById('internationalName');
										var diachi = document.getElementById('customerAddress');
										var str = document.getElementById('checkContainerList');
										var status = "1";
										var diengiai = document.getElementById('explainQuote');
										var t_tien2 = 0;
										var t_tien_nt2 = 0;
										var mant = "";
										var tygia = 0;
										var madvt = "";
										var madkphi = "";
										var maphi = "";
										var lvc = 0;
										var tgvc = 0;
										var makh = "";
										var unitid = 1;
										var tsoluong = 0;
										var ttongtrongluong = 0;
										var ttongtykhoi = 0;
										var mact = 'YG3';
										var strMaster = "";								

							
										var strDetail = "";
										combinedData.forEach((input, index) => {
											var makien = input['ma_kien'];
											var tenkien = input['ten_cong'];
											var nhomhang = input['ma_nhomhang'];
											var soluong = input['so_luong'];
											tsoluong += parseFloat(soluong);
											var trongluong = input['trong_luong'];
											var tongtrongluong = input['tong_trong_luong'];
											ttongtrongluong += parseFloat(tongtrongluong);
											var tykhoi = input['ty_khoi'];
											var tongtykhoi = input['tong_ty_khoi'];
											ttongtykhoi += parseFloat(tongtykhoi);
											var ttimo = input['tt_imo'];									
											var soun = input['so_un'];									
											var mota = input['dien_giai'];
								
											var cmd = "insert into v13(id, line, unit_id, ma_kh, ma_nt, " + 
											"ngay_ct, so_ct, dien_giai, ma_noi_di, ma_noi_den, ma_kien, " +
											"ty_khoi, tong_khoi, so_kien, ma_nhomhang, tt_imo, so_un, ma_cong, " +
											"dvt, ma_dvt, soc_yn, ma_vt, ma_kho, ma_lo, ma_vi_tri, he_so, so_luong, " +
											"ty_trong, tong_trong, ct_km, gia, gia_nt, tien, tien_nt, " + 
											"gia1, gia_nt1, gia2, gia_nt2, tien2, tien_nt2, tl_ck, " + 
											"ck, ck_nt, thue_suat, thue_nt, thue, ma_bp, ma_vv, status) " +
											
											"select @id, " + index + ", 1, '', '', " +
											"'" + getDateFunction() + "', @so_ct, N'" + mota + "', '" + cangDi.value + "', '" + cangDen.value + "', '" + makien + "', " +
											tykhoi + ", " + tongtykhoi + ", 1, N'" + nhomhang + "', N'" + ttimo + "', N'" + soun + "', '', " + 
											"'', '', 1, '', '', '', '', 0, " + soluong + ", " +
											trongluong + ", " + tongtrongluong + ", 1, 0, 0, 0, 0, " +
											"0, 0, 0, 0, 0, 0, 0, " +
											"0, 0, 0, 0, 0, '', '', '" + status + "';"
											strDetail += cmd;				
										});		


										strMaster = "insert into s13(id, unit_id, ma_ct, ngay_ct, ngay_lct, i_so_ct, so_ct, " + 												
												"ma_nk, ma_ngv, ma_gd, ma_tt, ma_nt, ty_gia, t_tong_khoi, " + 
												"ten_kh, ten_kh2, ma_so_thue, nguoi_lh, dia_chu, dien_thoai, email, " +
												"ma_noi_di, ma_noi_den, ma_dk_gh, ma_dk_nh, " + 
												"ma_hang, ma_kh, ngay_hl, ngay_hld, status, ong_ba, " + 
												"dien_giai, ma_nvbh, ma_dc, ma_ptvc, ma_pttt, ma_ptgh, dia_chi, " + 
												"cvc_yn, xk_yn, nk_yn, pp_yn, t_so_luong, t_tien_nt, t_tien, " + 
												"t_tien_nt2, t_tien2, t_ck_nt, t_ck, t_tong_trong, " + 
												"t_thue_nt, t_thue, t_tt_nt, t_tt, user_id0, user_id2, datetime0, datetime2) " +
												
												
												"select @id, 1, '" + mact + "', '" + getDateFunction() + "', '" + getDateFunction() + "', @i_so_ct, @so_ct, " + 
												"'', 1, '', '', '', 1, " + ttongtykhoi + ", " + 
												"N'" + tenkh.value + "', N'" + tenkh2.value + "', '" + msthue.value + "', N'" + nguoilh.value + "', N'', '" + dienthoai.value + "', '" + email.value + "', " +
												"'" + cangDi.value + "', '" + cangDen.value + "', '', '', " +
												"'', '', '" + ngayhl.value + "', '" + ngayhhl.value + "', '" + status + "', '', " +
												"N'" + diengiai.value + "', '', '', '', '', '', N'" + diachi.value + "', " +
												"1, 1, 1, 1, " + tsoluong + ", 0, 0, " +
												"0, 0, 0, 0, " + ttongtrongluong + ", " +
												"0, 0, 0, 0, @user_id0, @user_id2, '" + getDateFunction() + "', '" + getDateFunction() + "';"										
						
						
										console.log(strMaster);
										console.log(strDetail);
						
						
										var m = new Memvars();	
										var p = window.location.href.toString();
										p = p.substring(0, p.indexOf("Main/")) + 'AppService/EService.asmx/' + "GetData";//GetValue		
										var controller = "st_Insert_MDetail_YCBG";
										
										
										m.val('vouchercode', 'C', mact);
										m.val('table', 'C', 's13');
										m.val('master', 'C', strMaster);
										m.val('detail', 'C', strDetail);								
										
										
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
												setPopupAlert('Thành công YCBG', 'show', 'success');												
											},
											error: function (e) {
												// loi o day
												console.log(e);
												setPopupAlert('Thất bại YCBG', 'hide', 'error');
											}
										});
										//return null;
									}
								} else {}
							}
							
							function populateTableQuote(data, table, columnOrder, tableType, maList) {
								var isFirstHeaderQuoteFCL = true; // Biến đếm để kiểm tra xem th có phải là th đầu tiên không
								var isFirstHeaderQuoteLCL = true; // Biến đếm để kiểm tra xem th có phải là th đầu tiên không
								var isFirstHeaderQuoteAIR = true; // Biến đếm để kiểm tra xem th có phải là th đầu tiên không
								if (tableType === 'FCL') {
									while (table.firstChild) {
										table.removeChild(table.firstChild);
									}

									// Generate table header
									var thead = table.createTHead(); // Tạo một phần thead mới
									var headerRow = thead.insertRow(); // Tạo một hàng mới trong thead
								
									columnOrder.forEach(header => {
										var th = document.createElement('th');
										th.textContent = header;
										th.setAttribute("name", header);
										if (isFirstHeaderQuoteFCL) {
											th.classList.add("field-warning"); // Thêm class field-warning vào th đầu tiên
											isFirstHeaderQuoteFCL = false; // Đặt isFirstHeaderQuoteFCL thành false để không thêm class field-warning vào các th sau
										}
										headerRow.appendChild(th);
									});

									// Populate table body with data
									var tbody = table.createTBody(); // Tạo một phần tbody mới
									data.forEach(item => {
										if (maList.includes(item.ma_cong)) {
											var row = tbody.insertRow(); // Tạo một hàng mới trong tbody
											columnOrder.forEach(header => {
												var cell = row.insertCell(); // Tạo một ô mới trong hàng
												if (item.hasOwnProperty(header)) {
													cell.textContent = item[header];
												} else {
													if (header === 'so_luong' || header === 'trong_luong') {
														var input = document.createElement('input');
														input.type = 'text';
														input.value = 1;
														if (header === 'so_luong') {
															input.setAttribute("name", header);
														} else {
															input.setAttribute("name", header);
														}
														input.classList.add("form-control", "materail-input", "bg-transparent");
														cell.appendChild(input);
													} else if (header === 'tong_trong_luong') {
														var tongTrongLuong = document.createElement('input');
														tongTrongLuong.type = 'text';
														tongTrongLuong.value = 1;
														tongTrongLuong.readOnly = true; // Chỉ đọc
														tongTrongLuong.setAttribute("name", header);
														tongTrongLuong.classList.add("form-control", "materail-input", "bg-transparent");
														cell.appendChild(tongTrongLuong); // Thêm input vào ô
													} else if (header === 'soc_yn') {
														var checkbox = document.createElement('input');
														checkbox.type = 'checkbox';
														// Nếu biến soc_yn tồn tại và có giá trị true, check checkbox
														checkbox.checked = window.soc_yn && window.soc_yn === true;
														checkbox.addEventListener('change', function() {
															window.soc_yn = this.checked;
														});
														checkbox.classList.add("form-control", "materail-input", "bg-transparent");
														checkbox.setAttribute("name", header);
														cell.appendChild(checkbox); // Thêm checkbox vào ô
													} else {
														var defaultValue = ''; // Đặt giá trị mặc định là 1
														var input = document.createElement('input');
														input.type = 'text';
														input.value = defaultValue; // Đặt giá trị mặc định của input là 1
														input.classList.add("form-control", "materail-input", "bg-transparent");
														input.setAttribute("name", header);
														cell.appendChild(input); // Thêm input vào ô
													}
												}
											});
											row.addEventListener('click', () => {
												//console.log("Click Table Detaild");
											});
										}
									});
								} else if (tableType === 'LCL' || tableType === 'AIR') {
									if (tableType === 'LCL') {
										while (table.firstChild) {
											table.removeChild(table.firstChild);
										}

										// Generate table header
										var thead = table.createTHead(); // Tạo một phần thead mới
										var headerRow = thead.insertRow(); // Tạo một hàng mới trong thead
										var tbody = table.createTBody(); // Tạo một phần tbody mới
										var rowIndex = 0; // Lấy chỉ mục của dòng mới được tạo ra
										//var rowIndex = newRow.rowIndex; // Lấy chỉ mục của dòng mới được tạo ra

										// Thêm các tiêu đề vào hàng trong thead
										columnOrder.forEach(header => {
											if (header === "function") {
												// Thêm nút "Add Row" vào cuối bảng
												var addRowButton = document.createElement('button');
												addRowButton.textContent = 'Add Row';
												addRowButton.type = "button";

												// Thêm sự kiện click cho nút "Add Row"
												addRowButton.addEventListener('click', function() {
													var newRow = tbody.insertRow(); // Tạo một hàng mới trong tbody											
													columnOrder.forEach(header => {
														if (header != 'function') {
															var cell = newRow.insertCell(); // Tạo một ô mới trong hàng
															if (header === 'so_luong' || header === 'trong_luong' || header === 'ty_khoi' ) {
																var defaultValue = 1;
																if (header === 'so_luong') {
																	var input = document.createElement('input');
																	input.type = 'text';
																	input.value = 1;
																	input.setAttribute("name", header);
																	input.classList.add("form-control", "materail-input", "bg-transparent");
																	cell.appendChild(input);
																} else if (header === 'trong_luong') {
																	var input = document.createElement('input');
																	input.type = 'text';
																	input.value = formatNumberNoComma(document.getElementById("checkWeightLimit").value) != '' ? formatNumberNoComma(document.getElementById("checkWeightLimit").value) : defaultValue;
																	input.setAttribute("name", header);
																	input.classList.add("form-control", "materail-input", "bg-transparent");
																	cell.appendChild(input);
																} else if (header === 'ty_khoi') {
																	var input = document.createElement('input');
																	input.type = 'text';
																	input.value = formatNumberNoComma(document.getElementById("checkVolumeLimit").value) != '' ? formatNumberNoComma(document.getElementById("checkVolumeLimit").value) : defaultValue;
																	input.setAttribute("name", header);
																	input.classList.add("form-control", "materail-input", "bg-transparent");
																	cell.appendChild(input);
																} else {}
															} else if (header === 'ma_kien') {
																var defaultValue = ''; // Đặt giá trị mặc định là 1
																var input = document.createElement('input');
																input.type = 'text';
																input.value = defaultValue; // Đặt giá trị mặc định của input là 1
																input.classList.add("form-control", "materail-input", "bg-transparent");
																//input.setAttribute("name", header + "_LCL" + rowIndex);
																input.setAttribute("name", header);
																input.setAttribute("id", header + "_LCL" + rowIndex);
																cell.appendChild(input); // Thêm input vào ô
															} else if (header === 'tong_trong_luong') {
																var defaultValue = 1; // Đặt giá trị mặc định là 1
																var tongTrongLuong = document.createElement('input');
																tongTrongLuong.type = 'text';
																tongTrongLuong.value = formatNumberNoComma(newRow.querySelector('[name=so_luong]').value) * formatNumberNoComma(newRow.querySelector('[name=trong_luong]').value);
																tongTrongLuong.readOnly = true; // Chỉ đọc
																tongTrongLuong.setAttribute("name", header);
																tongTrongLuong.classList.add("form-control", "materail-input", "bg-transparent");
																cell.appendChild(tongTrongLuong); // Thêm input vào ô
															} else if (header === 'tong_ty_khoi') {
																var defaultValue = 1; // Đặt giá trị mặc định là 1
																var tongTyKhoi = document.createElement('input');
																tongTyKhoi.type = 'text';
																tongTyKhoi.value = formatNumberNoComma(newRow.querySelector('[name=so_luong]').value) * formatNumberNoComma(newRow.querySelector('[name=ty_khoi]').value);
																tongTyKhoi.readOnly = true; // Chỉ đọc
																tongTyKhoi.setAttribute("name", header);
																tongTyKhoi.classList.add("form-control", "materail-input", "bg-transparent");
																cell.appendChild(tongTyKhoi); // Thêm input vào ô
															} else if (header === 'ten_kien') { 
																var defaultValue = ''; // Đặt giá trị mặc định là 1
																var input = document.createElement('input');
																input.type = 'text';
																input.value = defaultValue; // Đặt giá trị mặc định của input là 1
																input.classList.add("form-control", "materail-input", "bg-transparent");
																//input.setAttribute("name", header + "_LCL" + rowIndex);
																input.setAttribute("name", header);
																input.setAttribute("id", header + "_LCL" + rowIndex);
																cell.appendChild(input); // Thêm input vào ô
															} else if (header === 'ma_nhomhang') {
																var m = new Memvars();
																var p = window.location.href.toString();
																p = p.substring(0, p.indexOf("Main/")) + 'AppService/EService.asmx/' + "GetData"; //GetValue		
																var controller = "loaddulieutable";

																m.val('query', 'C', "select * from dmnhomhh");
																$.ajax({
																	type: "POST",
																	url: p,
																	header: '',
																	data: JSON.stringify({
																		controller: controller,
																		oMemvar: m.val()
																	}),
																	contentType: "application/json; charset=utf-8",
																	dataType: "json",
																	timeout: 30000,
																	success: function(msg, s) {
																		// ket qua o day
																		console.log(msg.d);
																		var data = (msg.d);
																		// Tạo phần tử select
																		var select = document.createElement('select');
																		select.classList.add("form-control", "materail-input", "bg-transparent");
																		select.setAttribute("name", header);

																		// Tạo và thêm option vào select
																		data.forEach(optionData => {
																			var option = document.createElement('option');
																			option.value = optionData.ma_nhom;
																			option.textContent = optionData.ten_nhom;
																			select.appendChild(option);
																		});

																		// Thêm sự kiện change cho select
																		select.addEventListener('change', function() {
																			window.soc_yn = this.value; // Lưu giá trị của option được chọn vào biến window.soc_yn
																		});

																		// Thêm select vào ô cell
																		cell.appendChild(select);
																	},
																	error: function(e) {
																		// loi o day
																		console.log(e);
																	}
																});
															} else {
																var defaultValue = ''; // Đặt giá trị mặc định là 1
																var input = document.createElement('input');
																input.type = 'text';
																input.value = defaultValue; // Đặt giá trị mặc định của input là 1
																input.classList.add("form-control", "materail-input", "bg-transparent");
																input.setAttribute("name", header);
																cell.appendChild(input); // Thêm input vào ô
															}
														}
													});

													// Thêm nút "Delete" vào hàng mới
													var buttonCell = newRow.insertCell(); // Tạo ô chứa nút "Delete"
													buttonCell.classList.add('d-flex', 'align-items-center', 'justify-content-center');
													var deleteButton = document.createElement('button');
													deleteButton.textContent = 'Delete';
													deleteButton.classList.add('btn-sm', 'btn-danger');
													deleteButton.type = 'button';

													// Thêm sự kiện click cho nút "Delete"
													deleteButton.addEventListener('click', function(event) {
														var row = event.target.parentElement.parentElement; // Lấy hàng chứa nút "Delete"
														tbody.removeChild(row); // Xóa hàng
													});
													buttonCell.appendChild(deleteButton);

													newRow.addEventListener('click', () => {
														//console.log("Click Table Detaild");
													});
													
													// Đặt sự kiện input cho các ô số lượng và trọng lượng trong mỗi dòng													
													var soLuongInput = newRow.querySelector('[name=so_luong]');
													var trongLuongInput = newRow.querySelector('[name=trong_luong]');
													var tyKhoiInput = newRow.querySelector('[name=ty_khoi]');
													var tongTrongLuongInput = newRow.querySelector('[name=tong_trong_luong]');
													var tongTyKhoiInput = newRow.querySelector('[name=tong_ty_khoi]');

													soLuongInput.addEventListener('input', function() {
														var soLuong = parseFloat(soLuongInput.value) || 1;
														var trongLuong = parseFloat(trongLuongInput.value) || 1;
														var tyKhoi = parseFloat(tyKhoiInput.value) || 1;
														tongTrongLuongInput.value = soLuong * trongLuong;
														tongTyKhoiInput.value = soLuong * tyKhoi;
													});

													trongLuongInput.addEventListener('input', function() {
														var soLuong = parseFloat(soLuongInput.value) || 1;
														var trongLuong = parseFloat(trongLuongInput.value) || 1;
														tongTrongLuongInput.value = soLuong * trongLuong;
													});
													
													tyKhoiInput.addEventListener('input', function() {
														var soLuong = parseFloat(soLuongInput.value) || 1;
														var tyKhoi = parseFloat(tyKhoiInput.value) || 1;
														tongTyKhoiInput.value = soLuong * tyKhoi;
													});
													
													var maKienInput = newRow.querySelector('[name=ma_kien]');
													var tenKienInput = newRow.querySelector('[name=ten_kien]');

													maKienInput.addEventListener('click', function() {
														getDataInPopup('KIEN');
														var idOfMaKienInput = this.id; // Lấy id của phần tử maKienInput được click
														var idOfTenKienInput = tenKienInput.id; // Lấy id của phần tử maKienInput được click
														var soLuong = parseFloat(soLuongInput.value) || 1;
														var kienSaveBtn = document.getElementById("kienSaveBtn");
														kienSaveBtn.setAttribute("onclick", "setDataInPopup('KIEN', '" + idOfMaKienInput + "', '" + idOfTenKienInput + "')");
													});
													
													rowIndex += 1;
												});
												
												// Tự động kích hoạt sự kiện change cho option đầu tiên
												addRowButton.dispatchEvent(new Event('click'));

												var th = document.createElement('th');
												th.classList.add('th-add-row');
												addRowButton.setAttribute("name", header); // Đặt thuộc tính name cho button (nếu cần)
												addRowButton.classList.add('btn-add-row', 'btn-sm', 'btn-success');
												th.appendChild(addRowButton); // Thêm button vào thẻ <th>
												headerRow.appendChild(th); // Thêm ô vào hàng header
																					
																							
											} else {
												var th = document.createElement('th');
												th.textContent = header;
												th.setAttribute("name", header);
												if (isFirstHeaderQuoteLCL) {
													th.classList.add("field-warning"); // Thêm class field-warning vào th đầu tiên
													isFirstHeaderQuoteLCL = false; // Đặt isFirstHeaderQuoteLCL thành false để không thêm class field-warning vào các th sau
												}
												headerRow.appendChild(th);
											}
										});																	
									} else if (tableType === 'AIR') {
										while (table.firstChild) {
											table.removeChild(table.firstChild);
										}

										// Generate table header
										var thead = table.createTHead(); // Tạo một phần thead mới
										var headerRow = thead.insertRow(); // Tạo một hàng mới trong thead
										var tbody = table.createTBody(); // Tạo một phần tbody mới
										var rowIndex = 0; // Lấy chỉ mục của dòng mới được tạo ra
										//var rowIndex = newRow.rowIndex; // Lấy chỉ mục của dòng mới được tạo ra

										// Thêm các tiêu đề vào hàng trong thead
										columnOrder.forEach(header => {
											if (header === "function") {
												// Thêm nút "Add Row" vào cuối bảng
												var addRowButton = document.createElement('button');
												addRowButton.textContent = 'Add Row';
												addRowButton.type = "button";

												// Thêm sự kiện click cho nút "Add Row"
												addRowButton.addEventListener('click', function() {
													rowIndex += 1;
													var newRow = tbody.insertRow(); // Tạo một hàng mới trong tbody											
													columnOrder.forEach(header => {
														if (header != 'function') {
															var cell = newRow.insertCell(); // Tạo một ô mới trong hàng
															if (header === 'so_luong' || header === 'trong_luong' || header === 'ty_khoi' ) {
																var defaultValue = 1;
																if (header === 'so_luong') {
																	var input = document.createElement('input');
																	input.type = 'text';
																	input.value = 1;
																	input.setAttribute("name", header);
																	input.classList.add("form-control", "materail-input", "bg-transparent");
																	cell.appendChild(input);
																} else if (header === 'trong_luong') {
																	var input = document.createElement('input');
																	input.type = 'text';
																	input.value = formatNumberNoComma(document.getElementById("checkWeightLimit").value) != '' ? formatNumberNoComma(document.getElementById("checkWeightLimit").value) : defaultValue;
																	input.setAttribute("name", header);
																	input.classList.add("form-control", "materail-input", "bg-transparent");
																	cell.appendChild(input);
																} else if (header === 'ty_khoi') {
																	var input = document.createElement('input');
																	input.type = 'text';
																	input.value = formatNumberNoComma(document.getElementById("checkVolumeLimit").value) != '' ? formatNumberNoComma(document.getElementById("checkVolumeLimit").value) : defaultValue;
																	input.setAttribute("name", header);
																	input.classList.add("form-control", "materail-input", "bg-transparent");
																	cell.appendChild(input);
																} else {}
															} else if (header === 'ma_kien') {
																var defaultValue = ''; // Đặt giá trị mặc định là 1
																var input = document.createElement('input');
																input.type = 'text';
																input.value = defaultValue; // Đặt giá trị mặc định của input là 1
																input.classList.add("form-control", "materail-input", "bg-transparent");
																//input.setAttribute("name", header + "_LCL" + rowIndex);
																input.setAttribute("name", header);
																input.setAttribute("id", header + "_AIR" + rowIndex);
																cell.appendChild(input); // Thêm input vào ô
															} else if (header === 'tong_trong_luong') {
																var defaultValue = 1; // Đặt giá trị mặc định là 1
																var tongTrongLuong = document.createElement('input');
																tongTrongLuong.type = 'text';
																tongTrongLuong.value = formatNumberNoComma(newRow.querySelector('[name=so_luong]').value) * formatNumberNoComma(newRow.querySelector('[name=trong_luong]').value);
																tongTrongLuong.readOnly = true; // Chỉ đọc
																tongTrongLuong.setAttribute("name", header);
																tongTrongLuong.classList.add("form-control", "materail-input", "bg-transparent");
																cell.appendChild(tongTrongLuong); // Thêm input vào ô
															} else if (header === 'tong_ty_khoi') {
																var defaultValue = 1; // Đặt giá trị mặc định là 1
																var tongTyKhoi = document.createElement('input');
																tongTyKhoi.type = 'text';
																tongTyKhoi.value = formatNumberNoComma(newRow.querySelector('[name=so_luong]').value) * formatNumberNoComma(newRow.querySelector('[name=ty_khoi]').value);
																tongTyKhoi.readOnly = true; // Chỉ đọc
																tongTyKhoi.setAttribute("name", header);
																tongTyKhoi.classList.add("form-control", "materail-input", "bg-transparent");
																cell.appendChild(tongTyKhoi); // Thêm input vào ô
															} else if (header === 'ten_kien') { 
																var defaultValue = ''; // Đặt giá trị mặc định là 1
																var input = document.createElement('input');
																input.type = 'text';
																input.value = defaultValue; // Đặt giá trị mặc định của input là 1
																input.classList.add("form-control", "materail-input", "bg-transparent");
																//input.setAttribute("name", header + "_LCL" + rowIndex);
																input.setAttribute("name", header);
																input.setAttribute("id", header + "_AIR" + rowIndex);
																cell.appendChild(input); // Thêm input vào ô
															} else if (header === 'ma_nhomhang') {
																var m = new Memvars();
																var p = window.location.href.toString();
																p = p.substring(0, p.indexOf("Main/")) + 'AppService/EService.asmx/' + "GetData"; //GetValue		
																var controller = "loaddulieutable";

																m.val('query', 'C', "select * from dmnhomhh");
																$.ajax({
																	type: "POST",
																	url: p,
																	header: '',
																	data: JSON.stringify({
																		controller: controller,
																		oMemvar: m.val()
																	}),
																	contentType: "application/json; charset=utf-8",
																	dataType: "json",
																	timeout: 30000,
																	success: function(msg, s) {
																		// ket qua o day
																		console.log(msg.d);
																		var data = (msg.d);
																		// Tạo phần tử select
																		var select = document.createElement('select');
																		select.classList.add("form-control", "materail-input", "bg-transparent");
																		select.setAttribute("name", header);

																		// Tạo và thêm option vào select
																		data.forEach(optionData => {
																			var option = document.createElement('option');
																			option.value = optionData.ma_nhom;
																			option.textContent = optionData.ten_nhom;
																			select.appendChild(option);
																		});

																		// Thêm sự kiện change cho select
																		select.addEventListener('change', function() {
																			window.soc_yn = this.value; // Lưu giá trị của option được chọn vào biến window.soc_yn
																		});

																		// Thêm select vào ô cell
																		cell.appendChild(select);
																	},
																	error: function(e) {
																		// loi o day
																		console.log(e);
																	}
																});
															} else {
																var defaultValue = ''; // Đặt giá trị mặc định là 1
																var input = document.createElement('input');
																input.type = 'text';
																input.value = defaultValue; // Đặt giá trị mặc định của input là 1
																input.classList.add("form-control", "materail-input", "bg-transparent");
																input.setAttribute("name", header);
																cell.appendChild(input); // Thêm input vào ô
															}
														}
													});

													// Thêm nút "Delete" vào hàng mới
													var buttonCell = newRow.insertCell(); // Tạo ô chứa nút "Delete"
													buttonCell.classList.add('d-flex', 'align-items-center', 'justify-content-center');
													var deleteButton = document.createElement('button');
													deleteButton.textContent = 'Delete';
													deleteButton.classList.add('btn-sm', 'btn-danger');
													deleteButton.type = 'button';

													// Thêm sự kiện click cho nút "Delete"
													deleteButton.addEventListener('click', function(event) {
														var row = event.target.parentElement.parentElement; // Lấy hàng chứa nút "Delete"
														tbody.removeChild(row); // Xóa hàng
													});
													buttonCell.appendChild(deleteButton);

													newRow.addEventListener('click', () => {
														//console.log("Click Table Detaild");
													});
													
													// Đặt sự kiện input cho các ô số lượng và trọng lượng trong mỗi dòng													
													var soLuongInput = newRow.querySelector('[name=so_luong]');
													var trongLuongInput = newRow.querySelector('[name=trong_luong]');
													var tyKhoiInput = newRow.querySelector('[name=ty_khoi]');
													var tongTrongLuongInput = newRow.querySelector('[name=tong_trong_luong]');
													var tongTyKhoiInput = newRow.querySelector('[name=tong_ty_khoi]');

													soLuongInput.addEventListener('input', function() {
														var soLuong = parseFloat(soLuongInput.value) || 1;
														var trongLuong = parseFloat(trongLuongInput.value) || 1;
														var tyKhoi = parseFloat(tyKhoiInput.value) || 1;
														tongTrongLuongInput.value = soLuong * trongLuong;
														tongTyKhoiInput.value = soLuong * tyKhoi;
													});

													trongLuongInput.addEventListener('input', function() {
														var soLuong = parseFloat(soLuongInput.value) || 1;
														var trongLuong = parseFloat(trongLuongInput.value) || 1;
														tongTrongLuongInput.value = soLuong * trongLuong;
													});
													
													tyKhoiInput.addEventListener('input', function() {
														var soLuong = parseFloat(soLuongInput.value) || 1;
														var tyKhoi = parseFloat(tyKhoiInput.value) || 1;
														tongTyKhoiInput.value = soLuong * tyKhoi;
													});
													
													var maKienInput = newRow.querySelector('[name=ma_kien]');
													var tenKienInput = newRow.querySelector('[name=ten_kien]');

													maKienInput.addEventListener('click', function() {
														getDataInPopup('KIEN');
														var idOfMaKienInput = this.id; // Lấy id của phần tử maKienInput được click
														var idOfTenKienInput = tenKienInput.id; // Lấy id của phần tử maKienInput được click
														var soLuong = parseFloat(soLuongInput.value) || 1;
														var kienSaveBtn = document.getElementById("kienSaveBtn");
														kienSaveBtn.setAttribute("onclick", "setDataInPopup('KIEN', '" + idOfMaKienInput + "', '" + idOfTenKienInput + "')");
													});	

													if (rowIndex > 1) {
														// Call alignContentInColumn function here after all columns are created
														alignContentInColumn('Quantity', 'center', table); // Để căn giữa
														alignContentInColumn('Weight', 'center', table); // Để căn giữa
														alignContentInColumn('Volume', 'center', table); // Để căn giữa
														alignContentInColumn('Total weight', 'center', table); // Để căn giữa
														alignContentInColumn('Total volume', 'center', table); // Để căn giữa	
													}
												});
												
												// Tự động kích hoạt sự kiện change cho option đầu tiên
												addRowButton.dispatchEvent(new Event('click'));											

												var th = document.createElement('th');
												th.classList.add('th-add-row');
												addRowButton.setAttribute("name", header); // Đặt thuộc tính name cho button (nếu cần)
												addRowButton.classList.add('btn-add-row', 'btn-sm', 'btn-success');
												th.appendChild(addRowButton); // Thêm button vào thẻ <th>
												headerRow.appendChild(th); // Thêm ô vào hàng header																																				
											} else {
												var th = document.createElement('th');
												th.textContent = header;
												th.setAttribute("name", header);
												if (isFirstHeaderQuoteAIR) {
													th.classList.add("field-warning"); // Thêm class field-warning vào th đầu tiên
													isFirstHeaderQuoteAIR = false; // Đặt isFirstHeaderQuoteAIR thành false để không thêm class field-warning vào các th sau
												}
												headerRow.appendChild(th);
											}
										});									
									} else {}
								} else {}

								var pressed = false;
								var start = undefined;
								var startX, startWidth;

								$("table th").mousedown(function(e) {
									start = $(this);
									pressed = true;
									startX = e.pageX;
									startWidth = $(this).width();
									$(start).addClass("resizing");
								});

								$(document).mousemove(function(e) {
									if(pressed) {
										$(start).width(startWidth+(e.pageX-startX));
									}
								});

								$(document).mouseup(function() {
									if(pressed) {
										$(start).removeClass("resizing");
										pressed = false;
									}
								});
							}
							
							function addRow() {
								var table = document.getElementById("shippingTableDetail").getElementsByTagName('tbody')[0];
								var newRow = table.insertRow();
								var cell1 = newRow.insertCell(0);
								var cell2 = newRow.insertCell(1);
								// Thêm các ô khác vào đây

								// Thêm nút xóa dòng
								var deleteButton = document.createElement('button');
								deleteButton.textContent = 'Delete';
								deleteButton.onclick = function() {
									var row = this.parentNode.parentNode;
									row.parentNode.removeChild(row);
								};
								var cell10 = newRow.insertCell(9); // Thêm vào ô thứ 10
								cell10.appendChild(deleteButton);
							}
							
							function populateTableDetail(data, table, columnOrder, tableType) {
								if (tableType === 'FCL') {
									while (table.firstChild) {
										table.removeChild(table.firstChild);
									}
									
									detailData = data;
								
									// Generate table header
									var thead = table.createTHead(); // Tạo một phần thead mới
									var headerRow = thead.insertRow(); // Tạo một hàng mới trong thead
									
									// Thêm các tiêu đề vào hàng trong thead
									columnOrder.forEach(header => {
										var th = document.createElement('th');
										th.textContent = header;
										headerRow.appendChild(th);
									});
									
									var giant2 = 0;
									var tiennt2 = 0;
									var tt = 0;
									var soluong = 0;

									// Populate table body with data
									var tbody = table.createTBody(); // Tạo một phần tbody mới
									data.forEach(item => {
										detailData.push(item);
										var row = tbody.insertRow(); // Tạo một hàng mới trong tbody
										columnOrder.forEach(header => {
											var cell = row.insertCell(); // Tạo một ô mới trong hàng
											if (item.hasOwnProperty(header)) {											
												if (header === 'ten_phi' && item[header].length > 20) {
													// Hiển thị chỉ một phần cuối của biến ten_phi nếu nó quá dài
													//cell.textContent = "..." + item[header].substring(item[header].length - 17); // 17 = 20 - 3 (độ dài của "...")
													cell.textContent = item[header];
												} else if (header === 'ma_dk_phi') { 
													cell.textContent = (item[header] == "1") ? "Cước vận chuyển" : (item[header] == "2") ? "Phí nhập khẩu" : (item[header] == "3") ? "Phí xuất khẩu" : "Phụ phí";
												} else if (header === 'gia_nt2') {
													giant2 += item[header];
													cell.textContent = formatNumberComma(item[header]);
												} else if (header === 'tien_nt2') {
													tiennt2 += item[header];
													cell.textContent = formatNumberComma(item[header]);
												} else if (header === 'tt') {
													tt += item[header];
													cell.textContent = formatNumberComma(item[header]);
												} else if (header === 'so_luong') {
													soluong += item[header];
													cell.textContent = formatNumberComma(item[header]);
												} else if (header === 'ty_gia') {
													cell.textContent = formatNumberComma(item[header]);
												} else {
													cell.textContent = item[header];
												}
											} else {
												//cell.style.display = 'none'; // Ẩn ô nếu cột không tồn tại trong columnOrder
												if (header === 'dien_giai') {
													// Tạo một ô input cho nhập liệu
													//console.log(header);
													var input = document.createElement('input');
													input.type = 'text';
													input.value = item[header] || ''; // Set giá trị mặc định của input bằng dữ liệu từ item
													// Thêm sự kiện để cập nhật giá trị của item khi người dùng thay đổi input
													input.addEventListener('input', function() {
														item[header] = this.value;
													});
													input.classList.add("form-control", "materail-input", "bg-transparent");
													cell.appendChild(input); // Thêm input vào ô
												} else {}
											}
										});
										row.addEventListener('click', () => {
											/*
											console.log("Click Table Detaild");
											console.log(giant2);
											console.log(tiennt2);
											console.log(tt);
											console.log(soluong);
											*/
										});
									});
									
									document.getElementById('gia_nt2').value = formatNumberComma(giant2);
									document.getElementById('tien_nt2').value = formatNumberComma(tiennt2);
									document.getElementById('tt').value = formatNumberComma(tt);					
									document.getElementById('so_luong').value = formatNumberComma(soluong);					
								} else if (tableType === 'LCL' || tableType === 'AIR') {
									while (table.firstChild) {
										table.removeChild(table.firstChild);
									}
									
									detailData = data;
								
									// Generate table header
									var thead = table.createTHead(); // Tạo một phần thead mới
									var headerRow = thead.insertRow(); // Tạo một hàng mới trong thead
									
									// Thêm các tiêu đề vào hàng trong thead
									columnOrder.forEach(header => {
										var th = document.createElement('th');
										th.textContent = header;
										headerRow.appendChild(th);
									});
									
									var giant2 = 0;
									var tiennt2 = 0;
									var tt = 0;
									var soluong = 0;

									// Populate table body with data
									var tbody = table.createTBody(); // Tạo một phần tbody mới
									data.forEach(item => {
										detailData.push(item);
										var row = tbody.insertRow(); // Tạo một hàng mới trong tbody
										columnOrder.forEach(header => {
											var cell = row.insertCell(); // Tạo một ô mới trong hàng
											if (item.hasOwnProperty(header)) {											
												if (header === 'ten_phi' && item[header].length > 20) {
													// Hiển thị chỉ một phần cuối của biến ten_phi nếu nó quá dài
													//cell.textContent = "..." + item[header].substring(item[header].length - 17); // 17 = 20 - 3 (độ dài của "...")
													cell.textContent = item[header];
												} else if (header === 'ma_dk_phi') { 
													cell.textContent = (item[header] == "1") ? "Cước vận chuyển" : (item[header] == "2") ? "Phí nhập khẩu" : (item[header] == "3") ? "Phí xuất khẩu" : "Phụ phí";
												} else if (header === 'gia_nt2') {
													giant2 += item[header];
													cell.textContent = formatNumberComma(item[header]);
												} else if (header === 'tien_nt2') {
													tiennt2 += item[header];
													cell.textContent = formatNumberComma(item[header]);
												} else if (header === 'tt') {
													tt += item[header];
													cell.textContent = formatNumberComma(item[header]);
												} else if (header === 'so_luong') {
													soluong += item[header];
													cell.textContent = formatNumberComma(item[header]);
												} else {
													cell.textContent = item[header];
												}
											} else {
												//cell.style.display = 'none'; // Ẩn ô nếu cột không tồn tại trong columnOrder
												if (header === 'dien_giai') {
													// Tạo một ô input cho nhập liệu
													//console.log(header);
													var input = document.createElement('input');
													input.type = 'text';
													input.value = item[header] || ''; // Set giá trị mặc định của input bằng dữ liệu từ item
													// Thêm sự kiện để cập nhật giá trị của item khi người dùng thay đổi input
													input.addEventListener('input', function() {
														item[header] = this.value;
													});
													input.classList.add("form-control", "materail-input", "bg-transparent");
													cell.appendChild(input); // Thêm input vào ô
												} else {}
											}
										});
										row.addEventListener('click', () => {
											/*
											console.log("Click Table Detaild");
											console.log(giant2);
											console.log(tiennt2);
											console.log(tt);
											console.log(soluong);
											*/
										});
									});
									
									document.getElementById('gia_nt2').value = formatNumberComma(giant2);
									document.getElementById('tien_nt2').value = formatNumberComma(tiennt2);
									document.getElementById('tt').value = formatNumberComma(tt);
									document.getElementById('so_luong').value = formatNumberComma(soluong);
								} else {}
								
								var pressed = false;
								var start = undefined;
								var startX, startWidth;
								
								$("table th").mousedown(function(e) {
									start = $(this);
									pressed = true;
									startX = e.pageX;
									startWidth = $(this).width();
									$(start).addClass("resizing");
								});
								
								$(document).mousemove(function(e) {
									if(pressed) {
										$(start).width(startWidth+(e.pageX-startX));
									}
								});
								
								$(document).mouseup(function() {
									if(pressed) {
										$(start).removeClass("resizing");
										pressed = false;
									}
								});
							}
							
							function changeFieldNamesFunction(fieldMap, columnName) {
								return fieldMap[columnName] || columnName;
							}							
							
							function getItemByMaKho(maKho, arrayPort) {
								// Duyệt qua từng item trong mảng
								for (var i = 0; i < arrayPort.length; i++) {
									// Nếu trường "ma_kho" của item trùng với giá trị maCong được truyền vào
									if (arrayPort[i].ma_kho === maKho) {
										// Trả về item đó
										return arrayPort[i];
									}
								}
								// Nếu không tìm thấy item nào, trả về null
								return null;
							}
							
							function formatNumberComma(value) {
								var number = value;
								var formattedNumber = number.toLocaleString('en-US');
								return formattedNumber;
							}
							
							function formatNumberNoComma(value) {
								// Duyệt qua từng item trong mảng
								var number = value;
								var formattedNumber = parseFloat(number.replace(/,/g, ''));
								return formattedNumber;
							}
							
							var eventsInitializedDetail = false; 
							function populatePopup(item, fieldMap, tableType, type) {
								var dynamicFields = document.getElementById('dynamicFields');
								var staticFieldsQuote = document.getElementById('staticFieldsQuote');
								var staticFieldsSearch = document.getElementById('staticFieldsSearch');
								var filterOptions = document.getElementById('filterOptions');
								var calculatorFields = document.getElementById('calculatorFields');
								var departure = document.getElementById('checkDeparture');
								var destination = document.getElementById('checkDestination');
								var checkInDate = document.getElementById('checkInDate');
								var checkOutDate = document.getElementById('checkOutDate');
								var checkContainerList = document.getElementById('checkContainerList');
								var checkWeightLimit = document.getElementById('checkWeightLimit');
								var checkVolumeLimit = document.getElementById('checkVolumeLimit');
								var table = document.getElementById('shippingTableDetail');		
								var tabType = getSelectedTabType();

								//console.log(tabType);
								
								if (type === 'Search') {
									staticFieldsQuote.style.display = "none";
									staticFieldsSearch.style.display = "block";	
									filterOptions.style.display = "flex";	
									calculatorFields.style.display = "flex";
									dynamicFields.style.display = "block";
																								
									// Xóa các trường cũ trong vùng dynamicFields
									dynamicFields.innerHTML = '';

									// Tạo mảng chứa các trường cần hiển thị từ fieldMap
									var fieldsToShow = Object.keys(fieldMap);

									// Nếu là table loại FCL thì thêm trường containerList
									if (tableType === 'FCL') {				
										addButton("btn btn-primary w-100", "saveUserData('FCL')", "Save");		
									
										var m = new Memvars();	
										var p = window.location.href.toString();
										p = p.substring(0, p.indexOf("Main/")) + 'AppService/EService.asmx/' + "GetData";	
										var controller = "st_loading_qoute_detail_FCL";
										
										
										m.val('ngay_ct1', 'C', checkInDate.value);
										m.val('ngay_ct2','C', checkOutDate.value);
										m.val('ngay_ct','C', checkInDate.value);
										m.val('ma_noi_di','C', departure.value);
										m.val('ma_noi_den','C', destination.value);
										m.val('id','I', item.id);
										m.val('line','I', item.line);
										m.val('id_yc','I', 0);
										m.val('unit_id','I', item.unit_id);
										m.val('ds_cong','C', checkContainerList.value);
										m.val('ifreight','C', 0);
										m.val('iC','I', 1);
										m.val('iN','I', 1);
										m.val('iX','I', 1);
										m.val('iP','I', 1);
										m.val('table','C', "");
										m.val('print','I', 1);
										
										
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
												//console.log(msg.d);		
												var data = (msg.d);							
												populateTableDetail(data, table, ['ma_phi', 'ten_phi', 'ma_dk_phi', 'ma_cong', 'ma_dvt', 'so_luong', 'gia_nt2', 'tien_nt2', 'ma_nt', 'thue_suat', 'tt', 'dien_giai'], 'FCL');
												
												if (!eventsInitializedDetail) {
													changeNameColumnFunction('ma_phi', 'Fee code', table);
													changeNameColumnFunction('ten_phi', 'Fee name', table);
													changeNameColumnFunction('ma_dk_phi', 'Fee type', table);
													changeNameColumnFunction('ma_cong', 'Container', table);
													changeNameColumnFunction('ma_dvt', 'Unit', table);
													changeNameColumnFunction('so_luong', 'Quantity', table);
													changeNameColumnFunction('gia_nt2', 'Price', table);
													changeNameColumnFunction('tien_nt2', 'Sale proceeds', table);
													changeNameColumnFunction('ma_nt', 'Currency code', table);
													changeNameColumnFunction('thue_suat', 'Tax', table);
													changeNameColumnFunction('tt', 'Total', table);
													changeNameColumnFunction('dien_giai', 'Explain', table);
													
													changeSizeColumnFunction('Fee code', 80, table);
													changeSizeColumnFunction('Fee name', 170, table);
													changeSizeColumnFunction('Fee type', 145, table);
													changeSizeColumnFunction('Container', 90, table);
													changeSizeColumnFunction('Unit', 50, table);
													changeSizeColumnFunction('Quantity', 80, table);
													changeSizeColumnFunction('Price', 80, table);
													changeSizeColumnFunction('Sale proceeds', 120, table);
													changeSizeColumnFunction('Currency code', 125, table);
													changeSizeColumnFunction('Tax', 50, table);
													changeSizeColumnFunction('Total', 120, table);
													changeSizeColumnFunction('Explain', 150, table);
													
													alignContentInColumn('Price', 'center', table); // Để căn giữa
													alignContentInColumn('Sale proceeds', 'center', table); // Để căn giữa
													alignContentInColumn('Quantity', 'center', table); // Để căn giữa
													alignContentInColumn('Container', 'center', table); // Để căn giữa
													alignContentInColumn('Unit', 'center', table); // Để căn giữa
													alignContentInColumn('Currency code', 'right', table); // Để căn giữa
													alignContentInColumn('Tax', 'center', table); // Để căn giữa
													alignContentInColumn('Total', 'center', table); // Để căn giữa
													
													// Gọi hàm khi cần chọn tất cả các checkbox
													selectAllCheckboxes();
													
													// Lắng nghe sự kiện khi các hộp kiểm thay đổi
													document.querySelectorAll('input[name="feeType"]').forEach(function(checkbox) {
														checkbox.addEventListener('change', function() {
															var feeType = this.value;
															var rows = document.querySelectorAll('#shippingTableDetail tbody tr');														
															rows.forEach(function(row) {
																var cell = row.querySelector('td:nth-child(3)'); // Lấy ô trong cột "Fee type"
																if (cell.textContent.trim() === feeType) {
																	// Nếu ô chứa giá trị giống với lựa chọn, hiển thị hàng
																	row.style.display = checkbox.checked ? '' : 'none';
																}
															});
															// Tính toán lại các tổng tương ứng sau khi ẩn/hiện các hàng
															calculateTotals('FCL');
														});
													});
													
													//$("#shippingTableDetail").resizableColumns();
													eventsInitializedDetail = false;
												}
											},
											error: function (e) {
											// loi o day
												console.log(e);
											}
										});							
									} else if (tableType === 'LCL' || tableType === 'AIR') {
										// Nếu là table loại LCL hoặc AIR thì thêm trường weight và price
										//fieldsToShow.push('weight', 'price');
										var controller = "";
										if (tableType === 'LCL') {
											addButton("btn btn-primary w-100", "saveUserData('LCL')", "Save");	
											controller = "st_loading_qoute_detail_LCL";											
										} else if (tableType === 'AIR') {
											addButton("btn btn-primary w-100", "saveUserData('AIR')", "Save");		
											controller = "st_loading_qoute_detail_AIR";
										} else {}
									
										var m = new Memvars();	
										var p = window.location.href.toString();
										p = p.substring(0, p.indexOf("Main/")) + 'AppService/EService.asmx/' + "GetData";	
										
										
										
										m.val('ngay_ct1', 'C', checkInDate.value);
										m.val('ngay_ct2','C', checkOutDate.value);
										m.val('ngay_ct','C', checkInDate.value);
										m.val('ma_noi_di','C', departure.value);
										m.val('ma_noi_den','C', destination.value);
										m.val('id','I', item.id);
										m.val('line','I', item.line);
										m.val('id_yc','I', 0);
										m.val('unit_id','I', item.unit_id);
										m.val('t_trong_luong','C', formatNumberNoComma(checkWeightLimit.value));
										m.val('t_ty_khoi','C', formatNumberNoComma(checkVolumeLimit.value));
										m.val('ifreight','C', 0);
										m.val('iC','I', 1);
										m.val('iN','I', 1);
										m.val('iX','I', 1);
										m.val('iP','I', 1);
										m.val('table','C', "");
										m.val('print','I', 1);
										
										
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
												//console.log(msg.d);		
												var data = (msg.d);		

												if (tableType === 'LCL') {
													populateTableDetail(data, table, ['ma_phi', 'ten_phi', 'ma_dk_phi', 'ma_dvt', 'so_luong', 'gia_nt2', 'tien_nt2', 'ma_nt', 'thue_suat', 'tt', 'dien_giai'], 'LCL');											
												} else if (tableType === 'AIR') {
													populateTableDetail(data, table, ['ma_phi', 'ten_phi', 'ma_dk_phi', 'ma_dvt', 'so_luong', 'gia_nt2', 'tien_nt2', 'ma_nt', 'thue_suat', 'tt', 'dien_giai'], 'AIR');
												} else {}								
												
												if (!eventsInitializedDetail) {
													changeNameColumnFunction('ma_phi', 'Fee code', table);
													changeNameColumnFunction('ten_phi', 'Fee name', table);
													changeNameColumnFunction('ma_dk_phi', 'Fee type', table);
													changeNameColumnFunction('ma_dvt', 'Unit', table);
													changeNameColumnFunction('so_luong', 'Quantity', table);
													changeNameColumnFunction('gia_nt2', 'Price', table);
													changeNameColumnFunction('tien_nt2', 'Sale proceeds', table);
													changeNameColumnFunction('ma_nt', 'Currency code', table);
													changeNameColumnFunction('thue_suat', 'Tax', table);
													changeNameColumnFunction('tt', 'Total', table);
													changeNameColumnFunction('dien_giai', 'Explain', table);
													
													changeSizeColumnFunction('Fee code', 80, table);
													changeSizeColumnFunction('Fee name', 170, table);
													changeSizeColumnFunction('Fee type', 145, table);
													changeSizeColumnFunction('Unit', 50, table);
													changeSizeColumnFunction('Quantity', 80, table);
													changeSizeColumnFunction('Price', 80, table);
													changeSizeColumnFunction('Sale proceeds', 120, table);
													changeSizeColumnFunction('Currency code', 125, table);
													changeSizeColumnFunction('Tax', 50, table);
													changeSizeColumnFunction('Total', 100, table);
													changeSizeColumnFunction('Explain', 150, table);
													
													alignContentInColumn('Unit', 'center', table); // Để căn giữa
													alignContentInColumn('Quantity', 'center', table); // Để căn giữa
													alignContentInColumn('Price', 'center', table); // Để căn giữa
													alignContentInColumn('Sale proceeds', 'center', table); // Để căn giữa
													alignContentInColumn('Currency code', 'right', table); // Để căn giữa
													alignContentInColumn('Tax', 'center', table); // Để căn giữa
													alignContentInColumn('Total', 'center', table); // Để căn giữa
													
													// Gọi hàm khi cần chọn tất cả các checkbox
													selectAllCheckboxes();
													
													// Lắng nghe sự kiện khi các hộp kiểm thay đổi
													document.querySelectorAll('input[name="feeType"]').forEach(function(checkbox) {
														checkbox.addEventListener('change', function() {
															var feeType = this.value;
															var rows = document.querySelectorAll('#shippingTableDetail tbody tr');														
															rows.forEach(function(row) {
																var cell = row.querySelector('td:nth-child(3)'); // Lấy ô trong cột "Fee type"
																if (cell.textContent.trim() === feeType) {
																	// Nếu ô chứa giá trị giống với lựa chọn, hiển thị hàng
																	row.style.display = checkbox.checked ? '' : 'none';
																}
															});
															
															// Tính toán lại các tổng tương ứng sau khi ẩn/hiện các hàng
															if (tableType === 'LCL') {
																calculateTotals('LCL');											
															} else if (tableType === 'AIR') {
																calculateTotals('AIR');
															} else {}													
														});
													});
													
													//$("#shippingTableDetail").resizableColumns();
													eventsInitializedDetail = false;
												}
											},
											error: function (e) {
											// loi o day
												console.log(e);
											}
										});
									}

									// Tạo chuỗi HTML cho các trường
									var fieldsHTML = '';
									// Thêm các trường mới dựa trên fieldsToShow
									fieldsToShow.forEach((field, index) => {
										var newFieldName = fieldMap[field]; // Sử dụng trực tiếp tên mới từ fieldMap
										var fieldValue = item[field] || ''; // Lấy giá trị từ item tương ứng với trường
										// Nếu là trường containerList, weight, hoặc price, thì sử dụng dữ liệu từ tham số data
										if (field === 'containerList' && tableType === 'FCL') {
											fieldValue = document.getElementById('checkContainerList').value;
										} else if (field === 'ty_gia') {
											fieldValue = formatNumberComma(item[field]);
										} else if ((field === 'weight' || field === 'volume') && (tableType === 'LCL' || tableType === 'AIR')) {
											fieldValue = (field === 'weight' ? document.getElementById('checkWeightLimit').value : document.getElementById('checkVolumeLimit').value);
										} else {}

										if (tableType === 'FCL') {
											if (field === 'dien_giai') {
												var fieldHTML = '<div class="col-md-8">' +
													'<div class="form-group">' +
													'<label class="control-label" for="' + field + '">' + newFieldName + '</label>' +
													'<input type="text" class="form-control materail-input" id="' + field + '" value="' + fieldValue + '">' +
													'</div>' +
													'</div>';
											} else {
												var fieldHTML = '<div class="col-md-2">' +
													'<div class="form-group">' +
													'<label class="control-label" for="' + field + '">' + newFieldName + '</label>' +
													'<input type="text" class="form-control materail-input" id="' + field + '" value="' + fieldValue + '">' +
													'</div>' +
													'</div>';
											}
										} else if (tableType === 'LCL' || tableType === 'AIR') {
											if (field === 'dien_giai') {
												var fieldHTML = '<div class="col-md-6">' +
													'<div class="form-group">' +
													'<label class="control-label" for="' + field + '">' + newFieldName + '</label>' +
													'<input type="text" class="form-control materail-input" id="' + field + '" value="' + fieldValue + '">' +
													'</div>' +
													'</div>';
											} else {
												var fieldHTML = '<div class="col-md-2">' +
													'<div class="form-group">' +
													'<label class="control-label" for="' + field + '">' + newFieldName + '</label>' +
													'<input type="text" class="form-control materail-input" id="' + field + '" value="' + fieldValue + '">' +
													'</div>' +
													'</div>';
											}
										} else {
											var fieldHTML = '<div class="col-md-2">' +
													'<div class="form-group">' +
													'<label class="control-label" for="' + field + '">' + newFieldName + '</label>' +
													'<input type="text" class="form-control materail-input" id="' + field + '" value="' + fieldValue + '">' +
													'</div>' +
													'</div>';
										}
										
										// Thêm trường vào hàng mới sau mỗi 4 trường
										if (index % 6 === 0) {
											fieldsHTML += '<div class="row">';
										}
										fieldsHTML += fieldHTML;
										// Đóng hàng sau khi thêm đủ 5 trường hoặc sau khi thêm trường cuối cùng
										if ((index + 1) % 6 === 0 || index === fieldsToShow.length - 1) {
											fieldsHTML += '</div>';
										}
									});

									// Thêm chuỗi HTML vào dynamicFields
									dynamicFields.innerHTML = fieldsHTML;
									// Hiển thị popup
									$('#popupModalDetail').modal('show');
								} else if (type === 'Quote') {
									staticFieldsQuote.style.display = "block";
									staticFieldsSearch.style.display = "block";	
									filterOptions.style.display = "none";	
									calculatorFields.style.display = "none";	
									dynamicFields.style.display = "none";
									
									var itemDeparture = getItemByMaKho(departure.value, arrayPort);									
									var itemDestination = getItemByMaKho(destination.value, arrayPort);		
									//console.log(itemDeparture);
									//console.log(itemDestination);

									if (tableType === 'FCL') {																		
										addButton("btn btn-primary w-100", "combinedDataFunction('shippingTableDetail', arrayContainer, 'FCL')", "Save");	
										var checkContainerList = document.getElementById("checkContainerList");
										
										populateTableQuote(arrayContainer, table, ['ma_cong', 'ten_cong', 'ten_loai', 'so_luong', 'trong_luong', 'tong_trong_luong', 'soc_yn', 'dien_giai'], 'FCL', checkContainerList.value);
										
										if (!eventsInitializedDetail) {
											changeNameColumnFunction('ma_cong', 'Container code', table);
											changeNameColumnFunction('ten_cong', 'Container name', table);
											changeNameColumnFunction('ten_loai', 'Container type', table);
											changeNameColumnFunction('so_luong', 'Quantity', table);
											changeNameColumnFunction('trong_luong', 'Weight', table);
											changeNameColumnFunction('tong_trong_luong', 'Total', table);
											changeNameColumnFunction('soc_yn', 'SOC', table);
											changeNameColumnFunction('dien_giai', 'Explain', table);
											
											changeSizeColumnFunction('Explain', 150, table);
											
											alignContentInColumn('Quantity', 'center', table); // Để căn giữa
											alignContentInColumn('Weight', 'center', table); // Để căn giữa
											alignContentInColumn('Total', 'center', table); // Để căn giữa
											alignContentInColumn('SOC', 'center', table); // Để căn giữa
											
											// Tạo bảng và các dòng dữ liệu
											var table = document.getElementById('shippingTableDetail');
											var tbody = table.querySelector('tbody');
											var rows = tbody.querySelectorAll('tr');

											// Đặt sự kiện input cho các ô số lượng và trọng lượng trong mỗi dòng
											rows.forEach(row => {
												var soLuongInput = row.querySelector('[name=so_luong]');
												var trongLuongInput = row.querySelector('[name=trong_luong]');
												var tongTrongLuongInput = row.querySelector('[name=tong_trong_luong]');

												soLuongInput.addEventListener('input', function() {
													var soLuong = parseFloat(soLuongInput.value) || 1;
													var trongLuong = parseFloat(trongLuongInput.value) || 1;
													tongTrongLuongInput.value = soLuong * trongLuong;
												});

												trongLuongInput.addEventListener('input', function() {
													var soLuong = parseFloat(soLuongInput.value) || 1;
													var trongLuong = parseFloat(trongLuongInput.value) || 1;
													tongTrongLuongInput.value = soLuong * trongLuong;
												});
											});
											
											//$("#shippingTableDetail").resizableColumns();
											eventsInitializedDetail = false;
										}
										
										var codeDeparture = document.getElementById('codeDeparture');
										var nameDeparture = document.getElementById('nameDeparture');
										var codeDestination = document.getElementById('codeDestination');
										var nameDestination = document.getElementById('nameDestination');
										codeDeparture.value = (itemDeparture['ma_kho']);
										nameDeparture.value = (itemDeparture['ten_kho']);
										codeDestination.value = (itemDestination['ma_kho']);
										nameDestination.value = (itemDestination['ten_kho']);
										var checkInDate = document.getElementById('checkInDate');
										var checkOutDate = document.getElementById('checkOutDate');
										var effectiveFromDate = document.getElementById('effectiveFromDate');
										var validUntilDate = document.getElementById('validUntilDate');
										effectiveFromDate.value = checkInDate.value;
										validUntilDate.value = checkOutDate.value;

										// Hiển thị popup
										$('#popupModalDetail').modal('show');
									} else if (tableType === 'LCL' || tableType === 'AIR') {
										var checkWeightLimit = document.getElementById("checkWeightLimit");
										var checkVolumeLimit = document.getElementById("checkVolumeLimit");
										if (tableType === 'LCL') {
											addButton("btn btn-primary w-100", "combinedDataFunction('shippingTableDetail', arrayKien, 'LCL')", "Save");	
											populateTableQuote(arrayKien, table, ['ma_kien', 'ten_kien', 'so_luong', 'trong_luong', 'tong_trong_luong', 'ty_khoi', 'tong_ty_khoi', 'ma_nhomhang', 'tt_imo', 'so_un', 'dien_giai', 'function'], 'LCL', "");
										} else if (tableType === 'AIR') {
											addButton("btn btn-primary w-100", "combinedDataFunction('shippingTableDetail', arrayKien, 'AIR')", "Save");	
											populateTableQuote(arrayKien, table, ['ma_kien', 'ten_kien', 'so_luong', 'trong_luong', 'tong_trong_luong', 'ty_khoi', 'tong_ty_khoi', 'ma_nhomhang', 'tt_imo', 'so_un', 'dien_giai', 'function'], 'AIR', "");
										} else {}											
																				
										if (!eventsInitializedDetail) {
											changeNameColumnFunction('ma_kien', 'Package code', table);
											changeNameColumnFunction('ten_kien', 'Package name', table);
											changeNameColumnFunction('so_luong', 'Quantity', table);
											changeNameColumnFunction('trong_luong', 'Weight', table);
											changeNameColumnFunction('ty_khoi', 'Volume', table);
											changeNameColumnFunction('tong_trong_luong', 'Total weight', table);
											changeNameColumnFunction('tong_ty_khoi', 'Total volume', table);
											changeNameColumnFunction('ma_nhomhang', 'Group code', table);
											changeNameColumnFunction('tt_imo', 'IMO', table);
											changeNameColumnFunction('so_un', 'UN', table);
											changeNameColumnFunction('dien_giai', 'Explain', table);
											
											changeSizeColumnFunction('Explain', 150, table);
											
											alignContentInColumn('Quantity', 'center', table); // Để căn giữa
											alignContentInColumn('Weight', 'center', table); // Để căn giữa
											alignContentInColumn('Volume', 'center', table); // Để căn giữa
											alignContentInColumn('Total weight', 'center', table); // Để căn giữa
											alignContentInColumn('Total volume', 'center', table); // Để căn giữa
											
											// Tạo bảng và các dòng dữ liệu
											var table = document.getElementById('shippingTableDetail');
											var tbody = table.querySelector('tbody');
											var rows = tbody.querySelectorAll('tr');

											/*
											// Đặt sự kiện input cho các ô số lượng và trọng lượng trong mỗi dòng
											rows.forEach(row => {
												var soLuongInput = row.querySelector('[name=so_luong]');
												var trongLuongInput = row.querySelector('[name=trong_luong]');
												var tongTrongLuongInput = row.querySelector('[name=tong_trong_luong]');

												soLuongInput.addEventListener('input', function() {
													var soLuong = parseFloat(soLuongInput.value) || 1;
													var trongLuong = parseFloat(trongLuongInput.value) || 1;
													tongTrongLuongInput.value = soLuong * trongLuong;
												});

												trongLuongInput.addEventListener('input', function() {
													var soLuong = parseFloat(soLuongInput.value) || 1;
													var trongLuong = parseFloat(trongLuongInput.value) || 1;
													tongTrongLuongInput.value = soLuong * trongLuong;
												});
											});
											*/
											
											//$("#shippingTableDetail").resizableColumns();
											eventsInitializedDetail = false;
										}									
										
										var codeDeparture = document.getElementById('codeDeparture');
										var nameDeparture = document.getElementById('nameDeparture');
										var codeDestination = document.getElementById('codeDestination');
										var nameDestination = document.getElementById('nameDestination');
										codeDeparture.value = (itemDeparture['ma_kho']);
										nameDeparture.value = (itemDeparture['ten_kho']);
										codeDestination.value = (itemDestination['ma_kho']);
										nameDestination.value = (itemDestination['ten_kho']);
										var checkInDate = document.getElementById('checkInDate');
										var checkOutDate = document.getElementById('checkOutDate');
										var effectiveFromDate = document.getElementById('effectiveFromDate');
										var validUntilDate = document.getElementById('validUntilDate');
										effectiveFromDate.value = checkInDate.value;
										validUntilDate.value = checkOutDate.value;
										
										// Hiển thị popup
										$('#popupModalDetail').modal('show');
									}
								} else {}
							}
							
							// Hàm tính toán lại các tổng
							function calculateTotals(type) {
								var giant2 = 0;
								var tiennt2 = 0;
								var tt = 0;
								var soluong = 0;

								if (type === 'FCL') {
									// Lặp qua các hàng trong tbody để tính toán tổng
									document.querySelectorAll('#shippingTableDetail tbody tr').forEach(function(row) {
										if (row.style.display !== 'none') {
											// Lấy giá trị từ các ô tương ứng để tính tổng
											var giant2Cell = row.querySelector('td:nth-child(7)');
											var tiennt2Cell = row.querySelector('td:nth-child(8)');
											var ttCell = row.querySelector('td:nth-child(11)');
											var soluongCell = row.querySelector('td:nth-child(6)');
											
											//console.log(giant2Cell);
											//console.log(tiennt2Cell);
											//console.log(ttCell);
											//console.log(soluongCell);

											giant2 += parseFloat(giant2Cell.textContent.replace(/,/g, '')) || 0;
											tiennt2 += parseFloat(tiennt2Cell.textContent.replace(/,/g, '')) || 0;
											tt += parseFloat(ttCell.textContent.replace(/,/g, '')) || 0;
											soluong += parseFloat(soluongCell.textContent.replace(/,/g, '')) || 0;
										}
									});
								} else if (type === 'LCL' || type === 'AIR') {
									if (type === 'LCL') {
										// Lặp qua các hàng trong tbody để tính toán tổng
										document.querySelectorAll('#shippingTableDetail tbody tr').forEach(function(row) {
											if (row.style.display !== 'none') {
												// Lấy giá trị từ các ô tương ứng để tính tổng
												var giant2Cell = row.querySelector('td:nth-child(6)');
												var tiennt2Cell = row.querySelector('td:nth-child(7)');
												var ttCell = row.querySelector('td:nth-child(10)');
												var soluongCell = row.querySelector('td:nth-child(5)');

												giant2 += parseFloat(giant2Cell.textContent.replace(/,/g, '')) || 0;
												tiennt2 += parseFloat(tiennt2Cell.textContent.replace(/,/g, '')) || 0;
												tt += parseFloat(ttCell.textContent.replace(/,/g, '')) || 0;
												soluong += parseFloat(soluongCell.textContent.replace(/,/g, '')) || 0;
											}
										});
									} else if (type === 'AIR') {
										// Lặp qua các hàng trong tbody để tính toán tổng
										document.querySelectorAll('#shippingTableDetail tbody tr').forEach(function(row) {
											if (row.style.display !== 'none') {
												// Lấy giá trị từ các ô tương ứng để tính tổng
												var giant2Cell = row.querySelector('td:nth-child(6)');
												var tiennt2Cell = row.querySelector('td:nth-child(7)');
												var ttCell = row.querySelector('td:nth-child(10)');
												var soluongCell = row.querySelector('td:nth-child(5)');

												giant2 += parseFloat(giant2Cell.textContent.replace(/,/g, '')) || 0;
												tiennt2 += parseFloat(tiennt2Cell.textContent.replace(/,/g, '')) || 0;
												tt += parseFloat(ttCell.textContent.replace(/,/g, '')) || 0;
												soluong += parseFloat(soluongCell.textContent.replace(/,/g, '')) || 0;
											}
										});
									} else {}
								} else {}

								// Hiển thị các tổng tính toán được lên các ô input tương ứng
								document.getElementById('gia_nt2').value = formatNumberComma(giant2);
								document.getElementById('tien_nt2').value = formatNumberComma(tiennt2);
								document.getElementById('tt').value = formatNumberComma(tt);
								document.getElementById('so_luong').value = formatNumberComma(soluong);
							}
							
							function hideColumnFunction(name, table) {
								var columnNames = name.split(/[, ]/).map(name => name.trim());
								columnNames.forEach(columnName => {
									var columnIndex = Array.from(table.rows[0].cells).findIndex(cell => cell.textContent === columnName);
									if (columnIndex !== -1) {
										table.querySelectorAll(`tr > *:nth-child(${columnIndex + 1})`).forEach(cell => cell.style.display = 'none');
									} else {
										console.log(`Column "${columnName}" not found!`);
										showToast(`Column "${columnName}" not found!`);
									}
								});
							} 
							
							function changeNameColumnFunction(nameOld, nameNew, table) {
								var oldColumnName = nameOld;
								var newColumnName = nameNew;
								var columnIndex = Array.from(table.rows[0].cells).findIndex(cell => cell.textContent === oldColumnName);
								
								if (columnIndex !== -1) {
									// Thay đổi tên của cột
									table.rows[0].cells[columnIndex].textContent = newColumnName;

									// Thay đổi data-th của các dòng td tương ứng
									for (var i = 1; i < table.rows.length; i++) {
										table.rows[i].cells[columnIndex].setAttribute('data-th', newColumnName);
									}
								} else {
									console.log('Column not found!');
									showToast("Column not found!");
								}
							}
							
							function changeSizeColumnFunction(nameColumn, newSize, table) {
								var columnName = nameColumn;
								var newSizePx = newSize + 'px';
								var columnIndex = Array.from(table.rows[0].cells).findIndex(cell => cell.textContent.trim() === columnName);
								if (columnIndex !== -1) {
									table.rows[0].cells[columnIndex].style.width = newSizePx;
								} else {
									console.log('Column not found!');
									showToast("Column not found!");
								}
							}

							function alignContentInColumn(nameColumn, alignment, table) {
								var columnName = nameColumn.trim();
								var columnIndex = Array.from(table.rows[0].cells).findIndex(cell => cell.textContent.trim() === columnName);
								if (columnIndex !== -1) {
									// Căn chỉnh cột <th> trong <thead>
									table.rows[0].cells[columnIndex].style.textAlign = alignment;

									// Căn chỉnh nội dung của cột <td> trong <tbody>
									Array.from(table.rows).slice(1).forEach(row => {
										var tdCell = row.cells[columnIndex];
										if (tdCell.tagName.toLowerCase() === 'td') {
											// Nếu cột <td> chứa input, căn chỉnh nội dung trong ô input
											var inputElement = tdCell.querySelector('input');
											if (inputElement) {
												inputElement.style.textAlign = alignment;
											} else {
												// Nếu không có input, căn chỉnh nội dung của ô text
												tdCell.style.textAlign = alignment;
											}
										}
									});
								} else {
									console.log('Column not found!');
									showToast("Column not found!");
								}
							}

							// loader
							var loaderShow = function() {
								setTimeout(function() { 
									if($('#ftco-loader-quote').length > 0) {
										$('#ftco-loader-quote').addClass('show');
									}
								}, 1);
							}; 		

							var loaderHidden = function() {
								setTimeout(function() { 
									if($('#ftco-loader-quote').length > 0) {
										$('#ftco-loader-quote').removeClass('show');
									}
								}, 2000);
							}; 
							
							document.getElementById("btnSearch").addEventListener("click", function() {
								validateElements('Search');
							});
							document.getElementById("btnQuoteNow").addEventListener("click", function() {
								validateElements('Quote');
							});
							
							let eventsInitialized = false; // Biến cờ kiểm tra xem các sự kiện đã được gắn hay chưa
							// Hàm kiểm tra ngày Check-in phải nhỏ hơn hoặc bằng ngày Check-out
							function validateElements(type) {
								var departure = document.getElementById('checkDeparture');
								var destination = document.getElementById('checkDestination');
								var checkInDate = document.getElementById('checkInDate');
								var checkOutDate = document.getElementById('checkOutDate');
								var shipTable = document.getElementById('shippingTable');
								var tabType = getSelectedTabType();		
																

								// Kiểm tra cảng đi, cảng đến, ngày đi và ngày đến
								if (departure.value.trim() === '') {
									departure.classList.add('error');
									departure.focus();
									return false;
								} else {
									departure.classList.remove('error');
								}

								if (destination.value.trim() === '') {
									destination.classList.add('error');
									destination.focus();
									return false;
								} else {
									destination.classList.remove('error');
								}

								if (checkInDate.value.trim() === '') {
									checkInDate.classList.add('error');
									checkInDate.focus();
									return false;
								} else {
									checkInDate.classList.remove('error');
								}

								if (checkOutDate.value.trim() === '') {
									checkOutDate.classList.add('error');
									checkOutDate.focus();
									return false;
								} else {
									checkOutDate.classList.remove('error');
								}

								// Kiểm tra ngày đi và ngày đến
								if (new Date(checkInDate.value) > new Date(checkOutDate.value)) {
									alert('Departure date must be less than or arrive date');
									checkInDate.classList.add('error');
									checkInDate.focus();
									return false;
								} else {
									checkInDate.classList.remove('error');
								}						

								// Kiểm tra theo tabType
								switch (tabType) {
									case 'FCL':
										var containerList = document.getElementById('checkContainerList');
										// Kiểm tra danh sách container
										if (containerList.value.trim() === '') {
											//alert('Vui lòng chọn danh sách container');
											containerList.classList.add('error');
											containerList.focus();
											return false;
										} else {
											containerList.classList.remove('error');
											//console.log(departure.value, destination.value, checkInDate.value, checkOutDate.value, containerList.value);
											
											if (type === 'Quote') {
												// Ánh xạ tên cũ sang tên mới của các trường
												var fieldMap = {	
													'containerList': 'Container List',													
													'ma_nt': 'Exchange rate', 
													'ty_gia': 'Exchange',														
													'ngay_hl': 'Effective date',
													'ngay_hld': 'Expiry date',
													'ds_ngay': 'Date list',														
													'so_ngay_vc': 'Working days',
													'status': 'Status',
													'dien_giai': 'Explain'
													
													// Thêm các ánh xạ khác ở đây nếu cần
												};
												populatePopup(arrayContainer, fieldMap, tabType, 'Quote');												
											} else {
												tabCache = tabType;
												while (shipTable.firstChild) {
													shipTable.removeChild(shipTable.firstChild);
												}
												loaderShow();
												var section = document.getElementById('quoteTableContainer');
												section.style.display = 'block';
												var isVisible = section.style.display === 'block';
												document.getElementById('shippingTable').innerHTML = "";

												if (!isVisible) {
													// Show loading spinner
													showLoadingSpinner();
													// Scroll to section smoothly
													section.scrollIntoView({ behavior: 'smooth' });
												}
												
												var m = new Memvars();	
												var p = window.location.href.toString();
												p = p.substring(0, p.indexOf("Main/")) + 'AppService/EService.asmx/' + "GetData";//GetValue				
												var controller = "st_loading_qoute_master_FCL";	
												
												m.val('ngay_ct1', 'C', checkInDate.value);
												m.val('ngay_ct2','C', checkOutDate.value);
												m.val('ngay_ct','C', getDateFunction());
												//console.log("Ngày ct " + getDateFunction());
												m.val('ma_noi_di','C', departure.value);
												m.val('ma_noi_den','C', destination.value);
												m.val('ds_cong','C', containerList.value);
												m.val('ifreight','C', 0);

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
														//console.log(msg.d);	
														var table = document.getElementById('shippingTable');
														var data = (msg.d);
														var hideColumnButton = document.getElementById('hideColumnButton');
														var changeColumnNameButton = document.getElementById('changeColumnNameButton');
														
														
														// Ánh xạ tên cũ sang tên mới của các trường
														var fieldMap = {	
															'containerList': 'Container List',													
															'ma_nt': 'Exchange rate', 
															'ty_gia': 'Exchange',														
															'ngay_hl': 'Effective date',
															'ngay_hld': 'Expiry date',
															'ds_ngay': 'Date list',														
															'so_ngay_vc': 'Working days',
															'status': 'Status',
															'dien_giai': 'Explain'
															
															// Thêm các ánh xạ khác ở đây nếu cần
														};
														
														
														if (data.length > 0) {
															// Populate table on page load
															populateTable(formatData(data), table, ['ten_kh', 't_tien_tong', 't_tien_cuoc', 't_tien_nhap', 't_tien_xuat', 't_tien_phu', 'ds_ngay', 'so_ngay_vc'], fieldMap, 'FCL');								
																																																					
															if (!eventsInitialized) {
																/*
																// Function to hide a specific column
																hideColumnButton.addEventListener('click', () => {
																	var columnNames = prompt('Enter column names to hide (separated by comma or space):');
																	console.log(columnNames);
																	if (columnNames != '' && columnNames != null) {
																		columnNames = columnNames.split(/[, ]/).map(name => name.trim());
																		columnNames.forEach(columnName => {
																			var columnIndex = Array.from(table.rows[0].cells).findIndex(cell => cell.textContent === columnName);
																			if (columnIndex !== -1) {
																				table.querySelectorAll(`tr > *:nth-child(${columnIndex + 1})`).forEach(cell => cell.style.display = 'none');
																			} else {
																				console.log(`Column "${columnName}" not found!`);
																			}
																		});
																	} else {}
																});

																// Function to change column name
																changeColumnNameButton.addEventListener('click', () => {
																	var oldColumnName = prompt('Enter old column name:');
																	var newColumnName = prompt('Enter new column name:');
																	if (oldColumnName != '' && newColumnName != '' && oldColumnName != null && newColumnName != null) {
																		var columnIndex = Array.from(table.rows[0].cells).findIndex(cell => cell.textContent === oldColumnName);
																		if (columnIndex !== -1) {
																			table.rows[0].cells[columnIndex].textContent = newColumnName;
																		} else {
																			console.log('Column not found!');
																		}
																	} else {}
																});
																*/
																
																changeNameColumnFunction('ten_kh', 'Shipping company/agent', table);
																changeNameColumnFunction('t_tien_tong', 'Total amount', table);
																changeNameColumnFunction('t_tien_cuoc', 'Shipping fee', table);
																changeNameColumnFunction('t_tien_nhap', 'Import cost', table);
																changeNameColumnFunction('t_tien_xuat', 'Export cost', table);
																changeNameColumnFunction('t_tien_phu', 'Surcharge', table);
																changeNameColumnFunction('ds_ngay', 'Date list', table);
																changeNameColumnFunction('so_ngay_vc', 'Working days', table);
																//hideColumnFunction('id, line, ma_kh, ten_phi', table);
																
																changeSizeColumnFunction('Shipping company/agent', 250, table);
																
																alignContentInColumn('Total amount', 'center', table);
																alignContentInColumn('Shipping fee', 'center', table);
																alignContentInColumn('Import cost', 'center', table);
																alignContentInColumn('Export cost', 'center', table);
																alignContentInColumn('Surcharge', 'center', table);
																alignContentInColumn('Date list', 'center', table);
																alignContentInColumn('Working days', 'center', table);
																
																eventsInitialized = false; // Đánh dấu rằng các sự kiện đã được gắn
															}	
														} else {
															populateTable(formatData(data), table, ['ten_kh', 't_tien_tong', 't_tien_cuoc', 't_tien_nhap', 't_tien_xuat', 't_tien_phu', 'ds_ngay', 'so_ngay_vc'], fieldMap, 'FCL');			
														}
													}, error: function (e) {
														// loi o day
														console.log(e);
													}	
												});	
											}
										}
										break;
									case 'LCL':
									case 'AIR':
										var weightLimit = document.getElementById('checkWeightLimit');
										var priceLimit = document.getElementById('checkVolumeLimit');
										// Kiểm tra trường weight và price
										if (weightLimit.value.trim() === '' || priceLimit.value.trim() === '') {																				
											if (weightLimit.value.trim() === '') {
												weightLimit.focus();
												weightLimit.classList.add('error');
												//alert('Vui lòng điền đầy đủ thông tin về Weight Limit');
												return false;												
											} else {
												weightLimit.classList.remove('error');
											} 										
											
											if (priceLimit.value.trim() === '') {
												priceLimit.focus();
												priceLimit.classList.add('error');
												//alert('Vui lòng điền đầy đủ thông tin về Price Limit');
												return false;
											} else {
												priceLimit.classList.remove('error');
											}												
										} else {
											weightLimit.classList.remove('error');
											priceLimit.classList.remove('error');
											//console.log(departure.value, destination.value, checkInDate.value, checkOutDate.value, priceLimit.value, weightLimit.value);
											
											if (type === 'Quote') {
												// Ánh xạ tên cũ sang tên mới của các trường
												var fieldMap = {		
													'weight': 'Weight',	
													'volume': 'Volume',	
													'ma_nt': 'Exchange rate', 
													'ty_gia': 'Exchange',														
													'ngay_hl': 'Effective date',
													'ngay_hld': 'Expiry date',
													'ds_ngay': 'Date list',														
													'so_ngay_vc': 'Working days',
													'status': 'Status',
													'dien_giai': 'Explain'
													
													// Thêm các ánh xạ khác ở đây nếu cần
												};
												populatePopup(arrayKien, fieldMap, tabType, 'Quote');												
											} else {
												tabCache = tabType;
												while (shipTable.firstChild) {
													shipTable.removeChild(shipTable.firstChild);
												}
												loaderShow();
												var section = document.getElementById('quoteTableContainer');
												section.style.display = 'block';
												var isVisible = section.style.display === 'block';
												document.getElementById('shippingTable').innerHTML = "";

												if (!isVisible) {
													// Show loading spinner
													showLoadingSpinner();
													// Scroll to section smoothly
													section.scrollIntoView({ behavior: 'smooth' });
												}
												
												var m = new Memvars();	
												var p = window.location.href.toString();
												p = p.substring(0, p.indexOf("Main/")) + 'AppService/EService.asmx/' + "GetData";//GetValue		
												var controller = "";
												if (tabType === 'LCL') {
													controller = "st_loading_qoute_master_LCL";
													m.val('ngay_ct1', 'C', checkInDate.value);
													m.val('ngay_ct2','C', checkOutDate.value);
													m.val('ngay_ct','C', getDateFunction());
													m.val('ma_noi_di','C', departure.value);
													m.val('ma_noi_den','C', destination.value);
													m.val('ifreight','C', 0);
												} else if (tabType === 'AIR') {
													controller = "st_loading_qoute_master_AIR";
													m.val('ngay_ct1', 'C', checkInDate.value);
													m.val('ngay_ct2','C', checkOutDate.value);
													m.val('ngay_ct','C', getDateFunction());
													m.val('ma_noi_di','C', departure.value);
													m.val('ma_noi_den','C', destination.value);
													m.val('t_trong_luong','I', formatNumberNoComma(weightLimit.value));
													m.val('ifreight','C', 0);
												} else {
												
												}
											
												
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
														var table = document.getElementById('shippingTable');
														var data = (msg.d);
														var hideColumnButton = document.getElementById('hideColumnButton');
														var changeColumnNameButton = document.getElementById('changeColumnNameButton');
														
														
														// Ánh xạ tên cũ sang tên mới của các trường
														var fieldMap = {		
															'weight': 'Weight',	
															'volume': 'Volume',	
															'ma_nt': 'Exchange rate', 
															'ty_gia': 'Exchange',														
															'ngay_hl': 'Effective date',
															'ngay_hld': 'Expiry date',
															'ds_ngay': 'Date list',														
															'so_ngay_vc': 'Working days',
															'status': 'Status',
															'dien_giai': 'Explain'
															
															// Thêm các ánh xạ khác ở đây nếu cần
														};
														
														
														if (data.length > 0) {
															// Populate table on page load
															if (tabType === 'LCL') {
																populateTable(formatData(data), table, ['ten_kh', 't_tien_tong', 't_tien_cuoc', 't_tien_nhap', 't_tien_xuat', 't_tien_phu', 'ds_ngay', 'so_ngay_vc'], fieldMap, 'LCL');								
															} else if (tabType === 'AIR') {
																populateTable(formatData(data), table, ['ten_kh', 't_tien_tong', 't_tien_cuoc', 't_tien_nhap', 't_tien_xuat', 't_tien_phu', 'ds_ngay', 'so_ngay_vc'], fieldMap, 'AIR');								
															} else {
															
															}
															
																																																					
															if (!eventsInitialized) {
																/*
																// Function to hide a specific column
																hideColumnButton.addEventListener('click', () => {
																	var columnNames = prompt('Enter column names to hide (separated by comma or space):');
																	console.log(columnNames);
																	if (columnNames != '' && columnNames != null) {
																		columnNames = columnNames.split(/[, ]/).map(name => name.trim());
																		columnNames.forEach(columnName => {
																			var columnIndex = Array.from(table.rows[0].cells).findIndex(cell => cell.textContent === columnName);
																			if (columnIndex !== -1) {
																				table.querySelectorAll(`tr > *:nth-child(${columnIndex + 1})`).forEach(cell => cell.style.display = 'none');
																			} else {
																				console.log(`Column "${columnName}" not found!`);
																			}
																		});
																	} else {}
																});

																// Function to change column name
																changeColumnNameButton.addEventListener('click', () => {
																	var oldColumnName = prompt('Enter old column name:');
																	var newColumnName = prompt('Enter new column name:');
																	if (oldColumnName != '' && newColumnName != '' && oldColumnName != null && newColumnName != null) {
																		var columnIndex = Array.from(table.rows[0].cells).findIndex(cell => cell.textContent === oldColumnName);
																		if (columnIndex !== -1) {
																			table.rows[0].cells[columnIndex].textContent = newColumnName;
																		} else {
																			console.log('Column not found!');
																		}
																	} else {}
																});
																*/
																
																changeNameColumnFunction('ten_kh', 'Shipping company/agent', table);
																changeNameColumnFunction('t_tien_tong', 'Total amount', table);
																changeNameColumnFunction('t_tien_cuoc', 'Shipping fee', table);
																changeNameColumnFunction('t_tien_nhap', 'Import cost', table);
																changeNameColumnFunction('t_tien_xuat', 'Export cost', table);
																changeNameColumnFunction('t_tien_phu', 'Surcharge', table);
																changeNameColumnFunction('ds_ngay', 'Date list', table);
																changeNameColumnFunction('so_ngay_vc', 'Working days', table);
																//hideColumnFunction('id, line, ma_kh, ten_phi', table);
																
																changeSizeColumnFunction('Shipping company/agent', 250, table);		

																alignContentInColumn('Total amount', 'center', table);
																alignContentInColumn('Shipping fee', 'center', table);
																alignContentInColumn('Import cost', 'center', table);
																alignContentInColumn('Export cost', 'center', table);
																alignContentInColumn('Surcharge', 'center', table);
																alignContentInColumn('Date list', 'center', table);
																alignContentInColumn('Working days', 'center', table);															
																
																eventsInitialized = false; // Đánh dấu rằng các sự kiện đã được gắn
															}	
														} else {
															if (tabType === 'LCL') {
																populateTable(formatData(data), table, ['ten_kh', 't_tien_tong', 't_tien_cuoc', 't_tien_nhap', 't_tien_xuat', 't_tien_phu', 'ds_ngay', 'so_ngay_vc'], fieldMap, 'LCL');									
															} else if (tabType === 'AIR') {
																populateTable(formatData(data), table, ['ten_kh', 't_tien_tong', 't_tien_cuoc', 't_tien_nhap', 't_tien_xuat', 't_tien_phu', 'ds_ngay', 'so_ngay_vc'], fieldMap, 'AIR');								
															} else {}	
														}																	
													},
													error: function (e) {
													// loi o day
														console.log(e);
													}
												});
											}
										}
										break;
									default:
										break;
								}

								return true;
							}
							
							
							function saveUserData(type) {
								// Lấy giá trị từ các trường form
								var departure = document.getElementById('checkDeparture');
								var destination = document.getElementById('checkDestination');
								var checkInDate = document.getElementById('checkInDate');
								var checkOutDate = document.getElementById('checkOutDate');
								var taxCode = document.getElementById('taxCode');
								var numberPhone = document.getElementById('numberPhone');
								var customerEmail = document.getElementById('customerEmail');
								var customerContact = document.getElementById('customerContact');
								var customerName = document.getElementById('customerName');
								var internationalName = document.getElementById('internationalName');
								var customerAddress = document.getElementById('customerAddress');
								var checkContainerList = document.getElementById('checkContainerList');
								var checkWeightLimit = document.getElementById('checkWeightLimit');
								var checkVolumeLimit = document.getElementById('checkVolumeLimit');
								var explainNote = document.getElementById('dien_giai');								
								var ttTotal = document.getElementById('tt');								
								var quantityTotal = document.getElementById('so_luong');					
							
							
								if (type === 'FCL') {																					
									var m = new Memvars();	
									var p = window.location.href.toString();
									p = p.substring(0, p.indexOf("Main/")) + 'AppService/EService.asmx/' + "GetData";	
									var controller = "st_Insert_MDetail_FCL";

									
									// Kiểm tra cảng đi, cảng đến, ngày đi và ngày đến
									if (numberPhone.value.trim() === '') {
										numberPhone.classList.add('error');
										numberPhone.focus();
										return false;
									} else {
										numberPhone.classList.remove('error');
										
										
										var selectedFees = [];
										var checkboxes = document.querySelectorAll('input[type=checkbox][name="feeType"]');
										checkboxes.forEach(function(checkbox) {
											selectedFees.push(checkbox.checked ? 1 : 0);
										
											/*
											// Kiểm tra xem checkbox có được chọn hay không
											if (checkbox.checked) {
												// Nếu được chọn, thêm giá trị của checkbox vào mảng
												selectedFees.push(checkbox.value);
											}
											*/
										});
										
										//console.log(masterData['ngay_hl'], masterData['ngay_hld'], departure.value, destination.value);
										//console.log(masterData['ma_kh'], 0, taxCode.value, numberPhone.value, customerEmail.value, customerContact.value, customerName.value, internationalName.value, customerAddress.value, checkContainerList.value, masterData['ma_nt'], masterData['ty_gia'], masterData['ds_ngay']);
										//console.log(1, explainNote.value, masterData['so_ngay_vc'], selectedFees[0], selectedFees[1], selectedFees[2], selectedFees[3], masterData['id'], masterData['line'], masterData['unit_id'], quantityTotal, tien2Total.value);

										
										m.val('ngay_hl', 'C', masterData['ngay_hl']);
										m.val('ngay_hhl', 'C', masterData['ngay_hld']);
										m.val('ma_noi_di', 'C', departure.value);
										m.val('ma_noi_den', 'C', destination.value);
										
										
										m.val('ma_hang', 'C', masterData['ma_kh']);
										m.val('ma_ngv', 'C', 0);
										m.val('ma_so_thue', 'C', taxCode.value);
										m.val('dien_thoai', 'C', numberPhone.value);
										m.val('email', 'C', customerEmail.value);
										m.val('nguoi_lh', 'C', customerContact.value);
										m.val('ten_kh', 'C', customerName.value);
										m.val('ten_kh2', 'C', internationalName.value);
										m.val('dia_chi', 'C', customerAddress.value);
										m.val('ds_cong', 'C', checkContainerList.value);
										m.val('ma_nt', 'C', masterData['ma_nt']);
										m.val('ty_gia', 'I', masterData['ty_gia']);
										m.val('ds_ngay', 'C', masterData['ds_ngay']);
										
										
										m.val('status', 'C', '1');
										m.val('dien_giai', 'C', explainNote.value);
										m.val('so_ngay_vc', 'I', masterData['so_ngay_vc']);
										m.val('cvc_yn', 'I', selectedFees[0]);
										m.val('xk_yn', 'I', selectedFees[1]);
										m.val('nk_yn', 'I', selectedFees[2]);
										m.val('pp_yn', 'I', selectedFees[3]);
										m.val('idcuoc', 'I', masterData['id']);
										m.val('linecuoc', 'I', masterData['line']);
										m.val('unit_id', 'I', masterData['unit_id']);
										m.val('t_so_luong', 'I', quantityTotal.value);
										m.val('t_tien2', 'I', ttTotal.value);
										
																		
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
												setPopupAlert('Thành công Quote', 'show', 'success');
											},
											error: function (e) {
												// loi o day
												console.log(e);
												setPopupAlert('Thất bại Quote', 'hide', 'error');
											}													
										});
									}									
								} else {
									if (type === 'LCL') {
										var m = new Memvars();	
										var p = window.location.href.toString();
										p = p.substring(0, p.indexOf("Main/")) + 'AppService/EService.asmx/' + "GetData";	
										var controller = "st_Insert_MDetail_LCL";

										
										// Kiểm tra cảng đi, cảng đến, ngày đi và ngày đến
										if (numberPhone.value.trim() === '') {
											numberPhone.classList.add('error');
											numberPhone.focus();
											return false;
										} else {
											numberPhone.classList.remove('error');
											
											
											var selectedFees = [];
											var checkboxes = document.querySelectorAll('input[type=checkbox][name="feeType"]');
											checkboxes.forEach(function(checkbox) {
												selectedFees.push(checkbox.checked ? 1 : 0);
											});
											
											
											m.val('ngay_hl', 'C', masterData['ngay_hl']);
											m.val('ngay_hhl', 'C', masterData['ngay_hld']);
											m.val('ma_noi_di', 'C', departure.value);
											m.val('ma_noi_den', 'C', destination.value);
											
											
											m.val('ma_hang', 'C', masterData['ma_kh']);
											m.val('ma_ngv', 'C', 0);
											m.val('t_tong_trong', 'I', formatNumberNoComma(checkWeightLimit.value));
											m.val('t_tong_khoi', 'I', formatNumberNoComma(checkVolumeLimit.value));
											m.val('ma_so_thue', 'C', taxCode.value);
											m.val('dien_thoai', 'C', numberPhone.value);
											m.val('email', 'C', customerEmail.value);
											m.val('nguoi_lh', 'C', customerContact.value);
											m.val('ten_kh', 'C', customerName.value);
											m.val('ten_kh2', 'C', internationalName.value);
											m.val('dia_chi', 'C', customerAddress.value);
											m.val('ma_nt', 'C', masterData['ma_nt']);
											m.val('ty_gia', 'I', masterData['ty_gia']);
											m.val('ds_ngay', 'C', masterData['ds_ngay']);
											
											
											m.val('status', 'C', '1');
											m.val('dien_giai', 'C', explainNote.value);
											m.val('so_ngay_vc', 'I', masterData['so_ngay_vc']);
											m.val('cvc_yn', 'I', selectedFees[0]);
											m.val('xk_yn', 'I', selectedFees[1]);
											m.val('nk_yn', 'I', selectedFees[2]);
											m.val('pp_yn', 'I', selectedFees[3]);
											m.val('idcuoc', 'I', masterData['id']);
											m.val('linecuoc', 'I', masterData['line']);
											m.val('unit_id', 'I', masterData['unit_id']);
											m.val('t_so_luong', 'I', quantityTotal.value);
											m.val('t_tien2', 'I', ttTotal.value);
											
																			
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
													setPopupAlert('Thành công Quote', 'show', 'success');
												},
												error: function (e) {
													// loi o day
													console.log(e);	
													setPopupAlert('Thất bại Quote', 'hide', 'error');
												}													
											});
										}						
									} else if (type === 'AIR') {
										var m = new Memvars();	
										var p = window.location.href.toString();
										p = p.substring(0, p.indexOf("Main/")) + 'AppService/EService.asmx/' + "GetData";	
										var controller = "st_Insert_MDetail_AIR";

										
										// Kiểm tra cảng đi, cảng đến, ngày đi và ngày đến
										if (numberPhone.value.trim() === '') {
											numberPhone.classList.add('error');
											numberPhone.focus();
											return false;
										} else {
											numberPhone.classList.remove('error');
											
											
											var selectedFees = [];
											var checkboxes = document.querySelectorAll('input[type=checkbox][name="feeType"]');
											checkboxes.forEach(function(checkbox) {
												selectedFees.push(checkbox.checked ? 1 : 0);
											});
											
											/*
											var quantityTotal = 0;							
											detailData.forEach(item => {
												quantityTotal += item['so_luong'];
											});
											console.log(detailData);
											*/
											
											m.val('ngay_hl', 'C', masterData['ngay_hl']);
											m.val('ngay_hhl', 'C', masterData['ngay_hld']);
											m.val('ma_noi_di', 'C', departure.value);
											m.val('ma_noi_den', 'C', destination.value);
											
											
											m.val('ma_hang', 'C', masterData['ma_kh']);
											m.val('ma_ngv', 'C', 0);
											m.val('t_tong_trong', 'I', formatNumberNoComma(checkWeightLimit.value));
											m.val('t_tong_khoi', 'I', formatNumberNoComma(checkVolumeLimit.value));
											m.val('ma_so_thue', 'C', taxCode.value);
											m.val('dien_thoai', 'C', numberPhone.value);
											m.val('email', 'C', customerEmail.value);
											m.val('nguoi_lh', 'C', customerContact.value);
											m.val('ten_kh', 'C', customerName.value);
											m.val('ten_kh2', 'C', internationalName.value);
											m.val('dia_chi', 'C', customerAddress.value);
											m.val('ma_nt', 'C', masterData['ma_nt']);
											m.val('ty_gia', 'I', masterData['ty_gia']);
											m.val('ds_ngay', 'C', masterData['ds_ngay']);
											
											
											m.val('status', 'C', '1');
											m.val('dien_giai', 'C', explainNote.value);
											m.val('so_ngay_vc', 'I', masterData['so_ngay_vc']);
											m.val('cvc_yn', 'I', selectedFees[0]);
											m.val('xk_yn', 'I', selectedFees[1]);
											m.val('nk_yn', 'I', selectedFees[2]);
											m.val('pp_yn', 'I', selectedFees[3]);
											m.val('idcuoc', 'I', masterData['id']);
											m.val('linecuoc', 'I', masterData['line']);
											m.val('unit_id', 'I', masterData['unit_id']);
											m.val('t_so_luong', 'I', quantityTotal.value);
											m.val('t_tien2', 'I', ttTotal.value);
											
																			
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
													setPopupAlert('Thành công Quote', 'show', 'success');
												},
												error: function (e) {
													// loi o day
													console.log(e);
													setPopupAlert('Thất bại Quote', 'hide', 'error');
												}													
											});
										}
									} else {}
								}
								return true;
							}
						</script>
				
					</div>
				</div>
			</div>
		</div>
	</section>
	
	
	<section class="ftco-section-detail" id="quoteTableContainer" style="display: none;">
		<div id="ftco-loader-quote" class="fullscreen"><svg class="circular" width="48px" height="48px"><circle class="path-bg" cx="24" cy="24" r="22" fill="none" stroke-width="4" stroke="#eeeeee"></circle><circle class="path" cx="24" cy="24" r="22" fill="none" stroke-width="4" stroke-miterlimit="10" stroke="#F96D00"></circle></svg></div>
		<div class="container">
			<div class="row justify-content-center pb-4">
				<div class="col-md-12 heading-section text-center ftco-animate fadeInUp ftco-animated">
					<span class="subheading">Quote</span>
					<h2 class="mb-4">Detailed list</h2>
				</div>
			</div>
			<div class="row">
				<div class="col-md-12">
					<div class="d-flex justify-content-center">
						<div class="row">
							<div class="col-md-12 nav-link-wrap">
								<div class="container table-container">
									<!--
									<button id="hideColumnButton" class="btn btn-primary mr-2">Hide Column</button>
									<button id="changeColumnNameButton" class="btn btn-primary">Change Column Name</button>
									-->
									<table class="rwd-table" id="shippingTable"></table>
								</div>
							</div>
						</div>
					</div>
				</div>
			</div>
		</div>
	</section>

	<!-- Popup Modal -->
	<div class="modal fade" id="popupModalDetail" tabindex="-1" role="dialog" aria-labelledby="popupModalDetailLabel" aria-hidden="true" data-draggable="true">
		<div class="modal-dialog modal-xl" role="document">
			<div class="modal-content" id="modalContentDetail">
				<div class="modal-header">
					<h5 class="modal-title" id="popupModalDetailLabel">Shipping Details</h5>
					<button type="button" class="close" data-dismiss="modal" aria-label="Close">
						<span aria-hidden="true">&times;</span>
					</button>
				</div>
				<div class="modal-body">
					<!-- Form for user input -->
					<form id="userInputForm">					
						<!-- Các trường gắn cứng -->
						<div id="staticFieldsQuote" style="display: none;">
							<div class="row">
								<div class="col-md-3">
									<div class="form-group d-flex">
										<label class="control-label minw-125" for="codeDeparture">Departure</label>
										<input type="text" class="form-control materail-input" id="codeDeparture" placeholder="" autocomplete="off" readonly>
									</div>
									<!-- Thêm các trường gắn cứng khác ở đây -->
								</div>
								<div class="col-md-3">
									<div class="form-group d-flex">
										<label class="control-label minw-100" for="nameDeparture">Name</label>
										<input type="text" class="form-control materail-input" id="nameDeparture" placeholder="" autocomplete="off" readonly>
									</div>
									<!-- Thêm các trường gắn cứng khác ở đây -->
								</div>
								<div class="col-md-3">
									<div class="form-group d-flex">
										<label class="control-label minw-140" for="conditionDeparture">Delivery conditions</label>
										<input type="text" class="form-control materail-input" id="conditionDeparture" value="CFS" placeholder="ĐKGH" autocomplete="off">
									</div>
									<!-- Thêm các trường gắn cứng khác ở đây -->
								</div>
								<div class="col-md-3">
									<div class="form-group d-flex">
										<label class="control-label minw-100" for="unitDeparture">Unit</label>
										<input type="text" class="form-control materail-input" id="unitDeparture" value="Văn Phòng Công Ty" placeholder="Đơn vị" autocomplete="off">
									</div>
									<!-- Thêm các trường gắn cứng khác ở đây -->
								</div>
							</div>
							<div class="row">
								<div class="col-md-3">
									<div class="form-group d-flex">
										<label class="control-label minw-125" for="codeDestination">Destination</label>
										<input type="text" class="form-control materail-input" id="codeDestination" placeholder="" autocomplete="off" readonly>
									</div>
									<!-- Thêm các trường gắn cứng khác ở đây -->
								</div>
								<div class="col-md-3">
									<div class="form-group d-flex">
										<label class="control-label minw-100" for="nameDestination">Name</label>
										<input type="text" class="form-control materail-input" id="nameDestination" placeholder="" autocomplete="off" readonly>
									</div>
									<!-- Thêm các trường gắn cứng khác ở đây -->
								</div>
								<div class="col-md-3">
									<div class="form-group d-flex">
										<label class="control-label minw-140" for="conditionDestination">Delivery conditions</label>
										<input type="text" class="form-control materail-input" id="conditionDestination" value="CFS" placeholder="ĐKGH" autocomplete="off">
									</div>
									<!-- Thêm các trường gắn cứng khác ở đây -->
								</div>
								<div class="col-md-3">
									<div class="form-group d-flex">
										<label class="control-label minw-100" for="unitDestination">Unit</label>
										<input type="text" class="form-control materail-input" id="unitDestination" value="Văn Phòng Công Ty" placeholder="Đơn vị" autocomplete="off">
									</div>
									<!-- Thêm các trường gắn cứng khác ở đây -->
								</div>
							</div>
							<div class="row">
								<div class="col-md-3">
									<div class="form-group d-flex">
										<label class="control-label minw-125" for="effectiveFromDate">Effective date</label>
										<input type="text" class="form-control materail-input" id="effectiveFromDate" placeholder="" autocomplete="off" readonly>
									</div>
									<!-- Thêm các trường gắn cứng khác ở đây -->
								</div>
								<div class="col-md-3">
									<div class="form-group d-flex">
										<label class="control-label minw-100" for="validUntilDate">Expiry date</label>
										<input type="text" class="form-control materail-input" id="validUntilDate" placeholder="" autocomplete="off" readonly>
									</div>
									<!-- Thêm các trường gắn cứng khác ở đây -->
								</div>
								<div class="col-md-3">
									<div class="form-group d-flex">
										<label class="control-label minw-140" for="documentNumber">Document no</label>
										<input type="text" class="form-control materail-input" id="documentNumber" placeholder="" autocomplete="off" readonly>
									</div>
									<!-- Thêm các trường gắn cứng khác ở đây -->
								</div>
								<div class="col-md-3">
									<div class="form-group d-flex">
										<label class="control-label minw-100" for="dayVouchers">Day vouchers</label>
										<input type="text" class="form-control materail-input" id="dayVouchers" placeholder="" autocomplete="off" readonly>
									</div>
									<!-- Thêm các trường gắn cứng khác ở đây -->
								</div>
							</div>
							<div class="row">
								<div class="col-md-9">
									<div class="form-group d-flex">
										<label class="control-label minw-125" for="explainQuote">Explain</label>
										<input type="text" class="form-control materail-input" id="explainQuote" placeholder="" autocomplete="off">
									</div>
									<!-- Thêm các trường gắn cứng khác ở đây -->
								</div>
								<div class="col-md-3">
									<div class="form-group d-flex">
										<label class="control-label minw-100" for="statusQuote">Status</label>
										<input type="text" class="form-control materail-input" id="statusQuote" value="Gửi yêu cầu báo giá" placeholder="" autocomplete="off" readonly>
									</div>
									<!-- Thêm các trường gắn cứng khác ở đây -->
								</div>
							</div>
						</div>
						
						<div id="staticFieldsSearch" style="display: none;">
							<div class="row">
								<div class="col-md-3">
									<div class="form-group position-relative d-flex">
										<label class="control-label minw-125" for="taxCode">Tax code</label>
										<input type="text" class="form-control materail-input" id="taxCode" placeholder="Press (&#x23CE;)" autocomplete="off" onkeyup="getTaxCode(this)">
										<div class="icon" id="iconTaxCode" onclick="getTax(this);"><span class="fa fa-search"></span></div>
									</div>
									<!-- Thêm các trường gắn cứng khác ở đây -->
								</div>
								<!--
								<div class="col-md-2 d-flex align-items-center justify-content-center">
									<div class="form-group">
										<button type="button" id="checkBtn" class="btn btn-primary mt-4" onclick="getTax(this)">Check</button>
									</div>
								</div>
								-->
								<div class="col-md-3">
									<div class="form-group d-flex">
										<label class="control-label minw-100" for="customerContact">Contact</label>
										<input type="text" class="form-control materail-input" id="customerContact" placeholder="" autocomplete="off">
									</div>
									<!-- Thêm các trường gắn cứng khác ở đây -->
								</div>
								<div class="col-md-3">
									<div class="form-group d-flex">
										<label class="control-label field-warning minw-140" for="numberPhone">Phone (*)</label>
										<input type="text" class="form-control materail-input" id="numberPhone" placeholder="" autocomplete="off">
									</div>
									<!-- Thêm các trường gắn cứng khác ở đây -->
								</div>
								<div class="col-md-3">
									<div class="form-group d-flex">
										<label class="control-label minw-100" for="customerEmail">Email</label>
										<input type="text" class="form-control materail-input" id="customerEmail" placeholder="" autocomplete="off">
									</div>
									<!-- Thêm các trường gắn cứng khác ở đây -->
								</div>
							</div>
							<div class="row">							
								<div class="col-md-6">
									<div class="form-group d-flex">
										<label class="control-label minw-125" for="customerName">Customer name</label>
										<input type="text" class="form-control materail-input" id="customerName" placeholder="" autocomplete="off">
									</div>
									<!-- Thêm các trường gắn cứng khác ở đây -->
								</div>
								<div class="col-md-6">
									<div class="form-group d-flex">
										<label class="control-label minw-140" for="internationalName">International name</label>
										<input type="text" class="form-control materail-input" id="internationalName" placeholder="" autocomplete="off">
									</div>
									<!-- Thêm các trường gắn cứng khác ở đây -->
								</div>
							</div>
							<div class="row">
								<div class="col-md-12">
									<div class="form-group d-flex">
										<label class="control-label minw-125" for="customerAddress">Address</label>
										<input type="text" class="form-control materail-input" id="customerAddress" placeholder="" autocomplete="off">
									</div>
									<!-- Thêm các trường gắn cứng khác ở đây -->
								</div>
							</div>
						</div>
						<!-- Các trường thay mới -->
						<div id="dynamicFields" style="display: none;"></div>
						<div id="filterOptions" style="display: none;">
							<input type="checkbox" id="feeType1" name="feeType" value="Cước vận chuyển" checked>
							<label for="feeType1">Cước vận chuyển</label><br>
							<input type="checkbox" id="feeType2" name="feeType" value="Phí nhập khẩu" checked>
							<label for="feeType2">Phí nhập khẩu</label><br>
							<input type="checkbox" id="feeType3" name="feeType" value="Phí xuất khẩu" checked>
							<label for="feeType3">Phí xuất khẩu</label><br>
							<input type="checkbox" id="feeType4" name="feeType" value="Phụ phí" checked>
							<label for="feeType4">Phụ phí</label><br>
						</div>
						<div id="tableContainer">							
							<table class="table table-striped" id="shippingTableDetail"></table>
						</div>					
					</form>
				</div>
				<div class="modal-footer">
					<div class="col-md-12">
						<div class="row">
							<div class="col-md-8">
								<div class="row" id="calculatorFields">
									<div class="col-md-auto">
										<div class="form-group d-flex align-items-center justify-content-center">
											<label class="control-label" for="">Quantity</label>
										</div>
										<!-- Thêm các trường gắn cứng khác ở đây -->
									</div>
									<div class="col-md-2">
										<div class="form-group d-flex align-items-center justify-content-center">
											<input type="text" class="form-control materail-input text-center" id="so_luong" placeholder="" autocomplete="off" readonly>								
										</div>
										<!-- Thêm các trường gắn cứng khác ở đây -->
									</div>
									<div class="col-md-auto">
										<div class="form-group d-flex align-items-center justify-content-center">
											<label class="control-label" for="">Total</label>
										</div>
										<!-- Thêm các trường gắn cứng khác ở đây -->
									</div>
									<div class="col-md-2">
										<div class="form-group d-flex align-items-center justify-content-center">
											<input type="text" class="form-control materail-input text-center" id="gia_nt2" placeholder="" autocomplete="off" readonly>								
										</div>
										<!-- Thêm các trường gắn cứng khác ở đây -->
									</div>
									<div class="col-md-2">
										<div class="form-group d-flex align-items-center justify-content-center">
											<input type="text" class="form-control materail-input text-center" id="tien_nt2" placeholder="" autocomplete="off" readonly>							
										</div>
										<!-- Thêm các trường gắn cứng khác ở đây -->
									</div>
									<div class="col-md-3">
										<div class="form-group d-flex align-items-center justify-content-center">
											<input type="text" class="form-control materail-input text-center" id="tt" placeholder="" autocomplete="off" readonly>
										</div>
										<!-- Thêm các trường gắn cứng khác ở đây -->
									</div>
								</div>
							</div>
							<div class="col-md-4">
								<div class="form-group d-flex align-items-center justify-content-center">									
									<div class="left" id="footerBtnLeft">
										<button type="button" class="btn btn-secondary w-100" data-dismiss="modal">Close</button>
									</div>
									<div class="middle" id="middleBtnLeft">
										<button type="button" class="btn btn-danger w-100" onclick="resetField();">Reset</button>
									</div>
									<div class="right" id="footerBtnRight"></div>
								</div>
								<!-- Thêm các trường gắn cứng khác ở đây -->
							</div>
						</div>
					</div>	
				</div>
			</div>
		</div>
	</div>

	<section class="ftco-section services-section">
		<div class="container">
			<div class="row d-flex">
				<div class="col-md-6 order-md-last heading-section pl-md-5 ftco-animate d-flex align-items-center">
					<div class="w-100">
						<span class="subheading">Welcome to</span>
						<h2 class="mb-4">WINWAYLOG</h2>
						<p></p>
						<p> Is one of the leading companies in providing comprehensive logistics solutions. We specialize in offering top-notch services and solutions to businesses, helping them optimize their supply chains, enhance transportation efficiency, and minimize costs.</p>
					<!---	<p><a href="#" class="btn btn-primary py-3 px-4">Search Destination</a></p> --->
					</div>
				</div>
					<div class="col-md-6">
					<div class="row">
						<div class="col-md-12 col-lg-6 d-flex align-self-stretch ftco-animate" style="display: none;">
							<div class="services services-1 color-1 d-block img" style="background-image: url(https://i.pinimg.com/564x/2e/18/71/2e1871ae3c73eafd524fc3fa51b43288.jpg);">
								<div class="icon d-flex align-items-center justify-content-center"><span class="fa fa-truck" style="font-size: 30px"></span></div>
								<div class="media-body">
									<h3 class="heading mb-3">Trucking</h3>
									<p>Trucking is a type of transport using land instead of using other modes of transport such as AIR, or sea. Goods when being transported...</p>
								</div>
							</div>      
						</div>
						<div class="col-md-12 col-lg-6 d-flex align-self-stretch ftco-animate">
							<div class="services services-1 color-2 d-block img" style="background-image: url(https://i.pinimg.com/564x/15/e6/ef/15e6efdbcc393a442a894ca291b6d40a.jpg);">
								<div class="icon d-flex align-items-center justify-content-center"><span class="fa fa-ship" style="font-size: 30px"></span></div>
								<div class="media-body">
									<h3 class="heading mb-3">Logistics </h3>
									<p>Transportation, storage and supply of goods. In non-military terms, this activity can be described as cargo storage</p>
								</div>
							</div>    
						</div>
						<div class="col-md-12 col-lg-6 d-flex align-self-stretch ftco-animate">
							<div class="services services-1 color-3 d-block img" style="background-image: url(https://i.pinimg.com/564x/5d/f5/4a/5df54ac55887b64399ff6084a422e02b.jpg);">
								<div class="icon d-flex align-items-center justify-content-center"><span class="fa fa-sitemap" style="font-size: 30px"></span></div>
								<div class="media-body">
									<h3 class="heading mb-3">Network</h3>
									<p>A network operating system is an operating system designed specifically for network devices such as routers, switches or firewalls.</p>
								</div>
							</div>      
						</div>
						<div class="col-md-12 col-lg-6 d-flex align-self-stretch ftco-animate">
							<div class="services services-1 color-4 d-block img" style="background-image: url(https://i.pinimg.com/736x/e3/5e/02/e35e0214dbe3133aa88d4e1a6d2d1bd4.jpg);">
								<div class="icon d-flex align-items-center justify-content-center"><span class="fa fa-archive" style="font-size: 30px"></span></div>
								<div class="media-body">
									<h3 class="heading mb-3">WareHouse</h3>
									<p>Warehouse in logistics means warehouse or warehouse of goods. This is a real estate facility used for the storage and preservation of goods</p>
								</div>
							</div> 
						</div>
					</div>
				</div>
			</div>
		</div>
	</section>

	<section class="ftco-section img ftco-select-destination" style="background-image: url(/Template/images/bg_32.jpg);">
		<div class="container">
			<div class="row justify-content-center pb-4">
				<div class="col-md-12 heading-section text-center ftco-animate">
					<span class="subheading">WINWAYLOG</span>
					<h2 class="mb-4">PORT</h2>
				</div>
			</div>
		</div>
		<div class="container container-2">
			<div class="row">
				<div class="col-md-12">
					<div class="carousel-destination owl-carousel ftco-animate">
						<div class="item">
							<div class="project-destination">
								<a href="#" class="img" style="background-image: url(../Js/Schema/images/cang-bien-lon-nhat-viet-nam-hien-nay-2017.jpg);">
									<div class="text">
										<h3>China</h3>
										 
									</div>
								</a>
							</div>
						</div>
						<div class="item">
							<div class="project-destination">
								<a href="#" class="img" style="background-image: url(../Js/Schema/images/pexels-tom-fisk-2226457.jpg);">
									<div class="text">
										<h3>Viet Nam</h3>
										 
									</div>
								</a>
							</div>
						</div>
						<div class="item">
							<div class="project-destination">
								<a href="#" class="img" style="background-image: url(../Js/Schema/images/pexels-iloveswitzerland-7938364.jpg);">
									<div class="text">
										<h3>Trucking</h3>
									 
									</div>
								</a>
							</div>
						</div>
						<div class="item">
							<div class="project-destination">
								<a href="#" class="img" style="background-image: url(../Js/Schema/images/hero_bg_1.jpg);">
									<div class="text">
										<h3>Sea ​​Shipping</h3>
										 
									</div>
								</a>
							</div>
						</div>
						<div class="item">
							<div class="project-destination">
								<a href="#" class="img" style="background-image: url(../Js/Schema/images/vchk.jpg);">
									<div class="text">
										<h3>Air Transport</h3>
									 
									</div>
								</a>
							</div>
						</div>
					</div>
				</div>
			</div>
		</div>
	</section>

	<!--
	<section class="ftco-section">
		<div class="container">
			<div class="row justify-content-center pb-4">
				<div class="col-md-12 heading-section text-center ftco-animate">
					<span class="subheading">NEWS</span>
					<h2 class="mb-4">LOGISTICS</h2>
				</div>
			</div>
			<div class="row" id="baiviet-container">
				 
			</div>
		</div>
	</section>
	-->
	
	<section class="ftco-section ftco-about img"style="background-image: url(../Js/Schema/images/bg2.jpg);">
		<div class="overlay"></div>
		<div class="container py-md-5">
			<div class="row py-md-5">
				<div class="col-md d-flex align-items-center justify-content-center">
					<a href="https://www.youtube.com/watch?v=V81GNM5lb8o" class="icon-video popup-vimeo d-flex align-items-center justify-content-center mb-4" style="display: none !important;">
						<span class="fa fa-play"></span>
					</a>
				</div>
			</div>
		</div>
	</section>

	<section class="ftco-section ftco-about ftco-no-pt img">
		<div class="container">
			<div class="row d-flex">
				<div class="col-md-12 about-intro">
					<div class="row">
						<div class="col-md-6 d-flex align-items-stretch">
							<div class="img d-flex w-100 align-items-center justify-content-center" style="background-image:url(/Template/images/about-1.jpg);">
							</div>
						</div>
						<div class="col-md-6 pl-md-5 py-5">
							<div class="row justify-content-start pb-3">
								<div class="col-md-12 heading-section ftco-animate">
									<span class="subheading">About Us</span>
									<h2 class="mb-4">Supply Chain Management </h2>
									<p>We offer comprehensive supply chain management solutions to optimize transportation and storage processes, helping you save time and costs.</p>
									<!---<p><a href="#" class="btn btn-primary">Book Your Destination</a></p>-->
								</div>
							</div>
						</div>
					</div>
				</div>
			</div>
		</div>
	</section>

	<section class="ftco-section testimony-section bg-bottom" style="background-image: url(/Images/b7.jpg);display: none;">
		<div class="overlay"></div>
		<div class="container">
			<div class="row justify-content-center pb-4">
				<div class="col-md-7 text-center heading-section heading-section-white ftco-animate">
					<!---<span class="subheading">Testimonial</span>--->
					<h2 class="mb-4">Our Partner</h2>
				</div>
			</div>
			<div class="row ftco-animate">
				<div class="col-md-12">
					<div class="carousel-testimony owl-carousel">
						<div class="item">
							<div class="testimony-wrap py-4">
								<div class="text">
									<p class="star">
										<span class="fa fa-star"></span>
										<span class="fa fa-star"></span>
										<span class="fa fa-star"></span>
										<span class="fa fa-star"></span>
										<span class="fa fa-star"></span>
									</p>
								<!---	<p class="mb-4">Far far away, behind the word mountains, far from the countries Vokalia and Consonantia, there live the blind texts.</p>--->
									<div class="d-flex align-items-center">
										<div class="user-img" style="background-image: url(../Js/Schema/images/logofull.png)"></div>
										<div class="pl-3">
											<p class="name">WINWAY </p>
											<span class="position">Logistics CO.,LTD</span>
										</div>
									</div>
								</div>
							</div>
						</div>
						<div class="item">
							<div class="testimony-wrap py-4">
								<div class="text">
									<p class="star">
										<span class="fa fa-star"></span>
										<span class="fa fa-star"></span>
										<span class="fa fa-star"></span>
										<span class="fa fa-star"></span>
										<span class="fa fa-star"></span>
									</p>
								<!---	<p class="mb-4">Far far away, behind the word mountains, far from the countries Vokalia and Consonantia, there live the blind texts.</p>--->
									<div class="d-flex align-items-center">
										<div class="user-img" style="background-image: url(https://lotus-greentech.com/wp-content/uploads/2021/12/lotus-greentech-logo1.png)"></div>
										<div class="pl-3">
											<p class="name">LOTUS</p>
											<span class="position">GreenTech Ltd.,</span>
										</div>
									</div>
								</div>
							</div>
						</div>
						<div class="item">
							<div class="testimony-wrap py-4">
								<div class="text">
									<p class="star">
										<span class="fa fa-star"></span>
										<span class="fa fa-star"></span>
										<span class="fa fa-star"></span>
										<span class="fa fa-star"></span>
										<span class="fa fa-star"></span>
									</p>
									<!---	<p class="mb-4">Far far away, behind the word mountains, far from the countries Vokalia and Consonantia, there live the blind texts.</p>--->
									<div class="d-flex align-items-center">
										<div class="user-img" style="background-image: url(../Js/Schema/images/NEW-CEA.png)"></div>
										<div class="pl-3">
											<p class="name">CEA </p>
											<span class="position">Projects CO.,LTD</span>
										</div>
									</div>
								</div>
							</div>
						</div>
						<div class="item">
							<div class="testimony-wrap py-4">
								<div class="text">
									<p class="star">
										<span class="fa fa-star"></span>
										<span class="fa fa-star"></span>
										<span class="fa fa-star"></span>
										<span class="fa fa-star"></span>
										<span class="fa fa-star"></span>
									</p>
								<!---	<p class="mb-4">Far far away, behind the word mountains, far from the countries Vokalia and Consonantia, there live the blind texts.</p>--->
									<div class="d-flex align-items-center">
										<div class="user-img" style="background-image: url(../Js/Schema/images/dnl2.png)"></div>
										<div class="pl-3">
											<p class="name">DNL </p>
											<span class="position">Shipping CO.,LTD</span>
										</div>
									</div>
								</div>
							</div>
						</div>
						<div class="item">
							<div class="testimony-wrap py-4">
								<div class="text">
									<p class="star">
										<span class="fa fa-star"></span>
										<span class="fa fa-star"></span>
										<span class="fa fa-star"></span>
										<span class="fa fa-star"></span>
										<span class="fa fa-star"></span>
									</p>
								<!---	<p class="mb-4">Far far away, behind the word mountains, far from the countries Vokalia and Consonantia, there live the blind texts.</p>--->
									<div class="d-flex align-items-center">
										<div class="user-img" style="background-image: url(../Js/Schema/images/thumb-1.png)"></div>
										<div class="pl-3">
											<p class="name">EVEREST </p>
											<span class="position">Logistics CO.,LTD</span>
										</div>
									</div>
								</div>
							</div>
						</div>
					</div>
				</div>
			</div>
		</div>
	</section>

	<section class="ftco-section">
		<!--<div class="container">
			<div class="row justify-content-center pb-4">
				<div class="col-md-12 heading-section text-center ftco-animate">
					<span class="subheading">Our Blog</span>
					<h2 class="mb-4">Recent Post</h2>
				</div>
			</div>
			<div class="row d-flex">
				<div class="col-md-4 d-flex ftco-animate">
					<div class="blog-entry justify-content-end">
						<a href="blog-single.html" class="block-20" style="background-image: url('/Template/images/image_1.jpg');">
						</a>
						<div class="text">
							<div class="d-flex align-items-center mb-4 topp">
								<div class="one">
									<span class="day">11</span>
								</div>
								<div class="two">
									<span class="yr">2020</span>
									<span class="mos">September</span>
								</div>
							</div>
							<h3 class="heading"><a href="#">Most Popular Place In This World</a></h3>
							<!-- <p>A small river named Duden flows by their place and supplies it with the necessary regelialia.</p>  
							<p><a href="#" class="btn btn-primary">Read more</a></p>
						</div>
					</div>
				</div>
				<div class="col-md-4 d-flex ftco-animate">
					<div class="blog-entry justify-content-end">
						<a href="blog-single.html" class="block-20" style="background-image: url('/Template/images/image_2.jpg');">
						</a>
						<div class="text">
							<div class="d-flex align-items-center mb-4 topp">
								<div class="one">
									<span class="day">11</span>
								</div>
								<div class="two">
									<span class="yr">2020</span>
									<span class="mos">September</span>
								</div>
							</div>
							<h3 class="heading"><a href="#">Most Popular Place In This World</a></h3>
							<!-- <p>A small river named Duden flows by their place and supplies it with the necessary regelialia.</p> 
							<p><a href="#" class="btn btn-primary">Read more</a></p>
						</div>
					</div>
				</div>
				<div class="col-md-4 d-flex ftco-animate">
					<div class="blog-entry">
						<a href="blog-single.html" class="block-20" style="background-image: url('/Template/images/image_3.jpg');">
						</a>
						<div class="text">
							<div class="d-flex align-items-center mb-4 topp">
								<div class="one">
									<span class="day">11</span>
								</div>
								<div class="two">
									<span class="yr">2020</span>
									<span class="mos">September</span>
								</div>
							</div>
							<h3 class="heading"><a href="#">Most Popular Place In This World</a></h3>
							<!-- <p>A small river named Duden flows by their place and supplies it with the necessary regelialia.</p>  
							<p><a href="#" class="btn btn-primary">Read more</a></p>
						</div>
					</div>
				</div>
			</div>--->
		</div>
	</section>

	<!--
	<script>
		var m = new Memvars();
		var p = window.location.href.toString();
		p = p.substring(0, p.indexOf("Main/")) + 'AppService/EService.asmx/' + "GetData";//GetValue		
		var controller = "bai_viet_Iswift";
		m.val("tab", "C", "");

		$.ajax({
			type: "POST",
			url: p,
			header: '',
			data: JSON.stringify({ controller: controller, oMemvar: m.val() }),
			contentType: "application/json; charset=utf-8",
			dataType: "json",
			timeout: 30000,
			success: function (data, textStatus, jqXHR) {
				//console.log(data);
				var result = data.d;
				for (var item = 0; item <= 5; item++) {
					/*Table row*/
					var row = "";				
					var ten_bv = result[item].ten_bv;
					if (ten_bv.length > 30) {
						ten_bv = ten_bv.substring(0, 30) + '...';
					}
					// Chuỗi ngày tháng từ web
					var dateString = result[item].datetime0;

					// Trích xuất timestamp từ chuỗi
					var timestamp = parseInt(dateString.match(/\d+/)[0]);

					// Tạo một đối tượng ngày từ timestamp
					var date = new Date(timestamp);

					// Định dạng ngày theo định dạng bạn muốn (dd-mm-yyyy)
					var formattedDate = ("0" + date.getDate()).slice(-2) + '-' + ("0" + (date.getMonth() + 1)).slice(-2) + '-' + date.getFullYear();

					// In ra kết quả
					//console.log(formattedDate); // Kết quả: 17-11-2023
					row +=  '<div class="col-md-4 ftco-animate fadeInUp ftco-animated">'+
							'<div class="project-wrap">'+
							'<a href="/Main/News_detail.aspx?ma_bv=' + result[item].ma_bv + '" class="img" style="background-image: url(' + result[item].ximage1 + ');">'+
							'<span class="price">'+result[item].tag+'</span></a>'+
							'<div class="text p-4">'+
							'<span class="days">Iswift Solutions</span>'+
							'<h5><a href="/Main/News_detail.aspx?ma_bv=' + result[item].ma_bv + '">'+ ten_bv +'</a></h5>'+
							'<ul>'+
							'<li><span class="flaticon-mountains"></span>'+formattedDate+'</li>'+
							'</ul>'+
							'</div>'+
							'</div>'+
							'</div>';
					
					// get the current table body html as a string, and append the new row
					var html = document.getElementById("baiviet-container").innerHTML + row;
					// set the table body to the new html code
					document.getElementById("baiviet-container").innerHTML = html;
				}
			},
			error: function (jqXHR, textStatus, errorThrown) {
				// When AJAX call has failed
				console.log('AJAX call failed.');
			}
		});	
	</script>
	-->
</section>

</asp:Content>