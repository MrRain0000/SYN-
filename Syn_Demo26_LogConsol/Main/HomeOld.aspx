<%@ Page Title="" Language="vb" AutoEventWireup="false" MasterPageFile="~/Main/MasterPageDemo.Master" Inherits="ISWIFT.Sys.Web.APage" %>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentHeader" runat="server">
    <link href="//cdnjs.cloudflare.com/ajax/libs/font-awesome/4.7.0/css/font-awesome.css" />
	<link rel="stylesheet" href="//code.jquery.com/ui/1.12.1/themes/base/jquery-ui.css">
	<link href="//cdnjs.cloudflare.com/ajax/libs/bootstrap-datepicker/1.3.0/css/datepicker.css" rel="stylesheet" type="text/css" />
	<link href="//cdnjs.cloudflare.com/ajax/libs/OwlCarousel2/2.2.0/assets/owl.carousel.css" rel="stylesheet">
	<link href="//cdnjs.cloudflare.com/ajax/libs/animate.css/3.7.0/animate.css" rel="stylesheet">	
	<link rel="stylesheet" href="../Js/Schema/chosen/chosen.css">
	<link rel="stylesheet" href="../Css/k0.css">
	<link rel="stylesheet" href="//minhancomputercdn.com/template/test/script/library.css?v=12">
	<link rel="stylesheet" href="//cdn.datatables.net/1.13.4/css/jquery.dataTables.min.css">
	<link rel="stylesheet" href="//fonts.googleapis.com/icon?family=Material+Icons">
	<meta name="viewport"content="width=device-width, initial-scale=1"/>
	<meta http-equiv="Cache-Control" content="no-cache, no-store, must-revalidate" />
	<meta http-equiv="Pragma" content="no-cache" />
	<meta http-equiv="Expires" content="0" />
	
	<!--
	<link href="//cdn-na.infragistics.com/igniteui/2019.1/latest/css/themes/infragistics/infragistics.theme.css" rel="stylesheet" />
    <link href="//cdn-na.infragistics.com/igniteui/2019.1/latest/css/structure/infragistics.css" rel="stylesheet" />
	-->

</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentBody" runat="server">
	<style type="text/css">
        .auto-style1 {
            width: 94%;
            height: 471px;
        }
		#SYS_Calendar {
			display: none;
		}
		#multi_cong_chosen {
			width: 100% !important;
		}
		.wrapper-body {
			background: white; 
			display: block; 
			margin: 0 auto !important; 
			width: 80%; 
			max-width: 600px;
			min-width: 600px;
			margin: 0; 
			padding: 5px;
		}
		.check-red {
			color: red !important;
			font-weight: 400;
		}
		.tab-panel .chosen-container-multi .chosen-choices {
			border: none;
			border-bottom: 1px solid #aaa !important;
			height: 30px !important;
		}
		.dis-block {
			display: block !important;
		}
		.dis-none {
			display: none !important;
		}
		.modal-footer {
			height: 55px !important;
		}
		.ui-widget {
			font-size: 13px !important;
		}
		.ui-widget-content {
			overflow: auto;
			max-height: 250px;
		}
		.error {
			color: red !important;
		}
		.ui-menu .ui-menu-item {
			margin: 2px !important;
		}
		.ui-menu .ui-menu-item-wrapper {
			padding: 0px !important;
		}
		.datepicker.dropdown-menu {
			z-index: 9999 !important;
		}
		.fail-form {
			position: fixed;
			top: 0;
			left: 0;
			right: 0;
			bottom: 0;
			z-index: 99999;
			background: rgba(0,0,0,0.5);
			display: block;
		}
		.fail-form .success-checkmark .check-icon .icon-line.line-long {
			top: 38px;
			right: 12px;
			width: 55px;
			transform: rotate(-45deg);
			animation: icon-line-long 0.75s;
		}
		.fail-form .success-checkmark .check-icon .icon-line.line-tip {
			top: 38px;
			left: 14px;
			width: 55px;
			transform: rotate(44deg);
			animation: icon-line-tip 0.75s;
		}
		.fail-form .success-checkmark .check-icon .icon-line {
			height: 5px;
			background-color: red;
			display: block;
			border-radius: 2px;
			position: absolute;
			z-index: 10;
		}
		.modal-body-fotter {
			margin-top: 30px;
		}
		.form-horizontal .form-group {
			font-size: 13px;
		}
		.btn-lookup {
			top: 0;
		}
    </style>
	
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
		.content-div .dir {
			position: relative !important;
			height: 100%;
		}

		@media only screen and (max-width: 767px) {
			.table-bottom{
				margin-top: 42px;
				height: calc(100% - 92px);
				position: relative;
                z-index: 99;
			}
		}
		
		.table-detail {
			height: calc(100% - 30px) !important;
			border-top: none;
			display: block;
		}
		
		.col-fill-300 {
			width: calc(100% - 300px)
		}
		
		.content-div .tab-content {
			padding: 20px 0;
			padding-top: 0;
		}
		
		.content-div .tab-content {
			border: none;
		}
		
		.content-div .tab-content>div {
			border: none;
		}
		
		.selected:hover {
			color: #0d6462;
			/*background-color: coral;*/
		}
		
		.table>tbody>tr.selected>td:not(:first-child) {
			background-color: #ffe895 !important;
		}
		
		.b24-widget-button-position-bottom-right {
			right: 25px !important;
		}
		
		.b24-widget-button-wrapper {
			bottom: 25px !important;
		}
	</style>
	
	 <style type="text/css">
        .auto-style1 {
            width: 94%;
            height: 471px;
        }
		.banner-title {
			min-width: 40%;
		}
		#SYS_Calendar {
			display: none;
		}
		.read-more-target,
		.read-more-trigger_opened {
			display: none;
		}
		.read-more-state:checked ~ .read-more-wrap .read-more-target,
		.read-more-state:checked ~ .read-more-trigger_opened {
			display: inline-block;
		}
		.read-more-state:checked ~ .read-more-trigger_closed {
			display: none;
		}
		.section-services {
			padding-top: 110px;
			padding-bottom: 120px;
			font-family: "Poppins", -apple-system, BlinkMacSystemFont, "Segoe UI", Roboto, "Helvetica Neue", Arial, sans-serif, "Apple Color Emoji", "Segoe UI Emoji", "Segoe UI Symbol", "Noto Color Emoji";
			background-color: #ffff;
			color: #fff;
		}

		.section-services .header-section {
			margin-bottom: 35px;
		}

		.section-services .header-section .title {
			position: relative;
			margin-bottom: 40px;
			padding-bottom: 25px;
			text-transform: uppercase;
			font-weight: 700;
		}

		.section-services .header-section .title:before {
			content: "";
			position: absolute;
			bottom: 0;
			left: 50%;
			transform: translateX(-50%);
			width: 140px;
			height: 1px;
			background-color: #ff6400;
		}

		.section-services .header-section .title:after {
			content: "";
			position: absolute;
			bottom: -1px;
			left: 50%;
			transform: translateX(-50%);
			width: 45px;
			height: 3px;
			background-color: #ff6400;
		}

		.section-services .header-section .title span {
			color: #ff6400;
		}

		.section-services .header-section .description {
			color: #6f6f71;
		}
		
        .body {
			font-family:"Poppins", -apple-system, BlinkMacSystemFont, "Segoe UI", Roboto, "Helvetica Neue", Arial, sans-serif, "Apple Color Emoji", "Segoe UI Emoji", "Segoe UI Symbol", "Noto Color Emoji"!important
		}
		
		.section-services .single-service {
			margin-top: 40px;
			background-color: #ffff;
			box-shadow: 0 0 10px 0 rgba(0,0,0,.1);
		}

		.section-services .single-service .part-1 {
			padding: 40px 40px 25px;
			 
		}

		.section-services .single-service .part-1 i {
			margin-bottom: 25px;
			font-size: 50px;
			color: #ffffff;
		}

		.section-services .single-service .part-1 .title {
			font-size: 17px;
			font-weight: 700;
			letter-spacing: 0.02em;
			line-height: 1.8em;
		}

		.section-services .single-service .part-2 {
			padding: 30px 40px 40px;
		}

		.section-services .single-service .part-2 .description {
			margin-bottom: 22px;
			color: #6f6f71;
			font-size: 14px;
			line-height: 1.8em;
		}

		.section-services .single-service .part-2 a {
			color: #fff;
			font-size: 14px;
			text-decoration: none;
		}

		.section-services .single-service .part-2 a i {
			margin-right: 10px;
			color: #ff6400;
		}

		.site-heading h2 {
			display: block;
			font-weight: 700;
			margin-bottom: 10px;
			text-transform: uppercase;
		}

		.site-heading h2 span {
			color: #ff6400;
		}

		.site-heading h4 {
			display: inline-block;
			padding-bottom: 20px;
			position: relative;
			text-transform: capitalize;
			z-index: 1;
		}

		.site-heading h4::before {
			background: #ff6400 none repeat scroll 0 0;
			bottom: 0;
			content: "";
			height: 2px;
			left: 50%;
			margin-left: -25px;
			position: absolute;
			width: 50px;
		}

		.site-heading {
			margin-bottom: 20px;
			overflow: hidden;
			margin-top: 0px;
		}

		.carousel-shadow .owl-stage-outer {
			margin: -15px -15px 0;
			padding: 15px;
		}

		.we-offer-area .our-offer-carousel .owl-dots .owl-dot span {
			background: #ffffff none repeat scroll 0 0;
			border: 2px solid;
			height: 15px;
			margin: 0 5px;
			width: 15px;
		}

		.we-offer-area .our-offer-carousel .owl-dots .owl-dot.active span {
			background: #ff6400 none repeat scroll 0 0;
			border-color: #ff6400;
		}

		.we-offer-area .item {
			background: #ffffff none repeat scroll 0 0;
			border-left: 2px solid #ff6400;
			-moz-box-shadow: 0 0 10px #cccccc;
			-webkit-box-shadow: 0 0 10px #cccccc;
			-o-box-shadow: 0 0 10px #cccccc;
			box-shadow: 0 0 10px #cccccc;
			overflow: hidden;
			padding: 30px;
			position: relative;
			z-index: 0;
		}

		.we-offer-area.text-center .item {
			background: #ffffff none repeat scroll 0 0;
			border: medium none;
			padding: 67px 40px 64px;
			margin-top: 40px;
			height:400px;
		}

		.we-offer-area.text-center .item i {
		  background: #ff6400 none repeat scroll 0 0;
		  -webkit-border-radius: 50%;
		  -moz-border-radius: 50%;
		  border-radius: 50%;
		  color: #ffffff;
		  font-size: 40px;
		  height: 80px;
		  line-height: 80px;
		  position: relative;
		  text-align: center;
		  width: 80px;
		  z-index: 1;
		  transition: all 0.35s ease-in-out;
		  -webkit-transition: all 0.35s ease-in-out;
		  -moz-transition: all 0.35s ease-in-out;
		  -ms-transition: all 0.35s ease-in-out;
		  -o-transition: all 0.35s ease-in-out;
		  margin-bottom: 25px;
		}

		.we-offer-area.text-center .item i::after {
		  border: 2px solid #ff6400;
		  -webkit-border-radius: 50%;
		  -moz-border-radius: 50%;
		  border-radius: 50%;
		  content: "";
		  height: 90px;
		  left: -5px;
		  position: absolute;
		  top: -5px;
		  width: 90px;
		  z-index: -1;
		  transition: all 0.35s ease-in-out;
		  -webkit-transition: all 0.35s ease-in-out;
		  -moz-transition: all 0.35s ease-in-out;
		  -ms-transition: all 0.35s ease-in-out;
		  -o-transition: all 0.35s ease-in-out;
		}

		.we-offer-area.item-border-less .item {
		  border: medium none;
		}

		.we-offer-area .our-offer-items.less-carousel .equal-height {
		  margin-bottom: 30px;
		  margin: 1.96666%;
		  
		}

		.we-offer-area.item-border-less .item .number {
		  font-family: "Poppins",sans-serif;
		  font-size: 50px;
		  font-weight: 900;
		  opacity: 0.1;
		  position: absolute;
		  right: 30px;
		  top: 30px;
		}

		.our-offer-carousel.center-active .owl-item:nth-child(2n) .item,
		.we-offer-area.center-active .single-item:nth-child(2n) .item {
		  background: #ff6400 none repeat scroll 0 0;
		}

		.our-offer-carousel.center-active .owl-item:nth-child(2n) .item i,
		.our-offer-carousel.center-active .owl-item:nth-child(2n) .item h4,
		.our-offer-carousel.center-active .owl-item:nth-child(2n) .item p,
		.we-offer-area.center-active .single-item:nth-child(2n) .item i,
		.we-offer-area.center-active .single-item:nth-child(2n) .item h4,
		.we-offer-area.center-active .single-item:nth-child(2n) .item p {
		  color: #ffffff;
		}

		.we-offer-area .item i {
		  color: #ff6400;
		  display: inline-block;
		  font-size: 60px;
		  margin-bottom: 20px;
		}

		.we-offer-area .item h4 {
		  font-weight: 600;
		  text-transform: capitalize;
		}

		.we-offer-area .item p {
		  margin: 0;
		}

		.we-offer-area .item i,
		.we-offer-area .item h4,
		.we-offer-area .item p {
		  transition: all 0.35s ease-in-out;
		  -webkit-transition: all 0.35s ease-in-out;
		  -moz-transition: all 0.35s ease-in-out;
		  -ms-transition: all 0.35s ease-in-out;
		  -o-transition: all 0.35s ease-in-out;
		}

		.we-offer-area .item::after {
		  background: #ff6400 none repeat scroll 0 0;
		  content: "";
		  height: 100%;
		  left: -100%;
		  position: absolute;
		  top: 0;
		  transition: all 0.35s ease-in-out;
		  -webkit-transition: all 0.35s ease-in-out;
		  -moz-transition: all 0.35s ease-in-out;
		  -ms-transition: all 0.35s ease-in-out;
		  -o-transition: all 0.35s ease-in-out;
		  width: 100%;
		  z-index: -1;
		}

		.we-offer-area .item:hover::after {
		  left: 0;
		}

		.we-offer-area .item:hover i,
		.we-offer-area .item:hover h4,
		.we-offer-area .item:hover p {
		  color: #ffffff !important;
		}

		.we-offer-area.text-center .item:hover i::after {
		  border-color: #ffffff !important;
		}

		.we-offer-area.text-center .item:hover i {
		  background-color: #ffffff !important;
		  color: #ff6400 !important;
		}

		.we-offer-area.text-left .item i {
		  background: #ff6400 none repeat scroll 0 0;
		  -webkit-border-radius: 50%;
		  -moz-border-radius: 50%;
		  border-radius: 50%;
		  color: #ffffff;
		  display: inline-block;
		  font-size: 60px;
		  height: 100px;
		  line-height: 100px;
		  margin-bottom: 30px;
		  position: relative;
		  width: 100px;
		  z-index: 1;
		  text-align: center;
		}

		.we-offer-area.text-left .item i::after {
		  border: 2px solid #ff6400;
		  -webkit-border-radius: 50%;
		  -moz-border-radius: 50%;
		  border-radius: 50%;
		  content: "";
		  height: 120px;
		  left: -10px;
		  position: absolute;
		  top: -10px;
		  width: 120px;
		}
		.container {
		  width: 1170px;
		  /* max-width: 854px; */
		  min-width: 440px;
		  margin: 0 auto;
		}
    </style>
	
	<style>
		/* Banner section */
		#banner {
			min-height: calc(100vh - 80px);
			width: 100%;
			//background: linear-gradient(rgba(0, 0, 0, 0.5), rgba(0, 0, 0, 0.5)), url("../Js/Schema/images/vn1.jpg") fixed no-repeat center;
			background-size: cover;
			display: inline-flex;
			align-items: baseline;
			justify-content: center;
		}

		.banner-text {
		  font-size: 50px;
		  text-transform: uppercase;
		  color: #e0e2db;
		  font-style: italic;
		}

		.banner-underline {
		  width: 200px;
		  border: 3px solid #191716;
		  margin: 10px auto 20px auto;
		}

		.banner-btn {
		  display: flex;
		  justify-content: space-between;
		}

		.banner-btn button {
		  font-size: 30px;
		  padding: 15px;
		  text-transform: uppercase;
		  background: transparent;
		  margin: 0 10px;
		  color: #e6af2e;
		  border: 2px solid #e6af2e;
		  border-radius: 20px;
		}

		.banner-btn button:hover {
		  color: #e0e2db;
		  background: #e6af2e;
		}

		/* Skills section */
		#skills {
		  padding: 60px 0;
		  background-color: #ffffff;
		}

		.skills-container {
		  max-width: 95vw;
		  margin: 0 auto;
		}

		.skills-item {
		  text-align: center;
		  margin: 30px 0;
		}

		.skills-item h1 {
		  font-size: 30px;
		  letter-spacing: 2px;
		  margin: 15px 0;
		  color: #ff6400;
		  text-transform: uppercase;
		}

		.skills-item p {
		  width: 75%;
		  margin: 0 auto;
		  color: black;
		}

		/* title */
		.title {
		  margin: 40px 0;
		}

		.title-text {
		  text-align: center;
		  font-size: 40px;
		  color: #ff6400;
		  font-style: italic;
		  text-transform: uppercase;
		}

		.title-underline {
		  width: 200px;
		  border: 3px solid #e6af2e;
		  margin: 0 auto;
		}

		/* services */
		#services {
		  min-height: 88vh;
		  background: linear-gradient(to right, rgb(255 255 255), rgb(46 147 144 / 43%), rgb(255, 255, 255));
		  background-size: cover;
		  padding: 20px 0 80px 0;
		}

		.services-container {
		  max-width: 70vw;
		  margin: 0 auto;
		  color: #e0e2db;
		}

		.service-item {
		  overflow: hidden;
		  position: relative;
		  padding: 60px;
		}

		.service-item .fa {
		  color: #e6af2e;
		  margin-bottom: 30px;
		}

		.service-item-black {
		  background: linear-gradient(rgba(0, 0, 0, 0.7), rgba(0, 0, 0, 0.7));
		}

		.service-item-white {
		  background: linear-gradient(
			rgba(206, 208, 206, 0.6),
			rgba(206, 208, 206, 0.6)
		  );
		  color: #191716;
		}

		.front-text {
		  text-align: center;
		  transition: transform 2s;
		}

		.back-text {
		  position: absolute;
		  bottom: -18em;
		  width: 75%;
		  margin: 0 auto;
		  height: 100%;
		  transition: bottom 2s;
		  padding: 30px 0;
		}

		.back-text h1 {
		  margin-bottom: 20px;
		}

		.back-text button {
		  margin-top: 20px;
		  padding: 5px 20px;
		  background: transparent;
		  border: 2px solid #e6af2e;
		  font-size: 20px;
		  color: #e6af2e;
		}

		.back-text button:hover {
		  background-color: #e6af2e;
		  color: #191716;
		}

		.service-item-white button {
		  background-color: #e6af2e;
		  color: #191716;
		}

		.service-item-white button:hover {
		  background-color: #191716;
		  border-color: #191716;
		  color: #e6af2e;
		}

		.service-item:hover .front-text {
		  transform: translateY(-200px);
		}

		.service-item:hover .back-text {
		  bottom: 0;
		}

		/* Project section */
		#projects .title-text{
		  color: #ff6400;
		}

		#projects{
		  padding: 20px 0 80px 0;
		  background-color: #ffffff;
		}

		.projects-container{
		  max-width: 68vw;
		  margin: 0 auto;
		}

		.projects-item{
		  position: relative;
		  background: linear-gradient(rgba(0, 0, 0, 0.8), rgba(0, 0, 0, 0.8));
		  color: #e0e2db;
		  overflow: hidden;
		  margin: 20px 0; 
		  box-shadow: 5px 5px 10px 5px grey;
		}

		#projects img{
		  width: 100%;
		  min-height: 100%;
		  display: block;
		  transition: transform 4s;
		}

		.img-text{
		  position: absolute;
		  top: 50%;
		  left: 50%;
		  transform: translate(-50%, -50%);
		  text-align: center;
		  opacity: 0;
		  transition: opacity 4s;
		}

		.img-text h1{
		  font-size: 30px;
		  margin-bottom: 10px;
		}

		.img-text h6{
		  font-size: 15px;
		}

		.img-footer{
		  display: flex;
		  justify-content: space-between;
		  width: 100%;
		  position: absolute;
		  left: 0;
		  bottom: 0;
		  padding: 10px;
		  font-size: 20px;
		  opacity: 0;
		  color: #e6af2e;
		  transition: opacity 4s;
		}

		.projects-item:hover img{
		  opacity: 0.4;
		  transform: scale(1.3);
		}

		.projects-item:hover .img-text,
		.projects-item:hover .img-footer{
		  opacity: 1;
		}

		/* filler contact section */
		#filler-contact{
		  background: linear-gradient(rgba(0, 0, 0, 0.5), rgba(0, 0, 0, 0.5)),
					  url(../Js/Schema/images/sky1.jpg) fixed no-repeat center;
		  background-size: cover;
		  display: flex;
		  align-items: baseline;
		  justify-content: space-between;
		  flex-wrap: wrap;
		  padding: 60px
		}

		#filler-contact h1{
		  font-size: 30px;
		  text-transform: uppercase;
		  color: #e0e2db;
		  margin-bottom: 10px;
		}

	/*	#filler-contact button{
		  font-size: 30px;
		  text-transform: uppercase;
		  color: #e6af2e;
		  border: 2px solid #e6af2e;
		  padding: 10px 15px;
		  background: transparent;
		}
   */
		#filler-contact button:hover{
		  background-color: #ed953c;
		  color: #191716;
		}

		/* post section */
		#posts{
		  background: #ffffff;
		  padding: 37px 0 80px 0;
		}

		.post-container{
		  max-width: 60vw;
		  margin: 0 auto;
		}

		.post-item{
		  background-color: white;
		  color: #191716; 
		  margin: 20px 0;
		  box-shadow: 5px 5px 10px 5px grey;
		}

		#posts img{
		  width: 96%;
		  display: block;
		}

		.img-container{
		  position: relative;
		  background: linear-gradient(rgba(0, 0, 0, 0.8),rgba(0, 0, 0, 0.8));
		}

		.img-container .fa{
		  position: absolute;
		  top: 50%;
		  left: 50%;
		  transform: translate(-50%,-50%);
		  color: #e6af2e;
		  opacity: 0;
		  transition: opacity 4s;
		}

		.img-container:hover img{
		  opacity: 0.4;
		}

		.img-container:hover .fa{
		  opacity: 1;
		}

		.text-container{
		  padding: 10px 5px 30px 5px;
		}

		.text-container p{
		  margin: 15px 0 25px 0;
		}

		.text-container a{
		  text-decoration: none;
		  font-size: 20px;
		  padding: 5px;
		  border: 2px solid #e6af2e;
		  color: #e6af2e;
		  margin-bottom: 20px;
		}

		.text-container a:hover{
		  background-color: #191716;
		  border-color: #191716;
		}
		
		.text-container label{
		  text-decoration: none;
		  font-size: 20px;
		  padding: 5px;
		  border: 2px solid #e6af2e;
		  color: #e6af2e;
		  margin-bottom: 20px;
		}

		.text-container label:hover{
		  background-color: #191716;
		  border-color: #191716;
		}

		/* Footer section */
		footer{
		  background-color: #191716;
		  padding: 20px;
		  display: flex;
		  flex-wrap: wrap;
		  justify-content: space-between; 
		  align-items: baseline;
		}

		.footer-text{
		  text-transform: uppercase;
		  font-size: 15px;
		  color: #e0e2db;
		  margin-bottom: 10px;
		}

		.footer-text a{
		  color: #e6af2e;
		}

		.footer-text a:hover{
		  color: #e0e2db;
		}

		.footer-icons .fa{
		  margin-right: 10px;
		  color: #e0e2db;
		  transition: transform 2s;
		}

		.footer-icons .fa:hover{
		  color: #e6af2e;
		  transform: translateY(-15px);
		}

		/* Media Queries: Responsiveness */
		/*  black    #191716 
			white    #e0e2db 
			yellow   #e6af2e 
			grey    #beb7a4 
		*/
		.ntl38{
			margin-right: auto;margin-left: auto;background-color: #d78430 !important;padding: 0px 21px;height: 42px !important;margin-right: 30px !important;

		}

		@media screen and (min-width: 776px) {
		  /* services */
		  .services-container {
			display: grid;
			grid-template-columns: 1fr 1fr;
		  }

		  .services-container .service-item:nth-of-type(1) {
			order: 1;
		  }
		  .services-container .service-item:nth-of-type(2) {
			order: 2;
		  }
		  .services-container .service-item:nth-of-type(3) {
			order: 4;
		  }
		  .services-container .service-item:nth-of-type(4) {
			order: 3;
		  }
		}

		@media screen and (min-width: 992px) {
		  /* Skills section */
		  .skills-container {
			display: grid;
			grid-template-columns: repeat(4, 1fr);
			grid-column-gap: 5px;
		  }

		   /* Project section */
		   .projects-container{
			display: grid;
			grid-template-columns: repeat(3, 1fr);
			grid-column-gap: 1em;
		  }

		  /* post section */
		  .post-container{
			display: grid;
			grid-template-columns: repeat(3, 1fr);
			grid-row-gap: 1em;
			grid-column-gap: 1em;
		  }
		}
		
	</style>

	<style>
		.table-responsive {
			overflow-x: auto;
		}

		@media (max-width: 768px) {
			.table-responsive {
				width: 100%;
				overflow-y: hidden;
				-ms-overflow-style: -ms-autohiding-scrollbar;
			}
			.table {
				width: 100%;
				margin-bottom: 0;
			}
			.table th,
			.table td {
				white-space: nowrap;
			}
		}

	</style>
	
	<style>
		.tabs-wrapper {    
			position: relative;
            padding: 0rem;
            border-radius: 0.5rem;
			max-width: 100%;
			/* box-shadow: 2px 1px 20px #296770; */
            /* height: 380px; */
        }
 
        .tabs-wrapper ul {
            list-style-type: none;
            padding-left: 0;
        }

        .tabs-wrapper .nav-tabs {
			background-color: white;
			padding: 0px;
			margin: 0 auto;
			width: 80%;
			max-width: 600px;
			min-width: 600px;
            display: flex;
            /*flex-wrap: wrap;*/
            justify-content: flex-start;
        }

		.tabs-wrapper .nav-tabs li {
			/*border: 1px solid #ddd;*/
			width: 33.333%;
			text-align: center;
		}

        .tabs-wrapper .tab {
            padding: 1rem 1.5rem;
            cursor: pointer;
            transition: all 0.3s ease 0s;
        }

		.tab.is-active {
			background: #ff6400;
			color: #fff;
		}

        .tab-panel {
            display: none;
			margin: 0 auto;
			width: 1000px;
        }

		.tab-panel p {
			line-height: 1.6;
		}

		.tab-panel.is-active {
			display: block;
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
			background: linear-gradient(to right, rgb(281 257 336), rgb(85 173 169), rgb(255, 255, 255));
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
	
	<style>
		/****/
		.cardBox {
		  width: 250px;
		  height: 334px;
		  position: relative;
		  display: grid;
		  place-items: center;
		  overflow: hidden;
		  border-radius: 20px;
		  box-shadow: rgba(0, 0, 0, 0.4) 0px 2px 10px 0px,
			rgba(0, 0, 0, 0.5) 0px 2px 25px 0px;
		}

		.card {
		  position: absolute;
		  width: 95%;
		  height: 95%;
		  background: #ff6400;
		  border-radius: 20px;
		  z-index: 5;
		  display: flex;
		  justify-content: center;
		  align-items: center;
		  flex-direction: column;
		  text-align: center;
		  color: #ffffff;
		  overflow: hidden;
		  padding: 20px;
		  cursor: pointer;
		  box-shadow: rgba(0, 0, 0, 0.4) 0px 30px 60px -12px inset,
			rgba(0, 0, 0, 0.5) 0px 18px 36px -18px inset;
		}

		.card .h4 {
		  position: absolute;
		  top: 50%;
		  left: 50%;
		  transform: translate(-50%, -50%);
		  font-size: 20px;
		  font-weight: 800;
		  pointer-events: none;
		  opacity: .5;
		}

		.card .content .h3 {
		  font-size: 18px;
		  font-weight: 800;
		  margin-bottom: 10px;
		}

		.card .content p {
		  font-size: 14px;
		  line-height: 1.4em;
		}

		.card .content {
		  transform: translateY(100%);
		  opacity: 0;
		  transition: 0.3s ease-in-out;
		}

		.card:hover .content {
		  transform: translateY(0);
		  opacity: 1;
		}

		.card:hover .h4 {
		  opacity: 0;
		}

		.cardBox::before {
		  content: "";
		  position: absolute;
		  width: 40%;
		  height: 150%;
		  background: #40E0D0;
		  background: -webkit-linear-gradient(to right, #FF0080, #FF8C00, #40E0D0);
		  background: linear-gradient(to right, #FF0080, #FF8C00, #40E0D0);
		  transform-origin: center;
		  animation: glowing_401 5s linear infinite;
		}

		@keyframes glowing_401 {
		  0% {
			transform: rotate(0);
		  }

		  100% {
			transform: rotate(360deg);
		  }
		}
		/**/
		 
		 @import url("https://fonts.googleapis.com/css?family=Poppins:400,500,600,700&display=swap");
		#testimonial-area .section-heading h2 {
		  font-size: 48px;
		  line-height: 58px;
		}

		.testi-wrap {
		  position: relative;
		  height: 218px;
		  margin-top: -58px;
		}

		.client-single {
		  margin-top: 20px;
		  text-align: center;
		  position: absolute;
		  -webkit-transition: all 1s ease;
		  transition: all 1s ease;
		}

		.client-info,
		.client-comment {
		  -webkit-transition: all 0.3s ease;
		  transition: all 0.3s ease;
		}

		.client-single.inactive .client-comment,
		.client-single.inactive .client-info {
		  display: none;
		}
		.client-single.inactive .client-comment,
		.client-single.inactive .client-info {
		  opacity: 0;
		  visibility: hidden;
		}
		.client-single.position-1 {
		  -webkit-transform: scale(0.65);
		  transform: scale(0.65);
		}
		.client-single.position-2 {
		  left: -40px;
		  top: 105px;
		}
		.client-single.position-3 {
		  left: -60px;
		  top: 240px;
		  -webkit-transform: scale(0.4) !important;
		  transform: scale(0.4) !important;
		}
		.client-single.position-4 {
		  left: 55px;
		  top: 380px;
		}
		.client-single.position-5 {
		  top: 30px;
		  right: 55px;
		}
		.client-single.position-6 {
		  top: 225px;
		  right: -40px;
		}
		.client-single.position-7 {
		  top: 400px;
		  right: 45px;
		  -webkit-transform: scale(0.4) !important;
		  transform: scale(0.4) !important;
		}
		.client-single.active {
		  top: 10%;
		  left: 50%;
		  -webkit-transform: translateX(-50%);
		  transform: translateX(-50%);
		  z-index: 10;
		  width: 70%;
		}
		.client-single.active .client-comment,
		.client-single.active .client-info {
		  -webkit-transition-delay: 0.6s;
		  transition-delay: 0.6s;
		}
		.client-single:not(.active) {
		  -webkit-transform: scale(0.55);
		  transform: scale(0.55);
		  z-index: 99;
		}
		.client-single.active .client-img {
		  width: 160px;
		  height: 160px;
		  margin: 0 auto 24px;
		  position: relative;
		}
		.client-single.active .client-img:before {
		  border-radius: 100%;
		  content: "";
		 
		  padding: 5px;
		  width: 160px;
		  height: 160px;
		  top: -4px;
		  left: 0px;
		  position: absolute;
		  z-index: -1;
		}
		.client-single .client-img img {
		  width: 150px;
		  border-radius: 50%;
		  border: 8px solid #d1e9ff;
		  cursor: pointer;
		}
		.client-single.active .client-img img {
		  max-width: 160px;
		  margin: 0 auto 24px;
		  border: 0;
		}

		.client-comment {
		  padding: 0 30px;
		}
		.client-comment h3 {
		  font-size: 16px;
		  line-height: 22px;
		  color: #505b6d;
		}
		.client-comment span i {
		  font-size: 18px;
		  color: #ff6400;
		  margin: 40px 0 24px;
		  display: inline-block;
		}

		.client-info h3 {
		  color: #000;
		  font-weight: 600;
		  margin-bottom: 4px;
		}
		.client-info p {
		  color: #0084ff;
		  text-transform: uppercase;
		}

		@media only screen and (min-width: 768px) and (max-width: 991px) {
		  #testimonial-area .section-heading h2 {
			font-size: 30px;
		  }

		  .client-comment h3 {
			font-size: 18px;
			line-height: 28px;
		  }

		  .client-single.active {
			width: 60%;
		  }

		  .client-single:not(.active) {
			-webkit-transform: scale(0.55);
			transform: scale(0.35);
		  }

		  .client-single.position-3,
		.client-single.position-7 {
			-webkit-transform: scale(0.3) !important;
			transform: scale(0.3) !important;
		  }

		  .client-single.active .client-img img {
			max-width: 100px;
		  }

		  .client-single.active .client-img::before {
			padding: 5px;
			width: 108px;
			height: 108px;
			top: -4px;
			left: 6px;
		  }

		  .client-single.active .client-img {
			width: 120px;
			height: 100px;
		  }

		  .testi-wrap {
			height: 580px;
		  }

		  #testimonial-area {
			padding: 100px 0 0;
		  }
		}
		@media only screen and (min-width: 480px) and (max-width: 767px) {
		  #testimonial-area .section-heading h2 {
			font-size: 30px;
		  }

		  .client-comment h3 {
			font-size: 14px;
			line-height: 26px;
		  }

		  .client-single.active {
			width: 60%;
		  }

		  .client-comment span i {
			font-size: 40px;
		  }

		  .client-single:not(.active) {
			-webkit-transform: scale(0.55);
			transform: scale(0.35);
		  }

		  .client-single.position-5,
		.client-single.position-7 {
			right: 0;
		  }

		  .client-single.position-4 {
			left: 0;
		  }

		  .client-single.position-3,
		.client-single.position-7 {
			-webkit-transform: scale(0.3) !important;
			transform: scale(0.3) !important;
		  }

		  .client-single.active .client-img img {
			max-width: 80px;
		  }

		  .client-single.active .client-img::before {
			padding: 5px;
			width: 88px;
			height: 88px;
			top: -4px;
			left: 16px;
		  }

		  .client-single.active .client-img {
			width: 120px;
			height: 100px;
		  }

		  .testi-wrap {
			height: 630px;
		  }
		}
		@media only screen and (min-width: 360px) and (max-width: 479px) {
		  #testimonial-area .section-heading h2 {
			font-size: 30px;
			line-height: 40px;
		  }

		  .client-comment h3 {
			font-size: 14px;
			line-height: 26px;
		  }

		  .client-single.active {
			width: 80%;
		  }

		  .client-comment span i {
			font-size: 40px;
		  }

		  .client-single:not(.active) {
			-webkit-transform: scale(0.25);
			transform: scale(0.25);
		  }

		  .client-single.position-5,
		.client-single.position-7,
		.client-single.position-6 {
			right: -70px;
		  }

		  .client-single.position-4 {
			left: -60px;
		  }

		  .client-single.position-3 {
			left: -75px;
		  }

		  .client-single.position-3,
		.client-single.position-7 {
			-webkit-transform: scale(0.25) !important;
			transform: scale(0.25) !important;
		  }

		  .client-single.active .client-img img {
			max-width: 80px;
		  }

		  .client-single.active .client-img::before {
			padding: 5px;
			width: 88px;
			height: 88px;
			top: -4px;
			left: 16px;
		  }

		  .client-single.active .client-img {
			width: 120px;
			height: 100px;
		  }

		  .testi-wrap {
			height: 600px;
		  }
		}
		@media only screen and (min-width: 320px) and (max-width: 359px) {
		  #testimonial-area .section-heading h2 {
			font-size: 30px;
		  }

		  .client-comment h3 {
			font-size: 14px;
			line-height: 26px;
		  }

		  .client-single.active {
			width: 80%;
		  }

		  .client-comment span i {
			font-size: 40px;
		  }

		  .client-single:not(.active) {
			-webkit-transform: scale(0.25);
			transform: scale(0.25);
		  }

		  .client-single.position-5,
		.client-single.position-7,
		.client-single.position-6 {
			right: -70px;
		  }

		  .client-single.position-4 {
			left: -60px;
		  }

		  .client-single.position-3 {
			left: -75px;
		  }

		  .client-single.position-3,
		.client-single.position-7 {
			-webkit-transform: scale(0.25) !important;
			transform: scale(0.25) !important;
		  }

		  .client-single.active .client-img img {
			max-width: 80px;
		  }

		  .client-single.active .client-img::before {
			padding: 5px;
			width: 88px;
			height: 88px;
			top: -4px;
			left: 16px;
		  }

		  .client-single.active .client-img {
			width: 120px;
			height: 100px;
		  }

		  .testi-wrap {
			height: 550px;
		  }
		}
		
		
		/* drag 영역 표시 */
		.grab-zone {
		  cursor: grab;
		}
		.grab-bot {
		  cursor: grab;
		}
		.grab-zone:active {
		  cursor: grabbing;
		}
		.grab-bot:active {
		  cursor: grabbing;
		}
		/* dragging 표시 */
		#moving-box.dragging {
		  opacity: 0.5;
		  border: 10px dotted salmon;
		}

		
		
		/******/
		@import url("https://fonts.googleapis.com/css?family=Muli&display=swap");

		.container2 {
		  width: 100%;
		  display: flex;
		  padding: 0 20px;
		  justify-content: center;
		  align-items: center;
		}

		.slide2 {
		  position: relative;
		  height: 60vh;
		  margin: 10px;
		  display: flex;
		  flex: 1;
		  background-position: center;
		  background-size: cover;
		  background-repeat: no-repeat;
		  cursor: pointer;
		  color: #fff;
		  border-radius: 20px;
		  -webkit-border-radius: 20px;
		  -moz-border-radius: 20px;
		  -ms-border-radius: 20px;
		  -o-border-radius: 20px;
		  transition: flex 0.3s;
		  -webkit-transition: flex 0.3s;
		  -moz-transition: flex 0.3s;
		  -ms-transition: flex 0.3s;
		  -o-transition: flex 0.3s;
		}

		.slide2 h3 {
		  font-size: 24px;
		  letter-spacing: 3px;
		  position: absolute;
		  left: 20px;
		  bottom: 5px;
		  opacity: 0;
		  transition: opacity 0.3s ease 0.3s;
		  -webkit-transition: opacity 0.3s ease 0.3s;
		  -moz-transition: opacity 0.3s ease 0.3s;
		  -ms-transition: opacity 0.3s ease 0.3s;
		  -o-transition: opacity 0.3s ease 0.3s;
		}

		.slide2.active {
		  flex: 10;
		}

		.slide2.active h3 {
		  opacity: 1;
		}
		
		
		#filler-contact button {
		 position: relative;
		 padding: 1em 1.8em;
		 outline: none;
		 border: 1px solid #303030;
		 background: #ffffff ;
		 color: #ff6400;
		 text-transform: uppercase;
		 letter-spacing: 2px;
		 font-size: 15px;
		 overflow: hidden;
		 transition: 0.2s;
		 border-radius: 20px;
		 cursor: pointer;
		 font-weight: bold;
		}

		#filler-contact button:hover {
		 box-shadow: 0 0 10px #0fcbc6, 0 0 25px #ff6400, 0 0 50px #10c5c0;
		 transition-delay: 0.6s;
		}

		#filler-contact button span {
		 position: absolute;
		}

		#filler-contact button span:nth-child(1) {
		 top: 0;
		 left: -100%;
		 width: 100%;
		 height: 2px;
		 background: linear-gradient(90deg, transparent, #ae00ff);
		}

		#filler-contact button:hover span:nth-child(1) {
		 left: 100%;
		 transition: 0.7s;
		}

		#filler-contact button span:nth-child(3) {
		 bottom: 0;
		 right: -100%;
		 width: 100%;
		 height: 2px;
		 background: linear-gradient(90deg, transparent, #001eff);
		}

		#filler-contact button:hover span:nth-child(3) {
		 right: 100%;
		 transition: 0.7s;
		 transition-delay: 0.35s;
		}

		#filler-contact button span:nth-child(2) {
		 top: -100%;
		 right: 0;
		 width: 2px;
		 height: 100%;
		 background: linear-gradient(180deg, transparent, #ae00ff);
		}

		#filler-contact button:hover span:nth-child(2) {
		 top: 100%;
		 transition: 0.7s;
		 transition-delay: 0.17s;
		}

		#filler-contact button span:nth-child(4) {
		 bottom: -100%;
		 left: 0;
		 width: 2px;
		 height: 100%;
		 background: linear-gradient(360deg, transparent, #001eff);
		}

		#filler-contact button:hover span:nth-child(4) {
		 bottom: 100%;
		 transition: 0.7s;
		 transition-delay: 0.52s;
		}

		#filler-contact button:active {
		 background: #ae00af;
		 background: linear-gradient(to top right, #ae00af, #001eff);
		 color: #bfbfbf;
		 box-shadow: 0 0 8px #ae00ff, 0 0 8px #001eff, 0 0 8px #ae00ff;
		 transition: 0.1s;
		}

		#filler-contact button:active span:nth-child(1) 
		span:nth-child(2) 
		span:nth-child(2) 
		span:nth-child(2) {
		 transition: none;
		 transition-delay: none;
		}


		/* Input Radio Group Checked*/
		.selectBox input {
		  display: none;
		}
		.selectBox input:checked + label {
		  border-color: #ff6400;
		  z-index: 1;
		  box-shadow: 0 0 0 3px rgba(0, 200, 83, 0.1);
		}
		.selectBox input:checked + label:before {
		  background: #ff6400;
		  box-shadow: 0 0 0 1px #ff6400;
		}
		.selectBox label {
		  border: 1px solid #eee;
		  position: relative;
		  padding: 15px 15px 15px 40px;
		  cursor: pointer;
		  font-weight: bold;
		}
		.selectBox label:before {
		  content: "";
		  width: 15px;
		  height: 15px;
		  box-shadow: 0 0 0 1px #ccc;
		  border: 3px solid #fff;
		  position: absolute;
		  left: 15px;
		  top: 50%;
		  transform: translateY(-50%);
		}
		.selectBox label:hover {
		  border-color: #999;
		  z-index: 1;
		}
		.selectBox.radio label:before {
		  border-radius: 100%;
		}

		.selectBoxGroup {
		  display: flex;
		  flex-wrap: wrap;
		}
		.selectBoxGroup .selectBox {
		  margin-left: -1px;
		}
		.selectBoxGroup .selectBox:first-child {
		  margin-left: 0;
		}
		@media screen and (max-width: 568px) {
		  .selectBoxGroup {
			flex-direction: column;
		  }
		  .selectBoxGroup .selectBox {
			margin-left: 0;
		  }
		  .selectBoxGroup .selectBox label {
			width: 100%;
		  }
		}
	</style>
	
	
	<style>
	/* Slider */
		 /* Logo Slider */

		.logo-slider {
			 
			-webkit-box-shadow: 0 0px 0px 0px rgba(0, 0, 0, 0.125);
			box-shadow: 0 0px 0px 0px rgba(0, 0, 0, 0.125);
			margin: auto;
			overflow: hidden;
			position: relative;
			width: 100%;
		}

		.logo-slider .logo-slide-track {
			-webkit-animation: logo-scroll 60s linear infinite;
			animation: logo-scroll 60s linear infinite;
			display: -webkit-box;
			display: -ms-flexbox;
			display: flex;
			width: calc(250px * 14);
		  animation-duration: 30s;
		  animation-iteration-count: infinite;
		}

		.logo-slider .slide {
			height: 150px;
			width: 250px;
			padding: 20px;
		}

		@-webkit-keyframes logo-scroll {
			0% {
				-webkit-transform: translateX(0);
				transform: translateX(0);
			}

			100% {
				-webkit-transform: translateX(calc(-250px * 7));
				transform: translateX(calc(-250px * 7));
			}
		}

		@keyframes logo-scroll {
			0% {
				-webkit-transform: translateX(0);
				transform: translateX(0);
			}

			100% {
				-webkit-transform: translateX(calc(-250px * 7));
				transform: translateX(calc(-250px * 7));
			}
		}
	</style>
	
	<style>
	 	@import url('https://fonts.googleapis.com/css?family=Roboto:700');

 
 
	.container3 {
	  color: #e5e5e5;
	  font-size: 2.26rem;
	  text-transform: uppercase;
	  height: 20vh;
	  display: flex;
	  align-items: center;
	  justify-content: center;
	}

	.animation {
	  height:50px;
	  overflow:hidden;
	  margin-left: 1rem;
	}

	.animation > div > div {
	  padding: 0.25rem 0.75rem;
	  /* height:2.81rem; */
	  margin-bottom: 2.81rem;
	  display:inline-block;
	}

	.animation div:first-child {
	  animation: text-animation 8s infinite;
	}

	.first div {
	  background-color:#00918d;
	}
	.second div {
	  background-color:#CD921E;
	}
	.third div {
	  background-color:#c10528;
	}
	 

	@keyframes text-animation {
	  0% {margin-top: 0;}
	  10% {margin-top: 0;}
	  20% {margin-top: -5.62rem;}
	  30% {margin-top: -5.62rem;}
	  40% {margin-top: -11.24rem;}
	  60% {margin-top: -11.24rem;}
	  70% {margin-top: -5.62rem;}
	  80% {margin-top: -5.62rem;}
	  90% {margin-top: 0;}
	  100% {margin-top: 0;}
	}

	.table th:first-child, .table td:first-child {
		background: none !important;
		color: white;
	}
	.table>colgroup+thead>tr:first-child>th {
		background-color: #ff6400 !important;
		color: white;
	}


	.table-dir th:first-child, .table td:first-child {
		background: none !important;
		color: black;
	}
	.table-dir>colgroup+thead>tr:first-child>th {
		background-color: #6ecfd7 !important;
		color: white;
	}
	
	.opened {
	  display: block !important;
	}


	#button{
	  display:block;
	  margin:20px auto;
	  padding:10px 30px;
	  background-color:#eee;
	  border:solid #ccc 1px;
	  cursor: pointer;
	}
	.css-overlay{	
	  position: absolute;
	  top: 0;
	  z-index: 100;
	  margin: auto;
	  width: 100%;
	  height: 100%;
	  display: none;
	  background: none;
	}
	.cv-spinner {
	  height: 100%;
	  display: flex;
	  justify-content: center;
	  align-items: center;  
	}
	.spinner {
	  width: 40px;
	  height: 40px;
	  border: 4px #ddd solid;
	  border-top: 4px #2e93e6 solid;
	  border-radius: 50%;
	  animation: sp-anime 0.8s infinite linear;
	}
	@keyframes sp-anime {
	  100% { 
		transform: rotate(360deg); 
	  }
	}
	.is-hide{
	  display:none;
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
		/*width: 170px;
		font-size: 15px;
		padding-bottom: 4px;
		border-radius: 3px;
		border: 1px solid rgba(0, 0, 0, 0.1);*/
		transition: 0.2s;
		outline: none;
	}

	.multiselect:hover {
		/*border: 1px solid rgba(0, 0, 0, 0.3);*/
	}

	.multiselect.active {
		border-bottom-left-radius: 0px;
		border-bottom-right-radius: 0px;
		border-bottom: 1px solid transparent;
	}

	.multiselect > .title {
		cursor: pointer;
		height: 30px;
		padding: 0px;
		margin: 0 !important;
	}

	.multiselect > .title > .text {
		max-height: 25px;
		display: block;
		float: left;
		overflow: hidden;
		line-height: 1.3em;
	}

	.multiselect > .title > .expand-icon,
	.multiselect > .title > .close-icon {
		float: right;
		margin-right: 10px;
		border-radius: 50%;
		padding: 0 4px;
		border: 1px solid rgba(0, 0, 0, 0.1);
		font-weight: 700;
		transition: 0.2s;
		display: none;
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
		margin-top: 0px;
		margin-left: 0px;
		width: auto;
		transition: 0.2s;
		position: absolute;
		z-index: 99;
		background: #fff;
		/*
		border: 1px solid transparent;
		border-top: 1px solid rgba(0, 0, 0, 0.1);
		*/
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

	.columns-dropdown {
		list-style: none;
		display: flex;
	}
	
	.checkboxField {
		margin: 0 10px;
	}
	
	.content-container {
		width: auto !important;
	}
	
	
	.data-table {
		width: 800px !important;
	}


	</style>


	<style>
	@media only screen and (max-width: 600px) {
		.tab-content {
			padding-top: 49px;
			height: auto !important; 
		}
	}
	@media (max-width: 600px) {
		/* .row {
			width: 50%;
		} */
		.col-md-7{
			width: 70%;
		}
		#posts {
			display: none;
		}
		.form-group .Lookup {
			height: 40px;
		}
		
		.auto-name-port {
			display: none !important;
		}
		.multiselect > .title > .expand-icon, .multiselect > .title > .close-icon {
			line-height: 25px;
			float: right;
			margin-top: 4px;
			margin-right: 25px;
			border-radius: 50%;
			padding: 2px 11px;
			border: 1px solid rgba(0, 0, 0, 0.1);
			font-weight: 700;
			transition: 0.2s;
			font-size: xx-large;
			display: none !important;
		}
		
		.btn-lookup {
			vertical-align: middle;
			text-align: center;
			line-height: 40px;
			width: 35px;
			height: 40px;
			right: 0;
			background-color: orange;
			color: #005552;
			border: 1px solid transparent;
			padding: 6px;
			margin: 0;
			bottom: 0;
			border-radius: 0;
			position: absolute;
			display: none;
		}
		
		.openmodale.btn-lookup {
			display: block !important;
		}
		
		.modal-dialog-auto {
			position: relative;
			height: 100%;
			width: calc(100% - 4px) !important;
		}
		
		.tabs-wrapper .nav-tabs {
			background-color: rgb(255, 255, 255);
			padding: 0px;
			width: 100% !important;
			max-width: 100% !important;
			min-width: 100% !important;
			display: flex;
		}
		#bodyWrapperFCL{

		}
		#DIR_s41_Grid .form-horizontal{
			width: 100%;
			background-color: #d3dfde;
		}
		.dhx_cell_cont_layout {
			width: 100%;
		}
	
		.content-div{
			width: 100%;
			line-height: 0.9rem;
		}
		#menu .nav-bar{
			width: 33%;
		}
		.wrapper-body {   
			max-width: 100% !important;
			min-width: 100% !important;
			width: 100% !important;
		}
		.container{
			width: 100% !important;
			margin-top: 12px !important;
		}
		.overlay-multi-tabs {
			width: 100%;
		}
		.animation{
			width: 100%;
		}
		.container3 {
			padding-left: 10px;
		}
		#mainSplitterLCL {
			background-color: rgb(250, 246, 241);
		}
		.we-offer-area .our-offer-items.less-carousel .equal-height {
			margin: 9.96666%;
		}
		.mobiload{
			width: 100% !important;
		}
		
		.row.our-offer-items.less-carousel{
			width: 100%;
		}
		.row{
			
			margin-right:0px;
		}
		.item{
			width: 300px;
		}
		.col-xs-24 {
		width: 100%;
		}

		.col-sm-12 {
		width: 50%;
		}

		.col-sm-24 {
		width: 100%;
		}

		.col-md-6 {
		width: 25%;
		}

		.col-md-12 {
		width: 50%;
		}

		.txt-right {
			text-align: right;
		}
		.btn.btn-primary.text-white.py-2.px-4 {
			margin-top: -55px;
			margin-left: 173px;
		}
		.modal-footer .btn.btn-primary.text-white.py-2.px-4 {
			margin-top: 0px !important;
			margin-left: 0px !important;

		}
		.modal-content {
			position: absolute;
			width: 100%;
		}
		.DIR_FCL_Dir{
			width: 90%;
		}
		#sudovn-btn-wrapper {
		    display: none;
			margin-right: 14%;
		}
		.dir.modal.opened{
			width: 100%;
			position: fixed;
		}
		.modal-dialog {
		    position: absolute;
			left: 0;
			height: 100%;
		}
		.form-mobile {
			bottom: 0;
			height: 100%;
			width: 100%;
			position: absolute;
		}
		.dir .form-horizontal .form-group { 
			margin: 0 5px !important;
		}
		.modal-body-header .form-horizontal .form-group {
			display: block;
			margin: 0 5px !important;
			align-items: baseline;
		}
		.dir-child.modal-content {
			position: absolute;
			width: 100%;
			top: 50%;
			transform: translateY(-50%);
		}

		
		html, body {
			width: 100%;
			height: 100%;
			padding: 0;
			margin: 0;
			font-size: 11px;
			overflow-x: hidden;
		}
		
		.table-detail {
			height: calc(100%) !important;
		}
		
		.table-bottom {
		    margin-top: 0px !important;
			height: calc(100%);
		}
	}
	</style>


	<style>
		.toggle-el {
		  height: 0;
		  opacity: 0;
		  padding-top: 0;
		  padding-bottom: 0;
		}
		input[type="checkbox"].hide-input:checked + .toggle-el {
		  padding: 0rem;
		  height: auto;
		  background: none;
		  transition: all 0.2s ease;
		  opacity: 1;
		  margin-top: 0rem;
		}
		input.hide-input {
		  position: absolute;
		  left: -999em;
		}
		label.toggle {
		  margin: 20px;
		}
		.custom-btn {
		  color: #fff;
		  width: 130px;
		  height: 40px;
		  padding: 10px 25px;
		  font-family: 'Lato', sans-serif;
		  font-weight: 500;
		  background: transparent;
		  cursor: pointer;
		  transition: all 0.3s ease;
		  position: relative;
		  display: inline-block;
		}
		/* 12 */
		.btn-12{
		  color: #0bf4f3;
		  position: relative;
		  right: 20px;
		  bottom: 20px;
		  border:none;
		  width: 130px;
		  height: 40px;
		  line-height: 40px;
		  -webkit-perspective: 230px;
		  perspective: 230px;
		}
		.btn-12 span {
		  display: block;
		  position: absolute;
		  width: 130px;
		  height: 40px;
		  border: 1px solid #0bf4f3;
		  box-shadow: 0 0 5px #0bf4f3, 0 0 5px #0bf4f3 inset;
		  margin:0;
		  text-align: center;
		  -webkit-box-sizing: border-box;
		  -moz-box-sizing: border-box;
		  box-sizing: border-box;
		  -webkit-transition: all .3s;
		  transition: all .3s;
		}
		.btn-12 span:nth-child(1) {
		  box-shadow: 0 0 5px #0bf4f3, 0 0 5px #0bf4f3 inset;
		  -webkit-transform: rotateX(90deg);
		  -moz-transform: rotateX(90deg);
		  transform: rotateX(90deg);
		  -webkit-transform-origin: 50% 50% -20px;
		  -moz-transform-origin: 50% 50% -20px;
		  transform-origin: 50% 50% -20px;
		}
		.btn-12 span:nth-child(2) {
		  -webkit-transform: rotateX(0deg);
		  -moz-transform: rotateX(0deg);
		  transform: rotateX(0deg);
		  -webkit-transform-origin: 50% 50% -20px;
		  -moz-transform-origin: 50% 50% -20px;
		  transform-origin: 50% 50% -20px;
		}
		.btn-12:hover span:nth-child(1) {
		  -webkit-transform: rotateX(0deg);
		  -moz-transform: rotateX(0deg);
		  transform: rotateX(0deg);
		}
		.btn-12:hover span:nth-child(2) {
		  background: #000;
		  color: #000;
		  box-shadow: 0 0 5px #0bf4f3, 0 0 5px #0bf4f3 inset;
		  -webkit-transform: rotateX(-90deg);
		  -moz-transform: rotateX(-90deg);
		  transform: rotateX(-90deg);
		}
	</style>
	
	
	<style>
		video.fullscreen {
		  position: absolute;
		  z-index: 0;
		  object-fit: cover;
		  width: 100%;
		  height: 100%;
		  top: 50%;
		  left: 50%;
		  transform: translate(-50%, -50%);
		}
		video.fullscreen::-webkit-media-controls {
		  display: none !important;
		}

		.container-video {
			position: relative;
			display: grid;
			place-items: center;
			min-height: calc(100vh - 80px);
			width: 100%;
			margin: 0 auto;
			background: #ccc;
		}

		.content-video {
			width: 100%;
			min-height: calc(100vh - 80px);
			z-index: 1;
		}
	</style>


	<div class="success-form" style="display: none">
		<div class="content-container">
			<div class="success-checkmark">
				<div class="check-icon">
					<span class="icon-line line-tip"></span>
					<span class="icon-line line-long"></span>
					<div class="icon-circle"></div>
					<div class="icon-fix"></div>
				</div>
			</div>

			<div class="text-center content-text"> Đã gửi yêu cầu! <br> </div>
		</div>
	</div>
	
	<div class="fail-form" style="display: none">
		<div class="content-container">
			<div class="success-checkmark">
				<div class="check-icon">
					<span class="icon-line line-tip"></span>
					<span class="icon-line line-long"></span>
					<div class="icon-circle"></div>
					<div class="icon-fix"></div>
				</div>
			</div>

			<div class="text-center content-text"> Gửi yêu cầu thất bại! <br> </div>
		</div>
	</div>
	
	
	<section class="container-video">
		<video class="fullscreen" src="../Images/video/pexels-taryn-elliott-5664985 (2160p).mp4" playsinline autoplay muted loop>
		</video>

		<div class="content-video">
			<header id="banner">

				<div class="banner-title loader">
				
				
					<div class="tabs-wrapper">
						<main class="container3">
							<h1 style="color:#ffff;font-style:40px"> <p>WINWAYLOG </p> </h1>
							<section class="animation">
								<div class="first"><div>Logistics</div></div>
								<div class="second"><div>Warehouse</div></div>
								<div class="third"><div>Trucking</div></div>		 
							</section>
						</main>
						
						
						<div>
							<div style="text-align: center;">
								<label class="custom-btn btn-12 toggle" for="item-3" id="lbl_tab9"><span>Click!</span><span>Logistics</span></label>
							</div>
							<input type="checkbox" name="one" id="item-3" class="hide-input">
							<div class="toggle-el">
						
								<ul class="nav-tabs">
									
									<li class="nav-item tab is-active flaticon-sea-ship-with-containers" data-role="tab" data-target="#tabs-home3">
										Quote FCL
									</li>

									<li class="nav-item tab icon-archive" data-role="tab" data-target="#tabs-profile3">
										Quote LCL
									</li>

									<li class="nav-item tab icon-flight"  data-role="tab" data-target="#tabs-messages3">
										Quote AIR
									</li>
									
									<!--
									<li class="nav-item tab icon-flight is-active"  data-role="tab" data-target="#tabs-trucking3">
										TRUCKING
									</li>
									-->
								</ul>
						

								<div class="tab-content" style="border: none; padding-top: 0 !important;">
									<div class="tab-panel is-active" id="tabs-home3" data-fromma="fq_fromFCL" data-fromtext="fq_TextfromFCL" data-toma="fq_toFCL" data-totext="fq_TexttoFCL" data-namedi="FCL_Cangdi" data-nameden="FCL_Cangden" data-di="TABLE_FCL_Cangdi1" data-den="TABLE_FCL_Cangden1" style="border: none;">
										<div id="bodyWrapperFCL" class="wrapper-body">
											<div id="mainSplitterFCL" class=" dhxlayout_base_dhx_skyblue">
												<div class="css-overlay overlay-multi-tabs">
													<div class="mobiload" style="background: rgba(0,0,0,0.6); margin: auto; width: 100%; height: 100%;">
														<div class="cv-spinner">
															<span class="spinner"></span>
														</div>
													</div>
												</div>
												<div class="dhx_cell_layout"></div>
												<div class="dhx_cell_cont_layout">
													<div class="content-div" id="contentFCL">
														<div id="DIR_s41_Grid" class="dir" style="position: fixed; width: 100%;">							
															<form autocomplete="off" spellcheck="false" class="form-horizontal" id="form_FCL" name="form_FCL">
																<div class="form-group">
																	<div class="col-xs-24 col-120">
																		<label class="control-label ma_kh">Port of Departure</label>
																	</div>
																	<div class="col-xs-24 col-180">
																		<input value="" id="fq_fromFCL" pattern="^[a-zA-Z][a-zA-Z0-9_]{4,20}$" autofocus required name="fq_fromFCL" spellcheck="false" type="text" class="input-field ma_kh C Lookup form-control materail-input C" style="text-transform: uppercase;" maxlength="32" tabindex="1">
																		<i class="fa fa-anchor  btn-lookup" onclick="showPopup('DIR_FCL_Cangdi', 'resize_FCL_Cangdi', event)"></i>
																	</div>
																	<div class="col-xs-24 col-fill-300 auto-name-port">
																		<input value="" spellcheck="false" id="fq_TextfromFCL" type="text" class="input-field ten_kh C form-control materail-input C" tabstop="0" style="" readonly="" disabled="" tabindex="1">
																	</div>
																</div>
																<div class="form-group">
																	<div class="col-xs-24 col-120">
																		<label class="control-label ma_kh">Destination Port</label>
																	</div>
																	<div class="col-xs-24 col-180">
																		<input value="" id="fq_toFCL" required name="fq_toFCL" spellcheck="false" type="text" class="input-field ma_kh C Lookup form-control materail-input C" style="text-transform: uppercase;" maxlength="32" tabindex="2">
																		<i class="fa fa-anchor  btn-lookup" onclick="showPopup('DIR_FCL_Cangden', 'resize_FCL_Cangden', event)"></i>
																	</div>
																	<div class="col-xs-24 col-fill-300 auto-name-port">
																		<input value="" spellcheck="false" id="fq_TexttoFCL" type="text" class="input-field ten_kh C form-control materail-input C" tabstop="0" style="" readonly="" disabled="" tabindex="2">
																	</div>
																</div>
																<div class="form-group">
																	<div class="col-xs-24 col-120">
																		<label class="control-label ma_kh">Container</label>
																	</div>
																	<div class="col-xs-24 col-180 " id="output" style="display: none;"></div>
																	<div class="col-xs-24 col-fill-120">
																		<!--
																		<select data-placeholder=" " name="tags[]" multiple class="form-control chosen-select" id="multi-cong"></select>
																		
																		-->
																		<div id="countries" tabindex="3" class="multiselect input-field ma_kh C Lookup form-control materail-input C ui-autocomplete-input selection" multiple="multiple" data-target="multi-0">
																			<div class="title noselect">
																				<span class="text" required id="content-cong" title=""></span>
																				<span class="close-icon">&times;</span>
																				<span class="expand-icon dis-none">&plus;</span>
																			</div>
																			<div class="container" id="container-cong">
																			</div>
																		</div>
																		<i class="fas fa-boxes btn-lookup openmodale " onclick="showPopup('DIR_FCL_Cong', 'resize_FCL_Cong', event)"></i>	
																		<label class="control-label check-red" id="checkContainer" style="display: none;">No container selected!</label>
																	</div>
																</div>
																<div class="form-group">
																	<div class="col-xs-24 col-120">
																		<label class="control-label ma_kh">Time From - To</label>
																	</div>
																	<div class="col-xs-24 col-240">
																		<input value="" required id="cf-FromFCL" name="cf-FromFCL" placeholder="mm/dd/yyyy" spellcheck="false" type="text" class="datepicker px-3 input-field ma_kh C Lookup form-control materail-input C dt-FromTo" style="text-transform: uppercase;" maxlength="32" tabindex="4" />
																		<i class="fa fa-calendar btn-lookup focusDatetime" id="cf-FromFCL1" onclick="setDatetimeFocus('cf-FromFCL1', 'cf-FromFCL'); return false;" aria-hidden="true"></i>
																	</div>
																	<div class="col-xs-24 col-fill-360">
																		<input value="" required id="cf-ToFCL" name="cf-ToFCL" placeholder="mm/dd/yyyy" spellcheck="false" type="text" class="datepicker px-3 input-field ma_kh C Lookup form-control materail-input C dt-FromTo" style="text-transform: uppercase;" maxlength="32" tabindex="5" />
																		<i class="fa fa-calendar btn-lookup focusDatetime" id="cf-ToFCL1" onclick="setDatetimeFocus('cf-ToFCL1', 'cf-ToFCL'); return false;" aria-hidden="true"></i>
																	</div>												
																</div>
																<div class="form-group">
																	<div class="col-xs-24 col-120">
																		<label class="control-label"></label>
																	</div>
																	<div class="col-xs-24 col-fill-120" style="margin-bottom: 30px !important;">
																		<label class="control-label check-red" id="checkDateFCL" style="display: none;">Can't be older than arrival date!</label>
																	</div>
																</div>
																<div class="form-group dis-none">
																	<div class="col-xs-24 col-240">
																		<div class="selectBoxGroup">
																			<div class="selectBox radio">
																				<input onclick="onChangeChecked('tabs-home3')" type="radio" name="radioNameFCL" id="radio-FCL1" value="NK" checked>
																				<label for="radio-FCL1" >
																					Import
																				</label>  
																			</div>

																			<div class="selectBox radio">
																				<input onclick="onChangeChecked('tabs-home3')" type="radio" name="radioNameFCL" id="radio-FCL2" value="XK">
																				<label for="radio-FCL2" >
																					Export
																				</label>  
																			</div>

																			<!--
																			<div class="selectBox radio">
																				<input type="radio" name="radioName" id="radio-3">
																				<label for="radio-3" >
																					Third option
																				</label>  
																			</div>
																			-->
																		</div>
																	</div>
																
																	<!--
																	<div class="col-xs-24 col-80">
																		<label for="cb" class="control-label ma_kh">Import</label>&nbsp;&nbsp;
																		<i class="fas fa-file-import btn-lookup"></i>
																		<input id="cb" name="switchFCL" type="checkbox" class="checkboxField" checked/>
																	</div>
																	<div class="col-xs-24 col-fill-480">
																		<label for="cb" class="control-label ma_kh">Export </label>&nbsp;&nbsp;
																		<i class="fas fa-file-export btn-lookup"></i>
																		<input id="cb" name="switchFCL" type="checkbox" class="checkboxField" />										
																	</div>
																	-->
																</div>
																
													   
																<div class="form-group">
																	<div class="col-xs-24 col-300">
																		<a type="submit" data-checkform="true" class="" style="font-size: 18px;font-weight: 500;color: #ff6400;margin-right: auto;margin-left: auto;background: none !important;padding: 0 26px;height: 42px !important;margin-left: 30px !important;" id="btnQuoteNowFCL">Quote Now</a>
																	</div>
																	<div class="col-xs-24 col-fill-300 txt-right">
																		<button type="submit" data-checkform="true" class="ntl38 btn btn-primary text-white py-2 px-4" style="" id="btnSchemaFCL">Search Price</button>
																	</div>			
																</div>
																
																
																<div class="form-group dis-none">
																	<div id="msg_FCL">&nbsp;&nbsp;&nbsp;</div>		
																</div>
															</form>
														</div>
													</div>
												</div>
											</div>
										</div>
										
										<div class="dhxlayout_sep dhxlayout_sep_resize_v dis-none" style="background: white; margin: auto; width: auto !important; margin-top: 10px; box-shadow: 2px 1px 20px #296770;" id="container_table_FCL">
											<div class="form-horizontal">
												<div class="table-detail">
													<div class="table-scroll-horizontal">
														<div class="table-bottom" style="margin-top: 0px !important;" id="Content_FCL_0">
															<div class="form-group" id="CHECK_FCL_0">
																
															</div>
															<table id="TABLE_FCL_0" grid-index="0" class="table dis-none">
																
															</table>
														</div>
													</div>
												</div>
											</div>
										</div>	
									</div>
									
									
									<div class="tab-panel" id="tabs-profile3" data-fromma="fq_fromLCL" data-fromtext="fq_TextfromLCL" data-toma="fq_toLCL" data-totext="fq_TexttoLCL" data-namedi="LCL_Cangdi" data-nameden="LCL_Cangden" data-di="TABLE_LCL_Cangdi1" data-den="TABLE_LCL_Cangden1" style="border: none;">
										<div id="bodyWrapperLCL" class="wrapper-body">
											<div id="mainSplitterLCL" class=" dhxlayout_base_dhx_skyblue">
												<div class="css-overlay overlay-multi-tabs">
													<div class="mobiload" style="background: rgba(0,0,0,0.6); margin: auto; width: 100%; height: 100%;">
														<div class="cv-spinner">
															<span class="spinner"></span>
														</div>
													</div>
												</div>
												<div class="dhx_cell_layout"></div>
												<div class="dhx_cell_cont_layout">
													<div class="content-div" id="contentLCL">
														<div id="DIR_s412_Grid" class="dir" style="position: fixed; width: 100%;">	
															<form autocomplete="off" spellcheck="false" method="post" class="form-horizontal" id="form_LCL">
																<div class="form-group">
																	<div class="col-xs-24 col-120">
																		<label class="control-label ma_kh">Port of Departure</label>
																	</div>
																	<div class="col-xs-24 col-180">
																		<input value="" pattern="^[a-zA-Z][a-zA-Z0-9_]{4,20}$" autofocus required id="fq_fromLCL" name="fq_fromLCL" spellcheck="false" type="text" class="input-field ma_kh C Lookup form-control materail-input C" style="text-transform: uppercase;" maxlength="32" tabindex="1">
																		<i class="fa fa-anchor btn-lookup" onclick="showPopup('DIR_LCL_Cangdi', 'resize_LCL_Cangdi', event)"></i>
																	</div>
																	<div class="col-xs-24 col-fill-300 auto-name-port">
																		<input value="" spellcheck="false" id="fq_TextfromLCL" type="text" class="input-field ten_kh C form-control materail-input C" tabstop="0" style="" readonly="" disabled="" tabindex="1">
																	</div>
																</div>
																<div class="form-group">
																	<div class="col-xs-24 col-120">
																		<label class="control-label ma_kh">Destination Port</label>
																	</div>
																	<div class="col-xs-24 col-180">
																		<input value="" pattern="^[a-zA-Z][a-zA-Z0-9_]{4,20}$" required id="fq_toLCL" name="fq_toLCL" spellcheck="false" type="text" class="input-field ma_kh C Lookup form-control materail-input C" style="text-transform: uppercase;" maxlength="32" tabindex="2">
																		<i class="fa fa-anchor btn-lookup" onclick="showPopup('DIR_LCL_Cangden', 'resize_LCL_Cangden', event)"></i>
																	</div>
																	<div class="col-xs-24 col-fill-300 auto-name-port">
																		<input value="" spellcheck="false" id="fq_TexttoLCL" type="text" class="input-field ten_kh C form-control materail-input C" tabstop="0" style="" readonly="" disabled="" tabindex="2">
																	</div>
																</div>	


																<div class="form-group">
																	<div class="col-xs-24 col-120">
																		<label class="control-label ma_kh">Weight</label>
																	</div>
																	<div class="col-xs-24 col-180">
																		<input value="" pattern="^[a-zA-Z][a-zA-Z0-9_]{4,20}$" required id="fq_weightLCL" name="fq_weightLCL" placeholder="0" spellcheck="false" type="number" class="input-field ma_kh C Lookup form-control materail-input C" style="text-transform: uppercase;" maxlength="32" tabindex="3">
																		<i class="fas fa-balance-scale btn-lookup"></i>
																	</div>
																	<div class="col-xs-24 col-120">
																		<label class="control-label ma_kh">Total Block</label>
																	</div>
																	<div class="col-xs-24 col-fill-420">
																		<input value="" pattern="^[a-zA-Z][a-zA-Z0-9_]{4,20}$" required id="fq_volumeLCL" name="fq_volumeLCL" placeholder="0" spellcheck="false" type="number" class="input-field ma_kh C Lookup form-control materail-input C" style="text-transform: uppercase;" maxlength="32" tabindex="4">
																		<i class="fas fa-balance-scale btn-lookup"></i>
																	</div>
																</div>											

																<div class="form-group">
																	<div class="col-xs-24 col-120">
																		<label class="control-label ma_kh">Time From - To</label>
																	</div>
																	<div class="col-xs-24 col-240">
																		<input value="" pattern="^[a-zA-Z][a-zA-Z0-9_]{4,20}$" required id="cf-FromLCL" placeholder="mm/dd/yyyy" spellcheck="false" type="text" class="datepicker px-3 input-field ma_kh C Lookup form-control materail-input C dt-FromTo" style="text-transform: uppercase;" maxlength="32" tabindex="5">
																		<i class="fa fa-calendar btn-lookup" id="cf-FromLCL1" onclick="setDatetimeFocus('cf-FromLCL1', 'cf-FromLCL')" aria-hidden="true"></i>
																	</div>
																	<div class="col-xs-24 col-fill-360">
																		<input value="" pattern="^[a-zA-Z][a-zA-Z0-9_]{4,20}$" required id="cf-ToLCL" placeholder="mm/dd/yyyy" spellcheck="false" type="text" class="datepicker px-3 input-field ma_kh C Lookup form-control materail-input C dt-FromTo" style="text-transform: uppercase;" maxlength="32" tabindex="6">
																		<i class="fa fa-calendar btn-lookup" id="cf-ToLCL1" onclick="setDatetimeFocus('cf-ToLCL1', 'cf-ToLCL')" aria-hidden="true"></i>
																	</div>
																</div>
																
																<div class="form-group">
																	<div class="col-xs-24 col-120">
																		<label class="control-label"></label>
																	</div>
																	<div class="col-xs-24 col-fill-120" style="margin-bottom: 30px !important;">
																		<label class="control-label check-red" id="checkDateLCL" style="display: none;">Can't be older than arrival date!</label>
																	</div>
																</div>
															
																<div class="form-group dis-none">
																	<div class="col-xs-24 col-240">
																		<div class="selectBoxGroup">
																			<div class="selectBox radio">
																				<input onclick="onChangeChecked('tabs-profile3')" type="radio" name="radioNameLCL" id="radio-LCL1" value="NK" checked>
																				<label for="radio-LCL1" >
																					Import
																				</label>  
																			</div>

																			<div class="selectBox radio">
																				<input onclick="onChangeChecked('tabs-profile3')" type="radio" name="radioNameLCL" id="radio-LCL2" value="XK">
																				<label for="radio-LCL2" >
																					Export
																				</label>  
																			</div>

																			<!--
																			<div class="selectBox radio">
																				<input type="radio" name="radioName" id="radio-3">
																				<label for="radio-3" >
																					Third option
																				</label>  
																			</div>
																			-->
																		</div>
																	</div>
																</div>									
													   
																<div class="form-group">
																	<div class="col-xs-24 col-300">
																		<a type="button" data-checkform="true" class="" style="font-size: 18px;font-weight: 500;color: #ff6400;margin-right: auto;margin-left: auto;background: none !important;padding: 0 26px;height: 42px !important;margin-left: 30px !important;" id="btnQuoteNowLCL">Quote Now</a>
																	</div>
																	<div class="col-xs-24 col-fill-300 txt-right">
																		<button type="submit" data-checkform="true" class="ntl38 btn btn-primary text-white py-2 px-4"   id="btnSchemaLCL">Search Price</button>
																	</div>			
																</div>
																
																<div class="form-group dis-none">
																	<div id="msg_LCL">&nbsp;&nbsp;&nbsp;</div>
																</div>
															</form>
														</div>
													</div>
												</div>
											</div>
										</div>
										
										<div class="dhxlayout_sep dhxlayout_sep_resize_v dis-none" style="background: white; width: auto !important; margin-top: 10px; box-shadow: 2px 1px 20px #296770;" id="container_table_LCL">
											<div class="form-horizontal">
												<div class="table-detail">
													<div class="table-scroll-horizontal">
														<div class="table-bottom" style="margin-top: 0px !important;">
															<div class="form-group" id="CHECK_LCL_0">
																
															</div>
															<table id="TABLE_LCL_0" grid-index="0" class="table">
																
															</table>
														</div>
													</div>
												</div>
											</div>
										</div>
									</div>
									
									
									<div class="tab-panel" id="tabs-messages3" data-fromma="fq_fromAIR" data-fromtext="fq_TextfromAIR" data-toma="fq_toAIR" data-totext="fq_TexttoAIR" data-namedi="AIR_Cangdi" data-nameden="AIR_Cangden" data-di="TABLE_AIR_Cangdi1" data-den="TABLE_AIR_Cangden1" style="border: none;">
										<div id="bodyWrapperAIR" class="wrapper-body">
											<div id="mainSplitterAIR" class=" dhxlayout_base_dhx_skyblue">
												<div class="css-overlay overlay-multi-tabs">
													<div class="mobiload" style="background: rgba(0,0,0,0.6); margin: auto; width: 100%; height: 100%;">
														<div class="cv-spinner">
															<span class="spinner"></span>
														</div>
													</div>
												</div>
												<div class="dhx_cell_layout"></div>
												<div class="dhx_cell_cont_layout">
													<div class="content-div" id="contentAIR">
														<div id="DIR_s413_Grid" class="dir" style="position: fixed; width: 100%;">	
															<form autocomplete="off" spellcheck="false" method="post" class="form-horizontal" id="form_AIR">
																<div class="form-group">
																	<div class="col-xs-24 col-120">
																		<label class="control-label ma_kh">Port of Departure</label>
																	</div>
																	<div class="col-xs-24 col-180">
																		<input value="" pattern="^[a-zA-Z][a-zA-Z0-9_]{4,20}$"  required id="fq_fromAIR" name="fq_fromAIR" spellcheck="false" type="text" class="input-field ma_kh C Lookup form-control materail-input C" style="text-transform: uppercase;" maxlength="32" tabindex="1">
																		<i class="fa fa-anchor btn-lookup" onclick="showPopup('DIR_AIR_Cangdi', 'resize_AIR_Cangdi', event)"></i>
																	</div>
																	<div class="col-xs-24 col-fill-300 auto-name-port">
																		<input value="" spellcheck="false" id="fq_TextfromAIR" type="text" class="input-field ten_kh C form-control materail-input C" tabstop="0" style="" readonly="" disabled="" tabindex="1">
																	</div>
																</div>
																<div class="form-group">
																	<div class="col-xs-24 col-120">
																		<label class="control-label ma_kh">Destination Port</label>
																	</div>
																	<div class="col-xs-24 col-180">
																		<input value="" pattern="^[a-zA-Z][a-zA-Z0-9_]{4,20}$" required id="fq_toAIR" name="fq_toAIR" spellcheck="false" type="text" class="input-field ma_kh C Lookup form-control materail-input C" style="text-transform: uppercase;" maxlength="32" tabindex="2">
																		<i class="fa fa-anchor btn-lookup" onclick="showPopup('DIR_AIR_Cangden', 'resize_AIR_Cangden', event)"></i>														
																	</div>
																	<div class="col-xs-24 col-fill-300 auto-name-port">
																		<input value="" spellcheck="false" id="fq_TexttoAIR" type="text" class="input-field ten_kh C form-control materail-input C" tabstop="0" style="" readonly="" disabled="" tabindex="2">
																	</div>
																</div>	
															
																<div class="form-group">
																	<div class="col-xs-24 col-120">
																		<label class="control-label ma_kh">Weight</label>
																	</div>
																	<div class="col-xs-24 col-180">
																		<input value="" pattern="^[a-zA-Z][a-zA-Z0-9_]{4,20}$" required id="fq_weightAIR" name="fq_weightAIR" placeholder="0" spellcheck="false" type="number" class="input-field ma_kh C Lookup form-control materail-input C" style="text-transform: uppercase;" maxlength="32" tabindex="3">
																		<i class="fas fa-balance-scale btn-lookup"></i>
																	</div>
																	<div class="col-xs-24 col-120">
																		<label class="control-label ma_kh">Total Block</label>
																	</div>
																	<div class="col-xs-24 col-fill-420">
																		<input value="" pattern="^[a-zA-Z][a-zA-Z0-9_]{4,20}$" required id="fq_volumeAIR" name="fq_volumeAIR" placeholder="0" spellcheck="false" type="number" class="input-field ma_kh C Lookup form-control materail-input C" style="text-transform: uppercase;" maxlength="32" tabindex="4">
																		<i class="fas fa-balance-scale btn-lookup"></i>
																	</div>
																</div>	

																<div class="form-group">
																	<div class="col-xs-24 col-120">
																		<label class="control-label ma_kh">Time From - To</label>
																	</div>
																	<div class="col-xs-24 col-240">
																		<input value="" pattern="^[a-zA-Z][a-zA-Z0-9_]{4,20}$" required id="cf-FromAIR" placeholder="mm/dd/yyyy" spellcheck="false" type="text" class="datepicker px-3 input-field ma_kh C Lookup form-control materail-input C dt-FromTo" style="text-transform: uppercase;" maxlength="32" tabindex="5">
																		<i class="fa fa-calendar btn-lookup" id="cf-FromAIR1" onclick="setDatetimeFocus('cf-FromAIR1', 'cf-FromAIR')" aria-hidden="true"></i>
																	</div>
																	<div class="col-xs-24 col-fill-360">
																		<input value="" pattern="^[a-zA-Z][a-zA-Z0-9_]{4,20}$" required id="cf-ToAIR" placeholder="mm/dd/yyyy" spellcheck="false" type="text" class="datepicker px-3 input-field ma_kh C Lookup form-control materail-input C dt-FromTo" style="text-transform: uppercase;" maxlength="32" tabindex="6">
																		<i class="fa fa-calendar btn-lookup" id="cf-ToAIR1" onclick="setDatetimeFocus('cf-ToAIR1', 'cf-ToAIR')" aria-hidden="true"></i>
																	</div>
																</div>
																
																<div class="form-group">
																	<div class="col-xs-24 col-120">
																		<label class="control-label"></label>
																	</div>											
																	<div class="col-xs-24 col-fill-120" style="margin-bottom: 30px !important;">
																		<label class="control-label check-red" id="checkDateAIR" style="display: none;">Can't be older than arrival date!</label>
																	</div>
																</div>
																
																<div class="form-group dis-none">
																	<div class="col-xs-24 col-240">
																		<div class="selectBoxGroup">
																			<div class="selectBox radio">
																				<input onclick="onChangeChecked('tabs-messages3')" type="radio" name="radioNameAIR" id="radio-AIR1" value="NK" checked>
																				<label for="radio-AIR1" >
																					Import
																				</label>  
																			</div>

																			<div class="selectBox radio">
																				<input onclick="onChangeChecked('tabs-messages3')" type="radio" name="radioNameAIR" id="radio-AIR2" value="XK">
																				<label for="radio-AIR2" >
																					Export
																				</label>  
																			</div>

																			<!--
																			<div class="selectBox radio">
																				<input type="radio" name="radioName" id="radio-3">
																				<label for="radio-3" >
																					Third option
																				</label>  
																			</div>
																			-->
																		</div>
																	</div>
																</div>	
													   
																<div class="form-group">
																	<div class="col-xs-24 col-300">
																		<a type="button" data-checkform="true" class="" style="font-size: 18px;font-weight: 500;color: #ff6400;margin-right: auto;margin-left: auto;background: none !important;padding: 0 26px;height: 42px !important;margin-left: 30px !important;" id="btnQuoteNowAIR">Quote Now</a>
																	</div>
																	<div class="col-xs-24 col-fill-300 txt-right">
																		<button type="submit" data-checkform="true" class=" ntl38 btn btn-primary text-white py-2 px-4" style="" id="btnSchemaAIR">Search Price</button>
																	</div>			
																</div>

																<div class="form-group dis-none">
																	<div id="msg_AIR">&nbsp;&nbsp;&nbsp;</div>
																</div>
															</form>
														</div>
													</div>
												</div>
											</div>
										</div>
										
										
										<div class="dhxlayout_sep dhxlayout_sep_resize_v dis-none" style="background: white; width: auto !important; margin-top: 10px; box-shadow: 2px 1px 20px #296770;" id="container_table_AIR">
											<div class="form-horizontal">
												<div class="table-detail">
													<div class="table-scroll-horizontal">
														<div class="table-bottom" style="margin-top: 0px !important;">
															<div class="form-group" id="CHECK_AIR_0">
																
															</div>
															<table id="TABLE_AIR_0" grid-index="0" class="table">
																
															</table>
														</div>
													</div>
												</div>
											</div>
										</div>
									</div>	
								

									<div class="tab-panel" id="tabs-trucking3" data-fromma="fq_fromTRUCK" data-fromtext="fq_TextfromTRUCK" data-toma="fq_toTRUCK" data-totext="fq_TexttoTRUCK" data-namedi="TRUCK_Cangdi" data-nameden="TRUCK_Cangden" data-di="TABLE_TRUCK_Cangdi1" data-den="TABLE_TRUCK_Cangden1" style="border: none;">
										<div id="bodyWrapperTRUCK" class="wrapper-body">
											<div id="mainSplitterTRUCK" class=" dhxlayout_base_dhx_skyblue">
												<div class="css-overlay overlay-multi-tabs">
													<div class="mobiload" style="background: rgba(0,0,0,0.6); margin: auto; width: 100%; height: 100%;">
														<div class="cv-spinner">
															<span class="spinner"></span>
														</div>
													</div>
												</div>
												<div class="dhx_cell_layout"></div>
												<div class="dhx_cell_cont_layout">
													<div class="content-div" id="contentTRUCK">
														<div id="DIR_s41_Grid" class="dir" style="position: fixed; width: 100%;">							
															<form autocomplete="off" spellcheck="false" class="form-horizontal" id="form_TRUCK" name="form_TRUCK">
																<div class="form-group">
																	<div class="col-xs-24 col-120">
																		<label class="control-label ma_kh">Port of Departure</label>
																	</div>
																	<div class="col-xs-24 col-180">
																		<input value="" id="fq_fromTRUCK" pattern="^[a-zA-Z][a-zA-Z0-9_]{4,20}$" autofocus required name="fq_fromTRUCK" spellcheck="false" type="text" class="input-field ma_kh C Lookup form-control materail-input C" style="text-transform: uppercase;" maxlength="32" tabindex="1">
																		<i class="fa fa-anchor  btn-lookup" onclick="showPopup('DIR_TRUCK_Cangdi', 'resize_TRUCK_Cangdi', event)"></i>
																	</div>
																	<div class="col-xs-24 col-fill-300 auto-name-port">
																		<input value="" spellcheck="false" id="fq_TextfromTRUCK" type="text" class="input-field ten_kh C form-control materail-input C" tabstop="0" style="" readonly="" disabled="" tabindex="1">
																	</div>
																</div>
																<div class="form-group">
																	<div class="col-xs-24 col-120">
																		<label class="control-label ma_kh">Destination Port</label>
																	</div>
																	<div class="col-xs-24 col-180">
																		<input value="" id="fq_toTRUCK" required name="fq_toTRUCK" spellcheck="false" type="text" class="input-field ma_kh C Lookup form-control materail-input C" style="text-transform: uppercase;" maxlength="32" tabindex="2">
																		<i class="fa fa-anchor  btn-lookup" onclick="showPopup('DIR_TRUCK_Cangden', 'resize_TRUCK_Cangden', event)"></i>
																	</div>
																	<div class="col-xs-24 col-fill-300 auto-name-port">
																		<input value="" spellcheck="false" id="fq_TexttoTRUCK" type="text" class="input-field ten_kh C form-control materail-input C" tabstop="0" style="" readonly="" disabled="" tabindex="2">
																	</div>
																</div>
																<div class="form-group">
																	<div class="col-xs-24 col-120">
																		<label class="control-label ma_kh">Container</label>
																	</div>
																	<div class="col-xs-24 col-180 " id="output" style="display: none;"></div>
																	<div class="col-xs-24 col-fill-120">
																		<!--
																		<select data-placeholder=" " name="tags[]" multiple class="form-control chosen-select" id="multi-cong"></select>
																		
																		-->
																		<div id="countries2" tabindex="3" class="multiselect input-field ma_kh C Lookup form-control materail-input C ui-autocomplete-input selection" multiple="multiple" data-target="multi-0">
																			<div class="title noselect">
																				<span class="text" required id="content-cong2" title=""></span>
																				<span class="close-icon">&times;</span>
																				<span class="expand-icon dis-none">&plus;</span>
																			</div>
																			<div class="container" id="container-cong2">
																			</div>
																		</div>
																		<i class="fas fa-boxes btn-lookup openmodale " onclick="showPopup('DIR_TRUCK_Cong', 'resize_TRUCK_Cong', event)"></i>	
																		<label class="control-label check-red" id="checkContainer2" style="display: none;">No container selected!</label>
																	</div>
																</div>
																<div class="form-group">
																	<div class="col-xs-24 col-120">
																		<label class="control-label ma_kh">Time From - To</label>
																	</div>
																	<div class="col-xs-24 col-240">
																		<input value="" required id="cf-FromTRUCK" name="cf-FromTRUCK" placeholder="mm/dd/yyyy" spellcheck="false" type="text" class="datepicker px-3 input-field ma_kh C Lookup form-control materail-input C dt-FromTo" style="text-transform: uppercase;" maxlength="32" tabindex="4" />
																		<i class="fa fa-calendar btn-lookup focusDatetime" id="cf-FromTRUCK1" onclick="setDatetimeFocus('cf-FromTRUCK1', 'cf-FromTRUCK'); return false;" aria-hidden="true"></i>
																	</div>
																	<div class="col-xs-24 col-fill-360">
																		<input value="" required id="cf-ToTRUCK" name="cf-ToTRUCK" placeholder="mm/dd/yyyy" spellcheck="false" type="text" class="datepicker px-3 input-field ma_kh C Lookup form-control materail-input C dt-FromTo" style="text-transform: uppercase;" maxlength="32" tabindex="5" />
																		<i class="fa fa-calendar btn-lookup focusDatetime" id="cf-ToTRUCK1" onclick="setDatetimeFocus('cf-ToTRUCK1', 'cf-ToTRUCK'); return false;" aria-hidden="true"></i>
																	</div>												
																</div>
																<div class="form-group">
																	<div class="col-xs-24 col-120">
																		<label class="control-label"></label>
																	</div>
																	<div class="col-xs-24 col-fill-120" style="margin-bottom: 30px !important;">
																		<label class="control-label check-red" id="checkDateTRUCK" style="display: none;">Can't be older than arrival date!</label>
																	</div>
																</div>
																<div class="form-group dis-none">
																	<div class="col-xs-24 col-240">
																		<div class="selectBoxGroup">
																			<div class="selectBox radio">
																				<input onclick="onChangeChecked('tabs-trucking3')" type="radio" name="radioNameTRUCK" id="radio-TRUCK1" value="NK" checked>
																				<label for="radio-TRUCK1" >
																					Import
																				</label>  
																			</div>

																			<div class="selectBox radio">
																				<input onclick="onChangeChecked('tabs-trucking3')" type="radio" name="radioNameTRUCK" id="radio-TRUCK2" value="XK">
																				<label for="radio-TRUCK2" >
																					Export
																				</label>  
																			</div>

																			<!--
																			<div class="selectBox radio">
																				<input type="radio" name="radioName" id="radio-3">
																				<label for="radio-3" >
																					Third option
																				</label>  
																			</div>
																			-->
																		</div>
																	</div>
																
																	<!--
																	<div class="col-xs-24 col-80">
																		<label for="cb" class="control-label ma_kh">Import</label>&nbsp;&nbsp;
																		<i class="fas fa-file-import btn-lookup"></i>
																		<input id="cb" name="switchTRUCK" type="checkbox" class="checkboxField" checked/>
																	</div>
																	<div class="col-xs-24 col-fill-480">
																		<label for="cb" class="control-label ma_kh">Export </label>&nbsp;&nbsp;
																		<i class="fas fa-file-export btn-lookup"></i>
																		<input id="cb" name="switchTRUCK" type="checkbox" class="checkboxField" />										
																	</div>
																	-->
																</div>
																
													   
																<div class="form-group">
																	<div class="col-xs-24 col-300">
																		<a type="submit" data-checkform="true" class="" style="font-size: 18px;font-weight: 500;color: #ff6400;margin-right: auto;margin-left: auto;background: none !important;padding: 0 26px;height: 42px !important;margin-left: 30px !important;" id="btnQuoteNowTRUCK">Quote Now</a>
																	</div>
																	<div class="col-xs-24 col-fill-300 txt-right">
																		<button type="submit" data-checkform="true" class="ntl38 btn btn-primary text-white py-2 px-4" style="" id="btnSchemaTRUCK">Search Price</button>
																	</div>			
																</div>
																
																
																<div class="form-group dis-none">
																	<div id="msg_TRUCK">&nbsp;&nbsp;&nbsp;</div>		
																</div>
															</form>
														</div>
													</div>
												</div>
											</div>
										</div>
										
										<div class="dhxlayout_sep dhxlayout_sep_resize_v dis-none" style="background: white; margin: auto; width: auto !important; margin-top: 10px; box-shadow: 2px 1px 20px #296770;" id="container_table_TRUCK">
											<div class="form-horizontal">
												<div class="table-detail">
													<div class="table-scroll-horizontal">
														<div class="table-bottom" style="margin-top: 0px !important;" id="Content_TRUCK_0">
															<div class="form-group" id="CHECK_TRUCK_0">
																
															</div>
															<table id="TABLE_TRUCK_0" grid-index="0" class="table dis-none">
																
															</table>
														</div>
													</div>
												</div>
											</div>
										</div>	
									</div>
								</div>			
							</div>
						</div>
					</div>
					
					
					<div id="DIR_FCL_Dir" class="dir modal" role="dialog">
						<div class="modal-dialog modal-dialog-lg ui-draggable" role="document">
							<form autocomplete="off" spellcheck="false" class="form-horizontal" id="form_FCL1" name="form_FCL1">
								<div class="modal-content" id="resize_FCL">
									<div class="modal-header ui-draggable-handle grab-zone">
										<button type="button" btnid="cancel" id="btnCancel" onclick='closePopup("DIR_FCL_Dir", event)' class="btn-close-form">
											<span class="icon-close-form">✖</span>
										</button>
										<button type="button" btnid="zoom" class="btn-close-form dis-none mobile-hide dis-none">
											<span class="icon-close-form" style="font-size: 20px;">□</span>
										</button>
										<button type="button" btnid="@info" class="btn-close-form dis-none">
											<span class="icon-close-form" style="font-size: 20px;">𝒾</span>
										</button>
										<p class="text-title-form">Quote vận chuyển hàng biển FCL</p>
									</div>
									<div class="modal-body" style="min-height: 0px;">
										<div class="form-horizontal">
											<div class="row">				
												<div class="modal-body-header">
													<div class="form-horizontal">
														<div class="modal-left-300">
															<div class="form-group">
																<div class="col-xs-24 col-120 text-left">
																	<label class="control-label">Mã số thuế</label>
																</div>
																<div class="col-xs-24 col-fill-360">
																	<input value="" spellcheck="false" type="text" id="inpMsthue_FCL" name="inpMsthue_FCL" class="input-field C Lookup form-control materail-input C ui-autocomplete-input valid" style="text-transform: uppercase;" maxlength="500" tabindex="104">
																</div>
																<div class="col-xs-24 col-120">
																	<a href="" onclick='getTax(this, "FCL");' id="btnMsthue_FCL">(kiểm tra)</a>
																</div>	
															</div>
															<div class="form-group">
																<div class="col-xs-24 col-120 text-left">
																	<label class="control-label">Email</label>
																</div>
																<div class="col-xs-24 col-fill-120">
																	<input id="inpEmail_FCL" name="inpEmail_FCL" value="" spellcheck="false" type="text" class="input-field ds_cong C Lookup form-control materail-input C" style="text-transform: uppercase;" maxlength="500" tabindex="104">
																</div>
															</div>
														</div>
														<div class="modal-right-300">
															<div class="form-group">
																<div class="col-xs-24 col-120 text-left">
																	<label class="control-label">Số điện thoại (*)</label>
																</div>
																<div class="col-xs-24 col-fill-120">
																	<input id="inpSdt_FCL" name="inpSdt_FCL" type="tel" placeholder="(555) 555-5555" autocomplete="tel" maxlength="14" pattern="[(][0-9]{3}[)] [0-9]{3}-[0-9]{4}" required class="input-field ma_kh C Lookup form-control materail-input C ui-autocomplete-input" autocomplete="off">
																	<!--<input value="" pattern="[0-9]" onkeypress="return (event.charCode !=8 && event.charCode ==0 || (event.charCode >= 48 && event.charCode <= 57))" required="" spellcheck="false" type="text" class="input-field ma_kh C Lookup form-control materail-input C ui-autocomplete-input" style="text-transform: uppercase;" maxlength="32" tabindex="96" autocomplete="off">-->																
																</div>
															</div>													
															<div class="form-group">
																<div class="col-xs-24 col-120 text-left">
																	<label class="control-label">Người liên hệ</label>
																</div>
																<div class="col-xs-24 col-fill-120">
																	<input value="" spellcheck="false" type="text" id="inpNguoilh_FCL" class="input-field C Lookup form-control materail-input C" style="text-transform: uppercase;" maxlength="500" tabindex="104">
																</div>		
															</div>
														</div>
														<div class="form-group">
															<div class="col-xs-24 col-120 text-left">
																<label class="control-label">Tên khách hàng</label>
															</div>
															<div class="col-xs-24 col-fill-120">
																<input value="" spellcheck="false" type="text" id="inpTenkh_FCL" class="input-field C Lookup form-control materail-input C" style="text-transform: uppercase;" maxlength="500" tabindex="104">
															</div>													
														</div>
														<div class="form-group">
															<div class="col-xs-24 col-120 text-left">
																<label class="control-label">Tên quốc tế</label>
															</div>
															<div class="col-xs-24 col-fill-120">
																<input value="" spellcheck="false" type="text" id="inpTenqt_FCL" class="input-field C Lookup form-control materail-input C" style="text-transform: uppercase;" maxlength="500" tabindex="104">
															</div>													
														</div>
														<div class="form-group">
															<div class="col-xs-24 col-120 text-left">
																<label class="control-label">Địa chỉ</label>
															</div>
															<div class="col-xs-24 col-fill-120">
																<input value="" spellcheck="false" type="text" id="inpDiachi_FCL" class="input-field C Lookup form-control materail-input C" style="text-transform: uppercase;" maxlength="500" tabindex="104">
															</div>													
														</div>
													</div>
													<div class="form-horizontal" id='Body_Header_FCL'>
													
													</div>
												</div>
												<div class="modal-body-tab">
													<div class="tab-form">
														<ul class="nav nav-tabs col-xs-24" style="margin-top: 10px;">
															<li class="active">
																<a data-toggle="tab" class="li-tab s41_1" href="#s41_1">Chi tiết</a>
															</li>
															<li>
																<ul class="nav nav-tabs col-xs-24 columns-dropdown" id="devel-generate-content-formFCL">
																	<li>
																		<label class="control-label checkboxField">Cước</label>
																		<input id="cheFCL1" type="checkbox" class="col-checkbox" checked="">
																	</li>
																	<li>
																		<label class="control-label checkboxField">Tiền nhập</label>
																		<input id="cheFCL2" type="checkbox" class="col-checkbox" checked="">
																	</li>
																	<li>
																		<label class="control-label checkboxField">Tiền xuất</label>
																		<input id="cheFCL3" type="checkbox" class="col-checkbox" checked="">
																	</li>
																	<li>
																		<label class="control-label checkboxField">Phụ phí</label>
																		<input id="cheFCL4" type="checkbox" class="col-checkbox" checked="">
																	</li>
																</ul>
															</li>
															<li style="display: none;">
																<a data-toggle="tab" class="li-tab s41_2" href="#s41_2">Chi phí khác</a>
															</li>
															<li style="display: none;">
																<a data-toggle="tab" class="li-tab s41_3" href="#s41_3">Cảng chuyển tải</a>
															</li>
															<li style="display: none;">
																<a data-toggle="tab" class="li-tab s41_4" href="#s41_4">Nơi hạ Container</a>
															</li>
															<li style="display: none;"><a data-toggle="tab" class="li-tab s41_5" href="#s41_5">Khác</a></li>
															<li style="display: none;"><a data-toggle="tab" class="li-tab s41_7" href="#s41_7">Đính kèm</a></li>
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
																				<col class="grid-colgroup ma_phi">
																				<col class="grid-colgroup ten_phi">
																				<col class="grid-colgroup loai_phi">
																				<col class="grid-colgroup ma_cong">
																				<col class="grid-colgroup ten_cong" style="width: 0px;display:none;">
																				<col class="grid-colgroup ma_dk_phi" style="width: 0px;display:none;">
																				<col class="grid-colgroup ma_dvt" style="width: 60px;">
																				<col class="grid-colgroup ten_dvt" style="width: 0px;display:none;">
																				<col class="grid-colgroup so_luong" style="width: 70px;">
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
																					<th class="grid-column ma_phi C" style="width: 60px;"><div class="col-header-resize"></div><span>Mã phí</span></th>
																					<th class="grid-column ten_phi C" style="width: 200px;"><div class="col-header-resize"></div><span>Tên phí</span></th>
																					<th class="grid-column ten_phi C" style="width: 120px;"><div class="col-header-resize"></div><span>Loại phí</span></th>
																					<th class="grid-column ma_cong C" style="width: 80px;"><div class="col-header-resize"></div><span>Container</span></th>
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
																		<table id="TABLE_FCL_2" grid-index="1" class="table">
																			<colgroup>
																				<col style="width: auto;">
																				<col class="grid-colgroup id" style="width: 0px;display:none;">
																				<col class="grid-colgroup line" style="width: 0px;display:none;">
																				<col class="grid-colgroup ma_phi" style="width: 60px;">
																				<col class="grid-colgroup ten_phi" style="width: 200px;">
																				<col class="grid-colgroup ma_cong" style="width: 80px;">
																				<col class="grid-colgroup ten_cong" style="width: 0px;display:none;">
																				<col class="grid-colgroup ma_dk_phi" style="width: 0px;display:none;">
																				<col class="grid-colgroup ma_dvt" style="width: 60px;">
																				<col class="grid-colgroup ten_dvt" style="width: 0px;display:none;">
																				<col class="grid-colgroup so_luong" style="width: 70px;">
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
																			<tbody id="BODY_FCL_2" class="data">
																				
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
														<div class="col-xs-24 col-80 dis-none">
															<label class="control-label t_tl_ln">% Lợi nhuận</label>
														</div>
														<div class="col-xs-24 col-60 dis-none">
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
									<div class="modal-footer grab-bot">
										<img id="WAIT_s41" class="dir-icon-loading" style="display:none" src="../Images/ic_loading.gif">
										<button type="submit" data-checkform="true" class="btn btn-primary text-white py-2 px-4" style="margin-right: auto; margin-left: auto;background-color: #d78430 !important; padding: 0 45px; height: 42px !important;" title="Thêm" id="btnLuuFCL">Yêu cầu báo giá</button>
										<!--
										<button type="button" title="" btnid="printForm" class="btn btn-default" tabindex="213">In</button>
										<button type="button" title="" btnid="deleteForm" class="btn btn-default" tabindex="214">Xóa</button>
										<button type="button" title="Sửa (Ctrl + E, Alt + E)" btnid="editForm" class="btn btn-default" tabindex="215">Sửa</button>
										<button type="button" title="Hủy (ESC)" btnid="cancel" class="btn btn-default" tabindex="216">Hủy</button>
										-->
									</div>
								</div>
							</form>
						</div>
					</div>
					
					
					<div id="DIR_TRUCK_Dir" class="dir modal" role="dialog">
						<div class="modal-dialog modal-dialog-lg ui-draggable" role="document">
							<form autocomplete="off" spellcheck="false" class="form-horizontal" id="form_TRUCK1" name="form_TRUCK1">
								<div class="modal-content" id="resize_TRUCK">
									<div class="modal-header ui-draggable-handle grab-zone">
										<button type="button" btnid="cancel" id="btnCancel" onclick='closePopup("DIR_TRUCK_Dir", event)' class="btn-close-form">
											<span class="icon-close-form">✖</span>
										</button>
										<button type="button" btnid="zoom" class="btn-close-form dis-none mobile-hide dis-none">
											<span class="icon-close-form" style="font-size: 20px;">□</span>
										</button>
										<button type="button" btnid="@info" class="btn-close-form dis-none">
											<span class="icon-close-form" style="font-size: 20px;">𝒾</span>
										</button>
										<p class="text-title-form">Quote vận chuyển hàng biển TRUCK</p>
									</div>
									<div class="modal-body" style="min-height: 0px;">
										<div class="form-horizontal">
											<div class="row">				
												<div class="modal-body-header">
													<div class="form-horizontal">
														<div class="modal-left-300">
															<div class="form-group">
																<div class="col-xs-24 col-120 text-left">
																	<label class="control-label">Mã số thuế</label>
																</div>
																<div class="col-xs-24 col-fill-360">
																	<input value="" spellcheck="false" type="text" id="inpMsthue_TRUCK" name="inpMsthue_TRUCK" class="input-field C Lookup form-control materail-input C ui-autocomplete-input valid" style="text-transform: uppercase;" maxlength="500" tabindex="104">
																</div>
																<div class="col-xs-24 col-120">
																	<a href="" onclick='getTax(this, "TRUCK");' id="btnMsthue_TRUCK">(kiểm tra)</a>
																</div>	
															</div>
															<div class="form-group">
																<div class="col-xs-24 col-120 text-left">
																	<label class="control-label">Email</label>
																</div>
																<div class="col-xs-24 col-fill-120">
																	<input id="inpEmail_TRUCK" name="inpEmail_TRUCK" value="" spellcheck="false" type="text" class="input-field ds_cong C Lookup form-control materail-input C" style="text-transform: uppercase;" maxlength="500" tabindex="104">
																</div>
															</div>
														</div>
														<div class="modal-right-300">
															<div class="form-group">
																<div class="col-xs-24 col-120 text-left">
																	<label class="control-label">Số điện thoại (*)</label>
																</div>
																<div class="col-xs-24 col-fill-120">
																	<input id="inpSdt_TRUCK" name="inpSdt_TRUCK" type="tel" placeholder="(555) 555-5555" autocomplete="tel" maxlength="14" pattern="[(][0-9]{3}[)] [0-9]{3}-[0-9]{4}" required class="input-field ma_kh C Lookup form-control materail-input C ui-autocomplete-input" autocomplete="off">
																	<!--<input value="" pattern="[0-9]" onkeypress="return (event.charCode !=8 && event.charCode ==0 || (event.charCode >= 48 && event.charCode <= 57))" required="" spellcheck="false" type="text" class="input-field ma_kh C Lookup form-control materail-input C ui-autocomplete-input" style="text-transform: uppercase;" maxlength="32" tabindex="96" autocomplete="off">-->																
																</div>
															</div>													
															<div class="form-group">
																<div class="col-xs-24 col-120 text-left">
																	<label class="control-label">Người liên hệ</label>
																</div>
																<div class="col-xs-24 col-fill-120">
																	<input value="" spellcheck="false" type="text" id="inpNguoilh_TRUCK" class="input-field C Lookup form-control materail-input C" style="text-transform: uppercase;" maxlength="500" tabindex="104">
																</div>		
															</div>
														</div>
														<div class="form-group">
															<div class="col-xs-24 col-120 text-left">
																<label class="control-label">Tên khách hàng</label>
															</div>
															<div class="col-xs-24 col-fill-120">
																<input value="" spellcheck="false" type="text" id="inpTenkh_TRUCK" class="input-field C Lookup form-control materail-input C" style="text-transform: uppercase;" maxlength="500" tabindex="104">
															</div>													
														</div>
														<div class="form-group">
															<div class="col-xs-24 col-120 text-left">
																<label class="control-label">Tên quốc tế</label>
															</div>
															<div class="col-xs-24 col-fill-120">
																<input value="" spellcheck="false" type="text" id="inpTenqt_TRUCK" class="input-field C Lookup form-control materail-input C" style="text-transform: uppercase;" maxlength="500" tabindex="104">
															</div>													
														</div>
														<div class="form-group">
															<div class="col-xs-24 col-120 text-left">
																<label class="control-label">Địa chỉ</label>
															</div>
															<div class="col-xs-24 col-fill-120">
																<input value="" spellcheck="false" type="text" id="inpDiachi_TRUCK" class="input-field C Lookup form-control materail-input C" style="text-transform: uppercase;" maxlength="500" tabindex="104">
															</div>													
														</div>
													</div>
													<div class="form-horizontal" id='Body_Header_TRUCK'>
													
													</div>
												</div>
												<div class="modal-body-tab">
													<div class="tab-form">
														<ul class="nav nav-tabs col-xs-24" style="margin-top: 10px;">
															<li class="active">
																<a data-toggle="tab" class="li-tab s41_1" href="#s41_1">Chi tiết</a>
															</li>
															<li>
																<ul class="nav nav-tabs col-xs-24 columns-dropdown" id="devel-generate-content-formTRUCK">
																	<li>
																		<label class="control-label checkboxField">Cước</label>
																		<input id="cheTRUCK1" type="checkbox" class="col-checkbox" checked="">
																	</li>
																	<!--
																	<li>
																		<label class="control-label checkboxField">Tiền nhập</label>
																		<input id="cheTRUCK2" type="checkbox" class="col-checkbox" checked="">
																	</li>
																	<li>
																		<label class="control-label checkboxField">Tiền xuất</label>
																		<input id="cheTRUCK3" type="checkbox" class="col-checkbox" checked="">
																	</li>
																	-->
																	<li>
																		<label class="control-label checkboxField">Phụ phí</label>
																		<input id="cheTRUCK4" type="checkbox" class="col-checkbox" checked="">
																	</li>
																</ul>
															</li>
															<li style="display: none;">
																<a data-toggle="tab" class="li-tab s41_2" href="#s41_2">Chi phí khác</a>
															</li>
															<li style="display: none;">
																<a data-toggle="tab" class="li-tab s41_3" href="#s41_3">Cảng chuyển tải</a>
															</li>
															<li style="display: none;">
																<a data-toggle="tab" class="li-tab s41_4" href="#s41_4">Nơi hạ Container</a>
															</li>
															<li style="display: none;"><a data-toggle="tab" class="li-tab s41_5" href="#s41_5">Khác</a></li>
															<li style="display: none;"><a data-toggle="tab" class="li-tab s41_7" href="#s41_7">Đính kèm</a></li>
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
																		<table id="TABLE_TRUCK_1" grid-index="0" class="table">
																			<colgroup>
																				<col style="width: auto;">
																				<col class="grid-colgroup id" style="width: 0px;display:none;">
																				<col class="grid-colgroup line" style="width: 0px;display:none;">
																				<col class="grid-colgroup ma_phi">
																				<col class="grid-colgroup ten_phi">
																				<col class="grid-colgroup loai_phi">
																				<col class="grid-colgroup ma_cong">
																				<col class="grid-colgroup ten_cong" style="width: 0px;display:none;">
																				<col class="grid-colgroup ma_dk_phi" style="width: 0px;display:none;">
																				<col class="grid-colgroup ma_dvt" style="width: 60px;">
																				<col class="grid-colgroup ten_dvt" style="width: 0px;display:none;">
																				<col class="grid-colgroup so_luong" style="width: 70px;">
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
																					<th class="grid-column ma_phi C" style="width: 60px;"><div class="col-header-resize"></div><span>Mã phí</span></th>
																					<th class="grid-column ten_phi C" style="width: 200px;"><div class="col-header-resize"></div><span>Tên phí</span></th>
																					<th class="grid-column ten_phi C" style="width: 120px;"><div class="col-header-resize"></div><span>Loại phí</span></th>
																					<th class="grid-column ma_cong C" style="width: 80px;"><div class="col-header-resize"></div><span>Container</span></th>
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
																			<tbody id="BODY_TRUCK_1" class="data">
																				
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
																		<table id="TABLE_TRUCK_2" grid-index="1" class="table">
																			<colgroup>
																				<col style="width: auto;">
																				<col class="grid-colgroup id" style="width: 0px;display:none;">
																				<col class="grid-colgroup line" style="width: 0px;display:none;">
																				<col class="grid-colgroup ma_phi" style="width: 60px;">
																				<col class="grid-colgroup ten_phi" style="width: 200px;">
																				<col class="grid-colgroup ma_cong" style="width: 80px;">
																				<col class="grid-colgroup ten_cong" style="width: 0px;display:none;">
																				<col class="grid-colgroup ma_dk_phi" style="width: 0px;display:none;">
																				<col class="grid-colgroup ma_dvt" style="width: 60px;">
																				<col class="grid-colgroup ten_dvt" style="width: 0px;display:none;">
																				<col class="grid-colgroup so_luong" style="width: 70px;">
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
																			<tbody id="BODY_TRUCK_2" class="data">
																				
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
															<input value="0.00" id="t_tien_nt2_TRUCK" spellcheck="false" type="text" class="input-field t_tien_nt2 N  txt-right form-control materail-input N" style="font-weight: bold;" disabled="" maxlength="13" tabindex="204">
														</div>
														<div class="col-xs-24 col-100">
															<input value="0" id="t_tien2_TRUCK" spellcheck="false" type="text" class="input-field t_tien2 N  txt-right form-control materail-input N" tabstop="0" style="font-weight: bold;" disabled="" maxlength="13" tabindex="205">
														</div>
														<div class="col-xs-24 col-100">
															<input value="0" id="t_tt_TRUCK" spellcheck="false" type="text" class="input-field t_tt N  txt-right form-control materail-input N" style="font-weight: bold;" disabled="" maxlength="13" tabindex="206">
														</div>
														<div class="col-xs-24 col-80 dis-none">
															<label class="control-label t_tl_ln">% Lợi nhuận</label>
														</div>
														<div class="col-xs-24 col-60 dis-none">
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
									<div class="modal-footer grab-bot">
										<img id="WAIT_s41" class="dir-icon-loading" style="display:none" src="../Images/ic_loading.gif">
										<button type="submit" data-checkform="true" class="btn btn-primary text-white py-2 px-4" style="margin-right: auto; margin-left: auto;background-color: #d78430 !important; padding: 0 45px; height: 42px !important;" title="Thêm" id="btnLuuTRUCK">Yêu cầu báo giá</button>
										<!--
										<button type="button" title="" btnid="printForm" class="btn btn-default" tabindex="213">In</button>
										<button type="button" title="" btnid="deleteForm" class="btn btn-default" tabindex="214">Xóa</button>
										<button type="button" title="Sửa (Ctrl + E, Alt + E)" btnid="editForm" class="btn btn-default" tabindex="215">Sửa</button>
										<button type="button" title="Hủy (ESC)" btnid="cancel" class="btn btn-default" tabindex="216">Hủy</button>
										-->
									</div>
								</div>
							</form>
						</div>
					</div>
					
					
					<!--FCL DIR-->
					<div id="DIR_FCL_Cangdi" class="dir modal" role="dialog" aria-hidden="true">
						<div class="modal-dialog modal-dialog-auto ui-draggable" role="document">
							<form onsubmit="return validateFormCang('container_FCL_Cangdi', 'fq_fromFCL', 'fq_TextfromFCL', 'DIR_FCL_Cangdi', event)" name="container_FCL_Cangdi" class="form-mobile">
								<div class="modal-content dir-child" id="resize_FCL_Cangdi">
									<div class="modal-header ui-draggable-handle grab-zone">
										<button type="button" btnid="cancel" id="btnCancel" onclick='closePopup("DIR_FCL_Cangdi", event)' class="btn-close-form">
											<span class="icon-close-form">✖</span>
										</button>
										<button type="button" btnid="zoom" class="btn-close-form dis-none mobile-hide dis-none">
											<span class="icon-close-form" style="font-size: 20px;">□</span>
										</button>
										<button type="button" btnid="@info" class="btn-close-form dis-none">
											<span class="icon-close-form" style="font-size: 20px;">𝒾</span>
										</button>
										<p class="text-title-form">Danh sách cảng đi</p>
									</div>
									<div class="modal-body" style="min-height: 0px;">
										<div class="modal-body-header">
											<div class="form-horizontal">
												<div class="table-detail">
													<div class="table-scroll-horizontal">
														<input id="search_FCL_Cangdi" autocomplete="off" onkeyup="searchTable(this,'TABLE_FCL_Cangdi1')" type="text" class="input-field ma_kh C Lookup form-control materail-input C ui-autocomplete-input"  placeholder="Search for ......">
														<div class="table-bottom" style="margin-top: 0px !important; height: 300px;">
															<table id="TABLE_FCL_Cangdi0" grid-index="0" class="table-dir table ">
																<colgroup>
																	<col style="width: auto;">
																	<col class="grid-colgroup" style="width: 90px;">
																	<col class="grid-colgroup" style="width: 300px;">
																	<col class="grid-colgroup" style="width: 120px;">
																</colgroup>
																<thead>
																	<tr>
																		<th style="position: relative; z-index: 1;"></th>
																		<th class="grid-column C col-has-focus">
																			<div class="btn-header-options"></div>
																			<div class="col-header-resize"></div>
																			<span>Mã cảng</span>
																		</th>
																		<th class="grid-column C col-has-focus">
																			<div class="btn-header-options"></div>
																			<div class="col-header-resize"></div>
																			<span>Tên cảng</span>
																		</th>
																		<th class="grid-column C col-has-focus">
																			<div class="btn-header-options"></div>
																			<div class="col-header-resize"></div>
																			<span>Tên quốc gia</span>
																		</th>
																	</tr>
																</thead>
																<tbody id="TABLE_FCL_Cangdi1" class="data">
																
																</tbody>
															</table>
														</div>
													</div>
												</div>
											</div>
										</div>
									</div>
									<div class="modal-footer grab-bot">
										<img id="WAIT_s41" class="dir-icon-loading" style="display:none" src="../Images/ic_loading.gif">
										<button type="submit" data-checkform="true" class="btn btn-default text-white py-2 px-4 dis-none" style="margin-right: auto; margin-left: auto; padding: 0 45px; height: 42px !important;" title="Nhận" id="">Nhận</button>
									</div>
								</div>
							</form>
						</div>
					</div>
					
					
					<div id="DIR_TRUCK_Cangdi" class="dir modal" role="dialog" aria-hidden="true">
						<div class="modal-dialog modal-dialog-auto ui-draggable" role="document">
							<form onsubmit="return validateFormCang('container_TRUCK_Cangdi', 'fq_fromTRUCK', 'fq_TextfromTRUCK', 'DIR_TRUCK_Cangdi', event)" name="container_TRUCK_Cangdi" class="form-mobile">
								<div class="modal-content dir-child" id="resize_TRUCK_Cangdi">
									<div class="modal-header ui-draggable-handle grab-zone">
										<button type="button" btnid="cancel" id="btnCancel" onclick='closePopup("DIR_TRUCK_Cangdi", event)' class="btn-close-form">
											<span class="icon-close-form">✖</span>
										</button>
										<button type="button" btnid="zoom" class="btn-close-form dis-none mobile-hide dis-none">
											<span class="icon-close-form" style="font-size: 20px;">□</span>
										</button>
										<button type="button" btnid="@info" class="btn-close-form dis-none">
											<span class="icon-close-form" style="font-size: 20px;">𝒾</span>
										</button>
										<p class="text-title-form">Danh sách cảng đi</p>
									</div>
									<div class="modal-body" style="min-height: 0px;">
										<div class="modal-body-header">
											<div class="form-horizontal">
												<div class="table-detail">
													<div class="table-scroll-horizontal">
														<input id="search_TRUCK_Cangdi" autocomplete="off" onkeyup="searchTable(this,'TABLE_TRUCK_Cangdi1')" type="text" class="input-field ma_kh C Lookup form-control materail-input C ui-autocomplete-input"  placeholder="Search for ......">
														<div class="table-bottom" style="margin-top: 0px !important; height: 300px;">
															<table id="TABLE_TRUCK_Cangdi0" grid-index="0" class="table-dir table ">
																<colgroup>
																	<col style="width: auto;">
																	<col class="grid-colgroup" style="width: 90px;">
																	<col class="grid-colgroup" style="width: 300px;">
																	<col class="grid-colgroup" style="width: 120px;">
																</colgroup>
																<thead>
																	<tr>
																		<th style="position: relative; z-index: 1;"></th>
																		<th class="grid-column C col-has-focus">
																			<div class="btn-header-options"></div>
																			<div class="col-header-resize"></div>
																			<span>Mã cảng</span>
																		</th>
																		<th class="grid-column C col-has-focus">
																			<div class="btn-header-options"></div>
																			<div class="col-header-resize"></div>
																			<span>Tên cảng</span>
																		</th>
																		<th class="grid-column C col-has-focus">
																			<div class="btn-header-options"></div>
																			<div class="col-header-resize"></div>
																			<span>Tên quốc gia</span>
																		</th>
																	</tr>
																</thead>
																<tbody id="TABLE_TRUCK_Cangdi1" class="data">
																
																</tbody>
															</table>
														</div>
													</div>
												</div>
											</div>
										</div>
									</div>
									<div class="modal-footer grab-bot">
										<img id="WAIT_s41" class="dir-icon-loading" style="display:none" src="../Images/ic_loading.gif">
										<button type="submit" data-checkform="true" class="btn btn-default text-white py-2 px-4 dis-none" style="margin-right: auto; margin-left: auto; padding: 0 45px; height: 42px !important;" title="Nhận" id="">Nhận</button>
									</div>
								</div>
							</form>
						</div>
					</div>
					
					
					<div id="DIR_FCL_Cangden" class="dir modal" role="dialog" aria-hidden="true">
						<div class="modal-dialog modal-dialog-auto ui-draggable" role="document">
							<form onsubmit="return validateFormCang('container_FCL_Cangden', 'fq_toFCL', 'fq_TexttoFCL', 'DIR_FCL_Cangden', event)" name="container_FCL_Cangden" class="form-mobile">
								<div class="modal-content dir-child" id="resize_FCL_Cangden">
									<div class="modal-header ui-draggable-handle grab-zone">
										<button type="button" btnid="cancel" id="btnCancel" onclick='closePopup("DIR_FCL_Cangden", event)' class="btn-close-form">
											<span class="icon-close-form">✖</span>
										</button>
										<button type="button" btnid="zoom" class="btn-close-form dis-none mobile-hide dis-none">
											<span class="icon-close-form" style="font-size: 20px;">□</span>
										</button>
										<button type="button" btnid="@info" class="btn-close-form dis-none">
											<span class="icon-close-form" style="font-size: 20px;">𝒾</span>
										</button>
										<p class="text-title-form">Danh sách cảng đến</p>
									</div>
									<div class="modal-body" style="min-height: 0px;">
										<div class="modal-body-header">
											<div class="form-horizontal">
												<div class="table-detail">
													<div class="table-scroll-horizontal">
														<input id="search_FCL_Cangden" onkeyup="searchTable(this,'TABLE_FCL_Cangden1')" type="text" class="input-field ma_kh C Lookup form-control materail-input C ui-autocomplete-input"  placeholder="Search for ......">
														<div class="table-bottom" style="margin-top: 0px !important; height: 300px;">
															<table id="TABLE_FCL_Cangden0" grid-index="0" class="table-dir table">
																<colgroup>
																	<col style="width: auto;">
																	<col class="grid-colgroup" style="width: 90px;">
																	<col class="grid-colgroup" style="width: 300px;">
																	<col class="grid-colgroup" style="width: 120px;">
																</colgroup>
																<thead>
																	<tr>
																		<th style="position: relative; z-index: 1;"></th>
																		<th class="grid-column C col-has-focus">
																			<div class="btn-header-options"></div>
																			<div class="col-header-resize"></div>
																			<span>Mã cảng</span>
																		</th>
																		<th class="grid-column C col-has-focus">
																			<div class="btn-header-options"></div>
																			<div class="col-header-resize"></div>
																			<span>Tên cảng</span>
																		</th>
																		<th class="grid-column C col-has-focus">
																			<div class="btn-header-options"></div>
																			<div class="col-header-resize"></div>
																			<span>Tên quốc gia</span>
																		</th>
																	</tr>
																</thead>
																<tbody id="TABLE_FCL_Cangden1" class="data">
																
																</tbody>
															</table>
														</div>
													</div>
												</div>
											</div>
										</div>
									</div>
									<div class="modal-footer grab-bot">
										<img id="WAIT_s41" class="dir-icon-loading" style="display:none" src="../Images/ic_loading.gif">
										<button type="submit" data-checkform="true" class="btn btn-default text-white py-2 px-4 dis-none" style="margin-right: auto; margin-left: auto; padding: 0 45px; height: 42px !important;" title="Nhận" id="">Nhận</button>
									</div>
								</div>
							</form>
						</div>
					</div>


					<div id="DIR_TRUCK_Cangden" class="dir modal" role="dialog" aria-hidden="true">
						<div class="modal-dialog modal-dialog-auto ui-draggable" role="document">
							<form onsubmit="return validateFormCang('container_TRUCK_Cangden', 'fq_toTRUCK', 'fq_TexttoTRUCK', 'DIR_TRUCK_Cangden', event)" name="container_TRUCK_Cangden" class="form-mobile">
								<div class="modal-content dir-child" id="resize_TRUCK_Cangden">
									<div class="modal-header ui-draggable-handle grab-zone">
										<button type="button" btnid="cancel" id="btnCancel" onclick='closePopup("DIR_TRUCK_Cangden", event)' class="btn-close-form">
											<span class="icon-close-form">✖</span>
										</button>
										<button type="button" btnid="zoom" class="btn-close-form dis-none mobile-hide dis-none">
											<span class="icon-close-form" style="font-size: 20px;">□</span>
										</button>
										<button type="button" btnid="@info" class="btn-close-form dis-none">
											<span class="icon-close-form" style="font-size: 20px;">𝒾</span>
										</button>
										<p class="text-title-form">Danh sách cảng đến</p>
									</div>
									<div class="modal-body" style="min-height: 0px;">
										<div class="modal-body-header">
											<div class="form-horizontal">
												<div class="table-detail">
													<div class="table-scroll-horizontal">
														<input id="search_TRUCK_Cangden" onkeyup="searchTable(this,'TABLE_TRUCK_Cangden1')" type="text" class="input-field ma_kh C Lookup form-control materail-input C ui-autocomplete-input"  placeholder="Search for ......">
														<div class="table-bottom" style="margin-top: 0px !important; height: 300px;">
															<table id="TABLE_TRUCK_Cangden0" grid-index="0" class="table-dir table">
																<colgroup>
																	<col style="width: auto;">
																	<col class="grid-colgroup" style="width: 90px;">
																	<col class="grid-colgroup" style="width: 300px;">
																	<col class="grid-colgroup" style="width: 120px;">
																</colgroup>
																<thead>
																	<tr>
																		<th style="position: relative; z-index: 1;"></th>
																		<th class="grid-column C col-has-focus">
																			<div class="btn-header-options"></div>
																			<div class="col-header-resize"></div>
																			<span>Mã cảng</span>
																		</th>
																		<th class="grid-column C col-has-focus">
																			<div class="btn-header-options"></div>
																			<div class="col-header-resize"></div>
																			<span>Tên cảng</span>
																		</th>
																		<th class="grid-column C col-has-focus">
																			<div class="btn-header-options"></div>
																			<div class="col-header-resize"></div>
																			<span>Tên quốc gia</span>
																		</th>
																	</tr>
																</thead>
																<tbody id="TABLE_TRUCK_Cangden1" class="data">
																
																</tbody>
															</table>
														</div>
													</div>
												</div>
											</div>
										</div>
									</div>
									<div class="modal-footer grab-bot">
										<img id="WAIT_s41" class="dir-icon-loading" style="display:none" src="../Images/ic_loading.gif">
										<button type="submit" data-checkform="true" class="btn btn-default text-white py-2 px-4 dis-none" style="margin-right: auto; margin-left: auto; padding: 0 45px; height: 42px !important;" title="Nhận" id="">Nhận</button>
									</div>
								</div>
							</form>
						</div>
					</div>


					<div id="DIR_FCL_Cong" class="dir modal" role="dialog" aria-hidden="true">
						<div class="modal-dialog modal-dialog-auto ui-draggable" role="document">
							<form onsubmit="return validateFormCong('container_FCL_Cong', 'content-cong', 'DIR_FCL_Cong', event, 'countries')" name="container_FCL_Cong" class="form-mobile">
								<div class="modal-content dir-child" id="resize_FCL_Cong">
									<div class="modal-header ui-draggable-handle grab-zone">
										<button type="button" btnid="cancel" id="btnCancel" onclick='closePopup("DIR_FCL_Cong", event)' class="btn-close-form">
											<span class="icon-close-form">✖</span>
										</button>
										<button type="button" btnid="zoom" class="btn-close-form dis-none mobile-hide dis-none">
											<span class="icon-close-form" style="font-size: 20px;">□</span>
										</button>
										<button type="button" btnid="@info" class="btn-close-form dis-none">
											<span class="icon-close-form" style="font-size: 20px;">𝒾</span>
										</button>
										<p class="text-title-form">Danh sách công</p>
									</div>
									<div class="modal-body" style="min-height: 0px;">
										<div class="modal-body-header">
											<div class="form-horizontal">
												<div class="form-group">
													<div class="col-xs-24 col-fill-140">
														<input id="search_FCL_Cong" onkeyup="searchTable(this,'TABLE_FCL_Cong1')" type="text" class="input-field ma_kh C Lookup form-control materail-input C ui-autocomplete-input"  placeholder="Search for ......">
													</div>
													<div class="col-xs-24 col-60">
														<button type="button" class="btn-sm btn-default" id="selectAll" style="width: 100%; color: green;"> All </button>
													</div>
													<div class="col-xs-24 col-80">
														<button type="button" class="btn-sm btn-default" id="unselectAll" style="width: 100%; color: red;"> Remove </button>
													</div>
												</div>
												<div class="table-detail">
													<div class="table-scroll-horizontal">
														<div class="table-bottom" style="margin-top: 0px !important; height: 300px;">												
															<table id="TABLE_FCL_Cong0" grid-index="0" class="table-dir table">
																<colgroup>
																	<col style="width: auto;">
																	<col class="grid-colgroup" style="width: 90px;">
																	<col class="grid-colgroup" style="width: 300px;">
																</colgroup>
																<thead>
																	<tr>
																		<th style="position: relative; z-index: 1;"></th>
																		<th class="grid-column C col-has-focus">
																			<div class="btn-header-options"></div>
																			<div class="col-header-resize"></div>
																			<span>Mã công</span>
																		</th>
																		<th class="grid-column C col-has-focus">
																			<div class="btn-header-options"></div>
																			<div class="col-header-resize"></div>
																			<span>Tên công</span>
																		</th>
																	</tr>
																</thead>
																<tbody id="TABLE_FCL_Cong1" class="data">
																
																</tbody>
															</table>
														</div>
													</div>
												</div>
											</div>
										</div>
									</div>
									<div class="modal-footer grab-bot">
										<img id="WAIT_s41" class="dir-icon-loading" style="display:none" src="../Images/ic_loading.gif">
										<button type="submit" data-checkform="true" class="btn btn-default text-white py-2 px-4" style="margin-right: auto; margin-left: auto; padding: 0 45px; height: 42px !important;" title="Nhận" id="">Nhận</button>
									</div>
								</div>
							</form>
						</div>
					</div>
					

					<div id="DIR_TRUCK_Cong" class="dir modal" role="dialog" aria-hidden="true">
						<div class="modal-dialog modal-dialog-auto ui-draggable" role="document">
							<form onsubmit="return validateFormCong('container_TRUCK_Cong', 'content-cong2', 'DIR_TRUCK_Cong', event)" name="container_TRUCK_Cong" class="form-mobile">
								<div class="modal-content dir-child" id="resize_TRUCK_Cong">
									<div class="modal-header ui-draggable-handle grab-zone">
										<button type="button" btnid="cancel" id="btnCancel" onclick='closePopup("DIR_TRUCK_Cong", event)' class="btn-close-form">
											<span class="icon-close-form">✖</span>
										</button>
										<button type="button" btnid="zoom" class="btn-close-form dis-none mobile-hide dis-none">
											<span class="icon-close-form" style="font-size: 20px;">□</span>
										</button>
										<button type="button" btnid="@info" class="btn-close-form dis-none">
											<span class="icon-close-form" style="font-size: 20px;">𝒾</span>
										</button>
										<p class="text-title-form">Danh sách công</p>
									</div>
									<div class="modal-body" style="min-height: 0px;">
										<div class="modal-body-header">
											<div class="form-horizontal">
												<div class="form-group">
													<div class="col-xs-24 col-fill-140">
														<input id="search_TRUCK_Cong" onkeyup="searchTable(this,'TABLE_TRUCK_Cong1')" type="text" class="input-field ma_kh C Lookup form-control materail-input C ui-autocomplete-input"  placeholder="Search for ......">
													</div>
													<div class="col-xs-24 col-60">
														<button type="button" class="btn-sm btn-default" id="selectAll" style="width: 100%; color: green;"> All </button>
													</div>
													<div class="col-xs-24 col-80">
														<button type="button" class="btn-sm btn-default" id="unselectAll" style="width: 100%; color: red;"> Remove </button>
													</div>
												</div>
												<div class="table-detail">
													<div class="table-scroll-horizontal">
														<div class="table-bottom" style="margin-top: 0px !important; height: 300px;">												
															<table id="TABLE_TRUCK_Cong0" grid-index="0" class="table-dir table">
																<colgroup>
																	<col style="width: auto;">
																	<col class="grid-colgroup" style="width: 90px;">
																	<col class="grid-colgroup" style="width: 300px;">
																</colgroup>
																<thead>
																	<tr>
																		<th style="position: relative; z-index: 1;"></th>
																		<th class="grid-column C col-has-focus">
																			<div class="btn-header-options"></div>
																			<div class="col-header-resize"></div>
																			<span>Mã công</span>
																		</th>
																		<th class="grid-column C col-has-focus">
																			<div class="btn-header-options"></div>
																			<div class="col-header-resize"></div>
																			<span>Tên công</span>
																		</th>
																	</tr>
																</thead>
																<tbody id="TABLE_TRUCK_Cong1" class="data">
																
																</tbody>
															</table>
														</div>
													</div>
												</div>
											</div>
										</div>
									</div>
									<div class="modal-footer grab-bot">
										<img id="WAIT_s41" class="dir-icon-loading" style="display:none" src="../Images/ic_loading.gif">
										<button type="submit" data-checkform="true" class="btn btn-default text-white py-2 px-4" style="margin-right: auto; margin-left: auto; padding: 0 45px; height: 42px !important;" title="Nhận" id="">Nhận</button>
									</div>
								</div>
							</form>
						</div>
					</div>


					<div id="DIR_FCL_Khachhang" class="dir modal" role="dialog" style="z-index: 9999;">
						<div class="modal-dialog modal-dialog-auto ui-draggable" role="document">
							<form onsubmit="return validateFormCang('container_FCL_Khachhang', 'fq_fromFCL', 'fq_TextfromFCL', 'DIR_FCL_Khachhang', event)" name="container_FCL_Khachhang" class="form-mobile">
								<div class="modal-content dir-child" id="resize_FCL_Khachhang">
									<div class="modal-header ui-draggable-handle grab-zone">
										<button type="button" btnid="cancel" id="btnCancel" onclick='closePopup("DIR_FCL_Khachhang", event)' class="btn-close-form">
											<span class="icon-close-form">✖</span>
										</button>
										<button type="button" btnid="zoom" class="btn-close-form dis-none mobile-hide dis-none">
											<span class="icon-close-form" style="font-size: 20px;">□</span>
										</button>
										<button type="button" btnid="@info" class="btn-close-form dis-none">
											<span class="icon-close-form" style="font-size: 20px;">𝒾</span>
										</button>
										<p class="text-title-form">Danh sách khách hàng</p>
									</div>
									<div class="modal-body" style="min-height: 0px;">
										<div id="overlay-BaogiaFCL" class="css-overlay">
											<div style="background: rgba(0,0,0,0); margin: auto; width: auto; height: 100%;">
												<div class="cv-spinner">
													<span class="spinner"></span>
												</div>
											</div>
										</div>

										<div class="modal-body-header">
											<div class="form-horizontal">
												<div class="table-detail">
													<div class="table-scroll-horizontal" id="tableKH_FCL">
														<!--<input id="search_FCL_Khachhang" autocomplete="off" onkeyup="searchTable(this,'TABLE_FCL_Khachhang1')" type="text" class="input-field ma_kh C Lookup form-control materail-input C ui-autocomplete-input"  placeholder="Search for ......">-->
														<!--
														<div class="form-group">
															<div class="table-footer form-group">
																<div class="table-filter col-xs-24 col-360">
																	<input class="search input-field ma_kh C Lookup form-control materail-input C ui-autocomplete-input search" placeholder="Search ">
																</div>
																<div class="table-pagination col-xs-24 col-fill-360 text-right">
																	<button type="button" class="btn-tablepage jTablePagePrev">&laquo;</button>
																	<ul class="pagination"></ul>
																	<button type="button" class="btn-tablepage jTablePageNext">&raquo;</button>
																</div>
															</div>
														</div>
														-->
														<div class="table-bottom" style="margin-top: 0px !important; height: 300px;">
															<!--
															<table id="TABLE_FCL_Khachhang0" data-currentpage="1" grid-index="0" class="table-dir table">
																<colgroup>
																	<col style="width: auto;">
																	<col class="grid-colgroup" style="width: 90px;">
																	<col class="grid-colgroup" style="width: 300px;">
																	<col class="grid-colgroup" style="width: 300px;">
																	<col class="grid-colgroup" style="width: 300px;">
																</colgroup>
																<thead>
																	<tr>
																		<th style="position: relative; z-index: 1;">
																			<button type="button" class="sort" data-sort="sortID">
																				#<i class="caret"></i>
																			</button></th>
																		<th class="grid-column C col-has-focus">
																			<div class="btn-header-options"></div>
																			<div class="col-header-resize"></div>
																			<button type="button" class="sort" data-sort="sortCode">
																				<span>Mã khách hàng</span>
																				<i class="caret"></i>
																			</button>
																		</th>
																		<th class="grid-column C col-has-focus">
																			<div class="btn-header-options"></div>
																			<div class="col-header-resize"></div>
																			<button type="button" class="sort text-right" data-sort="sortName1">
																				<span>Tên khách hàng</span>
																				<i class="caret"></i>
																			</button>												
																		</th>
																		<th class="grid-column C col-has-focus">
																			<div class="btn-header-options"></div>
																			<div class="col-header-resize"></div>
																			<button type="button" class="sort text-right" data-sort="sortName2">
																				<span>Tên khác</span>
																				<i class="caret"></i>
																			</button>																			
																		</th>
																		<th class="grid-column C col-has-focus">
																			<div class="btn-header-options"></div>
																			<div class="col-header-resize"></div>
																			<button type="button" class="sort text-right" data-sort="sortAddress">
																				<span>Địa chỉ</span>
																				<i class="caret"></i>
																			</button>																	
																		</th>
																	</tr>
																</thead>
																<tbody id="TABLE_FCL_Khachhang1" class="list">															
																</tbody>															
															</table>
															-->
															
															<table id="TABLE_FCL_Khachhang0" class="table table-striped data-table" style="max-width: 800px;">
																<thead>
																	<tr>
																		<th>#</th>
																		<th>Mã khách hàng</th>
																		<th>Tên khách hàng</th>
																		<th>Tên khác</th>																
																		<th>Địa chỉ</th>
																	</tr>
																</thead>
															</table>													
														</div>
													</div>
												</div>
											</div>
										</div>
									</div>
									<div class="modal-footer grab-bot">
										<img id="WAIT_s41" class="dir-icon-loading" style="display:none" src="../Images/ic_loading.gif">
										<button type="submit" data-checkform="true" class="btn btn-default text-white py-2 px-4 dis-none" style="margin-right: auto; margin-left: auto; padding: 0 45px; height: 42px !important;" title="Nhận" id="">Nhận</button>
									</div>
								</div>
							</form>
						</div>
					</div>
					
					
					<div id="DIR_TRUCK_Khachhang" class="dir modal" role="dialog" style="z-index: 9999;">
						<div class="modal-dialog modal-dialog-auto ui-draggable" role="document">
							<form onsubmit="return validateFormCang('container_TRUCK_Khachhang', 'fq_fromTRUCK', 'fq_TextfromTRUCK', 'DIR_TRUCK_Khachhang', event)" name="container_TRUCK_Khachhang" class="form-mobile">
								<div class="modal-content dir-child" id="resize_TRUCK_Khachhang">
									<div class="modal-header ui-draggable-handle grab-zone">
										<button type="button" btnid="cancel" id="btnCancel" onclick='closePopup("DIR_TRUCK_Khachhang", event)' class="btn-close-form">
											<span class="icon-close-form">✖</span>
										</button>
										<button type="button" btnid="zoom" class="btn-close-form dis-none mobile-hide dis-none">
											<span class="icon-close-form" style="font-size: 20px;">□</span>
										</button>
										<button type="button" btnid="@info" class="btn-close-form dis-none">
											<span class="icon-close-form" style="font-size: 20px;">𝒾</span>
										</button>
										<p class="text-title-form">Danh sách khách hàng</p>
									</div>
									<div class="modal-body" style="min-height: 0px;">
										<div id="overlay-BaogiaTRUCK" class="css-overlay">
											<div style="background: rgba(0,0,0,0); margin: auto; width: auto; height: 100%;">
												<div class="cv-spinner">
													<span class="spinner"></span>
												</div>
											</div>
										</div>

										<div class="modal-body-header">
											<div class="form-horizontal">
												<div class="table-detail">
													<div class="table-scroll-horizontal" id="tableKH_TRUCK">
														<!--<input id="search_TRUCK_Khachhang" autocomplete="off" onkeyup="searchTable(this,'TABLE_TRUCK_Khachhang1')" type="text" class="input-field ma_kh C Lookup form-control materail-input C ui-autocomplete-input"  placeholder="Search for ......">-->
														<!--
														<div class="form-group">
															<div class="table-footer form-group">
																<div class="table-filter col-xs-24 col-360">
																	<input class="search input-field ma_kh C Lookup form-control materail-input C ui-autocomplete-input search" placeholder="Search ">
																</div>
																<div class="table-pagination col-xs-24 col-fill-360 text-right">
																	<button type="button" class="btn-tablepage jTablePagePrev">&laquo;</button>
																	<ul class="pagination"></ul>
																	<button type="button" class="btn-tablepage jTablePageNext">&raquo;</button>
																</div>
															</div>
														</div>
														-->
														<div class="table-bottom" style="margin-top: 0px !important; height: 300px;">
															<!--
															<table id="TABLE_TRUCK_Khachhang0" data-currentpage="1" grid-index="0" class="table-dir table">
																<colgroup>
																	<col style="width: auto;">
																	<col class="grid-colgroup" style="width: 90px;">
																	<col class="grid-colgroup" style="width: 300px;">
																	<col class="grid-colgroup" style="width: 300px;">
																	<col class="grid-colgroup" style="width: 300px;">
																</colgroup>
																<thead>
																	<tr>
																		<th style="position: relative; z-index: 1;">
																			<button type="button" class="sort" data-sort="sortID">
																				#<i class="caret"></i>
																			</button></th>
																		<th class="grid-column C col-has-focus">
																			<div class="btn-header-options"></div>
																			<div class="col-header-resize"></div>
																			<button type="button" class="sort" data-sort="sortCode">
																				<span>Mã khách hàng</span>
																				<i class="caret"></i>
																			</button>
																		</th>
																		<th class="grid-column C col-has-focus">
																			<div class="btn-header-options"></div>
																			<div class="col-header-resize"></div>
																			<button type="button" class="sort text-right" data-sort="sortName1">
																				<span>Tên khách hàng</span>
																				<i class="caret"></i>
																			</button>												
																		</th>
																		<th class="grid-column C col-has-focus">
																			<div class="btn-header-options"></div>
																			<div class="col-header-resize"></div>
																			<button type="button" class="sort text-right" data-sort="sortName2">
																				<span>Tên khác</span>
																				<i class="caret"></i>
																			</button>																			
																		</th>
																		<th class="grid-column C col-has-focus">
																			<div class="btn-header-options"></div>
																			<div class="col-header-resize"></div>
																			<button type="button" class="sort text-right" data-sort="sortAddress">
																				<span>Địa chỉ</span>
																				<i class="caret"></i>
																			</button>																	
																		</th>
																	</tr>
																</thead>
																<tbody id="TABLE_TRUCK_Khachhang1" class="list">															
																</tbody>															
															</table>
															-->
															
															<table id="TABLE_TRUCK_Khachhang0" class="table table-striped data-table" style="max-width: 800px;">
																<thead>
																	<tr>
																		<th>#</th>
																		<th>Mã khách hàng</th>
																		<th>Tên khách hàng</th>
																		<th>Tên khác</th>																
																		<th>Địa chỉ</th>
																	</tr>
																</thead>
															</table>													
														</div>
													</div>
												</div>
											</div>
										</div>
									</div>
									<div class="modal-footer grab-bot">
										<img id="WAIT_s41" class="dir-icon-loading" style="display:none" src="../Images/ic_loading.gif">
										<button type="submit" data-checkform="true" class="btn btn-default text-white py-2 px-4 dis-none" style="margin-right: auto; margin-left: auto; padding: 0 45px; height: 42px !important;" title="Nhận" id="">Nhận</button>
									</div>
								</div>
							</form>
						</div>
					</div>
					
					
					<div id="DIR_LCL_Khachhang" class="dir modal" role="dialog" style="z-index: 9999;">
						<div class="modal-dialog modal-dialog-auto ui-draggable" role="document">
							<form onsubmit="return validateFormCang('container_LCL_Khachhang', 'fq_fromLCL', 'fq_TextfromLCL', 'DIR_LCL_Khachhang', event)" name="container_LCL_Khachhang" class="form-mobile">
								<div class="modal-content dir-child" id="resize_LCL_Khachhang">
									<div class="modal-header ui-draggable-handle grab-zone">
										<button type="button" btnid="cancel" id="btnCancel" onclick='closePopup("DIR_LCL_Khachhang", event)' class="btn-close-form">
											<span class="icon-close-form">✖</span>
										</button>
										<button type="button" btnid="zoom" class="btn-close-form dis-none mobile-hide dis-none">
											<span class="icon-close-form" style="font-size: 20px;">□</span>
										</button>
										<button type="button" btnid="@info" class="btn-close-form dis-none">
											<span class="icon-close-form" style="font-size: 20px;">𝒾</span>
										</button>
										<p class="text-title-form">Danh sách khách hàng</p>
									</div>
									<div class="modal-body" style="min-height: 0px;">
										<div id="overlay-BaogiaLCL" class="css-overlay">
											<div style="background: rgba(0,0,0,0); margin: auto; width: auto; height: 100%;">
												<div class="cv-spinner">
													<span class="spinner"></span>
												</div>
											</div>
										</div>
										<div class="modal-body-header">
											<div class="form-horizontal">
												<div class="table-detail">
													<div class="table-scroll-horizontal" id="tableKH_LCL">
														<div class="table-bottom" style="margin-top: 0px !important; height: 300px;">												
															<table id="TABLE_LCL_Khachhang0" class="table table-striped data-table" style="max-width: 800px;">
																<thead>
																	<tr>
																		<th>#</th>
																		<th>Mã khách hàng</th>
																		<th>Tên khách hàng</th>
																		<th>Tên khác</th>																
																		<th>Địa chỉ</th>
																	</tr>
																</thead>
															</table>													
														</div>
													</div>
												</div>
											</div>
										</div>
									</div>
									<div class="modal-footer grab-bot">
										<img id="WAIT_s41" class="dir-icon-loading" style="display:none" src="../Images/ic_loading.gif">
										<button type="submit" data-checkform="true" class="btn btn-default text-white py-2 px-4 dis-none" style="margin-right: auto; margin-left: auto; padding: 0 45px; height: 42px !important;" title="Nhận" id="">Nhận</button>
									</div>
								</div>
							</form>
						</div>
					</div>
								
					
					<div id="DIR_AIR_Khachhang" class="dir modal" role="dialog" style="z-index: 9999;">
						<div class="modal-dialog modal-dialog-auto ui-draggable" role="document">
							<form onsubmit="return validateFormCang('container_AIR_Khachhang', 'fq_fromAIR', 'fq_TextfromAIR', 'DIR_AIR_Khachhang', event)" name="container_AIR_Khachhang" class="form-mobile">
								<div class="modal-content dir-child" id="resize_AIR_Khachhang">
									<div class="modal-header ui-draggable-handle grab-zone">
										<button type="button" btnid="cancel" id="btnCancel" onclick='closePopup("DIR_AIR_Khachhang", event)' class="btn-close-form">
											<span class="icon-close-form">✖</span>
										</button>
										<button type="button" btnid="zoom" class="btn-close-form dis-none mobile-hide dis-none">
											<span class="icon-close-form" style="font-size: 20px;">□</span>
										</button>
										<button type="button" btnid="@info" class="btn-close-form dis-none">
											<span class="icon-close-form" style="font-size: 20px;">𝒾</span>
										</button>
										<p class="text-title-form">Danh sách khách hàng</p>
									</div>
									<div class="modal-body" style="min-height: 0px;">
										<div id="overlay-BaogiaAIR" class="css-overlay">
											<div style="background: rgba(0,0,0,0); margin: auto; width: auto; height: 100%;">
												<div class="cv-spinner">
													<span class="spinner"></span>
												</div>
											</div>
										</div>
										<div class="modal-body-header">
											<div class="form-horizontal">
												<div class="table-detail">
													<div class="table-scroll-horizontal" id="tableKH_AIR">
														<div class="table-bottom" style="margin-top: 0px !important; height: 300px;">												
															<table id="TABLE_AIR_Khachhang0" class="table table-striped data-table" style="max-width: 800px;">
																<thead>
																	<tr>
																		<th>#</th>
																		<th>Mã khách hàng</th>
																		<th>Tên khách hàng</th>
																		<th>Tên khác</th>																
																		<th>Địa chỉ</th>
																	</tr>
																</thead>
															</table>													
														</div>
													</div>
												</div>
											</div>
										</div>
									</div>
									<div class="modal-footer grab-bot">
										<img id="WAIT_s41" class="dir-icon-loading" style="display:none" src="../Images/ic_loading.gif">
										<button type="submit" data-checkform="true" class="btn btn-default text-white py-2 px-4 dis-none" style="margin-right: auto; margin-left: auto; padding: 0 45px; height: 42px !important;" title="Nhận" id="">Nhận</button>
									</div>
								</div>
							</form>
						</div>
					</div>
							
					
					<div id="DIR_LCL_Kien" class="dir modal" role="dialog" style="z-index: 9999;">
						<div class="modal-dialog modal-dialog-auto ui-draggable" role="document">
							<form onsubmit="return validateFormCang('container_LCL_Kien', 'fq_fromLCL', 'fq_TextfromLCL', 'DIR_LCL_Kien', event)" name="container_LCL_Kien" class="form-mobile">
								<div class="modal-content dir-child" id="resize_LCL_Kien">
									<div class="modal-header ui-draggable-handle grab-zone">
										<button type="button" btnid="cancel" id="btnCancel" onclick='closePopup("DIR_LCL_Kien", event)' class="btn-close-form">
											<span class="icon-close-form">✖</span>
										</button>
										<button type="button" btnid="zoom" class="btn-close-form dis-none mobile-hide dis-none">
											<span class="icon-close-form" style="font-size: 20px;">□</span>
										</button>
										<button type="button" btnid="@info" class="btn-close-form dis-none">
											<span class="icon-close-form" style="font-size: 20px;">𝒾</span>
										</button>
										<p class="text-title-form">Danh sách kiện</p>
									</div>
									<div class="modal-body" style="min-height: 0px;">
										<div id="overlay-KienLCL" class="css-overlay">
											<div style="background: rgba(0,0,0,0); margin: auto; width: auto; height: 100%;">
												<div class="cv-spinner">
													<span class="spinner"></span>
												</div>
											</div>
										</div>

										<div class="modal-body-header">
											<div class="form-horizontal">
												<div class="table-detail">
													<div class="table-scroll-horizontal" id="tableKien_LCL">
														<div class="table-bottom" style="margin-top: 0px !important; height: 300px;">
															<table id="TABLE_LCL_Kien0" class="table table-striped data-table" style="max-width: 800px;">
																<thead>
																	<tr>
																		<th>#</th>
																		<th>Mã kiện</th>
																		<th>Tên kiện</th>
																		<th>Tên kiện 2</th>
																	</tr>
																</thead>
															</table>													
														</div>
													</div>
												</div>
											</div>
										</div>
									</div>
									<div class="modal-footer grab-bot">
										<img id="WAIT_s41" class="dir-icon-loading" style="display:none" src="../Images/ic_loading.gif">
										<button type="submit" data-checkform="true" class="btn btn-default text-white py-2 px-4 dis-none" style="margin-right: auto; margin-left: auto; padding: 0 45px; height: 42px !important;" title="Nhận" id="">Nhận</button>
									</div>
								</div>
							</form>
						</div>
					</div>
							
					
					<div id="DIR_AIR_Kien" class="dir modal" role="dialog" style="z-index: 9999;">
						<div class="modal-dialog modal-dialog-auto ui-draggable" role="document">
							<form onsubmit="return validateFormCang('container_AIR_Kien', 'fq_fromAIR', 'fq_TextfromAIR', 'DIR_AIR_Kien', event)" name="container_AIR_Kien" class="form-mobile">
								<div class="modal-content dir-child" id="resize_AIR_Kien">
									<div class="modal-header ui-draggable-handle grab-zone">
										<button type="button" btnid="cancel" id="btnCancel" onclick='closePopup("DIR_AIR_Kien", event)' class="btn-close-form">
											<span class="icon-close-form">✖</span>
										</button>
										<button type="button" btnid="zoom" class="btn-close-form dis-none mobile-hide dis-none">
											<span class="icon-close-form" style="font-size: 20px;">□</span>
										</button>
										<button type="button" btnid="@info" class="btn-close-form dis-none">
											<span class="icon-close-form" style="font-size: 20px;">𝒾</span>
										</button>
										<p class="text-title-form">Danh sách kiện</p>
									</div>
									<div class="modal-body" style="min-height: 0px;">
										<div id="overlay-KienAIR" class="css-overlay">
											<div style="background: rgba(0,0,0,0); margin: auto; width: auto; height: 100%;">
												<div class="cv-spinner">
													<span class="spinner"></span>
												</div>
											</div>
										</div>

										<div class="modal-body-header">
											<div class="form-horizontal">
												<div class="table-detail">
													<div class="table-scroll-horizontal" id="tableKien_AIR">
														<div class="table-bottom" style="margin-top: 0px !important; height: 300px;">
															<table id="TABLE_AIR_Kien0" class="table table-striped data-table" style="max-width: 800px;">
																<thead>
																	<tr>
																		<th>#</th>
																		<th>Mã kiện</th>
																		<th>Tên kiện</th>
																		<th>Tên kiện 2</th>
																	</tr>
																</thead>
															</table>													
														</div>
													</div>
												</div>
											</div>
										</div>
									</div>
									<div class="modal-footer grab-bot">
										<img id="WAIT_s41" class="dir-icon-loading" style="display:none" src="../Images/ic_loading.gif">
										<button type="submit" data-checkform="true" class="btn btn-default text-white py-2 px-4 dis-none" style="margin-right: auto; margin-left: auto; padding: 0 45px; height: 42px !important;" title="Nhận" id="">Nhận</button>
									</div>
								</div>
							</form>
						</div>
					</div>
					
							
					<!--LCL DIR-->
					<div id="DIR_LCL_Cangdi" class="dir modal" role="dialog" aria-hidden="true">
						<div class="modal-dialog modal-dialog-auto ui-draggable" role="document">
							<form onsubmit="return validateFormCang('container_LCL_Cangdi', 'fq_fromLCL', 'fq_TextfromLCL', 'DIR_LCL_Cangdi', event)" name="container_LCL_Cangdi" class="form-mobile">
								<div class="modal-content dir-child" id="resize_LCL_Cangdi">
									<div class="modal-header ui-draggable-handle grab-zone">
										<button type="button" btnid="cancel" id="btnCancel" onclick='closePopup("DIR_LCL_Cangdi", event)' class="btn-close-form">
											<span class="icon-close-form">✖</span>
										</button>
										<button type="button" btnid="zoom" class="btn-close-form dis-none mobile-hide dis-none">
											<span class="icon-close-form" style="font-size: 20px;">□</span>
										</button>
										<button type="button" btnid="@info" class="btn-close-form dis-none">
											<span class="icon-close-form" style="font-size: 20px;">𝒾</span>
										</button>
										<p class="text-title-form">Danh sách cảng đi</p>
									</div>
									<div class="modal-body" style="min-height: 0px;">
										<div class="modal-body-header">
											<div class="form-horizontal">
												<div class="table-detail">
													<div class="table-scroll-horizontal">
														<input id="search_LCL_Cangdi" onkeyup="searchTable(this,'TABLE_LCL_Cangdi1')" type="text" class="input-field ma_kh C Lookup form-control materail-input C ui-autocomplete-input"  placeholder="Search for ......">
														<div class="table-bottom" style="margin-top: 0px !important; height: 300px;">
															<table id="TABLE_LCL_Cangdi0" grid-index="0" class="table-dir table">
																<colgroup>
																	<col style="width: auto;">
																	<col class="grid-colgroup" style="width: 90px;">
																	<col class="grid-colgroup" style="width: 300px;">
																	<col class="grid-colgroup" style="width: 120px;">
																</colgroup>
																<thead>
																	<tr>
																		<th style="position: relative; z-index: 1;"></th>
																		<th class="grid-column C col-has-focus">
																			<div class="btn-header-options"></div>
																			<div class="col-header-resize"></div>
																			<span>Mã cảng</span>
																		</th>
																		<th class="grid-column C col-has-focus">
																			<div class="btn-header-options"></div>
																			<div class="col-header-resize"></div>
																			<span>Tên cảng</span>
																		</th>
																		<th class="grid-column C col-has-focus">
																			<div class="btn-header-options"></div>
																			<div class="col-header-resize"></div>
																			<span>Tên quốc gia</span>
																		</th>
																	</tr>
																</thead>
																<tbody id="TABLE_LCL_Cangdi1" class="data">
																
																</tbody>
															</table>
														</div>
													</div>
												</div>
											</div>
										</div>
									</div>
									<div class="modal-footer grab-bot">
										<img id="WAIT_s41" class="dir-icon-loading" style="display:none" src="../Images/ic_loading.gif">
										<button type="submit" data-checkform="true" class="btn btn-default text-white py-2 px-4 dis-none" style="margin-right: auto; margin-left: auto; padding: 0 45px; height: 42px !important;" title="Nhận" id="">Nhận</button>
									</div>
								</div>
							</form>
						</div>
					</div>
					
					
					<div id="DIR_LCL_Cangden" class="dir modal" role="dialog" aria-hidden="true">
						<div class="modal-dialog modal-dialog-auto ui-draggable" role="document">
							<form onsubmit="return validateFormCang('container_LCL_Cangden', 'fq_toLCL', 'fq_TexttoLCL', 'DIR_LCL_Cangden', event)" name="container_LCL_Cangden" class="form-mobile">
								<div class="modal-content dir-child" id="resize_LCL_Cangden">
									<div class="modal-header ui-draggable-handle grab-zone">
										<button type="button" btnid="cancel" id="btnCancel" onclick='closePopup("DIR_LCL_Cangden", event)' class="btn-close-form">
											<span class="icon-close-form">✖</span>
										</button>
										<button type="button" btnid="zoom" class="btn-close-form dis-none mobile-hide dis-none">
											<span class="icon-close-form" style="font-size: 20px;">□</span>
										</button>
										<button type="button" btnid="@info" class="btn-close-form dis-none">
											<span class="icon-close-form" style="font-size: 20px;">𝒾</span>
										</button>
										<p class="text-title-form">Danh sách cảng đến</p>
									</div>
									<div class="modal-body" style="min-height: 0px;">
										<div class="modal-body-header">
											<div class="form-horizontal">
												<div class="table-detail">
													<div class="table-scroll-horizontal">
														<input id="search_LCL_Cangden" onkeyup="searchTable(this,'TABLE_LCL_Cangden1')" type="text" class="input-field ma_kh C Lookup form-control materail-input C ui-autocomplete-input"  placeholder="Search for ......">
														<div class="table-bottom" style="margin-top: 0px !important; height: 300px;">
															<table id="TABLE_LCL_Cangden0" grid-index="0" class="table-dir table">
																<colgroup>
																	<col style="width: auto;">
																	<col class="grid-colgroup" style="width: 90px;">
																	<col class="grid-colgroup" style="width: 300px;">
																	<col class="grid-colgroup" style="width: 120px;">
																</colgroup>
																<thead>
																	<tr>
																		<th style="position: relative; z-index: 1;"></th>
																		<th class="grid-column C col-has-focus">
																			<div class="btn-header-options"></div>
																			<div class="col-header-resize"></div>
																			<span>Mã cảng</span>
																		</th>
																		<th class="grid-column C col-has-focus">
																			<div class="btn-header-options"></div>
																			<div class="col-header-resize"></div>
																			<span>Tên cảng</span>
																		</th>
																		<th class="grid-column C col-has-focus">
																			<div class="btn-header-options"></div>
																			<div class="col-header-resize"></div>
																			<span>Tên quốc gia</span>
																		</th>
																	</tr>
																</thead>
																<tbody id="TABLE_LCL_Cangden1" class="data">
																
																</tbody>
															</table>
														</div>
													</div>
												</div>
											</div>
										</div>
									</div>
									<div class="modal-footer grab-bot">
										<img id="WAIT_s41" class="dir-icon-loading" style="display:none" src="../Images/ic_loading.gif">
										<button type="submit" data-checkform="true" class="btn btn-default text-white py-2 px-4 dis-none" style="margin-right: auto; margin-left: auto; padding: 0 45px; height: 42px !important;" title="Nhận" id="">Nhận</button>
									</div>
								</div>
							</form>
						</div>
					</div>
					
					
					<!--AIR DIR-->
					<div id="DIR_AIR_Cangdi" class="dir modal" role="dialog" aria-hidden="true">
						<div class="modal-dialog modal-dialog-auto ui-draggable" role="document">
							<form onsubmit="return validateFormCang('container_AIR_Cangdi', 'fq_fromAIR', 'fq_TextfromAIR', 'DIR_AIR_Cangdi', event)" name="container_AIR_Cangdi" class="form-mobile">
								<div class="modal-content dir-child" id="resize_AIR_Cangdi">
									<div class="modal-header ui-draggable-handle grab-zone">
										<button type="button" btnid="cancel" id="btnCancel" onclick='closePopup("DIR_AIR_Cangdi", event)' class="btn-close-form">
											<span class="icon-close-form">✖</span>
										</button>
										<button type="button" btnid="zoom" class="btn-close-form dis-none mobile-hide dis-none">
											<span class="icon-close-form" style="font-size: 20px;">□</span>
										</button>
										<button type="button" btnid="@info" class="btn-close-form dis-none">
											<span class="icon-close-form" style="font-size: 20px;">𝒾</span>
										</button>
										<p class="text-title-form">Danh sách cảng đi</p>
									</div>
									<div class="modal-body" style="min-height: 0px;">
										<div class="modal-body-header">
											<div class="form-horizontal">
												<div class="table-detail">
													<div class="table-scroll-horizontal">
														<input id="search_AIR_Cangdi" onkeyup="searchTable(this,'TABLE_AIR_Cangdi1')" type="text" class="input-field ma_kh C Lookup form-control materail-input C ui-autocomplete-input"  placeholder="Search for ......">
														<div class="table-bottom" style="margin-top: 0px !important; height: 300px;">
															<table id="TABLE_AIR_Cangdi0" grid-index="0" class="table-dir table">
																<colgroup>
																	<col style="width: auto;">
																	<col class="grid-colgroup" style="width: 90px;">
																	<col class="grid-colgroup" style="width: 300px;">
																	<col class="grid-colgroup" style="width: 120px;">
																</colgroup>
																<thead>
																	<tr>
																		<th style="position: relative; z-index: 1;"></th>
																		<th class="grid-column C col-has-focus">
																			<div class="btn-header-options"></div>
																			<div class="col-header-resize"></div>
																			<span>Mã cảng</span>
																		</th>
																		<th class="grid-column C col-has-focus">
																			<div class="btn-header-options"></div>
																			<div class="col-header-resize"></div>
																			<span>Tên cảng</span>
																		</th>
																		<th class="grid-column C col-has-focus">
																			<div class="btn-header-options"></div>
																			<div class="col-header-resize"></div>
																			<span>Tên quốc gia</span>
																		</th>
																	</tr>
																</thead>
																<tbody id="TABLE_AIR_Cangdi1" class="data">
																
																</tbody>
															</table>
														</div>
													</div>
												</div>
											</div>
										</div>
									</div>
									<div class="modal-footer grab-bot">
										<img id="WAIT_s41" class="dir-icon-loading" style="display:none" src="../Images/ic_loading.gif">
										<button type="submit" data-checkform="true" class="btn btn-default text-white py-2 px-4 dis-none" style="margin-right: auto; margin-left: auto; padding: 0 45px; height: 42px !important;" title="Nhận" id="">Nhận</button>
									</div>
								</div>
							</form>
						</div>
					</div>
					
					
					<div id="DIR_AIR_Cangden" class="dir modal" role="dialog" aria-hidden="true">
						<div class="modal-dialog modal-dialog-auto ui-draggable" role="document">
							<form onsubmit="return validateFormCang('container_AIR_Cangden', 'fq_toAIR', 'fq_TexttoAIR', 'DIR_AIR_Cangden', event)" name="container_AIR_Cangden" class="form-mobile">
								<div class="modal-content dir-child" id="resize_AIR_Cangden">
									<div class="modal-header ui-draggable-handle grab-zone">
										<button type="button" btnid="cancel" id="btnCancel" onclick='closePopup("DIR_AIR_Cangden", event)' class="btn-close-form">
											<span class="icon-close-form">✖</span>
										</button>
										<button type="button" btnid="zoom" class="btn-close-form dis-none mobile-hide dis-none">
											<span class="icon-close-form" style="font-size: 20px;">□</span>
										</button>
										<button type="button" btnid="@info" class="btn-close-form dis-none">
											<span class="icon-close-form" style="font-size: 20px;">𝒾</span>
										</button>
										<p class="text-title-form">Danh sách cảng đến</p>
									</div>
									<div class="modal-body" style="min-height: 0px;">
										<div class="modal-body-header">
											<div class="form-horizontal">
												<div class="table-detail">
													<div class="table-scroll-horizontal">
														<input id="search_AIR_Cangden" onkeyup="searchTable(this,'TABLE_AIR_Cangden1')" type="text" class="input-field ma_kh C Lookup form-control materail-input C ui-autocomplete-input"  placeholder="Search for ......">
														<div class="table-bottom" style="margin-top: 0px !important; height: 300px;">
															<table id="TABLE_AIR_Cangden0" grid-index="0" class="table-dir table">
																<colgroup>
																	<col style="width: auto;">
																	<col class="grid-colgroup" style="width: 90px;">
																	<col class="grid-colgroup" style="width: 300px;">
																	<col class="grid-colgroup" style="width: 120px;">
																</colgroup>
																<thead>
																	<tr>
																		<th style="position: relative; z-index: 1;"></th>
																		<th class="grid-column C col-has-focus">
																			<div class="btn-header-options"></div>
																			<div class="col-header-resize"></div>
																			<span>Mã cảng</span>
																		</th>
																		<th class="grid-column C col-has-focus">
																			<div class="btn-header-options"></div>
																			<div class="col-header-resize"></div>
																			<span>Tên cảng</span>
																		</th>
																		<th class="grid-column C col-has-focus">
																			<div class="btn-header-options"></div>
																			<div class="col-header-resize"></div>
																			<span>Tên quốc gia</span>
																		</th>
																	</tr>
																</thead>
																<tbody id="TABLE_AIR_Cangden1" class="data">
																
																</tbody>
															</table>
														</div>
													</div>
												</div>
											</div>
										</div>
									</div>
									<div class="modal-footer grab-bot">
										<img id="WAIT_s41" class="dir-icon-loading" style="display:none" src="../Images/ic_loading.gif">
										<button type="submit" data-checkform="true" class="btn btn-default text-white py-2 px-4 dis-none" style="margin-right: auto; margin-left: auto; padding: 0 45px; height: 42px !important;" title="Nhận" id="">Nhận</button>
									</div>
								</div>
							</form>
						</div>
					</div>
					
					
					<div class="msg-toast" style="display: none;"></div>
					<!--DIR MODAL-->
					
					
					<div id="mainContent" style="width: 100%; overflow: auto;"></div>
					<div id="subcontent" style="position: fixed; z-index: 1500;">
						<!-- FIR FCL DIR-->
						
						
						<div id="DIR_BaogiaFCL_Dir" class="dir modal" role="dialog">
							<div class="modal-dialog modal-dialog-lg ui-draggable" role="document">
								<form autocomplete="off" spellcheck="false" class="form-horizontal" id="form_BaogiaFCL1" name="form_BaogiaFCL1">
									<div class="modal-content" id="resize_BaogiaFCL">
										<div class="modal-header ui-draggable-handle grab-zone">
											<button type="button" btnid="cancel" id="btnCancel" onclick='closePopup("DIR_BaogiaFCL_Dir", event)' class="btn-close-form">
												<span class="icon-close-form">✖</span>
											</button>
											<button type="button" btnid="zoom" class="btn-close-form dis-none mobile-hide dis-none">
												<span class="icon-close-form" style="font-size: 20px;">□</span>
											</button>
											<button type="button" btnid="@info" class="btn-close-form dis-none">
												<span class="icon-close-form" style="font-size: 20px;">𝒾</span>
											</button>
											<p class="text-title-form">Yêu cầu báo giá vận chuyển hàng biển FCL</p>
										</div>
										<div class="modal-body" style="min-height: 0px;">
											<div class="form-horizontal">
												<div class="row">				
													<div class="modal-body-header">
														<div class="form-horizontal" id="Header_BaogiaFCL">
															<div class="modal-left-240">
																<div class="form-group">
																	<div class="col-xs-24 col-120"><label class="control-label ma_noi_di">Nơi đi</label></div>
																	<div class="col-xs-24 col-120"><input id="inp_CangDi_BaogiaFCL" value="" spellcheck="false" type="text" class="input-field ma_noi_di C Lookup form-control materail-input C" style="text-transform: uppercase;" maxlength="32" tabindex="59"><span class="icon-lookup btn-lookup" data-toggle="modal"></span></div>
																	<div class="col-xs-24 col-150"><input id="txt_CangDi_BaogiaFCL" value="" spellcheck="false" type="text" class="input-field ten_noi_di C  form-control materail-input C" tabstop="0" style="" readonly="" tabindex="60"></div>
																	<div class="col-xs-24 col-120"><label class="control-label ma_dk_gh">Điều kiện giao hàng</label></div>
																	<div class="col-xs-24 col-70"><select class="input-field ma_dk_gh C form-control materail-input" style="" tabindex="61">
																			<option value="1">CFS</option>
																			<option value="2">CY</option>
																			<option value="3">DOOR</option>
																		</select></div>
																</div>
																<div class="form-group">
																	<div class="col-xs-24 col-120"><label class="control-label ma_noi_den">Nơi đến</label></div>
																	<div class="col-xs-24 col-120"><input id="inp_CangDen_BaogiaFCL" value="" spellcheck="false" type="text" class="input-field ma_noi_den C Lookup form-control materail-input C" style="text-transform: uppercase;" maxlength="32" tabindex="62"><span class="icon-lookup btn-lookup" data-toggle="modal"></span></div>
																	<div class="col-xs-24 col-150"><input id="txt_CangDen_BaogiaFCL" value="" spellcheck="false" type="text" class="input-field ten_noi_den C  form-control materail-input C" tabstop="0" style="" readonly="" tabindex="63"></div>
																	<div class="col-xs-24 col-120"><label class="control-label ma_dk_nh">Điều kiện nhận hàng</label></div>
																	<div class="col-xs-24 col-70"><select class="input-field ma_dk_nh C form-control materail-input" style="" tabindex="64">
																			<option value="1">CFS</option>
																			<option value="2">CY</option>
																			<option value="3">DOOR</option>
																		</select></div>
																</div>
																<div class="form-group">
																	<div class="col-xs-24 col-120"><label class="control-label ngay_hl">Ngày hiệu lực </label></div>
																	<div class="col-xs-24 col-120">
																		<input id="inpNgayhl_BaogiaFCL" value="" spellcheck="false" type="text" class="input-field ngay_hl D form-control materail-input D dt-FromTo" style="" tabindex="65">
																		<span onclick="setDatetimeFocus('inpNgayhl_BaogiaFCL', 'inpNgayhl_BaogiaFCL')" class="btn-lookup btn-calendar"></span>
																	</div>
																	<div class="col-xs-24 col-120"><input value="" spellcheck="false" type="text" 
																			class="input-field di_ngay C  form-control materail-input C" tabstop="0" style="" readonly="" 
																			tabindex="66"></div>
																	<div class="col-xs-24 col-100"><label class="control-label ngay_hld">Hiệu lực đến</label></div>
																	<div class="col-xs-24 col-100">
																		<input id="inpNgayhhl_BaogiaFCL" value="" spellcheck="false" type="text" class="input-field ngay_hld D  form-control materail-input D dt-FromTo" style="" tabindex="67">
																		<span onclick="setDatetimeFocus('inpNgayhhl_BaogiaFCL', 'inpNgayhhl_BaogiaFCL')" class="btn-lookup btn-calendar"></span></div>
																</div>
																<div class="form-group">
																	<div class="col-xs-24 col-120"><label class="control-label dien_giai">Diễn giải</label></div>
																	<div class="col-xs-24 col-fill-120"><input id="inpDiengiai_BaogiaFCL" name="inpDiengiai_BaogiaFCL" value="" spellcheck="false" type="text"
																			class="input-field dien_giai C  form-control materail-input C" style="" maxlength="256" tabindex="68">
																	</div>
																</div>
																<div class="form-group">
																	<div class="col-xs-24 col-140"><label class="control-label tt">Thông tin khách hàng </label></div>
																	<div class="col-xs-24 col-0"><input value="" spellcheck="false" type="text"
																			class="input-field tt C  form-control materail-input C" tabstop="0" style="" readonly="" tabindex="69">
																	</div>
																	<div class="col-xs-24 col-180">
																		<select class="input-field ma_gd C form-control materail-input" style="" onchange="showDiv('shlb-khachhangFCL', 'ship-khachhangFCL', this)" tabindex="70">
																			<option value="KN">Khách hàng mới</option>
																			<option value="KC">Khách hàng đã sử dụng</option>
																		</select>
																	</div>
																	<div class="col-xs-24 col-100" style="display: none;" id="shlb-khachhangFCL"><label class="control-label ma_kh">Mã khách hàng</label></div>
																	<div class="col-xs-24 col-fill-420" style="display: none;" id="ship-khachhangFCL"><input value="" spellcheck="false" id="inpMakh_BaogiaFCL" type="text" class="input-field ma_kh C Lookup form-control materail-input C" style="text-transform: uppercase;" maxlength="32" tabindex="72">
																		<span class="icon-lookup btn-lookup" id="icon-dmkhFCL" data-toggle="modal" onclick="showPopup('DIR_FCL_Khachhang', 'resize_FCL_Khachhang', event)"></span>
																	</div>
																</div>
															</div>
															<div class="modal-right-240">
																<div class="form-group">
																	<div class="col-xs-24 col-60"><label class="control-label unit_id">Đơn vị</label></div>
																	<div class="col-xs-24 col-180"><select class="input-field unit_id I form-control materail-input" tabstop="0" style="" tabindex="80" disabled="disabled">
																			<option value="1" selected="">Văn Phòng Công Ty</option>
																			<option value="2">Trạm An Sương</option>
																			<option value="3">Trạm Tỉnh Lộ 8</option>
																			<option value="4">Trạm Long An</option>
																		</select></div>
																</div>
																<div class="form-group form-group-hidden">
																	<div class="col-xs-24 col-60"><label class="control-label i_so_ct">Số tăng</label></div>
																	<div class="col-xs-24 col-60"><input value="128" spellcheck="false" type="text" class="input-field i_so_ct C  form-control materail-input C" tabstop="0" style="" tabindex="81"></div>
																</div>
																<div class="form-group form-group-hidden">
																	<div class="col-xs-24 col-60"><label class="control-label ma_nk">Quyển/Số ct</label></div>
																	<div class="col-xs-24 col-60"><input value="" spellcheck="false" type="text" class="input-field ma_nk C Lookup form-control materail-input C" tabstop="0" style="text-transform: uppercase;" maxlength="32" tabindex="82"><span class="icon-lookup btn-lookup" data-toggle="modal"></span></div>
																	<div class="col-xs-24 col-100"><input value="" spellcheck="false" type="text" class="input-field ten_nk C  form-control materail-input C" tabstop="0" style="" readonly="" tabindex="83"></div>
																</div>
																<div class="form-group">
																	<div class="col-xs-24 col-120"><label class="control-label so_ct">Số c/từ</label></div>
																	<div class="col-xs-24 col-120"><input value="128" spellcheck="false" type="text" class="input-field so_ct C  form-control materail-input C" style="text-transform: uppercase;" maxlength="32" tabindex="84"></div>
																</div>
																<div class="form-group">
																	<div class="col-xs-24 col-120"><label class="control-label ngay_ct">Ngày chứng từ</label></div>
																	<div class="col-xs-24 col-120"><input value="26/06/2023" spellcheck="false" type="text" class="input-field ngay_ct D  form-control materail-input D" style="" tabindex="85"><span class="btn-lookup btn-calendar"></span></div>
																</div>
																<div class="form-group form-group-hidden">
																	<div class="col-xs-24 col-120"><label class="control-label ngay_lct">Ngày lập ct</label></div>
																	<div class="col-xs-24 col-120"><input value="26/06/2023" spellcheck="false" type="text" class="input-field ngay_lct D  form-control materail-input D" tabstop="0" style="" disabled="" tabindex="86"><span class="btn-lookup btn-calendar"></span></div>
																</div>
																<div class="form-group form-group-hidden">
																	<div class="col-xs-24 col-60"><label class="control-label ma_nt">Tỷ giá</label></div>
																	<div class="col-xs-24 col-60"><select class="input-field ma_nt C form-control materail-input" tabstop="0" style="" tabindex="87">
																			<option value="VND">VND</option>
																			<option value="USD">USD</option>
																			<option value="JPY">JPY</option>
																			<option value="THB">THB</option>
																		</select></div>
																	<div class="col-xs-24 col-120"><input value="1" spellcheck="false" type="text" class="input-field ty_gia N  txt-right form-control materail-input N" tabstop="0" style="" maxlength="11" tabindex="88"></div>
																</div>
																<div class="form-group">
																	<div class="col-xs-24 col-60"><label class="control-label status">Trạng thái</label></div>
																	<div class="col-xs-24 col-180"><select class="input-field status C form-control materail-input" tabstop="0" style="" tabindex="89">
																			<option value="1">Gửi yêu cầu báo giá</option>
																		</select></div>
																</div>
															</div>
														</div>
														<div class="form-horizontal">
															<div class="modal-left-300">
																<div class="form-group">
																	<div class="col-xs-24 col-120 text-left">
																		<label class="control-label">Mã số thuế</label>
																	</div>
																	<div class="col-xs-24 col-fill-360">
																		<input value="" spellcheck="false" type="text" id="inpMsthue_BaogiaFCL" name="inpMsthue_BaogiaFCL" class="input-field C Lookup form-control materail-input C ui-autocomplete-input valid" style="text-transform: uppercase;" maxlength="500" tabindex="104">
																	</div>
																	<div class="col-xs-24 col-120" style="margin: 0 40px; line-height: 30px;">
																		<a href="" onclick='getTax(this, "BaogiaFCL");' id="btnMsthue_BaogiaFCL">(kiểm tra)</a>
																	</div>	
																</div>
																<div class="form-group">
																	<div class="col-xs-24 col-120 text-left">
																		<label class="control-label">Email</label>
																	</div>
																	<div class="col-xs-24 col-fill-120">
																		<input id="inpEmail_BaogiaFCL" name="inpEmail_BaogiaFCL" value="" spellcheck="false" type="text" class="input-field ds_cong C Lookup form-control materail-input C" style="text-transform: uppercase;" maxlength="500" tabindex="104">
																	</div>
																</div>
															</div>
															<div class="modal-right-300">
																<div class="form-group">
																	<div class="col-xs-24 col-120 text-left">
																		<label class="control-label">Số điện thoại (*)</label>
																	</div>
																	<div class="col-xs-24 col-fill-120">
																		<input id="inpSdt_BaogiaFCL" name="inpSdt_BaogiaFCL" type="tel" placeholder="(555) 555-5555" autocomplete="tel" maxlength="14" pattern="[(][0-9]{3}[)] [0-9]{3}-[0-9]{4}" required class="input-field ma_kh C Lookup form-control materail-input C ui-autocomplete-input" autocomplete="off">
																		<!--<input value="" pattern="[0-9]" onkeypress="return (event.charCode !=8 && event.charCode ==0 || (event.charCode >= 48 && event.charCode <= 57))" required="" spellcheck="false" type="text" class="input-field ma_kh C Lookup form-control materail-input C ui-autocomplete-input" style="text-transform: uppercase;" maxlength="32" tabindex="96" autocomplete="off">-->																
																	</div>
																</div>													
																<div class="form-group">
																	<div class="col-xs-24 col-120 text-left">
																		<label class="control-label">Người liên hệ</label>
																	</div>
																	<div class="col-xs-24 col-fill-120">
																		<input value="" spellcheck="false" type="text" id="inpNguoilh_BaogiaFCL" class="input-field C Lookup form-control materail-input C" style="text-transform: uppercase;" maxlength="500" tabindex="104">
																	</div>		
																</div>
															</div>
															<div class="form-group">
																<div class="col-xs-24 col-120 text-left">
																	<label class="control-label">Tên khách hàng</label>
																</div>
																<div class="col-xs-24 col-fill-120">
																	<input value="" spellcheck="false" type="text" id="inpTenkh_BaogiaFCL" class="input-field C Lookup form-control materail-input C" style="text-transform: uppercase;" maxlength="500" tabindex="104">
																</div>													
															</div>
															<div class="form-group">
																<div class="col-xs-24 col-120 text-left">
																	<label class="control-label">Tên quốc tế</label>
																</div>
																<div class="col-xs-24 col-fill-120">
																	<input value="" spellcheck="false" type="text" id="inpTenqt_BaogiaFCL" class="input-field C Lookup form-control materail-input C" style="text-transform: uppercase;" maxlength="500" tabindex="104">
																</div>													
															</div>
															<div class="form-group">
																<div class="col-xs-24 col-120 text-left">
																	<label class="control-label">Địa chỉ</label>
																</div>
																<div class="col-xs-24 col-fill-120">
																	<input value="" spellcheck="false" type="text" id="inpDiachi_BaogiaFCL" class="input-field C Lookup form-control materail-input C" style="text-transform: uppercase;" maxlength="500" tabindex="104">
																</div>													
															</div>
														</div>
														<div class="form-horizontal" id='Body_Header_BaogiaFCL'>
														
														</div>
													</div>
													<div class="modal-body-tab">
														<div class="tab-form">
															<ul class="nav nav-tabs col-xs-24" style="margin-top: 10px;">
																<li class="active">
																	<a data-toggle="tab" class="li-tab s41_1" href="#s41_1">Chi tiết</a>
																</li>
																<li>
																	<ul class="nav nav-tabs col-xs-24 columns-dropdown" id="devel-generate-content-baogiaFCL">
																		<li>
																			<label class="control-label checkboxField">Cước</label>
																			<input id="cheBaogiaFCL1" type="checkbox" class="col-checkbox" checked="">
																		</li>
																		<li>
																			<label class="control-label checkboxField">Tiền nhập</label>
																			<input id="cheBaogiaFCL2" type="checkbox" class="col-checkbox" checked="">
																		</li>
																		<li>
																			<label class="control-label checkboxField">Tiền xuất</label>
																			<input id="cheBaogiaFCL3" type="checkbox" class="col-checkbox" checked="">
																		</li>
																		<li>
																			<label class="control-label checkboxField">Phụ phí</label>
																			<input id="cheBaogiaFCL4" type="checkbox" class="col-checkbox" checked="">
																		</li>
																	</ul>
																</li>
																<li style="display: none;">
																	<a data-toggle="tab" class="li-tab s41_2" href="#s41_2">Chi phí khác</a>
																</li>
																<li style="display: none;">
																	<a data-toggle="tab" class="li-tab s41_3" href="#s41_3">Cảng chuyển tải</a>
																</li>
																<li style="display: none;">
																	<a data-toggle="tab" class="li-tab s41_4" href="#s41_4">Nơi hạ Container</a>
																</li>
																<li style="display: none;"><a data-toggle="tab" class="li-tab s41_5" href="#s41_5">Khác</a></li>
																<li style="display: none;"><a data-toggle="tab" class="li-tab s41_7" href="#s41_7">Đính kèm</a></li>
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
																			<table id="TABLE_BAOGIA_FCL_1" grid-index="0" class="table">
																				<colgroup>
																					<col style="width: auto;">
																					<col class="grid-colgroup id" style="width: 0px;display:none;">
																					<col class="grid-colgroup line" style="width: 0px;display:none;">
																					<col class="grid-colgroup ma_cong" style="width: 100px;">
																					<col class="grid-colgroup ten_cong" style="width: 200px;">
																					<col class="grid-colgroup ma_loai" style="width: 80px;display:none;">
																					<col class="grid-colgroup ten_loai" style="width: 200px;">
																					<col class="grid-colgroup so_luong" style="width: 100px;">
																					<col class="grid-colgroup ty_trong" style="width: 120px;">
																					<col class="grid-colgroup tong_trong" style="width: 120px;">
																					<col class="grid-colgroup soc_yn" style="width: 100px;">
																					<col class="grid-colgroup ct_km" style="width: 100px;display:none;">
																					<col class="grid-colgroup gia_nt1" style="width: 100px;display:none;">
																					<col class="grid-colgroup gia_nt2" style="width: 100px;display:none;">
																					<col class="grid-colgroup tien_nt2" style="width: 100px;display:none;">
																					<col class="grid-colgroup tl_ck" style="width: 100px;display:none;">
																					<col class="grid-colgroup ck_nt" style="width: 100px;display:none;">
																					<col class="grid-colgroup thue_suat" style="width: 100px;display:none;">
																					<col class="grid-colgroup thue_nt" style="width: 100px;display:none;">
																					<col class="grid-colgroup gia1" style="width: 100px;display:none;">
																					<col class="grid-colgroup gia2" style="width: 100px; display: none;">
																					<col class="grid-colgroup tien2" style="width: 100px; display: none;">
																					<col class="grid-colgroup ck" style="width: 100px;display:none;">
																					<col class="grid-colgroup thue" style="width: 100px;display:none;">
																					<col class="grid-colgroup dien_giai" style="width: 300px;">
																				</colgroup>
																				<thead>
																					<tr>
																						<th style="position: relative; z-index: 10; left: 0px; top: 0px;"></th>
																						<th class="grid-column id N" style="display: none; top: 0px;">
																							<div class="col-header-resize"></div><span></span>
																						</th>
																						<th class="grid-column line I" style="display: none; top: 0px;">
																							<div class="col-header-resize"></div><span>Dòng</span>
																						</th>
																						<th class="grid-column ma_cong C" style="top: 0px;">
																							<div class="col-header-resize"></div><span>Mã Container</span>
																						</th>
																						<th class="grid-column ten_cong C" style="top: 0px;">
																							<div class="col-header-resize"></div><span>Tên Container</span>
																						</th>
																						<th class="grid-column ma_loai C" style="display: none; top: 0px;">
																							<div class="col-header-resize"></div><span>Mã loại</span>
																						</th>
																						<th class="grid-column ten_loai C" style="top: 0px;">
																							<div class="col-header-resize"></div><span>Tên loại</span>
																						</th>
																						<th class="grid-column so_luong N" style="top: 0px;">
																							<div class="col-header-resize"></div><span>Số lượng</span>
																						</th>
																						<th class="grid-column ty_trong N" style="top: 0px;">
																							<div class="col-header-resize"></div><span>Trọng lượng (KGS)</span>
																						</th>
																						<th class="grid-column tong_trong N" style="top: 0px;">
																							<div class="col-header-resize"></div><span>Tổng trọng lượng (KGS)</span>
																						</th>
																						<th class="grid-column soc_yn B" style="top: 0px;">
																							<div class="col-header-resize"></div><span>SOC (Container của chủ hàng)</span>
																						</th>
																						<th class="grid-column ct_km C" style="display: none; top: 0px;">
																							<div class="col-header-resize"></div><span>Loại hàng</span>
																						</th>
																						<th class="grid-column gia_nt1 N" style="display: none; top: 0px;">
																							<div class="col-header-resize"></div><span>Giá chuẩn %s</span>
																						</th>
																						<th class="grid-column gia_nt2 N" style="display: none; top: 0px;">
																							<div class="col-header-resize"></div><span>Giá bán VND</span>
																						</th>
																						<th class="grid-column tien_nt2 N" style="display: none; top: 0px;">
																							<div class="col-header-resize"></div><span>Doanh số VND</span>
																						</th>
																						<th class="grid-column tl_ck N" style="display: none; top: 0px;">
																							<div class="col-header-resize"></div><span>Tl ck(%)</span>
																						</th>
																						<th class="grid-column ck_nt N" style="display: none; top: 0px;">
																							<div class="col-header-resize"></div><span>Ch.khấu %s</span>
																						</th>
																						<th class="grid-column thue_suat N" style="display: none; top: 0px;">
																							<div class="col-header-resize"></div><span>Thuế suất(%)</span>
																						</th>
																						<th class="grid-column thue_nt N" style="display: none; top: 0px;">
																							<div class="col-header-resize"></div><span>Thuế %s</span>
																						</th>
																						<th class="grid-column gia1 N" style="display: none; top: 0px;">
																							<div class="col-header-resize"></div><span>Giá chuẩn</span>
																						</th>
																						<th class="grid-column gia2 N" style="display: none; top: 0px;">
																							<div class="col-header-resize"></div><span>Giá bán</span>
																						</th>
																						<th class="grid-column tien2 N" style="display: none; top: 0px;">
																							<div class="col-header-resize"></div><span>Thành tiền</span>
																						</th>
																						<th class="grid-column ck N" style="display: none; top: 0px;">
																							<div class="col-header-resize"></div><span>Chiết khấu</span>
																						</th>
																						<th class="grid-column thue N" style="display: none; top: 0px;">
																							<div class="col-header-resize"></div><span>Thuế</span>
																						</th>
																						<th class="grid-column dien_giai C" style="top: 0px;">
																							<div class="col-header-resize"></div><span>Mô tả hàng hóa</span>
																						</th>
																					</tr>
																				</thead>
																				<tbody id="BODY_BaogiaFCL_1" class="data">
																					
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
																			<table id="BODY_BaogiaFCL_2" grid-index="1" class="table">
																				<colgroup>
																					<col style="width: auto;">
																					<col class="grid-colgroup id" style="width: 0px;display:none;">
																					<col class="grid-colgroup line" style="width: 0px;display:none;">
																					<col class="grid-colgroup ma_phi" style="width: 60px;">
																					<col class="grid-colgroup ten_phi" style="width: 200px;">
																					<col class="grid-colgroup ma_cong" style="width: 80px;">
																					<col class="grid-colgroup ten_cong" style="width: 0px;display:none;">
																					<col class="grid-colgroup ma_dk_phi" style="width: 0px;display:none;">
																					<col class="grid-colgroup ma_dvt" style="width: 60px;">
																					<col class="grid-colgroup ten_dvt" style="width: 0px;display:none;">
																					<col class="grid-colgroup so_luong" style="width: 70px;">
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
																				<tbody id="BODY_BaogiaFCL_2" class="data">
																					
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
													<div class="modal-body-fotter dis-none">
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
																<input value="0.00" id="t_tien_nt2_Baogia" spellcheck="false" type="text" class="input-field t_tien_nt2 N  txt-right form-control materail-input N" style="font-weight: bold;" disabled="" maxlength="13" tabindex="204">
															</div>
															<div class="col-xs-24 col-100">
																<input value="0" id="t_tien2_Baogia" spellcheck="false" type="text" class="input-field t_tien2 N  txt-right form-control materail-input N" tabstop="0" style="font-weight: bold;" disabled="" maxlength="13" tabindex="205">
															</div>
															<div class="col-xs-24 col-100">
																<input value="0" id="t_tt_Baogia" spellcheck="false" type="text" class="input-field t_tt N  txt-right form-control materail-input N" style="font-weight: bold;" disabled="" maxlength="13" tabindex="206">
															</div>
															<div class="col-xs-24 col-80 dis-none">
																<label class="control-label t_tl_ln">% Lợi nhuận</label>
															</div>
															<div class="col-xs-24 col-60 dis-none">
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
										<div class="modal-footer grab-bot">
											<img id="WAIT_s41" class="dir-icon-loading" style="display:none" src="../Images/ic_loading.gif">
											<button type="submit" data-checkform="true" class="btn btn-primary text-white py-2 px-4" style="margin-right: auto; margin-left: auto;background-color: #d78430 !important; padding: 0 45px; height: 42px !important;" title="Thêm" id="btnLuuBaogiaFCL">Yêu cầu báo giá</button>
											<!--
											<button type="button" title="" btnid="printForm" class="btn btn-default" tabindex="213">In</button>
											<button type="button" title="" btnid="deleteForm" class="btn btn-default" tabindex="214">Xóa</button>
											<button type="button" title="Sửa (Ctrl + E, Alt + E)" btnid="editForm" class="btn btn-default" tabindex="215">Sửa</button>
											<button type="button" title="Hủy (ESC)" btnid="cancel" class="btn btn-default" tabindex="216">Hủy</button>
											-->
										</div>
									</div>
								</form>
							</div>
						</div>
						
						
						<div id="DIR_BaogiaTRUCK_Dir" class="dir modal" role="dialog">
							<div class="modal-dialog modal-dialog-lg ui-draggable" role="document">
								<form autocomplete="off" spellcheck="false" class="form-horizontal" id="form_BaogiaTRUCK1" name="form_BaogiaTRUCK1">
									<div class="modal-content" id="resize_BaogiaTRUCK">
										<div class="modal-header ui-draggable-handle grab-zone">
											<button type="button" btnid="cancel" id="btnCancel" onclick='closePopup("DIR_BaogiaTRUCK_Dir", event)' class="btn-close-form">
												<span class="icon-close-form">✖</span>
											</button>
											<button type="button" btnid="zoom" class="btn-close-form dis-none mobile-hide dis-none">
												<span class="icon-close-form" style="font-size: 20px;">□</span>
											</button>
											<button type="button" btnid="@info" class="btn-close-form dis-none">
												<span class="icon-close-form" style="font-size: 20px;">𝒾</span>
											</button>
											<p class="text-title-form">Yêu cầu báo giá vận chuyển hàng biển TRUCK</p>
										</div>
										<div class="modal-body" style="min-height: 0px;">
											<div class="form-horizontal">
												<div class="row">				
													<div class="modal-body-header">
														<div class="form-horizontal" id="Header_BaogiaTRUCK">
															<div class="modal-left-240">
																<div class="form-group">
																	<div class="col-xs-24 col-120"><label class="control-label ma_noi_di">Nơi đi</label></div>
																	<div class="col-xs-24 col-120"><input id="inp_CangDi_BaogiaTRUCK" value="" spellcheck="false" type="text" class="input-field ma_noi_di C Lookup form-control materail-input C" style="text-transform: uppercase;" maxlength="32" tabindex="59"><span class="icon-lookup btn-lookup" data-toggle="modal"></span></div>
																	<div class="col-xs-24 col-150"><input id="txt_CangDi_BaogiaTRUCK" value="" spellcheck="false" type="text" class="input-field ten_noi_di C  form-control materail-input C" tabstop="0" style="" readonly="" tabindex="60"></div>
																	<div class="col-xs-24 col-120"><label class="control-label ma_dk_gh">Điều kiện giao hàng</label></div>
																	<div class="col-xs-24 col-70"><select class="input-field ma_dk_gh C form-control materail-input" style="" tabindex="61">
																			<option value="1">CFS</option>
																			<option value="2">CY</option>
																			<option value="3">DOOR</option>
																		</select></div>
																</div>
																<div class="form-group">
																	<div class="col-xs-24 col-120"><label class="control-label ma_noi_den">Nơi đến</label></div>
																	<div class="col-xs-24 col-120"><input id="inp_CangDen_BaogiaTRUCK" value="" spellcheck="false" type="text" class="input-field ma_noi_den C Lookup form-control materail-input C" style="text-transform: uppercase;" maxlength="32" tabindex="62"><span class="icon-lookup btn-lookup" data-toggle="modal"></span></div>
																	<div class="col-xs-24 col-150"><input id="txt_CangDen_BaogiaTRUCK" value="" spellcheck="false" type="text" class="input-field ten_noi_den C  form-control materail-input C" tabstop="0" style="" readonly="" tabindex="63"></div>
																	<div class="col-xs-24 col-120"><label class="control-label ma_dk_nh">Điều kiện nhận hàng</label></div>
																	<div class="col-xs-24 col-70"><select class="input-field ma_dk_nh C form-control materail-input" style="" tabindex="64">
																			<option value="1">CFS</option>
																			<option value="2">CY</option>
																			<option value="3">DOOR</option>
																		</select></div>
																</div>
																<div class="form-group">
																	<div class="col-xs-24 col-120"><label class="control-label ngay_hl">Ngày hiệu lực </label></div>
																	<div class="col-xs-24 col-120">
																		<input id="inpNgayhl_BaogiaTRUCK" value="" spellcheck="false" type="text" class="input-field ngay_hl D form-control materail-input D dt-FromTo" style="" tabindex="65">
																		<span onclick="setDatetimeFocus('inpNgayhl_BaogiaTRUCK', 'inpNgayhl_BaogiaTRUCK')" class="btn-lookup btn-calendar"></span>
																	</div>
																	<div class="col-xs-24 col-120"><input value="" spellcheck="false" type="text" 
																			class="input-field di_ngay C  form-control materail-input C" tabstop="0" style="" readonly="" 
																			tabindex="66"></div>
																	<div class="col-xs-24 col-100"><label class="control-label ngay_hld">Hiệu lực đến</label></div>
																	<div class="col-xs-24 col-100">
																		<input id="inpNgayhhl_BaogiaTRUCK" value="" spellcheck="false" type="text" class="input-field ngay_hld D  form-control materail-input D dt-FromTo" style="" tabindex="67">
																		<span onclick="setDatetimeFocus('inpNgayhhl_BaogiaTRUCK', 'inpNgayhhl_BaogiaTRUCK')" class="btn-lookup btn-calendar"></span></div>
																</div>
																<div class="form-group">
																	<div class="col-xs-24 col-120"><label class="control-label dien_giai">Diễn giải</label></div>
																	<div class="col-xs-24 col-fill-120"><input id="inpDiengiai_BaogiaTRUCK" name="inpDiengiai_BaogiaTRUCK" value="" spellcheck="false" type="text"
																			class="input-field dien_giai C  form-control materail-input C" style="" maxlength="256" tabindex="68">
																	</div>
																</div>
																<div class="form-group">
																	<div class="col-xs-24 col-140"><label class="control-label tt">Thông tin khách hàng </label></div>
																	<div class="col-xs-24 col-0"><input value="" spellcheck="false" type="text"
																			class="input-field tt C  form-control materail-input C" tabstop="0" style="" readonly="" tabindex="69">
																	</div>
																	<div class="col-xs-24 col-180">
																		<select class="input-field ma_gd C form-control materail-input" style="" onchange="showDiv('shlb-khachhangTRUCK', 'ship-khachhangTRUCK', this)" tabindex="70">
																			<option value="KN">Khách hàng mới</option>
																			<option value="KC">Khách hàng đã sử dụng</option>
																		</select>
																	</div>
																	<div class="col-xs-24 col-100" style="display: none;" id="shlb-khachhangTRUCK"><label class="control-label ma_kh">Mã khách hàng</label></div>
																	<div class="col-xs-24 col-fill-420" style="display: none;" id="ship-khachhangTRUCK"><input value="" spellcheck="false" id="inpMakh_BaogiaTRUCK" type="text" class="input-field ma_kh C Lookup form-control materail-input C" style="text-transform: uppercase;" maxlength="32" tabindex="72">
																		<span class="icon-lookup btn-lookup" id="icon-dmkhTRUCK" data-toggle="modal" onclick="showPopup('DIR_TRUCK_Khachhang', 'resize_TRUCK_Khachhang', event)"></span>
																	</div>
																</div>
															</div>
															<div class="modal-right-240">
																<div class="form-group">
																	<div class="col-xs-24 col-60"><label class="control-label unit_id">Đơn vị</label></div>
																	<div class="col-xs-24 col-180"><select class="input-field unit_id I form-control materail-input" tabstop="0" style="" tabindex="80" disabled="disabled">
																			<option value="1" selected="">Văn Phòng Công Ty</option>
																			<option value="2">Trạm An Sương</option>
																			<option value="3">Trạm Tỉnh Lộ 8</option>
																			<option value="4">Trạm Long An</option>
																		</select></div>
																</div>
																<div class="form-group form-group-hidden">
																	<div class="col-xs-24 col-60"><label class="control-label i_so_ct">Số tăng</label></div>
																	<div class="col-xs-24 col-60"><input value="128" spellcheck="false" type="text" class="input-field i_so_ct C  form-control materail-input C" tabstop="0" style="" tabindex="81"></div>
																</div>
																<div class="form-group form-group-hidden">
																	<div class="col-xs-24 col-60"><label class="control-label ma_nk">Quyển/Số ct</label></div>
																	<div class="col-xs-24 col-60"><input value="" spellcheck="false" type="text" class="input-field ma_nk C Lookup form-control materail-input C" tabstop="0" style="text-transform: uppercase;" maxlength="32" tabindex="82"><span class="icon-lookup btn-lookup" data-toggle="modal"></span></div>
																	<div class="col-xs-24 col-100"><input value="" spellcheck="false" type="text" class="input-field ten_nk C  form-control materail-input C" tabstop="0" style="" readonly="" tabindex="83"></div>
																</div>
																<div class="form-group">
																	<div class="col-xs-24 col-120"><label class="control-label so_ct">Số c/từ</label></div>
																	<div class="col-xs-24 col-120"><input value="128" spellcheck="false" type="text" class="input-field so_ct C  form-control materail-input C" style="text-transform: uppercase;" maxlength="32" tabindex="84"></div>
																</div>
																<div class="form-group">
																	<div class="col-xs-24 col-120"><label class="control-label ngay_ct">Ngày chứng từ</label></div>
																	<div class="col-xs-24 col-120"><input value="26/06/2023" spellcheck="false" type="text" class="input-field ngay_ct D  form-control materail-input D" style="" tabindex="85"><span class="btn-lookup btn-calendar"></span></div>
																</div>
																<div class="form-group form-group-hidden">
																	<div class="col-xs-24 col-120"><label class="control-label ngay_lct">Ngày lập ct</label></div>
																	<div class="col-xs-24 col-120"><input value="26/06/2023" spellcheck="false" type="text" class="input-field ngay_lct D  form-control materail-input D" tabstop="0" style="" disabled="" tabindex="86"><span class="btn-lookup btn-calendar"></span></div>
																</div>
																<div class="form-group form-group-hidden">
																	<div class="col-xs-24 col-60"><label class="control-label ma_nt">Tỷ giá</label></div>
																	<div class="col-xs-24 col-60"><select class="input-field ma_nt C form-control materail-input" tabstop="0" style="" tabindex="87">
																			<option value="VND">VND</option>
																			<option value="USD">USD</option>
																			<option value="JPY">JPY</option>
																			<option value="THB">THB</option>
																		</select></div>
																	<div class="col-xs-24 col-120"><input value="1" spellcheck="false" type="text" class="input-field ty_gia N  txt-right form-control materail-input N" tabstop="0" style="" maxlength="11" tabindex="88"></div>
																</div>
																<div class="form-group">
																	<div class="col-xs-24 col-60"><label class="control-label status">Trạng thái</label></div>
																	<div class="col-xs-24 col-180"><select class="input-field status C form-control materail-input" tabstop="0" style="" tabindex="89">
																			<option value="1">Gửi yêu cầu báo giá</option>
																		</select></div>
																</div>
															</div>
														</div>
														<div class="form-horizontal">
															<div class="modal-left-300">
																<div class="form-group">
																	<div class="col-xs-24 col-120 text-left">
																		<label class="control-label">Mã số thuế</label>
																	</div>
																	<div class="col-xs-24 col-fill-360">
																		<input value="" spellcheck="false" type="text" id="inpMsthue_BaogiaTRUCK" name="inpMsthue_BaogiaTRUCK" class="input-field C Lookup form-control materail-input C ui-autocomplete-input valid" style="text-transform: uppercase;" maxlength="500" tabindex="104">
																	</div>
																	<div class="col-xs-24 col-120" style="margin: 0 40px; line-height: 30px;">
																		<a href="" onclick='getTax(this, "BaogiaTRUCK");' id="btnMsthue_BaogiaTRUCK">(kiểm tra)</a>
																	</div>	
																</div>
																<div class="form-group">
																	<div class="col-xs-24 col-120 text-left">
																		<label class="control-label">Email</label>
																	</div>
																	<div class="col-xs-24 col-fill-120">
																		<input id="inpEmail_BaogiaTRUCK" name="inpEmail_BaogiaTRUCK" value="" spellcheck="false" type="text" class="input-field ds_cong C Lookup form-control materail-input C" style="text-transform: uppercase;" maxlength="500" tabindex="104">
																	</div>
																</div>
															</div>
															<div class="modal-right-300">
																<div class="form-group">
																	<div class="col-xs-24 col-120 text-left">
																		<label class="control-label">Số điện thoại (*)</label>
																	</div>
																	<div class="col-xs-24 col-fill-120">
																		<input id="inpSdt_BaogiaTRUCK" name="inpSdt_BaogiaTRUCK" type="tel" placeholder="(555) 555-5555" autocomplete="tel" maxlength="14" pattern="[(][0-9]{3}[)] [0-9]{3}-[0-9]{4}" required class="input-field ma_kh C Lookup form-control materail-input C ui-autocomplete-input" autocomplete="off">
																		<!--<input value="" pattern="[0-9]" onkeypress="return (event.charCode !=8 && event.charCode ==0 || (event.charCode >= 48 && event.charCode <= 57))" required="" spellcheck="false" type="text" class="input-field ma_kh C Lookup form-control materail-input C ui-autocomplete-input" style="text-transform: uppercase;" maxlength="32" tabindex="96" autocomplete="off">-->																
																	</div>
																</div>													
																<div class="form-group">
																	<div class="col-xs-24 col-120 text-left">
																		<label class="control-label">Người liên hệ</label>
																	</div>
																	<div class="col-xs-24 col-fill-120">
																		<input value="" spellcheck="false" type="text" id="inpNguoilh_BaogiaTRUCK" class="input-field C Lookup form-control materail-input C" style="text-transform: uppercase;" maxlength="500" tabindex="104">
																	</div>		
																</div>
															</div>
															<div class="form-group">
																<div class="col-xs-24 col-120 text-left">
																	<label class="control-label">Tên khách hàng</label>
																</div>
																<div class="col-xs-24 col-fill-120">
																	<input value="" spellcheck="false" type="text" id="inpTenkh_BaogiaTRUCK" class="input-field C Lookup form-control materail-input C" style="text-transform: uppercase;" maxlength="500" tabindex="104">
																</div>													
															</div>
															<div class="form-group">
																<div class="col-xs-24 col-120 text-left">
																	<label class="control-label">Tên quốc tế</label>
																</div>
																<div class="col-xs-24 col-fill-120">
																	<input value="" spellcheck="false" type="text" id="inpTenqt_BaogiaTRUCK" class="input-field C Lookup form-control materail-input C" style="text-transform: uppercase;" maxlength="500" tabindex="104">
																</div>													
															</div>
															<div class="form-group">
																<div class="col-xs-24 col-120 text-left">
																	<label class="control-label">Địa chỉ</label>
																</div>
																<div class="col-xs-24 col-fill-120">
																	<input value="" spellcheck="false" type="text" id="inpDiachi_BaogiaTRUCK" class="input-field C Lookup form-control materail-input C" style="text-transform: uppercase;" maxlength="500" tabindex="104">
																</div>													
															</div>
														</div>
														<div class="form-horizontal" id='Body_Header_BaogiaTRUCK'>
														
														</div>
													</div>
													<div class="modal-body-tab">
														<div class="tab-form">
															<ul class="nav nav-tabs col-xs-24" style="margin-top: 10px;">
																<li class="active">
																	<a data-toggle="tab" class="li-tab s41_1" href="#s41_1">Chi tiết</a>
																</li>
																<li>
																	<ul class="nav nav-tabs col-xs-24 columns-dropdown" id="devel-generate-content-baogiaTRUCK">
																		<li>
																			<label class="control-label checkboxField">Cước</label>
																			<input id="cheBaogiaTRUCK1" type="checkbox" class="col-checkbox" checked="">
																		</li>
																		<!--
																		<li>
																			<label class="control-label checkboxField">Tiền nhập</label>
																			<input id="cheBaogiaTRUCK2" type="checkbox" class="col-checkbox" checked="">
																		</li>
																		<li>
																			<label class="control-label checkboxField">Tiền xuất</label>
																			<input id="cheBaogiaTRUCK3" type="checkbox" class="col-checkbox" checked="">
																		</li>
																		-->
																		<li>
																			<label class="control-label checkboxField">Phụ phí</label>
																			<input id="cheBaogiaTRUCK4" type="checkbox" class="col-checkbox" checked="">
																		</li>
																	</ul>
																</li>
																<li style="display: none;">
																	<a data-toggle="tab" class="li-tab s41_2" href="#s41_2">Chi phí khác</a>
																</li>
																<li style="display: none;">
																	<a data-toggle="tab" class="li-tab s41_3" href="#s41_3">Cảng chuyển tải</a>
																</li>
																<li style="display: none;">
																	<a data-toggle="tab" class="li-tab s41_4" href="#s41_4">Nơi hạ Container</a>
																</li>
																<li style="display: none;"><a data-toggle="tab" class="li-tab s41_5" href="#s41_5">Khác</a></li>
																<li style="display: none;"><a data-toggle="tab" class="li-tab s41_7" href="#s41_7">Đính kèm</a></li>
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
																			<table id="TABLE_BAOGIA_TRUCK_1" grid-index="0" class="table">
																				<colgroup>
																					<col style="width: auto;">
																					<col class="grid-colgroup id" style="width: 0px;display:none;">
																					<col class="grid-colgroup line" style="width: 0px;display:none;">
																					<col class="grid-colgroup ma_cong" style="width: 100px;">
																					<col class="grid-colgroup ten_cong" style="width: 200px;">
																					<col class="grid-colgroup ma_loai" style="width: 80px;display:none;">
																					<col class="grid-colgroup ten_loai" style="width: 200px;">
																					<col class="grid-colgroup so_luong" style="width: 100px;">
																					<col class="grid-colgroup ty_trong" style="width: 120px;">
																					<col class="grid-colgroup tong_trong" style="width: 120px;">
																					<col class="grid-colgroup soc_yn" style="width: 100px;">
																					<col class="grid-colgroup ct_km" style="width: 100px;display:none;">
																					<col class="grid-colgroup gia_nt1" style="width: 100px;display:none;">
																					<col class="grid-colgroup gia_nt2" style="width: 100px;display:none;">
																					<col class="grid-colgroup tien_nt2" style="width: 100px;display:none;">
																					<col class="grid-colgroup tl_ck" style="width: 100px;display:none;">
																					<col class="grid-colgroup ck_nt" style="width: 100px;display:none;">
																					<col class="grid-colgroup thue_suat" style="width: 100px;display:none;">
																					<col class="grid-colgroup thue_nt" style="width: 100px;display:none;">
																					<col class="grid-colgroup gia1" style="width: 100px;display:none;">
																					<col class="grid-colgroup gia2" style="width: 100px; display: none;">
																					<col class="grid-colgroup tien2" style="width: 100px; display: none;">
																					<col class="grid-colgroup ck" style="width: 100px;display:none;">
																					<col class="grid-colgroup thue" style="width: 100px;display:none;">
																					<col class="grid-colgroup dien_giai" style="width: 300px;">
																				</colgroup>
																				<thead>
																					<tr>
																						<th style="position: relative; z-index: 10; left: 0px; top: 0px;"></th>
																						<th class="grid-column id N" style="display: none; top: 0px;">
																							<div class="col-header-resize"></div><span></span>
																						</th>
																						<th class="grid-column line I" style="display: none; top: 0px;">
																							<div class="col-header-resize"></div><span>Dòng</span>
																						</th>
																						<th class="grid-column ma_cong C" style="top: 0px;">
																							<div class="col-header-resize"></div><span>Mã Container</span>
																						</th>
																						<th class="grid-column ten_cong C" style="top: 0px;">
																							<div class="col-header-resize"></div><span>Tên Container</span>
																						</th>
																						<th class="grid-column ma_loai C" style="display: none; top: 0px;">
																							<div class="col-header-resize"></div><span>Mã loại</span>
																						</th>
																						<th class="grid-column ten_loai C" style="top: 0px;">
																							<div class="col-header-resize"></div><span>Tên loại</span>
																						</th>
																						<th class="grid-column so_luong N" style="top: 0px;">
																							<div class="col-header-resize"></div><span>Số lượng</span>
																						</th>
																						<th class="grid-column ty_trong N" style="top: 0px;">
																							<div class="col-header-resize"></div><span>Trọng lượng (KGS)</span>
																						</th>
																						<th class="grid-column tong_trong N" style="top: 0px;">
																							<div class="col-header-resize"></div><span>Tổng trọng lượng (KGS)</span>
																						</th>
																						<th class="grid-column soc_yn B" style="top: 0px;">
																							<div class="col-header-resize"></div><span>SOC (Container của chủ hàng)</span>
																						</th>
																						<th class="grid-column ct_km C" style="display: none; top: 0px;">
																							<div class="col-header-resize"></div><span>Loại hàng</span>
																						</th>
																						<th class="grid-column gia_nt1 N" style="display: none; top: 0px;">
																							<div class="col-header-resize"></div><span>Giá chuẩn %s</span>
																						</th>
																						<th class="grid-column gia_nt2 N" style="display: none; top: 0px;">
																							<div class="col-header-resize"></div><span>Giá bán VND</span>
																						</th>
																						<th class="grid-column tien_nt2 N" style="display: none; top: 0px;">
																							<div class="col-header-resize"></div><span>Doanh số VND</span>
																						</th>
																						<th class="grid-column tl_ck N" style="display: none; top: 0px;">
																							<div class="col-header-resize"></div><span>Tl ck(%)</span>
																						</th>
																						<th class="grid-column ck_nt N" style="display: none; top: 0px;">
																							<div class="col-header-resize"></div><span>Ch.khấu %s</span>
																						</th>
																						<th class="grid-column thue_suat N" style="display: none; top: 0px;">
																							<div class="col-header-resize"></div><span>Thuế suất(%)</span>
																						</th>
																						<th class="grid-column thue_nt N" style="display: none; top: 0px;">
																							<div class="col-header-resize"></div><span>Thuế %s</span>
																						</th>
																						<th class="grid-column gia1 N" style="display: none; top: 0px;">
																							<div class="col-header-resize"></div><span>Giá chuẩn</span>
																						</th>
																						<th class="grid-column gia2 N" style="display: none; top: 0px;">
																							<div class="col-header-resize"></div><span>Giá bán</span>
																						</th>
																						<th class="grid-column tien2 N" style="display: none; top: 0px;">
																							<div class="col-header-resize"></div><span>Thành tiền</span>
																						</th>
																						<th class="grid-column ck N" style="display: none; top: 0px;">
																							<div class="col-header-resize"></div><span>Chiết khấu</span>
																						</th>
																						<th class="grid-column thue N" style="display: none; top: 0px;">
																							<div class="col-header-resize"></div><span>Thuế</span>
																						</th>
																						<th class="grid-column dien_giai C" style="top: 0px;">
																							<div class="col-header-resize"></div><span>Mô tả hàng hóa</span>
																						</th>
																					</tr>
																				</thead>
																				<tbody id="BODY_BaogiaTRUCK_1" class="data">
																					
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
																			<table id="BODY_BaogiaTRUCK_2" grid-index="1" class="table">
																				<colgroup>
																					<col style="width: auto;">
																					<col class="grid-colgroup id" style="width: 0px;display:none;">
																					<col class="grid-colgroup line" style="width: 0px;display:none;">
																					<col class="grid-colgroup ma_phi" style="width: 60px;">
																					<col class="grid-colgroup ten_phi" style="width: 200px;">
																					<col class="grid-colgroup ma_cong" style="width: 80px;">
																					<col class="grid-colgroup ten_cong" style="width: 0px;display:none;">
																					<col class="grid-colgroup ma_dk_phi" style="width: 0px;display:none;">
																					<col class="grid-colgroup ma_dvt" style="width: 60px;">
																					<col class="grid-colgroup ten_dvt" style="width: 0px;display:none;">
																					<col class="grid-colgroup so_luong" style="width: 70px;">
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
																				<tbody id="BODY_BaogiaTRUCK_2" class="data">
																					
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
													<div class="modal-body-fotter dis-none">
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
																<input value="0.00" id="t_tien_nt2_Baogia" spellcheck="false" type="text" class="input-field t_tien_nt2 N  txt-right form-control materail-input N" style="font-weight: bold;" disabled="" maxlength="13" tabindex="204">
															</div>
															<div class="col-xs-24 col-100">
																<input value="0" id="t_tien2_Baogia" spellcheck="false" type="text" class="input-field t_tien2 N  txt-right form-control materail-input N" tabstop="0" style="font-weight: bold;" disabled="" maxlength="13" tabindex="205">
															</div>
															<div class="col-xs-24 col-100">
																<input value="0" id="t_tt_Baogia" spellcheck="false" type="text" class="input-field t_tt N  txt-right form-control materail-input N" style="font-weight: bold;" disabled="" maxlength="13" tabindex="206">
															</div>
															<div class="col-xs-24 col-80 dis-none">
																<label class="control-label t_tl_ln">% Lợi nhuận</label>
															</div>
															<div class="col-xs-24 col-60 dis-none">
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
										<div class="modal-footer grab-bot">
											<img id="WAIT_s41" class="dir-icon-loading" style="display:none" src="../Images/ic_loading.gif">
											<button type="submit" data-checkform="true" class="btn btn-primary text-white py-2 px-4" style="margin-right: auto; margin-left: auto;background-color: #d78430 !important; padding: 0 45px; height: 42px !important;" title="Thêm" id="btnLuuBaogiaTRUCK">Yêu cầu báo giá</button>
											<!--
											<button type="button" title="" btnid="printForm" class="btn btn-default" tabindex="213">In</button>
											<button type="button" title="" btnid="deleteForm" class="btn btn-default" tabindex="214">Xóa</button>
											<button type="button" title="Sửa (Ctrl + E, Alt + E)" btnid="editForm" class="btn btn-default" tabindex="215">Sửa</button>
											<button type="button" title="Hủy (ESC)" btnid="cancel" class="btn btn-default" tabindex="216">Hủy</button>
											-->
										</div>
									</div>
								</form>
							</div>
						</div>
						
						
						<div id="DIR_BaogiaLCL_Dir" class="dir modal" role="dialog">
							<div class="modal-dialog modal-dialog-lg ui-draggable" role="document">
								<form autocomplete="off" spellcheck="false" class="form-horizontal" id="form_BaogiaLCL1" name="form_BaogiaLCL1">
									<div class="modal-content" id="resize_BaogiaLCL">
										<div class="modal-header ui-draggable-handle grab-zone">
											<button type="button" btnid="cancel" id="btnCancel" onclick='closePopup("DIR_BaogiaLCL_Dir", event)' class="btn-close-form">
												<span class="icon-close-form">✖</span>
											</button>
											<button type="button" btnid="zoom" class="btn-close-form dis-none mobile-hide dis-none">
												<span class="icon-close-form" style="font-size: 20px;">□</span>
											</button>
											<button type="button" btnid="@info" class="btn-close-form dis-none">
												<span class="icon-close-form" style="font-size: 20px;">𝒾</span>
											</button>
											<p class="text-title-form">Yêu cầu báo giá vận chuyển hàng biển LCL</p>
										</div>
										<div class="modal-body" style="min-height: 0px;">
											<div class="form-horizontal">
												<div class="row">				
													<div class="modal-body-header">
														<div class="form-horizontal" id="Header_BaogiaLCL">
															<div class="modal-left-240">
																<div class="form-group">
																	<div class="col-xs-24 col-120"><label class="control-label ma_noi_di">Nơi đi</label></div>
																	<div class="col-xs-24 col-120"><input id="inp_CangDi_BaogiaLCL" value="" spellcheck="false" type="text" class="input-field ma_noi_di C Lookup form-control materail-input C" style="text-transform: uppercase;" maxlength="32" tabindex="59"><span class="icon-lookup btn-lookup" data-toggle="modal"></span></div>
																	<div class="col-xs-24 col-150"><input id="txt_CangDi_BaogiaLCL" value="" spellcheck="false" type="text" class="input-field ten_noi_di C  form-control materail-input C" tabstop="0" style="" readonly="" tabindex="60"></div>
																	<div class="col-xs-24 col-120"><label class="control-label ma_dk_gh">Điều kiện giao hàng</label></div>
																	<div class="col-xs-24 col-70"><select class="input-field ma_dk_gh C form-control materail-input" style="" tabindex="61">
																			<option value="1">CFS</option>
																			<option value="2">CY</option>
																			<option value="3">DOOR</option>
																		</select></div>
																</div>
																<div class="form-group">
																	<div class="col-xs-24 col-120"><label class="control-label ma_noi_den">Nơi đến</label></div>
																	<div class="col-xs-24 col-120"><input id="inp_CangDen_BaogiaLCL" value="" spellcheck="false" type="text" class="input-field ma_noi_den C Lookup form-control materail-input C" style="text-transform: uppercase;" maxlength="32" tabindex="62"><span class="icon-lookup btn-lookup" data-toggle="modal"></span></div>
																	<div class="col-xs-24 col-150"><input id="txt_CangDen_BaogiaLCL" value="" spellcheck="false" type="text" class="input-field ten_noi_den C  form-control materail-input C" tabstop="0" style="" readonly="" tabindex="63"></div>
																	<div class="col-xs-24 col-120"><label class="control-label ma_dk_nh">Điều kiện nhận hàng</label></div>
																	<div class="col-xs-24 col-70"><select class="input-field ma_dk_nh C form-control materail-input" style="" tabindex="64">
																			<option value="1">CFS</option>
																			<option value="2">CY</option>
																			<option value="3">DOOR</option>
																		</select></div>
																</div>
																<div class="form-group">
																	<div class="col-xs-24 col-120"><label class="control-label ngay_hl">Ngày hiệu lực </label></div>
																	<div class="col-xs-24 col-120">
																		<input id="inpNgayhl_BaogiaLCL" value="" spellcheck="false" type="text" class="input-field ngay_hl D form-control materail-input D dt-FromTo" style="" tabindex="65">
																		<span onclick="setDatetimeFocus('inpNgayhl_BaogiaLCL', 'inpNgayhl_BaogiaLCL')" class="btn-lookup btn-calendar"></span>
																	</div>
																	<div class="col-xs-24 col-120"><input value="" spellcheck="false" type="text" 
																			class="input-field di_ngay C  form-control materail-input C" tabstop="0" style="" readonly="" 
																			tabindex="66"></div>
																	<div class="col-xs-24 col-100"><label class="control-label ngay_hld">Hiệu lực đến</label></div>
																	<div class="col-xs-24 col-100">
																		<input id="inpNgayhhl_BaogiaLCL" value="" spellcheck="false" type="text" class="input-field ngay_hld D  form-control materail-input D dt-FromTo" style="" tabindex="67">
																		<span onclick="setDatetimeFocus('inpNgayhhl_BaogiaLCL', 'inpNgayhhl_BaogiaLCL')" class="btn-lookup btn-calendar"></span></div>
																</div>
																<div class="form-group">
																	<div class="col-xs-24 col-120"><label class="control-label dien_giai">Diễn giải</label></div>
																	<div class="col-xs-24 col-fill-120"><input id="inpDiengiai_BaogiaLCL" name="inpDiengiai_BaogiaLCL" value="" spellcheck="false" type="text"
																			class="input-field dien_giai C  form-control materail-input C" style="" maxlength="256" tabindex="68">
																	</div>
																</div>
																<div class="form-group">
																	<div class="col-xs-24 col-140"><label class="control-label tt">Thông tin khách hàng </label></div>
																	<div class="col-xs-24 col-0"><input value="" spellcheck="false" type="text"
																			class="input-field tt C  form-control materail-input C" tabstop="0" style="" readonly="" tabindex="69">
																	</div>
																	<div class="col-xs-24 col-180">
																		<select class="input-field ma_gd C form-control materail-input" style="" onchange="showDiv('shlb-khachhangLCL', 'ship-khachhangLCL', this)" tabindex="70">
																			<option value="KN">Khách hàng mới</option>
																			<option value="KC">Khách hàng đã sử dụng</option>
																		</select>
																	</div>
																	<div class="col-xs-24 col-100" style="display: none;" id="shlb-khachhangLCL"><label class="control-label ma_kh">Mã khách hàng</label></div>
																	<div class="col-xs-24 col-fill-420" style="display: none;" id="ship-khachhangLCL"><input value="" spellcheck="false" id="inpMakh_BaogiaLCL" type="text" class="input-field ma_kh C Lookup form-control materail-input C" style="text-transform: uppercase;" maxlength="32" tabindex="72">
																		<span class="icon-lookup btn-lookup" data-toggle="modal" id="icon-dmkhLCL" onclick="showPopup('DIR_LCL_Khachhang', 'resize_LCL_Khachhang', event)"></span>
																	</div>
																</div>
															</div>
															<div class="modal-right-240">
																<div class="form-group">
																	<div class="col-xs-24 col-60"><label class="control-label unit_id">Đơn vị</label></div>
																	<div class="col-xs-24 col-180"><select class="input-field unit_id I form-control materail-input" tabstop="0" style="" tabindex="80" disabled="disabled">
																			<option value="1" selected="">Văn Phòng Công Ty</option>
																			<option value="2">Trạm An Sương</option>
																			<option value="3">Trạm Tỉnh Lộ 8</option>
																			<option value="4">Trạm Long An</option>
																		</select></div>
																</div>
																<div class="form-group form-group-hidden">
																	<div class="col-xs-24 col-60"><label class="control-label i_so_ct">Số tăng</label></div>
																	<div class="col-xs-24 col-60"><input value="128" spellcheck="false" type="text" class="input-field i_so_ct C  form-control materail-input C" tabstop="0" style="" tabindex="81"></div>
																</div>
																<div class="form-group form-group-hidden">
																	<div class="col-xs-24 col-60"><label class="control-label ma_nk">Quyển/Số ct</label></div>
																	<div class="col-xs-24 col-60"><input value="" spellcheck="false" type="text" class="input-field ma_nk C Lookup form-control materail-input C" tabstop="0" style="text-transform: uppercase;" maxlength="32" tabindex="82"><span class="icon-lookup btn-lookup" data-toggle="modal"></span></div>
																	<div class="col-xs-24 col-100"><input value="" spellcheck="false" type="text" class="input-field ten_nk C  form-control materail-input C" tabstop="0" style="" readonly="" tabindex="83"></div>
																</div>
																<div class="form-group">
																	<div class="col-xs-24 col-120"><label class="control-label so_ct">Số c/từ</label></div>
																	<div class="col-xs-24 col-120"><input value="128" spellcheck="false" type="text" class="input-field so_ct C  form-control materail-input C" style="text-transform: uppercase;" maxlength="32" tabindex="84"></div>
																</div>
																<div class="form-group">
																	<div class="col-xs-24 col-120"><label class="control-label ngay_ct">Ngày chứng từ</label></div>
																	<div class="col-xs-24 col-120"><input value="26/06/2023" spellcheck="false" type="text" class="input-field ngay_ct D  form-control materail-input D" style="" tabindex="85"><span class="btn-lookup btn-calendar"></span></div>
																</div>
																<div class="form-group form-group-hidden">
																	<div class="col-xs-24 col-120"><label class="control-label ngay_lct">Ngày lập ct</label></div>
																	<div class="col-xs-24 col-120"><input value="26/06/2023" spellcheck="false" type="text" class="input-field ngay_lct D  form-control materail-input D" tabstop="0" style="" disabled="" tabindex="86"><span class="btn-lookup btn-calendar"></span></div>
																</div>
																<div class="form-group form-group-hidden">
																	<div class="col-xs-24 col-60"><label class="control-label ma_nt">Tỷ giá</label></div>
																	<div class="col-xs-24 col-60"><select class="input-field ma_nt C form-control materail-input" tabstop="0" style="" tabindex="87">
																			<option value="VND">VND</option>
																			<option value="USD">USD</option>
																			<option value="JPY">JPY</option>
																			<option value="THB">THB</option>
																		</select></div>
																	<div class="col-xs-24 col-120"><input value="1" spellcheck="false" type="text" class="input-field ty_gia N  txt-right form-control materail-input N" tabstop="0" style="" maxlength="11" tabindex="88"></div>
																</div>
																<div class="form-group">
																	<div class="col-xs-24 col-60"><label class="control-label status">Trạng thái</label></div>
																	<div class="col-xs-24 col-180"><select class="input-field status C form-control materail-input" tabstop="0" style="" tabindex="89">
																			<option value="1">Gửi yêu cầu báo giá</option>
																		</select></div>
																</div>
															</div>
														</div>
														<div class="form-horizontal">
															<div class="modal-left-300">
																<div class="form-group">
																	<div class="col-xs-24 col-120 text-left">
																		<label class="control-label">Mã số thuế</label>
																	</div>
																	<div class="col-xs-24 col-fill-360">
																		<input value="" spellcheck="false" type="text" id="inpMsthue_BaogiaLCL" name="inpMsthue_BaogiaLCL" class="input-field C Lookup form-control materail-input C ui-autocomplete-input valid" style="text-transform: uppercase;" maxlength="500" tabindex="104">
																	</div>
																	<div class="col-xs-24 col-120" style="margin: 0 40px; line-height: 30px;">
																		<a href="" onclick='getTax(this, "BaogiaLCL");' id="btnMsthue_BaogiaLCL">(kiểm tra)</a>
																	</div>	
																</div>
																<div class="form-group">
																	<div class="col-xs-24 col-120 text-left">
																		<label class="control-label">Email</label>
																	</div>
																	<div class="col-xs-24 col-fill-120">
																		<input id="inpEmail_BaogiaLCL" name="inpEmail_BaogiaLCL" value="" spellcheck="false" type="text" class="input-field ds_cong C Lookup form-control materail-input C" style="text-transform: uppercase;" maxlength="500" tabindex="104">
																	</div>
																</div>
															</div>
															<div class="modal-right-300">
																<div class="form-group">
																	<div class="col-xs-24 col-120 text-left">
																		<label class="control-label">Số điện thoại (*)</label>
																	</div>
																	<div class="col-xs-24 col-fill-120">
																		<input id="inpSdt_BaogiaLCL" name="inpSdt_BaogiaLCL" type="tel" placeholder="(555) 555-5555" autocomplete="tel" maxlength="14" pattern="[(][0-9]{3}[)] [0-9]{3}-[0-9]{4}" required class="input-field ma_kh C Lookup form-control materail-input C ui-autocomplete-input" autocomplete="off">
																		<!--<input value="" pattern="[0-9]" onkeypress="return (event.charCode !=8 && event.charCode ==0 || (event.charCode >= 48 && event.charCode <= 57))" required="" spellcheck="false" type="text" class="input-field ma_kh C Lookup form-control materail-input C ui-autocomplete-input" style="text-transform: uppercase;" maxlength="32" tabindex="96" autocomplete="off">-->																
																	</div>
																</div>													
																<div class="form-group">
																	<div class="col-xs-24 col-120 text-left">
																		<label class="control-label">Người liên hệ</label>
																	</div>
																	<div class="col-xs-24 col-fill-120">
																		<input value="" spellcheck="false" type="text" id="inpNguoilh_BaogiaLCL" class="input-field C Lookup form-control materail-input C" style="text-transform: uppercase;" maxlength="500" tabindex="104">
																	</div>		
																</div>
															</div>
															<div class="form-group">
																<div class="col-xs-24 col-120 text-left">
																	<label class="control-label">Tên khách hàng</label>
																</div>
																<div class="col-xs-24 col-fill-120">
																	<input value="" spellcheck="false" type="text" id="inpTenkh_BaogiaLCL" class="input-field C Lookup form-control materail-input C" style="text-transform: uppercase;" maxlength="500" tabindex="104">
																</div>													
															</div>
															<div class="form-group">
																<div class="col-xs-24 col-120 text-left">
																	<label class="control-label">Tên quốc tế</label>
																</div>
																<div class="col-xs-24 col-fill-120">
																	<input value="" spellcheck="false" type="text" id="inpTenqt_BaogiaLCL" class="input-field C Lookup form-control materail-input C" style="text-transform: uppercase;" maxlength="500" tabindex="104">
																</div>													
															</div>
															<div class="form-group">
																<div class="col-xs-24 col-120 text-left">
																	<label class="control-label">Địa chỉ</label>
																</div>
																<div class="col-xs-24 col-fill-120">
																	<input value="" spellcheck="false" type="text" id="inpDiachi_BaogiaLCL" class="input-field C Lookup form-control materail-input C" style="text-transform: uppercase;" maxlength="500" tabindex="104">
																</div>													
															</div>
														</div>
														<div class="form-horizontal" id='Body_Header_BaogiaLCL'>
														
														</div>
													</div>
													<div class="modal-body-tab">
														<div class="tab-form">
															<ul class="nav nav-tabs col-xs-24" style="margin-top: 10px;">
																<li class="active">
																	<a data-toggle="tab" class="li-tab s41_1" href="#s41_1">Chi tiết</a>
																</li>
																<li>
																	<ul class="nav nav-tabs col-xs-24 columns-dropdown" id="devel-generate-content-baogiaLCL">
																		<li>
																			<label class="control-label checkboxField">Cước</label>
																			<input id="cheBaogiaLCL1" type="checkbox" class="col-checkbox" checked="">
																		</li>
																		<li>
																			<label class="control-label checkboxField">Tiền nhập</label>
																			<input id="cheBaogiaLCL2" type="checkbox" class="col-checkbox" checked="">
																		</li>
																		<li>
																			<label class="control-label checkboxField">Tiền xuất</label>
																			<input id="cheBaogiaLCL3" type="checkbox" class="col-checkbox" checked="">
																		</li>
																		<li>
																			<label class="control-label checkboxField">Phụ phí</label>
																			<input id="cheBaogiaLCL4" type="checkbox" class="col-checkbox" checked="">
																		</li>
																	</ul>
																</li>
																<li style="display: none;">
																	<a data-toggle="tab" class="li-tab s41_2" href="#s41_2">Chi phí khác</a>
																</li>
																<li style="display: none;">
																	<a data-toggle="tab" class="li-tab s41_3" href="#s41_3">Cảng chuyển tải</a>
																</li>
																<li style="display: none;">
																	<a data-toggle="tab" class="li-tab s41_4" href="#s41_4">Nơi hạ Container</a>
																</li>
																<li style="display: none;"><a data-toggle="tab" class="li-tab s41_5" href="#s41_5">Khác</a></li>
																<li style="display: none;"><a data-toggle="tab" class="li-tab s41_7" href="#s41_7">Đính kèm</a></li>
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
																			<table id="TABLE_BAOGIA_LCL_1" grid-index="0" class="table">
																				<colgroup>
																					<col style="width: auto;">
																					<col class="grid-colgroup id" style="width: 0px;display:none;">
																					<col class="grid-colgroup line" style="width: 0px;display:none;">
																					<col class="grid-colgroup ma_kien" style="width: 100px;">
																					<col class="grid-colgroup ten_kien" style="width: 100px;">
																					<col class="grid-colgroup ma_cong" style="width: 100px;display:none;">
																					<col class="grid-colgroup ten_cong" style="width: 200px;display:none;">
																					<col class="grid-colgroup so_luong" style="width: 100px;">
																					<col class="grid-colgroup ty_trong" style="width: 120px;">
																					<col class="grid-colgroup tong_trong" style="width: 120px;">
																					<col class="grid-colgroup ty_khoi" style="width: 120px;">
																					<col class="grid-colgroup tong_khoi" style="width: 120px;">
																					<col class="grid-colgroup ma_nhomhang" style="width: 100px;">
																					<col class="grid-colgroup tt_imo" style="width: 150px;">
																					<col class="grid-colgroup so_un" style="width: 150px;">
																					<col class="grid-colgroup ct_km" style="width: 100px;display:none;">
																					<col class="grid-colgroup gia_nt1" style="width: 100px;display:none;">
																					<col class="grid-colgroup gia_nt2" style="width: 100px;display:none;">
																					<col class="grid-colgroup tien_nt2" style="width: 100px;display:none;">
																					<col class="grid-colgroup tl_ck" style="width: 100px;display:none;">
																					<col class="grid-colgroup ck_nt" style="width: 100px;display:none;">
																					<col class="grid-colgroup thue_suat" style="width: 100px;display:none;">
																					<col class="grid-colgroup thue_nt" style="width: 100px;display:none;">
																					<col class="grid-colgroup gia1" style="width: 100px;display:none;">
																					<col class="grid-colgroup gia2" style="width: 100px; display: none;">
																					<col class="grid-colgroup tien2" style="width: 100px; display: none;">
																					<col class="grid-colgroup ck" style="width: 100px;display:none;">
																					<col class="grid-colgroup thue" style="width: 100px;display:none;">
																					<col class="grid-colgroup dien_giai" style="width: 300px;">
																				</colgroup>
																				<thead>
																					<tr>
																						<th style="position: relative; z-index: 10; left: 0px; top: 0px;"></th>
																						<th class="grid-column id N" style="display: none; top: 0px;">
																							<div class="col-header-resize"></div><span></span>
																						</th>
																						<th class="grid-column line I" style="display: none; top: 0px;">
																							<div class="col-header-resize"></div><span>Dòng</span>
																						</th>
																						<th class="grid-column ma_kien C" style="top: 0px;">
																							<div class="col-header-resize"></div><span>Mã kiện</span>
																						</th>
																						<th class="grid-column ten_kien C" style="top: 0px;">
																							<div class="col-header-resize"></div><span>Tên kiện</span>
																						</th>
																						<th class="grid-column ma_cong C" style="display: none; top: 0px;">
																							<div class="col-header-resize"></div><span>Mã Container</span>
																						</th>
																						<th class="grid-column ten_cong C" style="display: none; top: 0px;">
																							<div class="col-header-resize"></div><span>Tên Container</span>
																						</th>
																						<th class="grid-column so_luong N" style="top: 0px;">
																							<div class="col-header-resize"></div><span>Số lượng</span>
																						</th>
																						<th class="grid-column ty_trong N" style="top: 0px;">
																							<div class="col-header-resize"></div><span>Trọng lượng(KGS)</span>
																						</th>
																						<th class="grid-column tong_trong N" style="top: 0px;">
																							<div class="col-header-resize"></div><span>Tổng trọng lượng (KGS)</span>
																						</th>
																						<th class="grid-column ty_khoi N" style="top: 0px;">
																							<div class="col-header-resize"></div><span>Volume(CBM)</span>
																						</th>
																						<th class="grid-column tong_khoi N" style="top: 0px;">
																							<div class="col-header-resize"></div><span>Tổng Volume</span>
																						</th>
																						<th class="grid-column ma_nhomhang C" style="top: 0px;">
																							<div class="col-header-resize"></div><span>Nhóm hàng</span>
																						</th>
																						<th class="grid-column tt_imo C" style="top: 0px;">
																							<div class="col-header-resize"></div><span>Thông tin IMO</span>
																						</th>
																						<th class="grid-column so_un C" style="top: 0px;">
																							<div class="col-header-resize"></div><span>Số UN</span>
																						</th>
																						<th class="grid-column ct_km C" style="display: none; top: 0px;">
																							<div class="col-header-resize"></div><span>Loại hàng</span>
																						</th>
																						<th class="grid-column gia_nt1 N" style="display: none; top: 0px;">
																							<div class="col-header-resize"></div><span>Giá chuẩn %s</span>
																						</th>
																						<th class="grid-column gia_nt2 N" style="display: none; top: 0px;">
																							<div class="col-header-resize"></div><span>Giá bán VND</span>
																						</th>
																						<th class="grid-column tien_nt2 N" style="display: none; top: 0px;">
																							<div class="col-header-resize"></div><span>Doanh số VND</span>
																						</th>
																						<th class="grid-column tl_ck N" style="display: none; top: 0px;">
																							<div class="col-header-resize"></div><span>Tl ck(%)</span>
																						</th>
																						<th class="grid-column ck_nt N" style="display: none; top: 0px;">
																							<div class="col-header-resize"></div><span>Ch.khấu %s</span>
																						</th>
																						<th class="grid-column thue_suat N" style="display: none; top: 0px;">
																							<div class="col-header-resize"></div><span>Thuế suất(%)</span>
																						</th>
																						<th class="grid-column thue_nt N" style="display: none; top: 0px;">
																							<div class="col-header-resize"></div><span>Thuế %s</span>
																						</th>
																						<th class="grid-column gia1 N" style="display: none; top: 0px;">
																							<div class="col-header-resize"></div><span>Giá chuẩn</span>
																						</th>
																						<th class="grid-column gia2 N" style="display: none; top: 0px;">
																							<div class="col-header-resize"></div><span>Giá bán</span>
																						</th>
																						<th class="grid-column tien2 N" style="display: none; top: 0px;">
																							<div class="col-header-resize"></div><span>Thành tiền</span>
																						</th>
																						<th class="grid-column ck N" style="display: none; top: 0px;">
																							<div class="col-header-resize"></div><span>Chiết khấu</span>
																						</th>
																						<th class="grid-column thue N" style="display: none; top: 0px;">
																							<div class="col-header-resize"></div><span>Thuế</span>
																						</th>
																						<th class="grid-column dien_giai C" style="top: 0px;">
																							<div class="col-header-resize"></div><span>Mô tả hàng hóa</span>
																						</th>
																					</tr>
																				</thead>
																				<tbody id="BODY_BaogiaLCL_1" class="data">
																					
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
																			<table id="BODY_BaogiaLCL_2" grid-index="1" class="table">
																				<colgroup>
																					<col style="width: auto;">
																					<col class="grid-colgroup id" style="width: 0px;display:none;">
																					<col class="grid-colgroup line" style="width: 0px;display:none;">
																					<col class="grid-colgroup ma_phi" style="width: 60px;">
																					<col class="grid-colgroup ten_phi" style="width: 200px;">
																					<col class="grid-colgroup ma_cong" style="width: 80px;">
																					<col class="grid-colgroup ten_cong" style="width: 0px;display:none;">
																					<col class="grid-colgroup ma_dk_phi" style="width: 0px;display:none;">
																					<col class="grid-colgroup ma_dvt" style="width: 60px;">
																					<col class="grid-colgroup ten_dvt" style="width: 0px;display:none;">
																					<col class="grid-colgroup so_luong" style="width: 70px;">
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
																				<tbody id="BODY_BaogiaLCL_2" class="data">
																					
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
													<div class="modal-body-fotter dis-none">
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
																<input value="0.00" id="t_tien_nt2_Baogia" spellcheck="false" type="text" class="input-field t_tien_nt2 N  txt-right form-control materail-input N" style="font-weight: bold;" disabled="" maxlength="13" tabindex="204">
															</div>
															<div class="col-xs-24 col-100">
																<input value="0" id="t_tien2_Baogia" spellcheck="false" type="text" class="input-field t_tien2 N  txt-right form-control materail-input N" tabstop="0" style="font-weight: bold;" disabled="" maxlength="13" tabindex="205">
															</div>
															<div class="col-xs-24 col-100">
																<input value="0" id="t_tt_Baogia" spellcheck="false" type="text" class="input-field t_tt N  txt-right form-control materail-input N" style="font-weight: bold;" disabled="" maxlength="13" tabindex="206">
															</div>
															<div class="col-xs-24 col-80 dis-none">
																<label class="control-label t_tl_ln">% Lợi nhuận</label>
															</div>
															<div class="col-xs-24 col-60 dis-none">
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
										<div class="modal-footer grab-bot">
											<img id="WAIT_s41" class="dir-icon-loading" style="display:none" src="../Images/ic_loading.gif">
											<button type="submit" data-checkform="true" class="btn btn-primary text-white py-2 px-4" style="margin-right: auto; margin-left: auto;background-color: #d78430 !important; padding: 0 45px; height: 42px !important;" title="Thêm" id="btnLuuBaogiaLCL">Yêu cầu báo giá</button>
											<!--
											<button type="button" title="" btnid="printForm" class="btn btn-default" tabindex="213">In</button>
											<button type="button" title="" btnid="deleteForm" class="btn btn-default" tabindex="214">Xóa</button>
											<button type="button" title="Sửa (Ctrl + E, Alt + E)" btnid="editForm" class="btn btn-default" tabindex="215">Sửa</button>
											<button type="button" title="Hủy (ESC)" btnid="cancel" class="btn btn-default" tabindex="216">Hủy</button>
											-->
										</div>
									</div>
								</form>
							</div>
						</div>
						
						
						<div id="DIR_BaogiaAIR_Dir" class="dir modal" role="dialog">
							<div class="modal-dialog modal-dialog-lg ui-draggable" role="document">
								<form autocomplete="off" spellcheck="false" class="form-horizontal" id="form_BaogiaAIR1" name="form_BaogiaAIR1">
									<div class="modal-content" id="resize_BaogiaAIR">
										<div class="modal-header ui-draggable-handle grab-zone">
											<button type="button" btnid="cancel" id="btnCancel" onclick='closePopup("DIR_BaogiaAIR_Dir", event)' class="btn-close-form">
												<span class="icon-close-form">✖</span>
											</button>
											<button type="button" btnid="zoom" class="btn-close-form dis-none mobile-hide dis-none">
												<span class="icon-close-form" style="font-size: 20px;">□</span>
											</button>
											<button type="button" btnid="@info" class="btn-close-form dis-none">
												<span class="icon-close-form" style="font-size: 20px;">𝒾</span>
											</button>
											<p class="text-title-form">Yêu cầu báo giá vận chuyển hàng biển AIR</p>
										</div>
										<div class="modal-body" style="min-height: 0px;">
											<div class="form-horizontal">
												<div class="row">				
													<div class="modal-body-header">
														<div class="form-horizontal" id="Header_BaogiaAIR">
															<div class="modal-left-240">
																<div class="form-group">
																	<div class="col-xs-24 col-120"><label class="control-label ma_noi_di">Nơi đi</label></div>
																	<div class="col-xs-24 col-120"><input id="inp_CangDi_BaogiaAIR" value="" spellcheck="false" type="text" class="input-field ma_noi_di C Lookup form-control materail-input C" style="text-transform: uppercase;" maxlength="32" tabindex="59"><span class="icon-lookup btn-lookup" data-toggle="modal"></span></div>
																	<div class="col-xs-24 col-150"><input id="txt_CangDi_BaogiaAIR" value="" spellcheck="false" type="text" class="input-field ten_noi_di C  form-control materail-input C" tabstop="0" style="" readonly="" tabindex="60"></div>
																	<div class="col-xs-24 col-120"><label class="control-label ma_dk_gh">Điều kiện giao hàng</label></div>
																	<div class="col-xs-24 col-70"><select class="input-field ma_dk_gh C form-control materail-input" style="" tabindex="61">
																			<option value="1">CFS</option>
																			<option value="2">CY</option>
																			<option value="3">DOOR</option>
																		</select></div>
																</div>
																<div class="form-group">
																	<div class="col-xs-24 col-120"><label class="control-label ma_noi_den">Nơi đến</label></div>
																	<div class="col-xs-24 col-120"><input id="inp_CangDen_BaogiaAIR" value="" spellcheck="false" type="text" class="input-field ma_noi_den C Lookup form-control materail-input C" style="text-transform: uppercase;" maxlength="32" tabindex="62"><span class="icon-lookup btn-lookup" data-toggle="modal"></span></div>
																	<div class="col-xs-24 col-150"><input id="txt_CangDen_BaogiaAIR" value="" spellcheck="false" type="text" class="input-field ten_noi_den C  form-control materail-input C" tabstop="0" style="" readonly="" tabindex="63"></div>
																	<div class="col-xs-24 col-120"><label class="control-label ma_dk_nh">Điều kiện nhận hàng</label></div>
																	<div class="col-xs-24 col-70"><select class="input-field ma_dk_nh C form-control materail-input" style="" tabindex="64">
																			<option value="1">CFS</option>
																			<option value="2">CY</option>
																			<option value="3">DOOR</option>
																		</select></div>
																</div>
																<div class="form-group">
																	<div class="col-xs-24 col-120"><label class="control-label ngay_hl">Ngày hiệu lực </label></div>
																	<div class="col-xs-24 col-120">
																		<input id="inpNgayhl_BaogiaAIR" value="" spellcheck="false" type="text" class="input-field ngay_hl D form-control materail-input D dt-FromTo" style="" tabindex="65">
																		<span onclick="setDatetimeFocus('inpNgayhl_BaogiaAIR', 'inpNgayhl_BaogiaAIR')" class="btn-lookup btn-calendar"></span>
																	</div>
																	<div class="col-xs-24 col-120"><input value="" spellcheck="false" type="text" 
																			class="input-field di_ngay C  form-control materail-input C" tabstop="0" style="" readonly="" 
																			tabindex="66"></div>
																	<div class="col-xs-24 col-100"><label class="control-label ngay_hld">Hiệu lực đến</label></div>
																	<div class="col-xs-24 col-100">
																		<input id="inpNgayhhl_BaogiaAIR" value="" spellcheck="false" type="text" class="input-field ngay_hld D  form-control materail-input D dt-FromTo" style="" tabindex="67">
																		<span onclick="setDatetimeFocus('inpNgayhhl_BaogiaAIR', 'inpNgayhhl_BaogiaAIR')" class="btn-lookup btn-calendar"></span></div>
																</div>
																<div class="form-group">
																	<div class="col-xs-24 col-120"><label class="control-label dien_giai">Diễn giải</label></div>
																	<div class="col-xs-24 col-fill-120"><input id="inpDiengiai_BaogiaAIR" name="inpDiengiai_BaogiaAIR" value="" spellcheck="false" type="text"
																			class="input-field dien_giai C  form-control materail-input C" style="" maxlength="256" tabindex="68">
																	</div>
																</div>
																<div class="form-group">
																	<div class="col-xs-24 col-140"><label class="control-label tt">Thông tin khách hàng </label></div>
																	<div class="col-xs-24 col-0"><input value="" spellcheck="false" type="text"
																			class="input-field tt C  form-control materail-input C" tabstop="0" style="" readonly="" tabindex="69">
																	</div>
																	<div class="col-xs-24 col-180">
																		<select class="input-field ma_gd C form-control materail-input" style="" onchange="showDiv('shlb-khachhangAIR', 'ship-khachhangAIR', this)" tabindex="70">
																			<option value="KN">Khách hàng mới</option>
																			<option value="KC">Khách hàng đã sử dụng</option>
																		</select>
																	</div>
																	<div class="col-xs-24 col-100" style="display: none;" id="shlb-khachhangAIR"><label class="control-label ma_kh">Mã khách hàng</label></div>
																	<div class="col-xs-24 col-fill-420" style="display: none;" id="ship-khachhangAIR"><input value="" spellcheck="false" id="inpMakh_BaogiaAIR" type="text" class="input-field ma_kh C Lookup form-control materail-input C" style="text-transform: uppercase;" maxlength="32" tabindex="72">
																		<span class="icon-lookup btn-lookup" data-toggle="modal" id="icon-dmkhAIR" onclick="showPopup('DIR_AIR_Khachhang', 'resize_AIR_Khachhang', event)"></span>
																	</div>
																</div>
															</div>
															<div class="modal-right-240">
																<div class="form-group">
																	<div class="col-xs-24 col-60"><label class="control-label unit_id">Đơn vị</label></div>
																	<div class="col-xs-24 col-180"><select class="input-field unit_id I form-control materail-input" tabstop="0" style="" tabindex="80" disabled="disabled">
																			<option value="1" selected="">Văn Phòng Công Ty</option>
																			<option value="2">Trạm An Sương</option>
																			<option value="3">Trạm Tỉnh Lộ 8</option>
																			<option value="4">Trạm Long An</option>
																		</select></div>
																</div>
																<div class="form-group form-group-hidden">
																	<div class="col-xs-24 col-60"><label class="control-label i_so_ct">Số tăng</label></div>
																	<div class="col-xs-24 col-60"><input value="128" spellcheck="false" type="text" class="input-field i_so_ct C  form-control materail-input C" tabstop="0" style="" tabindex="81"></div>
																</div>
																<div class="form-group form-group-hidden">
																	<div class="col-xs-24 col-60"><label class="control-label ma_nk">Quyển/Số ct</label></div>
																	<div class="col-xs-24 col-60"><input value="" spellcheck="false" type="text" class="input-field ma_nk C Lookup form-control materail-input C" tabstop="0" style="text-transform: uppercase;" maxlength="32" tabindex="82"><span class="icon-lookup btn-lookup" data-toggle="modal"></span></div>
																	<div class="col-xs-24 col-100"><input value="" spellcheck="false" type="text" class="input-field ten_nk C  form-control materail-input C" tabstop="0" style="" readonly="" tabindex="83"></div>
																</div>
																<div class="form-group">
																	<div class="col-xs-24 col-120"><label class="control-label so_ct">Số c/từ</label></div>
																	<div class="col-xs-24 col-120"><input value="128" spellcheck="false" type="text" class="input-field so_ct C  form-control materail-input C" style="text-transform: uppercase;" maxlength="32" tabindex="84"></div>
																</div>
																<div class="form-group">
																	<div class="col-xs-24 col-120"><label class="control-label ngay_ct">Ngày chứng từ</label></div>
																	<div class="col-xs-24 col-120"><input value="26/06/2023" spellcheck="false" type="text" class="input-field ngay_ct D  form-control materail-input D" style="" tabindex="85"><span class="btn-lookup btn-calendar"></span></div>
																</div>
																<div class="form-group form-group-hidden">
																	<div class="col-xs-24 col-120"><label class="control-label ngay_lct">Ngày lập ct</label></div>
																	<div class="col-xs-24 col-120"><input value="26/06/2023" spellcheck="false" type="text" class="input-field ngay_lct D  form-control materail-input D" tabstop="0" style="" disabled="" tabindex="86"><span class="btn-lookup btn-calendar"></span></div>
																</div>
																<div class="form-group form-group-hidden">
																	<div class="col-xs-24 col-60"><label class="control-label ma_nt">Tỷ giá</label></div>
																	<div class="col-xs-24 col-60"><select class="input-field ma_nt C form-control materail-input" tabstop="0" style="" tabindex="87">
																			<option value="VND">VND</option>
																			<option value="USD">USD</option>
																			<option value="JPY">JPY</option>
																			<option value="THB">THB</option>
																		</select></div>
																	<div class="col-xs-24 col-120"><input value="1" spellcheck="false" type="text" class="input-field ty_gia N  txt-right form-control materail-input N" tabstop="0" style="" maxlength="11" tabindex="88"></div>
																</div>
																<div class="form-group">
																	<div class="col-xs-24 col-60"><label class="control-label status">Trạng thái</label></div>
																	<div class="col-xs-24 col-180"><select class="input-field status C form-control materail-input" tabstop="0" style="" tabindex="89">
																			<option value="1">Gửi yêu cầu báo giá</option>
																		</select></div>
																</div>
															</div>
														</div>
														<div class="form-horizontal">
															<div class="modal-left-300">
																<div class="form-group">
																	<div class="col-xs-24 col-120 text-left">
																		<label class="control-label">Mã số thuế</label>
																	</div>
																	<div class="col-xs-24 col-fill-360">
																		<input value="" spellcheck="false" type="text" id="inpMsthue_BaogiaAIR" name="inpMsthue_BaogiaAIR" class="input-field C Lookup form-control materail-input C ui-autocomplete-input valid" style="text-transform: uppercase;" maxlength="500" tabindex="104">
																	</div>
																	<div class="col-xs-24 col-120" style="margin: 0 40px; line-height: 30px;">
																		<a href="" onclick='getTax(this, "BaogiaAIR");' id="btnMsthue_BaogiaAIR">(kiểm tra)</a>
																	</div>	
																</div>
																<div class="form-group">
																	<div class="col-xs-24 col-120 text-left">
																		<label class="control-label">Email</label>
																	</div>
																	<div class="col-xs-24 col-fill-120">
																		<input id="inpEmail_BaogiaAIR" name="inpEmail_BaogiaAIR" value="" spellcheck="false" type="text" class="input-field ds_cong C Lookup form-control materail-input C" style="text-transform: uppercase;" maxlength="500" tabindex="104">
																	</div>
																</div>
															</div>
															<div class="modal-right-300">
																<div class="form-group">
																	<div class="col-xs-24 col-120 text-left">
																		<label class="control-label">Số điện thoại (*)</label>
																	</div>
																	<div class="col-xs-24 col-fill-120">
																		<input id="inpSdt_BaogiaAIR" name="inpSdt_BaogiaAIR" type="tel" placeholder="(555) 555-5555" autocomplete="tel" maxlength="14" pattern="[(][0-9]{3}[)] [0-9]{3}-[0-9]{4}" required class="input-field ma_kh C Lookup form-control materail-input C ui-autocomplete-input" autocomplete="off">
																		<!--<input value="" pattern="[0-9]" onkeypress="return (event.charCode !=8 && event.charCode ==0 || (event.charCode >= 48 && event.charCode <= 57))" required="" spellcheck="false" type="text" class="input-field ma_kh C Lookup form-control materail-input C ui-autocomplete-input" style="text-transform: uppercase;" maxlength="32" tabindex="96" autocomplete="off">-->																
																	</div>
																</div>													
																<div class="form-group">
																	<div class="col-xs-24 col-120 text-left">
																		<label class="control-label">Người liên hệ</label>
																	</div>
																	<div class="col-xs-24 col-fill-120">
																		<input value="" spellcheck="false" type="text" id="inpNguoilh_BaogiaAIR" class="input-field C Lookup form-control materail-input C" style="text-transform: uppercase;" maxlength="500" tabindex="104">
																	</div>		
																</div>
															</div>
															<div class="form-group">
																<div class="col-xs-24 col-120 text-left">
																	<label class="control-label">Tên khách hàng</label>
																</div>
																<div class="col-xs-24 col-fill-120">
																	<input value="" spellcheck="false" type="text" id="inpTenkh_BaogiaAIR" class="input-field C Lookup form-control materail-input C" style="text-transform: uppercase;" maxlength="500" tabindex="104">
																</div>													
															</div>
															<div class="form-group">
																<div class="col-xs-24 col-120 text-left">
																	<label class="control-label">Tên quốc tế</label>
																</div>
																<div class="col-xs-24 col-fill-120">
																	<input value="" spellcheck="false" type="text" id="inpTenqt_BaogiaAIR" class="input-field C Lookup form-control materail-input C" style="text-transform: uppercase;" maxlength="500" tabindex="104">
																</div>													
															</div>
															<div class="form-group">
																<div class="col-xs-24 col-120 text-left">
																	<label class="control-label">Địa chỉ</label>
																</div>
																<div class="col-xs-24 col-fill-120">
																	<input value="" spellcheck="false" type="text" id="inpDiachi_BaogiaAIR" class="input-field C Lookup form-control materail-input C" style="text-transform: uppercase;" maxlength="500" tabindex="104">
																</div>													
															</div>
														</div>
														<div class="form-horizontal" id='Body_Header_BaogiaAIR'>
														
														</div>
													</div>
													<div class="modal-body-tab">
														<div class="tab-form">
															<ul class="nav nav-tabs col-xs-24" style="margin-top: 10px;">
																<li class="active">
																	<a data-toggle="tab" class="li-tab s41_1" href="#s41_1">Chi tiết</a>
																</li>
																<li>
																	<ul class="nav nav-tabs col-xs-24 columns-dropdown" id="devel-generate-content-baogiaAIR">
																		<li>
																			<label class="control-label checkboxField">Cước</label>
																			<input id="cheBaogiaAIR1" type="checkbox" class="col-checkbox" checked="">
																		</li>
																		<li>
																			<label class="control-label checkboxField">Tiền nhập</label>
																			<input id="cheBaogiaAIR2" type="checkbox" class="col-checkbox" checked="">
																		</li>
																		<li>
																			<label class="control-label checkboxField">Tiền xuất</label>
																			<input id="cheBaogiaAIR3" type="checkbox" class="col-checkbox" checked="">
																		</li>
																		<li>
																			<label class="control-label checkboxField">Phụ phí</label>
																			<input id="cheBaogiaAIR4" type="checkbox" class="col-checkbox" checked="">
																		</li>
																	</ul>
																</li>
																<li style="display: none;">
																	<a data-toggle="tab" class="li-tab s41_2" href="#s41_2">Chi phí khác</a>
																</li>
																<li style="display: none;">
																	<a data-toggle="tab" class="li-tab s41_3" href="#s41_3">Cảng chuyển tải</a>
																</li>
																<li style="display: none;">
																	<a data-toggle="tab" class="li-tab s41_4" href="#s41_4">Nơi hạ Container</a>
																</li>
																<li style="display: none;"><a data-toggle="tab" class="li-tab s41_5" href="#s41_5">Khác</a></li>
																<li style="display: none;"><a data-toggle="tab" class="li-tab s41_7" href="#s41_7">Đính kèm</a></li>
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
																			<table id="TABLE_BAOGIA_AIR_1" grid-index="0" class="table">
																				<colgroup>
																					<col style="width: auto;">
																					<col class="grid-colgroup id" style="width: 0px;display:none;">
																					<col class="grid-colgroup line" style="width: 0px;display:none;">
																					<col class="grid-colgroup ma_kien" style="width: 100px;">
																					<col class="grid-colgroup ten_kien" style="width: 100px;">
																					<col class="grid-colgroup ma_cong" style="width: 100px;display:none;">
																					<col class="grid-colgroup ten_cong" style="width: 200px;display:none;">
																					<col class="grid-colgroup so_luong" style="width: 100px;">
																					<col class="grid-colgroup ty_trong" style="width: 120px;">
																					<col class="grid-colgroup tong_trong" style="width: 120px;">
																					<col class="grid-colgroup ty_khoi" style="width: 120px;">
																					<col class="grid-colgroup tong_khoi" style="width: 120px;">
																					<col class="grid-colgroup ma_nhomhang" style="width: 100px;">
																					<col class="grid-colgroup tt_imo" style="width: 150px;">
																					<col class="grid-colgroup so_un" style="width: 150px;">
																					<col class="grid-colgroup ct_km" style="width: 100px;display:none;">
																					<col class="grid-colgroup gia_nt1" style="width: 100px;display:none;">
																					<col class="grid-colgroup gia_nt2" style="width: 100px;display:none;">
																					<col class="grid-colgroup tien_nt2" style="width: 100px;display:none;">
																					<col class="grid-colgroup tl_ck" style="width: 100px;display:none;">
																					<col class="grid-colgroup ck_nt" style="width: 100px;display:none;">
																					<col class="grid-colgroup thue_suat" style="width: 100px;display:none;">
																					<col class="grid-colgroup thue_nt" style="width: 100px;display:none;">
																					<col class="grid-colgroup gia1" style="width: 100px;display:none;">
																					<col class="grid-colgroup gia2" style="width: 100px; display: none;">
																					<col class="grid-colgroup tien2" style="width: 100px; display: none;">
																					<col class="grid-colgroup ck" style="width: 100px;display:none;">
																					<col class="grid-colgroup thue" style="width: 100px;display:none;">
																					<col class="grid-colgroup dien_giai" style="width: 300px;">
																				</colgroup>
																				<thead>
																					<tr>
																						<th style="position: relative; z-index: 10; left: 0px; top: 0px;"></th>
																						<th class="grid-column id N" style="display: none; top: 0px;">
																							<div class="col-header-resize"></div><span></span>
																						</th>
																						<th class="grid-column line I" style="display: none; top: 0px;">
																							<div class="col-header-resize"></div><span>Dòng</span>
																						</th>
																						<th class="grid-column ma_kien C" style="top: 0px;">
																							<div class="col-header-resize"></div><span>Mã kiện</span>
																						</th>
																						<th class="grid-column ten_kien C" style="top: 0px;">
																							<div class="col-header-resize"></div><span>Tên kiện</span>
																						</th>
																						<th class="grid-column ma_cong C" style="display: none; top: 0px;">
																							<div class="col-header-resize"></div><span>Mã Container</span>
																						</th>
																						<th class="grid-column ten_cong C" style="display: none; top: 0px;">
																							<div class="col-header-resize"></div><span>Tên Container</span>
																						</th>
																						<th class="grid-column so_luong N" style="top: 0px;">
																							<div class="col-header-resize"></div><span>Số lượng</span>
																						</th>
																						<th class="grid-column ty_trong N" style="top: 0px;">
																							<div class="col-header-resize"></div><span>Trọng lượng(KGS)</span>
																						</th>
																						<th class="grid-column tong_trong N" style="top: 0px;">
																							<div class="col-header-resize"></div><span>Tổng trọng lượng (KGS)</span>
																						</th>
																						<th class="grid-column ty_khoi N" style="top: 0px;">
																							<div class="col-header-resize"></div><span>Volume(CBM)</span>
																						</th>
																						<th class="grid-column tong_khoi N" style="top: 0px;">
																							<div class="col-header-resize"></div><span>Tổng Volume</span>
																						</th>
																						<th class="grid-column ma_nhomhang C" style="top: 0px;">
																							<div class="col-header-resize"></div><span>Nhóm hàng</span>
																						</th>
																						<th class="grid-column tt_imo C" style="top: 0px;">
																							<div class="col-header-resize"></div><span>Thông tin IMO</span>
																						</th>
																						<th class="grid-column so_un C" style="top: 0px;">
																							<div class="col-header-resize"></div><span>Số UN</span>
																						</th>
																						<th class="grid-column ct_km C" style="display: none; top: 0px;">
																							<div class="col-header-resize"></div><span>Loại hàng</span>
																						</th>
																						<th class="grid-column gia_nt1 N" style="display: none; top: 0px;">
																							<div class="col-header-resize"></div><span>Giá chuẩn %s</span>
																						</th>
																						<th class="grid-column gia_nt2 N" style="display: none; top: 0px;">
																							<div class="col-header-resize"></div><span>Giá bán VND</span>
																						</th>
																						<th class="grid-column tien_nt2 N" style="display: none; top: 0px;">
																							<div class="col-header-resize"></div><span>Doanh số VND</span>
																						</th>
																						<th class="grid-column tl_ck N" style="display: none; top: 0px;">
																							<div class="col-header-resize"></div><span>Tl ck(%)</span>
																						</th>
																						<th class="grid-column ck_nt N" style="display: none; top: 0px;">
																							<div class="col-header-resize"></div><span>Ch.khấu %s</span>
																						</th>
																						<th class="grid-column thue_suat N" style="display: none; top: 0px;">
																							<div class="col-header-resize"></div><span>Thuế suất(%)</span>
																						</th>
																						<th class="grid-column thue_nt N" style="display: none; top: 0px;">
																							<div class="col-header-resize"></div><span>Thuế %s</span>
																						</th>
																						<th class="grid-column gia1 N" style="display: none; top: 0px;">
																							<div class="col-header-resize"></div><span>Giá chuẩn</span>
																						</th>
																						<th class="grid-column gia2 N" style="display: none; top: 0px;">
																							<div class="col-header-resize"></div><span>Giá bán</span>
																						</th>
																						<th class="grid-column tien2 N" style="display: none; top: 0px;">
																							<div class="col-header-resize"></div><span>Thành tiền</span>
																						</th>
																						<th class="grid-column ck N" style="display: none; top: 0px;">
																							<div class="col-header-resize"></div><span>Chiết khấu</span>
																						</th>
																						<th class="grid-column thue N" style="display: none; top: 0px;">
																							<div class="col-header-resize"></div><span>Thuế</span>
																						</th>
																						<th class="grid-column dien_giai C" style="top: 0px;">
																							<div class="col-header-resize"></div><span>Mô tả hàng hóa</span>
																						</th>
																					</tr>
																				</thead>
																				<tbody id="BODY_BaogiaAIR_1" class="data">
																					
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
																			<table id="BODY_BaogiaAIR_2" grid-index="1" class="table">
																				<colgroup>
																					<col style="width: auto;">
																					<col class="grid-colgroup id" style="width: 0px;display:none;">
																					<col class="grid-colgroup line" style="width: 0px;display:none;">
																					<col class="grid-colgroup ma_phi" style="width: 60px;">
																					<col class="grid-colgroup ten_phi" style="width: 200px;">
																					<col class="grid-colgroup ma_cong" style="width: 80px;">
																					<col class="grid-colgroup ten_cong" style="width: 0px;display:none;">
																					<col class="grid-colgroup ma_dk_phi" style="width: 0px;display:none;">
																					<col class="grid-colgroup ma_dvt" style="width: 60px;">
																					<col class="grid-colgroup ten_dvt" style="width: 0px;display:none;">
																					<col class="grid-colgroup so_luong" style="width: 70px;">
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
																				<tbody id="BODY_BaogiaAIR_2" class="data">
																					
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
													<div class="modal-body-fotter dis-none">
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
																<input value="0.00" id="t_tien_nt2_Baogia" spellcheck="false" type="text" class="input-field t_tien_nt2 N  txt-right form-control materail-input N" style="font-weight: bold;" disabled="" maxlength="13" tabindex="204">
															</div>
															<div class="col-xs-24 col-100">
																<input value="0" id="t_tien2_Baogia" spellcheck="false" type="text" class="input-field t_tien2 N  txt-right form-control materail-input N" tabstop="0" style="font-weight: bold;" disabled="" maxlength="13" tabindex="205">
															</div>
															<div class="col-xs-24 col-100">
																<input value="0" id="t_tt_Baogia" spellcheck="false" type="text" class="input-field t_tt N  txt-right form-control materail-input N" style="font-weight: bold;" disabled="" maxlength="13" tabindex="206">
															</div>
															<div class="col-xs-24 col-80 dis-none">
																<label class="control-label t_tl_ln">% Lợi nhuận</label>
															</div>
															<div class="col-xs-24 col-60 dis-none">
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
										<div class="modal-footer grab-bot">
											<img id="WAIT_s41" class="dir-icon-loading" style="display:none" src="../Images/ic_loading.gif">
											<button type="submit" data-checkform="true" class="btn btn-primary text-white py-2 px-4" style="margin-right: auto; margin-left: auto;background-color: #d78430 !important; padding: 0 45px; height: 42px !important;" title="Thêm" id="btnLuuBaogiaAIR">Yêu cầu báo giá</button>
											<!--
											<button type="button" title="" btnid="printForm" class="btn btn-default" tabindex="213">In</button>
											<button type="button" title="" btnid="deleteForm" class="btn btn-default" tabindex="214">Xóa</button>
											<button type="button" title="Sửa (Ctrl + E, Alt + E)" btnid="editForm" class="btn btn-default" tabindex="215">Sửa</button>
											<button type="button" title="Hủy (ESC)" btnid="cancel" class="btn btn-default" tabindex="216">Hủy</button>
											-->
										</div>
									</div>
								</form>
							</div>
						</div>
						
						
						<div id="DIR_LCL_Dir" class="dir modal" role="dialog">
							<div class="modal-dialog modal-dialog-lg ui-draggable" role="document">
								<form autocomplete="off" spellcheck="false" class="form-horizontal" id="form_LCL1" name="form_LCL1">
									<div class="modal-content" id="resize_LCL">
										<div class="modal-header ui-draggable-handle grab-zone">
											<button type="button" btnid="cancel" id="btnCancel" onclick='closePopup("DIR_LCL_Dir", event)' class="btn-close-form">
												<span class="icon-close-form">✖</span>
											</button>
											<button type="button" btnid="zoom" class="btn-close-form dis-none mobile-hide dis-none">
												<span class="icon-close-form" style="font-size: 20px;">□</span>
											</button>
											<button type="button" btnid="@info" class="btn-close-form dis-none">
												<span class="icon-close-form" style="font-size: 20px;">𝒾</span>
											</button>
											<p class="text-title-form">Quote vận chuyển hàng biển LCL</p>
										</div>
										<div class="modal-body" style="min-height: 0px;">
											<div class="form-horizontal">
												<div class="row">
													<div class="form-horizontal">
														<div class="modal-left-300">
															<div class="form-group">
																<div class="col-xs-24 col-120 text-left">
																	<label class="control-label">Mã số thuế</label>
																</div>
																<div class="col-xs-24 col-fill-360">
																	<input value="" spellcheck="false" type="text" id="inpMsthue_LCL" class="input-field C Lookup form-control materail-input C" style="text-transform: uppercase;" maxlength="500" tabindex="104">
																</div>
																<div class="col-xs-24 col-120">
																	<a href="" onclick='getTax(this, "LCL");' id="btnMsthue_LCL">(kiểm tra)</a>
																</div>	
															</div>
															<div class="form-group">
																<div class="col-xs-24 col-120 text-left">
																	<label class="control-label">Email</label>
																</div>
																<div class="col-xs-24 col-fill-120">
																	<input id="inpEmail_LCL" required value="" spellcheck="false" type="text" class="input-field ds_cong C Lookup form-control materail-input C" style="text-transform: uppercase;" maxlength="500" tabindex="104">
																</div>
															</div>
														</div>
														<div class="modal-right-300">
															<div class="form-group">
																<div class="col-xs-24 col-120 text-left">
																	<label class="control-label">Số điện thoại (*)</label>
																</div>
																<div class="col-xs-24 col-fill-120">
																	<input id="inpSdt_LCL" name="inpSdt_LCL" type="tel" placeholder="(555) 555-5555" autocomplete="tel" maxlength="14" pattern="[(][0-9]{3}[)] [0-9]{3}-[0-9]{4}" required class="input-field ma_kh C Lookup form-control materail-input C ui-autocomplete-input" autocomplete="off">
																</div>
															</div>
															<div class="form-group">
																<div class="col-xs-24 col-120 text-left">
																	<label class="control-label">Người liên hệ</label>
																</div>
																<div class="col-xs-24 col-fill-120">
																	<input value="" spellcheck="false" type="text" id="inpNguoilh_LCL" class="input-field C Lookup form-control materail-input C" style="text-transform: uppercase;" maxlength="500" tabindex="104">
																</div>		
															</div>
														</div>
														<div class="form-group">
															<div class="col-xs-24 col-120 text-left">
																<label class="control-label">Tên khách hàng</label>
															</div>
															<div class="col-xs-24 col-fill-120">
																<input value="" spellcheck="false" type="text" id="inpTenkh_LCL" class="input-field C Lookup form-control materail-input C" style="text-transform: uppercase;" maxlength="500" tabindex="104">
															</div>													
														</div>
														<div class="form-group">
															<div class="col-xs-24 col-120 text-left">
																<label class="control-label">Tên quốc tế</label>
															</div>
															<div class="col-xs-24 col-fill-120">
																<input value="" spellcheck="false" type="text" id="inpTenqt_LCL" class="input-field C Lookup form-control materail-input C" style="text-transform: uppercase;" maxlength="500" tabindex="104">
															</div>													
														</div>
														<div class="form-group">
															<div class="col-xs-24 col-120 text-left">
																<label class="control-label">Địa chỉ</label>
															</div>
															<div class="col-xs-24 col-fill-120">
																<input value="" spellcheck="false" type="text" id="inpDiachi_LCL" class="input-field C Lookup form-control materail-input C" style="text-transform: uppercase;" maxlength="500" tabindex="104">
															</div>													
														</div>
													</div>
													<div class="form-horizontal" id='Body_Header_LCL'>
													
													</div>
													<div class="modal-body-tab">
														<div class="tab-form">
															<ul class="nav nav-tabs col-xs-24" style="margin-top: 10px;">
																<li class="active">
																	<a data-toggle="tab" class="li-tab s41_1" href="#s41_1">Chi tiết</a>
																</li>
																<li>
																	<ul class="nav nav-tabs col-xs-24 columns-dropdown" id="devel-generate-content-formLCL">
																		<li>
																			<label class="control-label checkboxField">Cước</label>
																			<input id="cheLCL1" type="checkbox" class="col-checkbox" checked="">
																		</li>
																		<li>
																			<label class="control-label checkboxField">Tiền nhập</label>
																			<input id="cheLCL2" type="checkbox" class="col-checkbox" checked="">
																		</li>
																		<li>
																			<label class="control-label checkboxField">Tiền xuất</label>
																			<input id="cheLCL3" type="checkbox" class="col-checkbox" checked="">
																		</li>
																		<li>
																			<label class="control-label checkboxField">Phụ phí</label>
																			<input id="cheLCL4" type="checkbox" class="col-checkbox" checked="">
																		</li>
																	</ul>
																</li>
																<li style="display: none;">
																	<a data-toggle="tab" class="li-tab s41_2" href="#s41_2">Chi phí khác</a>
																</li>
																<li style="display: none;">
																	<a data-toggle="tab" class="li-tab s41_3" href="#s41_3">Cảng chuyển tải</a>
																</li>
																<li style="display: none;">
																	<a data-toggle="tab" class="li-tab s41_4" href="#s41_4">Nơi hạ Container</a>
																</li>
																<li style="display: none;"><a data-toggle="tab" class="li-tab s41_5" href="#s41_5">Khác</a></li>
																<li style="display: none;"><a data-toggle="tab" class="li-tab s41_7" href="#s41_7">Đính kèm</a></li>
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
																					<col class="grid-colgroup ma_phi">
																					<col class="grid-colgroup ten_phi">
																					<col class="grid-colgroup loai_phi">
																					<col class="grid-colgroup ma_dk_phi" style="width: 0px;display:none;">
																					<col class="grid-colgroup ma_dvt" style="width: 60px;">
																					<col class="grid-colgroup ten_dvt" style="width: 0px;display:none;">
																					<col class="grid-colgroup so_luong" style="width: 70px;">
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
																						<th class="grid-column ma_phi C" style="width: 60px;"><div class="col-header-resize"></div><span>Mã phí</span></th>
																						<th class="grid-column ten_phi C" style="width: 200px;"><div class="col-header-resize"></div><span>Tên phí</span></th>
																						<th class="grid-column ten_phi C" style="width: 120px;"><div class="col-header-resize"></div><span>Loại phí</span></th>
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
															<div class="col-xs-24 col-80 dis-none">
																<label class="control-label t_tl_ln">% Lợi nhuận</label>
															</div>
															<div class="col-xs-24 col-60 dis-none">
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
										<div class="modal-footer grab-bot">
											<img id="WAIT_s41" class="dir-icon-loading" style="display:none" src="../Images/ic_loading.gif">
											<button type="submit" data-checkform="true" class="btn btn-primary text-white py-2 px-4" style="margin-right: auto; margin-left: auto;background-color: #d78430 !important; padding: 0 45px; height: 42px !important;" title="Thêm" id="btnLuuLCL">Yêu cầu báo giá</button>
											<!--
											<button type="button" title="" btnid="printForm" class="btn btn-default" tabindex="213">In</button>
											<button type="button" title="" btnid="deleteForm" class="btn btn-default" tabindex="214">Xóa</button>
											<button type="button" title="Sửa (Ctrl + E, Alt + E)" btnid="editForm" class="btn btn-default" tabindex="215">Sửa</button>
											<button type="button" title="Hủy (ESC)" btnid="cancel" class="btn btn-default" tabindex="216">Hủy</button>
											-->
										</div>
									</div>
								</form>
							</div>
						</div>
						
						
						<div id="DIR_AIR_Dir" class="dir modal" role="dialog">		
							<div class="modal-dialog modal-dialog-lg" role="document">
								<form autocomplete="off" spellcheck="false" class="form-horizontal" id="form_AIR1" name="form_AIR1">
									<div class="modal-content" id="resize_AIR">
										<div class="modal-header grab-zone">
											<button type="button" btnid="cancel" id="btnCancel" onclick='closePopup("DIR_AIR_Dir", event)' class="btn-close-form">
												<span class="icon-close-form">✖</span>
											</button>
											<button type="button" btnid="zoom" class="btn-close-form dis-none mobile-hide dis-none">
												<span class="icon-close-form" style="font-size: 20px;">□</span>
											</button>
											<button type="button" btnid="@info" class="btn-close-form dis-none">
												<span class="icon-close-form" style="font-size: 20px;">𝒾</span>
											</button>
											<p class="text-title-form">Quote vận chuyển hàng không AIR</p>
										</div>
										<div class="modal-body" style="min-height: 0px;">
											<div class="form-horizontal">
												<div class="row">
													<div class="form-horizontal">
														<div class="modal-left-300">
															<div class="form-group">
																<div class="col-xs-24 col-120 text-left">
																	<label class="control-label">Mã số thuế</label>
																</div>
																<div class="col-xs-24 col-fill-360">
																	<input value="" spellcheck="false" type="text" id="inpMsthue_AIR" class="input-field C Lookup form-control materail-input C" style="text-transform: uppercase;" maxlength="500" tabindex="104">
																</div>
																<div class="col-xs-24 col-120">
																	<a href="" onclick='getTax(this, "AIR");' id="btnMsthue_AIR">(kiểm tra)</a>
																</div>	
															</div>
															<div class="form-group">
																<div class="col-xs-24 col-120 text-left">
																	<label class="control-label">Email</label>
																</div>
																<div class="col-xs-24 col-fill-120">
																	<input id="inpEmail_AIR" required value="" spellcheck="false" type="text" class="input-field ds_cong C Lookup form-control materail-input C" style="text-transform: uppercase;" maxlength="500" tabindex="104">
																</div>
															</div>
														</div>
														<div class="modal-right-300">
															<div class="form-group">
																<div class="col-xs-24 col-120 text-left">
																	<label class="control-label">Số điện thoại (*)</label>
																</div>
																<div class="col-xs-24 col-fill-120">
																	<input id="inpSdt_AIR" name="inpSdt_AIR" type="tel" placeholder="(555) 555-5555" autocomplete="tel" maxlength="14" pattern="[(][0-9]{3}[)] [0-9]{3}-[0-9]{4}" required class="input-field ma_kh C Lookup form-control materail-input C ui-autocomplete-input" autocomplete="off">
																</div>
															</div>
															<div class="form-group">
																<div class="col-xs-24 col-120 text-left">
																	<label class="control-label">Người liên hệ</label>
																</div>
																<div class="col-xs-24 col-fill-120">
																	<input value="" spellcheck="false" type="text" id="inpNguoilh_AIR" class="input-field C Lookup form-control materail-input C" style="text-transform: uppercase;" maxlength="500" tabindex="104">
																</div>		
															</div>
														</div>
														<div class="form-group">
															<div class="col-xs-24 col-120 text-left">
																<label class="control-label">Tên khách hàng</label>
															</div>
															<div class="col-xs-24 col-fill-120">
																<input value="" spellcheck="false" type="text" id="inpTenkh_AIR" class="input-field C Lookup form-control materail-input C" style="text-transform: uppercase;" maxlength="500" tabindex="104">
															</div>													
														</div>
														<div class="form-group">
															<div class="col-xs-24 col-120 text-left">
																<label class="control-label">Tên quốc tế</label>
															</div>
															<div class="col-xs-24 col-fill-120">
																<input value="" spellcheck="false" type="text" id="inpTenqt_AIR" class="input-field C Lookup form-control materail-input C" style="text-transform: uppercase;" maxlength="500" tabindex="104">
															</div>													
														</div>
														<div class="form-group">
															<div class="col-xs-24 col-120 text-left">
																<label class="control-label">Địa chỉ</label>
															</div>
															<div class="col-xs-24 col-fill-120">
																<input value="" spellcheck="false" type="text" id="inpDiachi_AIR" class="input-field C Lookup form-control materail-input C" style="text-transform: uppercase;" maxlength="500" tabindex="104">
															</div>													
														</div>
													</div>
													<div class="form-horizontal" id='Body_Header_AIR'>
													
													</div>
													<div class="modal-body-tab">
														<div class="tab-form">
															<ul class="nav nav-tabs col-xs-24" style="margin-top: 10px;">
																<li class="active">
																	<a data-toggle="tab" class="li-tab s41_1" href="#s41_1">Chi tiết</a>
																</li>
																<li>
																	<ul class="nav nav-tabs col-xs-24 columns-dropdown" id="devel-generate-content-formAIR">
																		<li>
																			<label class="control-label checkboxField">Cước</label>
																			<input id="cheAIR1" type="checkbox" class="col-checkbox" checked="">
																		</li>
																		<li>
																			<label class="control-label checkboxField">Tiền nhập</label>
																			<input id="cheAIR2" type="checkbox" class="col-checkbox" checked="">
																		</li>
																		<li>
																			<label class="control-label checkboxField">Tiền xuất</label>
																			<input id="cheAIR3" type="checkbox" class="col-checkbox" checked="">
																		</li>
																		<li>
																			<label class="control-label checkboxField">Phụ phí</label>
																			<input id="cheAIR4" type="checkbox" class="col-checkbox" checked="">
																		</li>
																	</ul>
																</li>
																<li style="display: none;">
																	<a data-toggle="tab" class="li-tab s41_2" href="#s41_2">Chi phí khác</a>
																</li>
																<li style="display: none;">
																	<a data-toggle="tab" class="li-tab s41_3" href="#s41_3">Cảng chuyển tải</a>
																</li>
																<li style="display: none;">
																	<a data-toggle="tab" class="li-tab s41_4" href="#s41_4">Nơi hạ Container</a>
																</li>
																<li style="display: none;"><a data-toggle="tab" class="li-tab s41_5" href="#s41_5">Khác</a></li>
																<li style="display: none;"><a data-toggle="tab" class="li-tab s41_7" href="#s41_7">Đính kèm</a></li>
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
																					<col class="grid-colgroup ma_phi">
																					<col class="grid-colgroup ten_phi">
																					<col class="grid-colgroup loai_phi">
																					<col class="grid-colgroup ma_dk_phi" style="width: 0px;display:none;">
																					<col class="grid-colgroup ma_dvt" style="width: 60px;">
																					<col class="grid-colgroup ten_dvt" style="width: 0px;display:none;">
																					<col class="grid-colgroup so_luong" style="width: 70px;">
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
																						<th class="grid-column ma_phi C" style="width: 60px;"><div class="col-header-resize"></div><span>Mã phí</span></th>
																						<th class="grid-column ten_phi C" style="width: 200px;"><div class="col-header-resize"></div><span>Tên phí</span></th>
																						<th class="grid-column ten_phi C" style="width: 120px;"><div class="col-header-resize"></div><span>Loại phí</span></th>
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
															<div class="col-xs-24 col-80 dis-none">
																<label class="control-label t_tl_ln">% Lợi nhuận</label>
															</div>
															<div class="col-xs-24 col-60 dis-none">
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
										<div class="modal-footer grab-bot">
											<img id="WAIT_s41" class="dir-icon-loading" style="display:none" src="../Images/ic_loading.gif">
											<button type="submit" data-checkform="true" class="btn btn-primary text-white py-2 px-4" style="margin-right: auto; margin-left: auto;background-color: #d78430 !important; padding: 0 45px; height: 42px !important;" title="Thêm" id="btnLuuAIR">Yêu cầu báo giá</button>
											<!--
											<button type="button" title="" btnid="printForm" class="btn btn-default" tabindex="213">In</button>
											<button type="button" title="" btnid="deleteForm" class="btn btn-default" tabindex="214">Xóa</button>
											<button type="button" title="Sửa (Ctrl + E, Alt + E)" btnid="editForm" class="btn btn-default" tabindex="215">Sửa</button>
											<button type="button" title="Hủy (ESC)" btnid="cancel" class="btn btn-default" tabindex="216">Hủy</button>
											-->
										</div>
									</div>
								</form>
							</div>
						</div>
					
					
					</div>
				</div>
			</header>
		</div>
	</section>

	<section class="we-offer-area text-center bg-gray">
		<div class="container">
			<div class="row">
				<div class="col-fill-60">
					<div class="site-heading text-center">
						<h2>What we <span>Offer</span></h2>
						 
					</div>
			
				</div>
			</div>
			<div class="row our-offer-items less-carousel">
                    <!-- Single Item -->
                    <div class="col-md-7 col-sm-6 equal-height" style="width: 28.166667%;">
                        <div class="item">
                            <i class="fas fa-ship"></i>
                            <h4></h4>
                            <h4><a href="#log">Logistics </a></h4>
                            <p style="font-size: 14px;">
                                Transportation, storage and supply of goods. In non-military terms, this activity can be described as cargo storage, possibly using Chinese loanwords such as storage or transport.
                            </p>
                        </div>
                        
                    </div>
                    <!-- End Single Item -->

                    <!-- Single Item -->
                    <div class="col-md-7 col-sm-6 equal-height">
                        <div class="item">
                            <i class="fas fa-shipping-fast"></i>
                           
                            <h4><a href="#truck">Trucking </a></h4>
                            <p style="font-size: 14px;">
                                Trucking is a type of transport using land instead of using other modes of transport such as air, or sea. Goods when being transported...
                            </p>
                        </div>
                    </div>
                    <!-- End Single Item -->

                    <!-- Single Item -->
                     <div class="col-md-7 col-sm-6 equal-height">
                        <div class="item">
                            <i class="fas fa-warehouse"></i>              
                            <h4><a href="#sale"> Sale and WareHouse</a></h4>
                            <p style="font-size: 14px;">
								Warehouse in logistics means warehouse or warehouse of goods. This is a real estate facility used for the storage and preservation of goods.
                            </p>
                        </div>
                    </div>
                    <!-- End Single Item -->

                    <!-- Single Item -->
                   
                    <!-- End Single Item -->

                    <!-- Single Item -->
                  
                    <!-- End Single Item -->
                </div>
					<!-- Single Item -->
					 
					<!-- End Single Item -->
				</div>
		</div>
	</section>

	<!-- Skills section -->
	<section id="skills">
		<div class="skills-container">
			<!-- article -->
			<article class="skills-item">
				<i class="fa fa-flag-checkered fa-3x"></i>
				<h1>FOR COMMUNITY</h1>
				<h4>Every project we undertake is geared towards serving the community. </h4>  </article>
			<!-- end of article -->

			<!-- article -->
			<article class="skills-item">
				<i class="fa fa-check fa-3x"></i>
				<h1>EFFECTIVE</h1>
				<h4>We always put the effectiveness of the product first</h4>  </article>
			<!-- end of article -->

			<!-- article -->
			<article class="skills-item">
				<i class="fa fa-diamond fa-3x"></i>
				<h1>TRANSPARENT </h1>
				<h4>The solutions we create are all about financial market transparency.</h4>   </article>
			<!-- end of article -->

			<!-- article -->
			<article class="skills-item">
				<i class="fa fa-star-half-o fa-3x"></i>
				<h1>CREATIVE</h1>
				<h4>We always encourage and promote creativity in learning, using new technology in work.</h4> </article>
			<!-- end of article -->

		</div>
	</section>
	<!-- end of section -->

	<!-- services section -->
	<section id="services">
		<!-- title -->
		<div class=" justify-content-center text-center">
			<div class="header-section">
				<h2 class="title" ><span style="color: #ff6400;">GALLERY</span></h2>
			 </div>
		</div>
		<div class="container2">
			<div class="slide2" style="background-image: url('../Js/Schema/images/pexels-tom-fisk-2226457.jpg');">
				<h3>Logistics</h3>
			</div>
			<div class="slide2" style=" background-image: url('../Js/Schema/images/pexels-tom-fisk-3057960.jpg');">
				<h3>PORT</h3>
			</div>
			<div class="slide2 active" style="background-image: url('../Js/Schema/images/cang-bien-lon-nhat-viet-nam-hien-nay-2017.jpg');">
				<h3>DA NANG port</h3>
			</div>
			<div class="slide2" style="background-image: url('../Js/Schema/images/Untitled.jpg');">
				<h3>Trucking</h3>
			</div>
			<div class="slide2" style="background-image: url('../Js/Schema/images/hero_bg_1.jpg');">
				<h3>MSC</h3>
			</div>
		</div>
		<!-- end of title -->
	</section>
	<!-- end of services section -->

	<!-- Project section -->
	<section id="projects">
		<!-- title -->
		<div class=" justify-content-center text-center">
			<div class="header-section">
				<h2 class="title" ><span style="color: #ff6400;">PROJECTS</span></h2>
			</div>
		</div>
		<!-- end of title -->
		<div class="projects-container">
			<!-- project item -->
			<article class="projects-item">
				<img src="../Images/g9.jpg" alt="coffee">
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
				<img src="../Js/Schema/images/lap-ke-hoach-ban-hang-chuyen-nghiep-3.jpg" alt="coffee">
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
				<img src="../Images/g7.jpg" alt="coffee">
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
		<main class="container3">
			<h1 style="color:#ffff;font-style:20px"> <p>We provide solutions about</p> </h1>
			<section class="animation">
				<div class="first"><div>Logistics</div></div>
				<div class="second"><div>Warehouse</div></div>
				<div class="third"><div>Trucking</div></div>
			</section>
		</main>	   
		<button>
			<span></span>
			<span></span>
			<span></span>
			<span></span>
			<a href="contact.aspx"> Contact</a>
		</button>
	</section>
	<!-- end of filler section -->
	
	<section class="we-offer-area text-center bg-gray">
		
	</section>

	<!-- post section -->
	<section id="posts"style="height: 629px; display:none" >
		<section id="testimonial-area" style="height:450px">
			<div class="container">
				<div class="row">
					<div class="row justify-content-center text-center">
						<div class="header-section">
							<h2 class="title" ><span style="color: #ff6400;">Customer Feedback</span></h2>
						</div>
					</div>
				</div>
				
				
				<div class="testi-wrap">    
					<div class="client-single active position-1" data-position="position-1">
						<div class="client-img">
							<img src="../Js/Schema/images/person_4.jpg"height="150px" alt="">
						</div>
						<div class="client-comment">
							<h3>Tôi rất yên tâm và tin tưởng khi được đồng hành cùng Iswift trên con đường phát triển thương hiệu của mình. Các bạn rất am hiểu mong muốn của khách hàng. Bên cạnh đó các bạn cũng tư vấn rất nhiệt tình dựa trên kiến thức chuyên môn chứ không hoàn toàn làm theo ý khách hàng. Đây là điều tôi cảm thấy ấn tượng nhất trong cách làm việc của các bạn. </h3>
							<span><i class="fa fa-quote-left"></i></span>
							 <h3>Trung Phạm</h3>
						</div>	
					</div>
				  
					<div class="client-single inactive position-2" data-position="position-2">
						<div class="client-img" >
							<img src="../Js/Schema/images/person_5.jpg" alt="" height="150px">
						</div>
						<div class="client-comment">
							<h3>"Trước đây để tìm được Forwarder báo giá và dịch vụ tốt cho các lô hàng nhập từ nước ngoài về Việt Nam, tôi phải mất khá nhiều thời gian và công sức. Chính vì vậy, đôi khi tôi phải để cho bên bán lo luôn việc vận chuyển hàng về Viêt Nam dù biết rằng tôi sẽ phải trả giá cao hơn và rủi ro hơn. Giờ đây, với WINWAYLOG, tôi có thể hoàn toàn chủ động tìm giá vận chuyển và lựa chọn Forwarder rất nhanh chóng và thuận tiện."</h3><span><i class="fa fa-quote-left"></i>
							<h3>Anh Lộc</h3></span>
						</div>					 
					</div>
				
					<div class="client-single inactive position-3" data-position="position-3">
						<div class="client-img">
							<img src="../Js/Schema/images/ntl.jpg"height="150px" alt="">
						</div>
						<div class="client-comment">
							<h3>Trong khi làm việc dưới áp lực, nhóm đã liên tục cải thiện chất lượng tổng thể của các sản phẩm được giao. Iswift đã chứng tỏ có thể đáp ứng các yêu cầu ngày càng tăng của chúng tôi theo thời gian và nhóm luôn tận tâm. Chắc chắn là một sự hài lòng. </h3>
							<span><i class="fa fa-quote-left"></i></span>
							<h3>Nguyễn Trung Lễ</h3>
						</div>
					</div>
				   
					<div class="client-single inactive position-4" data-position="position-4">
						<div class="client-img">
						   <img src="../Js/Schema/images/person_2.jpg"height="150px" alt="">
						</div>
						<div class="client-comment">
							<h3>Đến hiện tại Iswift đã đồng hành với tôi khoảng thời gian 4 năm trên con đường xây dựng thương hiệu của tôi. Các bạn rất biết lắng nghe, tiếp thu ý kiến khách hàng. Càng ngày các sản phẩm của các bạn khiến tôi hài lòng hơn. Tôi sẽ đồng hành cũng Iswift trong tương lai.&rdquo;</p>
							<span><i class="fa fa-quote-left"></i></span>
							<h3>Anh Tue</h3></span>
						</div>					
					</div>
				  
					<div class="client-single inactive position-5" data-position="position-5">
						<div class="client-img">
							 <img src="../Js/Schema/images/phat.jpg"height="150px" alt="">
						</div>
						<div class="client-comment">
							<h3>Đội ngũ triển khai của Iswift có chuyên môn cao. Trong thời gian đầu trao đổi, các nhân viên triển khai của Iswift thực sự gây ấn tượng về nền tảng kiến thức nghiệp vụ logistics vững chắc. </h3>
							<span><i class="fa fa-quote-left"></i></span>
							<h3>Thành Phát</h3>
						</div>	
					</div>
				  
					<div class="client-single inactive position-6" data-position="position-6">
						<div class="client-img">
							<img src="../Js/Schema/images/tu.jpg" height="150px" alt="">
						</div>
						<div class="client-comment">
							<h3> Tôi không biết phải nói gì hơn ngoài 2 từ "TUYỆT VỜI" dành cho tập thể Iswift.Dịch vụ của các bạn làm hài lòng khách hàng khó tính như chúng tôi. Chúng tôi mong muốn Iswift cố gắng duy trì những thành quả đạt được và cố gắng phát huy hơn nữa để có thể làm hài lòng những khách hàng khó tính hơn cả chúng tôi.</h3>
							<span><i class="fa fa-quote-left"></i></span>
							<h3>Quốc Tú</h3>
						</div>	
					</div>
					<!---  <div class="client-single inactive position-7" data-position="position-7">
						<div class="client-img">
							<img src="../Js/Schema/images/person_3.jpg"height="150px" alt="">
						</div>
							<div class="client-comment">
							<h3>Các bạn có phong cách trẻ trung, năng động và có ý thức cầu tiến rất cao, chính vì vậy tôi hoàn toàn yên tâm khi giao các ý tưởng phát triển, thiết kế cho Iswift. Bên cạnh đó còn nhiều dự án khác tôi vẫn đang triển khai kết hợp cùng các bạn và đều có những thành công nhất định.</h3>
							<span><i class="fa fa-quote-left"></i></span>
							<h3>Nguyễn Quốc Khải</h3>
						</div>	
					</div>	--->	   
				</div>
			</div>
		</section>
	</section>	

<!---
	<section id="filler-contact" style="display:none">
		<h1></h1>
		<div class="logo-slider">
			<h3 style="text-align: center;"><span style="color: #ffffff;">OUR PARTNER</span></h3><br>
			<div class="logo-slide-track">
				<div class="slide">
					<img src="../Js/Schema/images/logo-text-2.png" height="80px"; width="200px"/>
				</div>
				<div class="slide">
					<img src="../Js/Schema/images/antai.png"height="80px"; width="200px" />
				</div>
				<div class="slide">	
					<img src="https://lotus-greentech.com/wp-content/uploads/2021/12/lotus-greentech-logo1.png" height="80px"/>
				</div>	
				<div class="slide">
					<img src="../Js/Schema/images/logofull.png" height="80px"; width="200px" />
				</div>
				<div class="slide">
					<img src="../Js/Schema/images/NEW-CEA-WEB-MAIN-LOGO.png"height="80px"; width="250px" />
				</div>
				<div class="slide">
					<img src="../Js/Schema/images/image-removebg-preview.png"height="80px"; width="200px" />
				</div>
				<div class="slide">
					<img src="../Js/Schema/images/topwhite-logo-moi.png" height="80px"; width="230px" />
				</div>
				<div class="slide">
					<img src="../Js/Schema/images/Slide1.jfif"height="80px"; width="230px" />
				</div>
				<div class="slide">	
					<img src="../Js/Schema/images/dnl.png" height="80px"/>
				</div>
				<div class="slide">
					<img src="../Js/Schema/images/antai.png"height="80px"; width="200px" style=" margin-left: 45px;"/>
				</div>
				<div class="slide">
					<img src="../Js/Schema/images/header-pc.jpg" height="80px%"; width="100%"style=" margin-left: 45px;"/>
				</div>	
			</div>
		</div>
	</section> --->
	<!-- end of post section -->
		
		

	

	<script src="//code.jquery.com/ui/1.12.1/jquery-ui.js"></script>
	<script src="//maxcdn.bootstrapcdn.com/bootstrap/3.2.0/js/bootstrap.min.js"></script>
	<script src="//cdnjs.cloudflare.com/ajax/libs/bootstrap-datepicker/1.3.0/js/bootstrap-datepicker.js"></script>
    <script src="../Js/Schema/js/jquery-ui.js"></script>
	<script src="../Js/Schema/js/jquery.validate.js"></script>
	<script src="../Js/Schema/chosen/chosen.jquery.js"></script>
	<script type="text/javascript" charset="utf8" src="//cdn.datatables.net/1.10.2/js/jquery.dataTables.js"></script>
	
	
	<!-- Ignite UI Required Combined JavaScript Files 
    <script src="//cdn-na.infragistics.com/igniteui/2019.1/latest/js/infragistics.core.js"></script>
    <script src="//cdn-na.infragistics.com/igniteui/2019.1/latest/js/infragistics.lob.js"></script>
	-->


	<script>
		$(document).ready(function () {
			/*-------- Onload Format ------*/
			addLayoutTable("FCL");
			addLayoutTable("LCL");
			addLayoutTable("AIR");
			addLayoutTable("TRUCK");
			//Times
			setDatetime('dt-FromTo');
			//Phone
			formatPhone('inpSdt_FCL');
			formatPhone('inpSdt_LCL');
			formatPhone('inpSdt_AIR');
			formatPhone('inpSdt_TRUCK');
			formatPhone('inpSdt_BaogiaFCL');
			formatPhone('inpSdt_BaogiaLCL');
			formatPhone('inpSdt_BaogiaAIR');
			formatPhone('inpSdt_BaogiaTRUCK');
		
		
			/*-------- Onload Function ------*/
			//Get container table
			dmcong("TABLE_FCL_Cong1", "container-cong");
			dmcong("TABLE_TRUCK_Cong1", "container-cong2");
			//Get khach hang table
			$("body").on('click', '#icon-dmkhFCL', function (e) {	
				dmkh('FCL', 'BaogiaFCL');
			});
			$("body").on('click', '#icon-dmkhTRUCK', function (e) {	
				dmkh('TRUCK', 'BaogiaTRUCK');
			});
			$("body").on('click', '#icon-dmkhLCL', function (e) {	
				dmkh('LCL', 'BaogiaLCL');
			});
			$("body").on('click', '#icon-dmkhAIR', function (e) {	
				dmkh('AIR', 'BaogiaAIR');
			});
			$("body").on('click', '#icon-dmkhTRUCK', function (e) {	
				dmkh('AIR', 'BaogiaTRUCK');
			});
			$("body").on('click', '#icon-dmkienLCL', function (e) {	
				dmkien('LCL', 'BaogiaLCL');
			});
			$("body").on('click', '#icon-dmkienAIR', function (e) {	
				dmkien('AIR', 'BaogiaAIR');
			});
			//Get khobai table			
			dmcang('TABLE_FCL_Cangdi1', 'FCL_Cangdi', 'fq_fromFCL', 'fq_TextfromFCL');	
			dmcang('TABLE_FCL_Cangden1', 'FCL_Cangden', 'fq_toFCL', 'fq_TexttoFCL');	
			dmcang('TABLE_TRUCK_Cangdi1', 'TRUCK_Cangdi', 'fq_fromTRUCK', 'fq_TextfromTRUCK');	
			dmcang('TABLE_TRUCK_Cangden1', 'TRUCK_Cangden', 'fq_toTRUCK', 'fq_TexttoTRUCK');	
			//Get khobai autocomplete
			autocompleteCang('fq_fromFCL', 'fq_TextfromFCL');
			autocompleteCang('fq_toFCL', 'fq_TexttoFCL');
			autocompleteCang('fq_fromLCL', 'fq_TextfromLCL');
			autocompleteCang('fq_toLCL', 'fq_TexttoLCL');
			autocompleteCang('fq_fromAIR', 'fq_TextfromAIR');
			autocompleteCang('fq_toAIR', 'fq_TexttoAIR');
			autocompleteCang('fq_fromTRUCK', 'fq_TextfromTRUCK');
			autocompleteCang('fq_toTRUCK', 'fq_TexttoTRUCK');


			/*-------- Validate ------*/
			
			//FCL
			$('#form_FCL').validate({
                rules: {
                    'fq_fromFCL': {
                        required: true
                    },
                    'fq_toFCL': {
                        required: true
                    },
                    'cf-FromFCL': {
                        required: true
                    },
                    'cf-ToFCL': {
                        required: true
                    },
					'content-cong': {
                        required: true
                    }
                },
                messages: {
                    'fq_fromFCL': 'This field cannot blank',
                    'fq_toFCL': 'This field cannot blank',
                    'cf-FromFCL': 'This field cannot blank',
                    'cf-ToFCL': 'This field cannot blank',
					'content-cong': 'This field cannot blank'
                }
            });
			$('#form_FCL1').validate({
                rules: {
                    'inpSdt_FCL': {
                        required: true,
						//matches: "[0-9,-]+",  // <-- no such method called "matches"!
						minlength:14,
						maxlength:14
                    }
                },
                messages: {
                    'inpSdt_FCL': 'This field cannot blank'
                }
            });
			$('#form_BaogiaFCL1').validate({
                rules: {
                    'inpSdt_BaogiaFCL': {
                        required: true,
						//matches: "[0-9,-]+",  // <-- no such method called "matches"!
						minlength:14,
						maxlength:14
                    }
                },
                messages: {
                    'inpSdt_BaogiaFCL': 'This field cannot blank'
                }
            });
			$('#form_BaogiaLCL1').validate({
                rules: {
                    'inpSdt_BaogiaLCL': {
                        required: true,
						//matches: "[0-9,-]+",  // <-- no such method called "matches"!
						minlength:14,
						maxlength:14
                    }
                },
                messages: {
                    'inpSdt_BaogiaLCL': 'This field cannot blank'
                }
            });	
			$('#form_BaogiaAIR1').validate({
                rules: {
                    'inpSdt_BaogiaAIR': {
                        required: true,
						//matches: "[0-9,-]+",  // <-- no such method called "matches"!
						minlength:14,
						maxlength:14
                    }
                },
                messages: {
                    'inpSdt_BaogiaAIR': 'This field cannot blank'
                }
            });
			
			
			//TRUCK
			$('#form_TRUCK').validate({
                rules: {
                    'fq_fromTRUCK': {
                        required: true
                    },
                    'fq_toTRUCK': {
                        required: true
                    },
                    'cf-FromTRUCK': {
                        required: true
                    },
                    'cf-ToTRUCK': {
                        required: true
                    },
					'content-cong2': {
                        required: true
                    }
                },
                messages: {
                    'fq_fromTRUCK': 'This field cannot blank',
                    'fq_toTRUCK': 'This field cannot blank',
                    'cf-FromTRUCK': 'This field cannot blank',
                    'cf-ToTRUCK': 'This field cannot blank',
					'content-cong2': 'This field cannot blank'
                }
            });
			$('#form_TRUCK1').validate({
                rules: {
                    'inpSdt_TRUCK': {
                        required: true,
						//matches: "[0-9,-]+",  // <-- no such method called "matches"!
						minlength:14,
						maxlength:14
                    }
                },
                messages: {
                    'inpSdt_TRUCK': 'This field cannot blank'
                }
            });
			$('#form_BaogiaTRUCK1').validate({
                rules: {
                    'inpSdt_BaogiaTRUCK': {
                        required: true,
						//matches: "[0-9,-]+",  // <-- no such method called "matches"!
						minlength:14,
						maxlength:14
                    }
                },
                messages: {
                    'inpSdt_BaogiaTRUCK': 'This field cannot blank'
                }
            });
			
			
			$('#form_BaogiaLCL1').validate({
                rules: {
                    'inpSdt_BaogiaLCL': {
                        required: true,
						//matches: "[0-9,-]+",  // <-- no such method called "matches"!
						minlength:14,
						maxlength:14
                    }
                },
                messages: {
                    'inpSdt_BaogiaLCL': 'This field cannot blank'
                }
            });	
			$('#form_BaogiaAIR1').validate({
                rules: {
                    'inpSdt_BaogiaAIR': {
                        required: true,
						//matches: "[0-9,-]+",  // <-- no such method called "matches"!
						minlength:14,
						maxlength:14
                    }
                },
                messages: {
                    'inpSdt_BaogiaAIR': 'This field cannot blank'
                }
            });
			
			
			//LCL
			$('#form_LCL').validate({
                rules: {
                    'fq_fromLCL': {
                        required: true
                    },
                    'fq_toLCL': {
                        required: true
                    },
                    'cf-FromLCL': {
                        required: true
                    },
                    'cf-ToLCL': {
                        required: true
                    },
					'fq_weightLCL': {
                        required: true
                    },
					'fq_volumeLCL': {
                        required: true
                    }
                },
                messages: {
                    'fq_fromLCL': 'This field cannot blank',
                    'fq_toLCL': 'This field cannot blank',
                    'cf-FromLCL': 'This field cannot blank',
                    'cf-ToLCL': 'This field cannot blank',
					'fq_weightLCL': 'This field cannot blank',
					'fq_volumeLCL': 'This field cannot blank'
                }
			});
			$('#form_LCL1').validate({
                rules: {
                    'inpSdt_LCL': {
                        required: true,
						minlength:14,
						maxlength:14
                    }
                },
                messages: {
                    'inpSdt_LCL': 'This field cannot blank'
                }
            });
			
			
			//AIR
			$('#form_AIR').validate({
                rules: {
                    'fq_fromAIR': {
                        required: true
                    },
                    'fq_toAIR': {
                        required: true
                    },
                    'cf-FromAIR': {
                        required: true
                    },
                    'cf-ToAIR': {
                        required: true
                    },
					'fq_weightAIR': {
                        required: true
                    },
					'fq_volumeAIR': {
                        required: true
                    }
                },
                messages: {
                    'fq_fromAIR': 'This field cannot blank',
                    'fq_toAIR': 'This field cannot blank',
                    'cf-FromAIR': 'This field cannot blank',
                    'cf-ToAIR': 'This field cannot blank',
					'fq_weightAIR': 'This field cannot blank',
					'fq_volumeAIR': 'This field cannot blank'
                }
            });
			$('#form_AIR1').validate({
                rules: {
                    'inpSdt_AIR': {
                        required: true,
						minlength:14,
						maxlength:14
                    }
                },
                messages: {
                    'inpSdt_AIR': 'This field cannot blank'
                }
            });
					
			
			/*------------- Set keyup and autocomplete--------------*/
			// 3 Capitalize string every 1st chacter of word to uppercase
			//LCL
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
			
			//TRUCK
			$('#fq_fromTRUCK').keyup(function() 
			{
				var str = $('#fq_fromTRUCK').val();
				var spart = str.split(" ");
				for ( var i = 0; i < spart.length; i++ )
				{
					var j = spart[i].charAt(0).toUpperCase();
					spart[i] = j + spart[i].substr(1);
				}
				$('#fq_fromTRUCK').val(spart.join(" "));
			});
			$('#fq_toTRUCK').keyup(function() 
			{
				var str = $('#fq_toTRUCK').val();
				var spart = str.split(" ");
				for ( var i = 0; i < spart.length; i++ )
				{
					var j = spart[i].charAt(0).toUpperCase();
					spart[i] = j + spart[i].substr(1);
				}
				$('#fq_toTRUCK').val(spart.join(" "));
			});
			
			
			//LCL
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
			
			
			//AIR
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
			
			
			function autocompleteCang(id, text) {
				$("#" + id).autocomplete({
					minLength: 0,
					source: function(request, response) {
						var m = new Memvars();
						var p = window.location.href.toString();
						p = p.substring(0, p.indexOf("Main/")) + 'AppService/EService.asmx/' + "GetData";//GetValue	
						var controller = 'KHO2'; 
						if ($("#" + id).val().length <= 0) {
							$("#" + text).val("");
						}
						var val = removeVietnameseTones($("#" + id).val()).toLowerCase();
						m.val('ten_kho','C', val);
						m.val('ma_kho','C', val);
						m.val('ma_qg','C', val);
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
									return { label: item.ten_kho + " | " + item.ma_qg + " | " + item.ma_kho, value: item.ma_kho };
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
						$("#" + text).val((ui.item.label).slice(0, (ui.item.label).indexOf('|')));
					}
				});
			};
				
			
			/*-------------- Set click open autocomplete --------------------*/
			$("#fq_fromFCL").click(function() {				
				$(this).autocomplete("search", "");
			});
			$("#fq_toFCL").click(function() {				
				$(this).autocomplete("search", "");
			});
			$("#fq_fromTRUCK").click(function() {				
				$(this).autocomplete("search", "");
			});
			$("#fq_toTRUCK").click(function() {				
				$(this).autocomplete("search", "");
			});
			$("#fq_fromLCL").click(function() {				
				$(this).autocomplete("search", "");
			});
			$("#fq_toLCL").click(function() {				
				$(this).autocomplete("search", "");
			});
			$("#fq_fromAIR").click(function() {				
				$(this).autocomplete("search", "");
			});
			$("#fq_toAIR").click(function() {				
				$(this).autocomplete("search", "");
			});
			
			
			/*------------ Stop Event Function Default ----------------*/
			$('#btnMsthue_FCL').click(function(e) {
				e.preventDefault();
				e.stopPropagation();	
			});
			
			$('#btnMsthue_BaogiaFCL').click(function(e) {
				e.preventDefault();
				e.stopPropagation();	
			});
			
			$('#btnMsthue_TRUCK').click(function(e) {
				e.preventDefault();
				e.stopPropagation();	
			});
			
			$('#btnMsthue_BaogiaTRUCK').click(function(e) {
				e.preventDefault();
				e.stopPropagation();	
			});
			
			
			$('#btnMsthue_LCL').click(function(e) {
				e.preventDefault();
				e.stopPropagation();	
			});
			
			$('#btnMsthue_BaogiaLCL').click(function(e) {
				e.preventDefault();
				e.stopPropagation();	
			});
			
			$('#btnMsthue_AIR').click(function(e) {
				e.preventDefault();
				e.stopPropagation();	
			});
			
			$('#btnMsthue_BaogiaAIR').click(function(e) {
				e.preventDefault();
				e.stopPropagation();	
			});
		
		
			function dateCheck(from,to,check) {
				var fDate,lDate,cDate;
				fDate = Date.parse(from);
				lDate = Date.parse(to);
				cDate = Date.parse(check);

				
				if((cDate <= lDate && cDate >= fDate)) {
					return true;
				}
				return false;
				
				
				/*
				fDate = from.split("/");
				lDate = to.split("/");
				cDate = check.split("/");
				if (parseInt(cDate[2]) <= parseInt(lDate[2]) && parseInt(cDate[2]) >= parseInt(fDate[2])) {
					//console.log(parseInt(cDate[2]), parseInt(lDate[2]), parseInt(cDate[2]), parseInt(fDate[2]));
					if (parseInt(cDate[1]) <= parseInt(lDate[1]) && parseInt(cDate[1]) >= parseInt(fDate[1]))
					{					
						//console.log(parseInt(cDate[1]), parseInt(lDate[1]), parseInt(cDate[1]), parseInt(fDate[1]));
						if (parseInt(cDate[0]) <= parseInt(lDate[0]) && parseInt(cDate[0]) >= parseInt(fDate[0]))
						{
							//console.log(parseInt(cDate[0]), parseInt(lDate[0]), parseInt(cDate[0]), parseInt(fDate[0]));
							return true;
						}
						//console.log(0);
						return false;
					}
					//console.log(1);
					return false;
				}
				//console.log(2);
				*/			
			}
			
			
			function formatDate(userDate) {
				// split date string at '/' 
				var dateArr = userDate.split('/');
			  
			  
				//test results of split
				//console.log(dateArr[0]);
				//console.log(dateArr[1]);
				//console.log(dateArr[2]);

				// check for single number dar or month
				// prepend '0' to single number dar or month
				if(dateArr[0].length == 1){
					dateArr[0] = '0' + dateArr[0];
				} else if (dateArr[1].length == 1){
					dateArr[1] = '0' + dateArr[1];
				} 
			  
			  
				// concatenate new values into one string
				userDate = dateArr[1] + "/" + dateArr[0] + "/" + dateArr[2];
			  
			  
				// test new string value
				//console.log(userDate);
			  
			  
				// return value
				return userDate;
			}

			
			function addLayoutTable(dir) {
				if (dir == "TRUCK") {
					var colGroup = 	'<colgroup>' +
									'<col>' +
									'<col class="grid-colgroup ma_gd" style="width: 100px;display:none;">' +
									'<col class="grid-colgroup ma_ngv" style="width: 100px;display:none;">' +
									'<col class="grid-colgroup ma_kh" style="width: 0px;display:none;">' +
									'<col class="grid-colgroup ten_kh">' +
									'<col class="grid-colgroup ma_noi_di" style="width: 0px;display:none;">' +
									'<col class="grid-colgroup ten_noi_di" style="width: 250px;display:none;">' +
									'<col class="grid-colgroup ma_noi_den" style="width: 0px;display:none;">' +
									'<col class="grid-colgroup ten_noi_den" style="width: 250px;display:none;">' +
									'<col class="grid-colgroup ma_hang" style="width: 0px;display:none;">' +
									'<col class="grid-colgroup ten_hang" style="width: 250px;display:none;">	' +
									'<col class="grid-colgroup col-total-' + dir + ' tien_total">' +
									'<col class="grid-colgroup col-cuoc-' + dir + ' tien_cuoc">' +
									//'<col class="grid-colgroup col-tien-xuat-' + dir + ' local_charge_xuat">' +
									//'<col class="grid-colgroup col-tien-nhap-' + dir + ' local_charge_nhap">' +
									'<col class="grid-colgroup col-phu-phi-' + dir + ' phu-phi">' +
									'<col class="grid-colgroup lich_vc">' +
									'<col class="grid-colgroup thoi_gian_vc">' +
									'<col class="grid-colgroup so_ct">' +
									'<col class="grid-colgroup ngay_ct">' +													
									'<col class="grid-colgroup ngay_hl" style="width: 120px;display:none;">' +
									'<col class="grid-colgroup ngay_hld" style="width: 120px;display:none;">' +
									'<col class="grid-colgroup ma_nt" style="width: 0px;display:none;">' +
									'<col class="grid-colgroup dien_giai" style="width: 250px;display:none;">' +
									'<col class="grid-colgroup status" style="width: 150px;display:none;">' +
									'<col class="grid-colgroup unit_id" style="width: 120px;display:none;">' +
									'<col class="grid-colgroup ma_unit" style="width: 100px;display:none;">' +
									'<col class="grid-colgroup id" style="width: 0px;display:none;">' +
								'</colgroup>';
					var thead = 	'<thead>' +
										'<tr>' +
											'<th style="position: relative; z-index: 10; width: 50px;"></th>' +
											'<th class="grid-column ma_gd C col-has-focus" aria-controls="DIR_s41_Di" style="display:none;">' +
												'<div class="btn-header-options"></div>' +
												'<div class="col-header-resize"></div>' +
												'<span>Giao dịch</span></th>' +
											'<th class="grid-column ma_ngv C col-has-focus" aria-controls="DIR_s41_Di" style="display:none;">' +
												'<div class="btn-header-options"></div>' +
												'<div class="col-header-resize"></div>' +
												'<span>Loại hàng hóa</span></th>' +
											'<th class="grid-column ma_kh C col-has-focus" aria-controls="DIR_s41_Di" style="display:none;">' +
												'<div class="btn-header-options"></div>' +
												'<div class="col-header-resize"></div>' +
												'<span>Mã khách hàng</span>' +
											'</th>' +
											'<th class="grid-column ten_kh C" aria-controls="DIR_s41_Di" style="width: 250px;">' +
												'<div class="col-header-resize"></div>' +
												'<span>Hãng tàu/đại lí</span>' +
											'</th>' +
											'<th class="grid-column ma_noi_di C col-has-focus" aria-controls="DIR_s41_Di" style="display:none;">' +
												'<div class="btn-header-options"></div>' +
												'<div class="col-header-resize"></div>' +
												'<span>Nơi đi</span>' +
											'</th>' +
											'<th class="grid-column ten_noi_di C" aria-controls="DIR_s41_Di" style="display:none;">' +
												'<div class="col-header-resize"></div>' +
												'<span>Nơi đi </span>' +
											'</th>' +
											'<th class="grid-column ma_noi_den C col-has-focus" aria-controls="DIR_s41_Di" style="display:none;">' +
												'<div class="btn-header-options"></div><div class="col-header-resize"></div>' +
												'<span>Nơi đến</span>' +
											'</th>' +
											'<th class="grid-column ten_noi_den C" aria-controls="DIR_s41_Di" style="display:none;">' +
												'<div class="col-header-resize"></div>' +
												'<span>Nơi đến </span>' +
											'</th>' +
											'<th class="grid-column ma_hang C col-has-focus" aria-controls="DIR_s41_Di" style="display:none;">' +
												'<div class="btn-header-options"></div><div class="col-header-resize"></div>' +
												'<span>Hãng tàu</span>' +
											'</th>' +
											'<th class="grid-column ten_hang C" aria-controls="DIR_s41_Di" style="display:none;">' +
												'<div class="col-header-resize"></div>' +
												'<span>Hãng tàu</span>' +
											'</th>' +
											'<th class="grid-column col-total-' + dir + ' tien-total C col-has-focus" aria-controls="DIR_s41_Di" style="width: 120px;">' +
												'<div class="btn-header-options"></div>' +
												'<div class="col-header-resize"></div>' +
												'<span>Total</span>' +
											'</th>' +
											'<th class="grid-column col-cuoc-' + dir + ' tien-cuoc C col-has-focus" aria-controls="DIR_s41_Di" style="width: 120px;">' +
												'<div class="btn-header-options"></div>' +
												'<div class="col-header-resize"></div>' +
												'<span>Tiền cước</span>' +
											'</th>' +
											/*
											'<th class="grid-column col-tien-xuat-' + dir + ' local_charge_xuat D col-has-focus" aria-controls="DIR_s41_Di" style="width: 120px;">' +
												'<div class="btn-header-options"></div>' +
												'<div class="col-header-resize"></div>' +
												'<span>Local xuất</span>' +
											'</th>' +
											'<th class="grid-column col-tien-nhap-' + dir + ' local_charge_nhap D col-has-focus" aria-controls="DIR_s41_Di" style="width: 120px;">' +
												'<div class="btn-header-options"></div>' +
												'<div class="col-header-resize"></div>' +
												'<span>Local nhập</span>' +
											'</th>' +
											*/
											'<th class="grid-column col-phu-phi-' + dir + ' phu-phi D col-has-focus" aria-controls="DIR_s41_Di" style="width: 120px;">' +
												'<div class="btn-header-options"></div>' +
												'<div class="col-header-resize"></div>' +
												'<span>Phụ phí</span>' +
											'</th>' +
											'<th class="grid-column lich_van_chuyen C col-has-focus" aria-controls="DIR_s41_Di" style="width: 90px;">' +
												'<div class="btn-header-options"></div>' +
												'<div class="col-header-resize"></div>' +
												'<span>Lịch ngày</span>' +
											'</th>' +
											'<th class="grid-column thoi_gian_van_chuyen D col-has-focus" aria-controls="DIR_s41_Di" style="width: 70px;">' +
												'<div class="btn-header-options"></div>' +
												'<div class="col-header-resize"></div>' +
												'<span>Số ngày</span>' +
											'</th>' +														
											'<th class="grid-column so_ct C col-has-focus" aria-controls="DIR_s41_Di" style="display:none;width: 70px;">' +
												'<div class="btn-header-options"></div>' +
												'<div class="col-header-resize"></div>' +
												'<span>Số c/từ</span>' +
											'</th>' +
											'<th class="grid-column ngay_ct D col-has-focus" aria-controls="DIR_s41_Di" style="display:none;width: 90px;">' +
												'<div class="btn-header-options"></div>' +
												'<div class="col-header-resize"></div>' +
												'<span>Ngày c/từ</span>' +
											'</th>' +
											'<th class="grid-column ngay_hl D col-has-focus" aria-controls="DIR_s41_Di" style="display:none;">' +
												'<div class="btn-header-options"></div>' +
												'<div class="col-header-resize"></div>' +
												'<span>Ngày hiệu lực</span>' +
											'</th>' +
											'<th class="grid-column ngay_hld D col-has-focus" aria-controls="DIR_s41_Di" style="display:none;">' +
												'<div class="btn-header-options"></div>' +
												'<div class="col-header-resize"></div>' +
												'<span>Ngày hiệu lực đến</span>' +
											'</th>' +
											'<th class="grid-column ma_nt C col-has-focus" aria-controls="DIR_s41_Di" style="display:none;">' +
												'<div class="btn-header-options"></div>' +
												'<div class="col-header-resize"></div>' +
												'<span>Ngoại tệ</span>' +
											'</th>' +
											'<th class="grid-column dien_giai C col-has-focus" aria-controls="DIR_s41_Di" style="display:none;">' +
												'<div class="btn-header-options"></div>' +
												'<div class="col-header-resize"></div>' +
												'<span>Diễn giải</span>' +
											'</th>' +
											'<th class="grid-column status C col-has-focus" aria-controls="DIR_s41_Di" style="display:none;">' +
												'<div class="btn-header-options"></div>' +
												'<div class="col-header-resize"></div>' +
												'<span>Trạng thái</span>' +
											'</th>' +
											'<th class="grid-column unit_id I col-has-focus" aria-controls="DIR_s41_Di" style="display:none;">' +
												'<div class="btn-header-options"></div>' +
												'<div class="col-header-resize"></div>' +
												'<span>Unit ID</span>' +
											'</th>' +
											'<th class="grid-column ma_unit C" aria-controls="DIR_s41_Di" style="display:none;">' +
												'<div class="col-header-resize"></div>' +
												'<span>Đơn vị</span>' +
											'</th>' +
											'<th class="grid-column id N col-has-focus" aria-controls="DIR_s41_Di" style="display:none;">' +
												'<div class="btn-header-options"></div>' +
												'<div class="col-header-resize"></div>' +
												'<span></span>' +
											'</th>' +
										'</tr>' +
									'</thead>';
					var table = 	'<tbody id="BODY_' + dir + '_0" class="data">' +																	
									'</tbody>';
					
					
					document.getElementById("TABLE_" + dir + "_0").innerHTML = colGroup + thead + table;
					// show row data to be edited or view single row
				} else {
					var colGroup = 	'<colgroup>' +
										'<col>' +
										'<col class="grid-colgroup ma_gd" style="width: 100px;display:none;">' +
										'<col class="grid-colgroup ma_ngv" style="width: 100px;display:none;">' +
										'<col class="grid-colgroup ma_kh" style="width: 0px;display:none;">' +
										'<col class="grid-colgroup ten_kh">' +
										'<col class="grid-colgroup ma_noi_di" style="width: 0px;display:none;">' +
										'<col class="grid-colgroup ten_noi_di" style="width: 250px;display:none;">' +
										'<col class="grid-colgroup ma_noi_den" style="width: 0px;display:none;">' +
										'<col class="grid-colgroup ten_noi_den" style="width: 250px;display:none;">' +
										'<col class="grid-colgroup ma_hang" style="width: 0px;display:none;">' +
										'<col class="grid-colgroup ten_hang" style="width: 250px;display:none;">	' +
										'<col class="grid-colgroup col-total-' + dir + ' tien_total">' +
										'<col class="grid-colgroup col-cuoc-' + dir + ' tien_cuoc">' +
										'<col class="grid-colgroup col-tien-xuat-' + dir + ' local_charge_xuat">' +
										'<col class="grid-colgroup col-tien-nhap-' + dir + ' local_charge_nhap">' +
										'<col class="grid-colgroup col-phu-phi-' + dir + ' phu-phi">' +
										'<col class="grid-colgroup lich_vc">' +
										'<col class="grid-colgroup thoi_gian_vc">' +
										'<col class="grid-colgroup so_ct">' +
										'<col class="grid-colgroup ngay_ct">' +													
										'<col class="grid-colgroup ngay_hl" style="width: 120px;display:none;">' +
										'<col class="grid-colgroup ngay_hld" style="width: 120px;display:none;">' +
										'<col class="grid-colgroup ma_nt" style="width: 0px;display:none;">' +
										'<col class="grid-colgroup dien_giai" style="width: 250px;display:none;">' +
										'<col class="grid-colgroup status" style="width: 150px;display:none;">' +
										'<col class="grid-colgroup unit_id" style="width: 120px;display:none;">' +
										'<col class="grid-colgroup ma_unit" style="width: 100px;display:none;">' +
										'<col class="grid-colgroup id" style="width: 0px;display:none;">' +
									'</colgroup>';
					var thead = 	'<thead>' +
										'<tr>' +
											'<th style="position: relative; z-index: 10; width: 50px;"></th>' +
											'<th class="grid-column ma_gd C col-has-focus" aria-controls="DIR_s41_Di" style="display:none;">' +
												'<div class="btn-header-options"></div>' +
												'<div class="col-header-resize"></div>' +
												'<span>Giao dịch</span></th>' +
											'<th class="grid-column ma_ngv C col-has-focus" aria-controls="DIR_s41_Di" style="display:none;">' +
												'<div class="btn-header-options"></div>' +
												'<div class="col-header-resize"></div>' +
												'<span>Loại hàng hóa</span></th>' +
											'<th class="grid-column ma_kh C col-has-focus" aria-controls="DIR_s41_Di" style="display:none;">' +
												'<div class="btn-header-options"></div>' +
												'<div class="col-header-resize"></div>' +
												'<span>Mã khách hàng</span>' +
											'</th>' +
											'<th class="grid-column ten_kh C" aria-controls="DIR_s41_Di" style="width: 250px;">' +
												'<div class="col-header-resize"></div>' +
												'<span>Hãng tàu/đại lí</span>' +
											'</th>' +
											'<th class="grid-column ma_noi_di C col-has-focus" aria-controls="DIR_s41_Di" style="display:none;">' +
												'<div class="btn-header-options"></div>' +
												'<div class="col-header-resize"></div>' +
												'<span>Nơi đi</span>' +
											'</th>' +
											'<th class="grid-column ten_noi_di C" aria-controls="DIR_s41_Di" style="display:none;">' +
												'<div class="col-header-resize"></div>' +
												'<span>Nơi đi </span>' +
											'</th>' +
											'<th class="grid-column ma_noi_den C col-has-focus" aria-controls="DIR_s41_Di" style="display:none;">' +
												'<div class="btn-header-options"></div><div class="col-header-resize"></div>' +
												'<span>Nơi đến</span>' +
											'</th>' +
											'<th class="grid-column ten_noi_den C" aria-controls="DIR_s41_Di" style="display:none;">' +
												'<div class="col-header-resize"></div>' +
												'<span>Nơi đến </span>' +
											'</th>' +
											'<th class="grid-column ma_hang C col-has-focus" aria-controls="DIR_s41_Di" style="display:none;">' +
												'<div class="btn-header-options"></div><div class="col-header-resize"></div>' +
												'<span>Hãng tàu</span>' +
											'</th>' +
											'<th class="grid-column ten_hang C" aria-controls="DIR_s41_Di" style="display:none;">' +
												'<div class="col-header-resize"></div>' +
												'<span>Hãng tàu</span>' +
											'</th>' +
											'<th class="grid-column col-total-' + dir + ' tien-total C col-has-focus" aria-controls="DIR_s41_Di" style="width: 120px;">' +
												'<div class="btn-header-options"></div>' +
												'<div class="col-header-resize"></div>' +
												'<span>Total</span>' +
											'</th>' +
											'<th class="grid-column col-cuoc-' + dir + ' tien-cuoc C col-has-focus" aria-controls="DIR_s41_Di" style="width: 120px;">' +
												'<div class="btn-header-options"></div>' +
												'<div class="col-header-resize"></div>' +
												'<span>Tiền cước</span>' +
											'</th>' +
											'<th class="grid-column col-tien-xuat-' + dir + ' local_charge_xuat D col-has-focus" aria-controls="DIR_s41_Di" style="width: 120px;">' +
												'<div class="btn-header-options"></div>' +
												'<div class="col-header-resize"></div>' +
												'<span>Local xuất</span>' +
											'</th>' +
											'<th class="grid-column col-tien-nhap-' + dir + ' local_charge_nhap D col-has-focus" aria-controls="DIR_s41_Di" style="width: 120px;">' +
												'<div class="btn-header-options"></div>' +
												'<div class="col-header-resize"></div>' +
												'<span>Local nhập</span>' +
											'</th>' +
											'<th class="grid-column col-phu-phi-' + dir + ' phu-phi D col-has-focus" aria-controls="DIR_s41_Di" style="width: 120px;">' +
												'<div class="btn-header-options"></div>' +
												'<div class="col-header-resize"></div>' +
												'<span>Phụ phí</span>' +
											'</th>' +
											'<th class="grid-column lich_van_chuyen C col-has-focus" aria-controls="DIR_s41_Di" style="width: 90px;">' +
												'<div class="btn-header-options"></div>' +
												'<div class="col-header-resize"></div>' +
												'<span>Lịch ngày</span>' +
											'</th>' +
											'<th class="grid-column thoi_gian_van_chuyen D col-has-focus" aria-controls="DIR_s41_Di" style="width: 70px;">' +
												'<div class="btn-header-options"></div>' +
												'<div class="col-header-resize"></div>' +
												'<span>Số ngày</span>' +
											'</th>' +														
											'<th class="grid-column so_ct C col-has-focus" aria-controls="DIR_s41_Di" style="display:none;width: 70px;">' +
												'<div class="btn-header-options"></div>' +
												'<div class="col-header-resize"></div>' +
												'<span>Số c/từ</span>' +
											'</th>' +
											'<th class="grid-column ngay_ct D col-has-focus" aria-controls="DIR_s41_Di" style="display:none;width: 90px;">' +
												'<div class="btn-header-options"></div>' +
												'<div class="col-header-resize"></div>' +
												'<span>Ngày c/từ</span>' +
											'</th>' +
											'<th class="grid-column ngay_hl D col-has-focus" aria-controls="DIR_s41_Di" style="display:none;">' +
												'<div class="btn-header-options"></div>' +
												'<div class="col-header-resize"></div>' +
												'<span>Ngày hiệu lực</span>' +
											'</th>' +
											'<th class="grid-column ngay_hld D col-has-focus" aria-controls="DIR_s41_Di" style="display:none;">' +
												'<div class="btn-header-options"></div>' +
												'<div class="col-header-resize"></div>' +
												'<span>Ngày hiệu lực đến</span>' +
											'</th>' +
											'<th class="grid-column ma_nt C col-has-focus" aria-controls="DIR_s41_Di" style="display:none;">' +
												'<div class="btn-header-options"></div>' +
												'<div class="col-header-resize"></div>' +
												'<span>Ngoại tệ</span>' +
											'</th>' +
											'<th class="grid-column dien_giai C col-has-focus" aria-controls="DIR_s41_Di" style="display:none;">' +
												'<div class="btn-header-options"></div>' +
												'<div class="col-header-resize"></div>' +
												'<span>Diễn giải</span>' +
											'</th>' +
											'<th class="grid-column status C col-has-focus" aria-controls="DIR_s41_Di" style="display:none;">' +
												'<div class="btn-header-options"></div>' +
												'<div class="col-header-resize"></div>' +
												'<span>Trạng thái</span>' +
											'</th>' +
											'<th class="grid-column unit_id I col-has-focus" aria-controls="DIR_s41_Di" style="display:none;">' +
												'<div class="btn-header-options"></div>' +
												'<div class="col-header-resize"></div>' +
												'<span>Unit ID</span>' +
											'</th>' +
											'<th class="grid-column ma_unit C" aria-controls="DIR_s41_Di" style="display:none;">' +
												'<div class="col-header-resize"></div>' +
												'<span>Đơn vị</span>' +
											'</th>' +
											'<th class="grid-column id N col-has-focus" aria-controls="DIR_s41_Di" style="display:none;">' +
												'<div class="btn-header-options"></div>' +
												'<div class="col-header-resize"></div>' +
												'<span></span>' +
											'</th>' +
										'</tr>' +
									'</thead>';
					var table = 	'<tbody id="BODY_' + dir + '_0" class="data">' +																	
									'</tbody>';
					
					
					document.getElementById("TABLE_" + dir + "_0").innerHTML = colGroup + thead + table;
					// show row data to be edited or view single row
				}
			}


			function JavascriptDate(value) { 
				var pattern = /Date\(([^)]+)\)/;
				var results = pattern.exec(value);
				var dt = new Date(parseFloat(results[1]));
				// get date in dd/MM/yyyy format
				return (("0" + dt.getDate()).slice(-2) + "/"+ ("0" + (dt.getMonth() + 1)).slice(-2) + "/" + dt.getFullYear());
			} 

			
			function addRowTable(data, dir) {
				if (dir == "TRUCK") {
					var row = "";
					console.log(data);
					data.forEach(function (item, num) {
						var status = (item.status == 4) ? "Treo" : (item.status == 5) ? "Báo giá" : (item.status == 7) ? "Đã duyệt" : "Hủy"																
						var mastatus = item.status;
						//var total_lcnhap = item.t_tien_nhap;
						//var total_lcxuat = item.t_tien_xuat;
						var total = item.t_tien_tong;
						var phuphi = item.t_tien_phu;
									
						
						row += 	'<tr class="rowEditData' + dir + '" onclick="var s = this.parentNode.querySelector(`tr.selected`); s && s.classList.remove(`selected`); this.classList.add(`selected`);">' +
									'<td class="grid-cell id N txt-center canfocus" style="display:none;" tabstop="0" tabindex="1">'+item.id+'</td>' + //0
									
									'<td class="grid-cell ma_kh N txt-right canfocus" id="td_makh_' + item.id + '" style="display:none;" tabstop="0" tabindex="0">'+item.ma_kh+'</td>' + //1											
									'<td class="grid-cell line N txt-right canfocus" id="td_line_' + item.id + '" style="display:none;" tabstop="0" tabindex="2">'+item.line+'</td>' + //2
									'<td class="grid-cell unit_id I txt-right canfocus" id="td_unitid_' + item.id + '" style="display:none;" tabstop="0" tabindex="3">'+item.unit_id+'</td>' + //3
									'<td class="grid-cell ngay_hl D canfocus" id="td_ngayhl_' + item.id + '" style="display:none;" tabindex="4">' + JavascriptDate(item.ngay_hl) + '</td>' + //4
									'<td class="grid-cell ngay_hld D canfocus" id="td_ngayhhl_' + item.id + '" style="display:none;" tabindex="5">' + JavascriptDate(item.ngay_hld) + '</td>' + //5
									'<td class="grid-cell ma_nt C canfocus" id="td_mant_' + item.id + '" style="display:none;" tabindex="6">'+item.ma_nt+'</td>' + //6
									'<td class="grid-cell ty_gia N txt-right canfocus" id="td_tygia_' + item.id + '" style="display:none;" tabstop="0" tabindex="7">'+item.ty_gia+'</td>' + //7
									'<td class="grid-cell dien_giai C canfocus" id="td_diengiai_' + item.id + '" style="display:none;" tabindex="8">'+item.dien_giai+'</td>' + //8
									'<td class="grid-cell status C canfocus" id="td_status_' + item.id + '" style="display:none;" tabstop="0" tabindex="9">' + status + '</td>' + //9
									
									'<td class="txt-center" style="position: relative; z-index: 1;">'+ (num + 1) +'</td>' + //10
									'<td class="grid-cell ten_kh C canfocus" id="td_tenkh_' + item.id + '" style="" tabindex="10">'+item.ten_kh+'</td>' + //11
									'<td class="grid-cell txt-right col-total-' + item.id + ' tien_cuoc C canfocus txt-center" id="td_tientotal_' + item.id + '" style="" tabindex="11">'+numberWithCommas(total)+'</td>' + //12											
									'<td class="grid-cell txt-right col-cuoc-' + item.id + ' tien_cuoc C canfocus txt-center" id="td_tiencuoc_' + item.id + '" style="" tabindex="12">'+numberWithCommas(item.t_tien_cuoc)+'</td>' + //12
									//'<td class="grid-cell txt-right col-tien-xuat-' + item.id + ' local_charge_xuat D canfocus txt-center" id="td_lcnhap_' + item.id + '" style="" tabindex="13">'+numberWithCommas(total_lcnhap)+'</td>' + //13
									//'<td class="grid-cell txt-right col-tien-nhap-' + item.id + ' local_charge_nhap D canfocus txt-center" style="" id="td_lcxuat_' + item.id + '" tabindex="14">'+numberWithCommas(total_lcxuat)+'</td>' + //14
									'<td class="grid-cell txt-right col-phu-phi-' + item.id + ' phu-phi D canfocus txt-center" style="" id="td_phuphi_' + item.id + '" tabindex="15">'+numberWithCommas(phuphi)+'</td>' + //14
									'<td class="grid-cell lich_van_chuyen C canfocus" id="td_dsngay_' + item.id + '" style="" tabindex="16">'+item.ds_ngay+'</td>' + //15
									'<td class="grid-cell thoi_gian_vc C canfocus" id="td_songay_' + item.id + '" style="" tabindex="17">'+item.so_ngay_vc+'</td>' + //16
									'<td class="grid-cell txt-center so_ct C canfocus" id="td_soct_' + item.id + '" style="display: none;" tabindex="18">'+item.so_ct+'</td>' + //17
									'<td class="grid-cell txt-center ngay_ct D canfocus" id="td_ngayct_' + item.id + '" style="display: none;" tabindex="19">'+JavascriptDate(item.ngay_ct)+'</td>' + //18																							
								'</tr>';	
					});										
					

					// get the current table body html as a string, and append the new row
					var html = document.getElementById("BODY_" + dir + "_0").innerHTML + row;
					// set the table body to the new html code
					document.getElementById("BODY_" + dir + "_0").innerHTML = html;
					// show row data to be edited or view single row	
				} else {
					var row = "";
					console.log(data);
					data.forEach(function (item, num) {
						var status = (item.status == 4) ? "Treo" : (item.status == 5) ? "Báo giá" : (item.status == 7) ? "Đã duyệt" : "Hủy"																
						var mastatus = item.status;
						var total_lcnhap = item.t_tien_nhap;
						var total_lcxuat = item.t_tien_xuat;
						var total = item.t_tien_tong;
						var phuphi = item.t_tien_phu;
									
						
						row += 	'<tr class="rowEditData' + dir + '" onclick="var s = this.parentNode.querySelector(`tr.selected`); s && s.classList.remove(`selected`); this.classList.add(`selected`);">' +
									'<td class="grid-cell id N txt-center canfocus" style="display:none;" tabstop="0" tabindex="1">'+item.id+'</td>' + //0
									
									'<td class="grid-cell ma_kh N txt-right canfocus" id="td_makh_' + item.id + '" style="display:none;" tabstop="0" tabindex="0">'+item.ma_kh+'</td>' + //1											
									'<td class="grid-cell line N txt-right canfocus" id="td_line_' + item.id + '" style="display:none;" tabstop="0" tabindex="2">'+item.line+'</td>' + //2
									'<td class="grid-cell unit_id I txt-right canfocus" id="td_unitid_' + item.id + '" style="display:none;" tabstop="0" tabindex="3">'+item.unit_id+'</td>' + //3
									'<td class="grid-cell ngay_hl D canfocus" id="td_ngayhl_' + item.id + '" style="display:none;" tabindex="4">' + JavascriptDate(item.ngay_hl) + '</td>' + //4
									'<td class="grid-cell ngay_hld D canfocus" id="td_ngayhhl_' + item.id + '" style="display:none;" tabindex="5">' + JavascriptDate(item.ngay_hld) + '</td>' + //5
									'<td class="grid-cell ma_nt C canfocus" id="td_mant_' + item.id + '" style="display:none;" tabindex="6">'+item.ma_nt+'</td>' + //6
									'<td class="grid-cell ty_gia N txt-right canfocus" id="td_tygia_' + item.id + '" style="display:none;" tabstop="0" tabindex="7">'+item.ty_gia+'</td>' + //7
									'<td class="grid-cell dien_giai C canfocus" id="td_diengiai_' + item.id + '" style="display:none;" tabindex="8">'+item.dien_giai+'</td>' + //8
									'<td class="grid-cell status C canfocus" id="td_status_' + item.id + '" style="display:none;" tabstop="0" tabindex="9">' + status + '</td>' + //9
									
									'<td class="txt-center" style="position: relative; z-index: 1;">'+ (num + 1) +'</td>' + //10
									'<td class="grid-cell ten_kh C canfocus" id="td_tenkh_' + item.id + '" style="" tabindex="10">'+item.ten_kh+'</td>' + //11
									'<td class="grid-cell txt-right col-total-' + item.id + ' tien_cuoc C canfocus txt-center" id="td_tientotal_' + item.id + '" style="" tabindex="11">'+numberWithCommas(total)+'</td>' + //12											
									'<td class="grid-cell txt-right col-cuoc-' + item.id + ' tien_cuoc C canfocus txt-center" id="td_tiencuoc_' + item.id + '" style="" tabindex="12">'+numberWithCommas(item.t_tien_cuoc)+'</td>' + //12
									'<td class="grid-cell txt-right col-tien-xuat-' + item.id + ' local_charge_xuat D canfocus txt-center" id="td_lcnhap_' + item.id + '" style="" tabindex="13">'+numberWithCommas(total_lcnhap)+'</td>' + //13
									'<td class="grid-cell txt-right col-tien-nhap-' + item.id + ' local_charge_nhap D canfocus txt-center" style="" id="td_lcxuat_' + item.id + '" tabindex="14">'+numberWithCommas(total_lcxuat)+'</td>' + //14
									'<td class="grid-cell txt-right col-phu-phi-' + item.id + ' phu-phi D canfocus txt-center" style="" id="td_phuphi_' + item.id + '" tabindex="15">'+numberWithCommas(phuphi)+'</td>' + //14
									'<td class="grid-cell lich_van_chuyen C canfocus" id="td_dsngay_' + item.id + '" style="" tabindex="16">'+item.ds_ngay+'</td>' + //15
									'<td class="grid-cell thoi_gian_vc C canfocus" id="td_songay_' + item.id + '" style="" tabindex="17">'+item.so_ngay_vc+'</td>' + //16
									'<td class="grid-cell txt-center so_ct C canfocus" id="td_soct_' + item.id + '" style="display: none;" tabindex="18">'+item.so_ct+'</td>' + //17
									'<td class="grid-cell txt-center ngay_ct D canfocus" id="td_ngayct_' + item.id + '" style="display: none;" tabindex="19">'+JavascriptDate(item.ngay_ct)+'</td>' + //18																							
								'</tr>';	
					});										
					

					// get the current table body html as a string, and append the new row
					var html = document.getElementById("BODY_" + dir + "_0").innerHTML + row;
					// set the table body to the new html code
					document.getElementById("BODY_" + dir + "_0").innerHTML = html;
					// show row data to be edited or view single row	
				}
			};
			
			
			
			/*--------------------- Excute Function when click button ------------------------------*/	
			$("body").on('click', '#btnQuoteNowFCL', function (e) {
				var str = ""; 
				str = ($('#content-cong').attr('title')) == null ? "" : ($('#content-cong').attr('title')).toString();		
				if (str.length <= 0) {
					document.getElementById("checkContainer").style.display = "block";
				}
				if (str.length > 0 && $('#form_FCL').valid()) {
					layoutQuoteFCL(e);
				};
			});
			$("body").on('click', '#btnQuoteNowTRUCK', function (e) {
				var str = ""; 
				str = ($('#content-cong2').attr('title')) == null ? "" : ($('#content-cong2').attr('title')).toString();		
				if (str.length <= 0) {
					document.getElementById("checkContainer2").style.display = "block";
				}
				if (str.length > 0 && $('#form_TRUCK').valid()) {
					layoutQuoteTRUCK(e);
				};
			});
			$("body").on('click', '#btnQuoteNowLCL', function (e) {
				if ($('#form_LCL').valid()) {
					layoutQuoteLCL(e);
				};
			});
			$("body").on('click', '#btnQuoteNowAIR', function (e) {
				if ($('#form_AIR').valid()) {
					layoutQuoteAIR(e);
				};
			});
			
			
			$("body").on('click', '#btnSchemaFCL', function (e) {
				//e.preventDefault();
				//e.stopPropagation();							
			
				
				var m = new Memvars();	
				var p = window.location.href.toString();
				p = p.substring(0, p.indexOf("Main/")) + 'AppService/EService.asmx/' + "GetData";//GetValue				
				var controller = "st_loading_qoute_master_FCL";		
				
				
				var str = "", cangDi, tenDi, cangDen, tenDen, tgDi, tgDen, timeNow; 
				str = ($('#content-cong').attr('title')) == null ? "" : ($('#content-cong').attr('title')).toString();		
				cangDi = ($('#fq_fromFCL').val()).toString();
				tenDi = ($('#fq_TextfromFCL').val()).toString();
				cangDen = ($('#fq_toFCL').val()).toString();
				tenDen = ($('#fq_TexttoFCL').val()).toString();
				tgDi = $('#cf-FromFCL').val().toString();
				tgDen = $('#cf-ToFCL').val().toString();
				var curDate = new Date();
				var curDay = ("0" + curDate.getDate()).slice(-2);
				var curMonth = ("0" + (curDate.getMonth() + 1)).slice(-2);
				var curYear = curDate.getFullYear();
				timeNow = (curDay + "/" + curMonth + "/" + curYear).toString();	
				
				
				m.val('ngay_ct1', 'C', formatDate(tgDi));
				m.val('ngay_ct2','C', formatDate(tgDen));
				m.val('ngay_ct','C', formatDate(timeNow));
				m.val('ma_noi_di','C', cangDi);
				m.val('ma_noi_den','C', cangDen);
				m.val('ds_cong','C', str);
				m.val('ifreight','C', checkFCL);	


				var checkDateValid = dateCheck(formatDate(tgDi),formatDate(tgDen),formatDate(timeNow));
				if(checkDateValid)
				{
					checkDateValid = true;	
					document.getElementById("checkDateFCL").style.display = "none";
				}
				else
				{
					checkDateValid = false;		
					document.getElementById("checkDateFCL").style.display = "block";
				}

				
				if (str.length <= 0) {
					document.getElementById("checkContainer").style.display = "block";
				}
				
				
				if (str.length > 0 && $('#form_FCL').valid() && checkDateValid == true) {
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
							var row = "";
							var i = 1;
							if ((msg.d).length > 0) {
								document.getElementById("BODY_FCL_0").innerHTML = "";
								document.getElementById("msg_FCL").innerHTML = "";
								document.getElementById("CHECK_FCL_0").innerHTML = "";
								document.getElementById("container_table_FCL").classList.remove("dis-none");
								document.getElementById("TABLE_FCL_0").classList.remove("dis-none");
							
													
								addRowTable(msg.d, "FCL");
								
								
								$(".rowEditDataFCL").click(function (e) {		
									var m = new Memvars();	
									var p = window.location.href.toString();
									p = p.substring(0, p.indexOf("Main/")) + 'AppService/EService.asmx/' + "GetData";//GetValue		
									var controller = "st_loading_qoute_detail_FCL";
									
									
									document.getElementById("Body_Header_FCL").innerHTML = "";
									showPopup('DIR_FCL_Dir', 'resize_FCL', e);
							
					
									var idFCL = $(this).find('td').eq(0).html();				
									var makh = $('#td_makh_' + idFCL).html();
									var tenkh = $('#td_tenkh_' + idFCL).html();
									var line = parseInt($('#td_line_' + idFCL).html());
									var unitid = parseInt($('#td_unitid_' + idFCL).html());
									var ngayhl = $('#td_ngayhl_' + idFCL).html();
									var ngayhhl = $('#td_ngayhhl_' + idFCL).html();
									var mant = $('#td_mant_' + idFCL).html();
									var tygia = $('#td_tygia_' + idFCL).html();
									var diengiai = $('#td_diengiai_' + idFCL).html();
									var lvc = $('#td_dsngay_' + idFCL).html();
									var tgvc = $('#td_songay_' + idFCL).html();
									
									
									m.val('ngay_ct1', 'C', formatDate(tgDi));
									m.val('ngay_ct2','C', formatDate(tgDen));
									m.val('ngay_ct','C', formatDate(timeNow));
									m.val('ma_noi_di','C', cangDi);
									m.val('ma_noi_den','C', cangDen);
									m.val('id','I', parseInt(idFCL));
									m.val('line','I', line);
									m.val('id_yc','I', 0);
									m.val('unit_id','I', unitid);
									m.val('ds_cong','C', str);
									m.val('ifreight','C', checkFCL);
									m.val('iC','I', 1);
									m.val('iN','I', 1);
									m.val('iX','I', 1);
									m.val('iP','I', 1);
									m.val('table','C', "");
									m.val('print','I', 1);
									
									
									var content = '<div class="modal-left-300">' +
													'<div class="form-group">' +
														'<div class="col-xs-24 col-120 text-left">' +
															'<label class="control-label ds_cong">Container</label>' +
														'</div>' +
														'<div class="col-xs-24 col-fill-120">' +
															'<input id="inpDscong_FCL" title="' + str + '" value="'+str+'" spellcheck="false" type="text" class="input-field ds_cong C Lookup form-control materail-input C" style="text-transform: uppercase;" disabled="disabled" maxlength="500" tabindex="104">' +
														'</div>' +
													'</div>' +
													'<div class="form-group">' +
														'<div class="col-xs-24 col-120 text-left">' +
															'<label class="control-label ds_ngay">Lịch vận chuyển</label>' +
														'</div>' +
														'<div class="col-xs-24 col-100">' +
															'<input value="'+lvc+'" spellcheck="false" type="text" class="input-field ds_ngay C Lookup form-control materail-input C" style="text-transform: uppercase;" disabled="" maxlength="500" tabindex="108">' +
														'</div>' +
														'<div class="col-xs-24 col-100 text-left">' +
															'<label class="control-label ngay_hl">Hiệu lực từ/ đến:</label>' +
														'</div>' +
														'<div class="col-xs-24 col-100">' +
															'<input value="'+ngayhl+'" spellcheck="false" type="text" class="input-field ngay_hl D  form-control materail-input D" style="" disabled="" tabindex="109">' +
															'<span class="btn-lookup btn-calendar"></span>' +
														'</div>' +
														'<div class="col-xs-24 col-fill-420">' +
															'<input value="'+ngayhhl+'" spellcheck="false" type="text" class="input-field ngay_hld D  form-control materail-input D" style="" disabled="" tabindex="110">' +
															'<span class="btn-lookup btn-calendar"></span>' +
														'</div>' +
													'</div>' +
													'<div class="form-group text-left">' +
														'<div class="col-xs-24 col-120">' +
															'<label class="control-label dien_giai">Diễn giải</label>' +
														'</div>' +
														'<div class="col-xs-24 col-fill-120">' +
															'<input value="'+diengiai+'" spellcheck="false" type="text" class="input-field dien_giai C  form-control materail-input C" style="" disabled="" maxlength="256" tabindex="111">' +
														'</div>' +
													'</div>' +
												'</div>' +
												'<div class="modal-right-300">' +
													'<div class="form-group">' +
														'<div class="col-xs-24 col-60 text-left">' +
															'<label class="control-label ma_nt">Tỷ giá</label>' +
														'</div>' +
														'<div class="col-xs-24 col-80">' + 
															'<input value="' + mant + '" spellcheck="false" type="text" class="input-field ma_nt N  txt-right form-control materail-input N" tabstop="0" style="" disabled="disabled" maxlength="11" tabindex="122">' +
														'</div>' +
														'<div class="col-xs-24 col-fill-140">' +
															'<input value="'+ numberWithCommas(tygia) + '" spellcheck="false" type="text" class="input-field ty_gia N  txt-right form-control materail-input N" tabstop="0" style="" disabled="disabled" maxlength="11" tabindex="122">' +
														'</div>' +
													'</div>' +
													'<div class="form-group">' +
														'<div class="col-xs-24 col-120 text-left">' +
															'<label class="control-label status">Trạng thái</label>' +
														'</div>' +
														'<div class="col-xs-24 col-fill-120">' + 
															'<input value="' + status + '" spellcheck="false" type="text" class="input-field ty_gia N  txt-right form-control materail-input N" tabstop="0" style="" disabled="disabled" maxlength="11" tabindex="122">' +
														'</div>' +
													'</div>' +
													'<div class="form-group">' +
														'<div class="col-xs-24 col-160 text-left">' +
															'<label class="control-label so_ngay_vc">T.Gian v.chuyển (ngày)</label>' +
														'</div>' +
														'<div class="col-xs-24 col-fill-160">' +
															'<input value="'+ tgvc +'" spellcheck="false" type="text" class="input-field so_ngay_vc N  txt-right form-control materail-input N" style="" disabled="" tabindex="126">' +
														'</div>' +
													'</div>' +
												'</div>';
																				
											
											// get the current table body html as a string, and append the new row
											var html = document.getElementById("Body_Header_FCL").innerHTML + content;
											// set the table body to the new html code
											document.getElementById("Body_Header_FCL").innerHTML = html;
											// show row data to be edited or view single row			
											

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
											var strDetail = "";										
											var i = 1;
											var tsoluong = 0;
											var t_tien_nt2_FCL = 0;
											var t_tien2_FCL = 0;
											var t_tt_FCL = 0;										
											var dataMain = msg.d;			
											var dataTamp = [];													
											var check_ma_dk_phi1 = 1, check_ma_dk_phi2 = 1, check_ma_dk_phi3 = 1, check_ma_dk_phi4 = 1;
											
											
											function checkMadkphi(id) {											
												if (id == "cheFCL1") {
													if ($("#" + id).is(":checked")) {
														check_ma_dk_phi1 = 1;
													} else {
														check_ma_dk_phi1 = 0;
													}
												}
												if (id == "cheFCL2") {
													if ($("#" + id).is(":checked")) {
														check_ma_dk_phi2 = 1;
													} else {
														check_ma_dk_phi2 = 0;
													}
												}
												if (id == "cheFCL3") {
													if ($("#" + id).is(":checked")) {
														check_ma_dk_phi3 = 1;
													} else {
														check_ma_dk_phi3 = 0;
													}
												}
												if (id == "cheFCL4") {
													if ($("#" + id).is(":checked")) {
														check_ma_dk_phi4 = 1;
													} else {
														check_ma_dk_phi4 = 0;
													}
												}
											}


											checkMadkphi('cheFCL1');
											checkMadkphi('cheFCL2');
											checkMadkphi('cheFCL3');	
											checkMadkphi('cheFCL4');											


											if (check_ma_dk_phi1 != 0) {
												for (var i = 0; i <= dataMain.length - 1; i++)
												{
													if (dataMain[i].ma_dk_phi == "1")
													dataTamp.push(dataMain[i]);
												}
											}
											if (check_ma_dk_phi2 != 0) {
												for (var i = 0; i <= dataMain.length - 1; i++)
												{
													if (dataMain[i].ma_dk_phi == "2")
													dataTamp.push(dataMain[i]);
												}
											}										
											if (check_ma_dk_phi3 != 0) {
												for (var i = 0; i <= dataMain.length - 1; i++)
												{
													if (dataMain[i].ma_dk_phi == "3")
													dataTamp.push(dataMain[i]);
												}
											}	
											if (check_ma_dk_phi4 != 0) {
												for (var i = 0; i <= dataMain.length - 1; i++)
												{
													if (dataMain[i].ma_dk_phi == "4")
													dataTamp.push(dataMain[i]);
												}
											}											
											
											
											dataTamp.forEach(function (item, num) {									
												var loai_phi = (item.ma_dk_phi == "1") ? "Cước vận chuyển" : (item.ma_dk_phi == "2") ? "Phí nhập khẩu" : (item.ma_dk_phi == "3") ? "Phí xuất khẩu" : "Phụ phí";
												
												
												rows += '<tr onclick="addRowHandlers(`BODY_FCL_1`);" id="editableTableDiv_FCL">' +
															'<td class="grid-cell id N txt-center canfocus" style="display:none;" tabstop="0" tabindex="127">'+item.id+'</td>' + //0
															'<td class="grid-cell line I txt-right canfocus" style="display:none;" tabstop="0" tabindex="128">'+item.line_bg+'</td>' + //1
															'<td class="grid-cell ma_dk_phi C canfocus" style="display:none;" tabindex="133">' + item.ma_dk_phi +'</td>' + //2
															'<td class="grid-cell ty_gia N txt-right canfocus" style="display:none;" tabindex="148">'+item.ty_gia+'</td>' + //3
															'<td class="grid-cell gia1 N txt-right canfocus" style="display:none;" tabstop="0" tabindex="149">'+item.gia1+'</td>' + //4
															'<td class="grid-cell gia2 N txt-right canfocus" style="display:none;" tabstop="0" tabindex="150">'+item.gia2+'</td>' + //5
															'<td class="grid-cell tien1 N txt-right canfocus" style="display:none;" tabstop="0" tabindex="151">'+item.tien1+'</td>' + //6
															'<td class="grid-cell tien2 N txt-right canfocus" style="display:none;" tabstop="0" tabindex="152">'+item.tien2+'</td>' + //7							
															'<td class="grid-cell thue_nt N txt-right canfocus" style="display:none;" tabstop="0" tabindex="155">'+item.thue_nt+'</td>' + //8
															'<td class="grid-cell thue N txt-right canfocus" style="display:none;" tabstop="0" tabindex="156">'+item.thue+'</td>' + //9
															'<td class="grid-cell tc_tien2 N txt-right canfocus" style="display:none;" tabstop="0" tabindex="157">'+item.tc_tien2+'</td>' + //10
															'<td class="grid-cell tc_tien_nt2 N txt-right canfocus" style="display:none;" tabstop="0" tabindex="158">'+item.tc_tien_nt2+'</td>' + //11
															'<td class="grid-cell tt_nt N txt-right canfocus" style="display:none;" tabstop="0" tabindex="160">'+item.tt_nt+'</td>' + //12
															'<td class="grid-cell tien_ln N txt-right canfocus" style="display:none;" tabindex="161">'+item.tien_ln+'</td>' + //13
															'<td class="grid-cell gia_nt1 N txt-right canfocus" style="display:none;" tabindex="140">'+item.gia_nt1+'</td>' + //14
															'<td class="grid-cell tien_nt1 N txt-right canfocus" style="display:none;" tabindex="141">'+item.tien_nt1+'</td>' + //15											


															'<td class="txt-center" style="position: relative; z-index: 9;">'+(num + 1)+'</td>' + //15
															'<td class="grid-cell ma_phi C canfocus" style="" tabindex="129">'+item.ma_phi+'</td>' + //17
															'<td class="grid-cell ten_phi C canfocus" style="" tabstop="0" tabindex="130">'+item.ten_phi+'</td>' + //18
															'<td class="grid-cell ten_phi C canfocus" style="" tabstop="0" tabindex="130">'+loai_phi+'</td>' + //19
															'<td class="grid-cell ma_cong C canfocus" style="" tabindex="131">'+item.ma_cong+'</td>' + //20
															//'<td class="grid-cell ten_cong C canfocus" style="display:none;" tabstop="0" tabindex="132">'+item.ten_cong+'</td>' + //21
															'<td class="grid-cell ma_dvt C canfocus" style="" tabindex="135">'+item.ma_dvt+'</td>' + //22
															//'<td class="grid-cell ten_dvt C canfocus" style="display:none;" tabstop="0" tabindex="136">'+item.ten_dvt+'</td>' + //23
															'<td class="grid-cell so_luong N txt-right canfocus" style="" tabindex="137">'+item.so_luong+'</td>' + //24
															'<td class="grid-cell gia_nt2 N txt-right canfocus" style="" tabindex="142">'+numberWithCommas(item.gia_nt2)+'</td>' + //25
															'<td class="grid-cell tien_nt2 N txt-right canfocus" style="" tabindex="143">'+numberWithCommas(item.tien_nt2)+'</td>' + //26
															'<td class="grid-cell ma_nt C canfocus" style="" tabindex="146">'+item.ma_nt+'</td>' + //27
															//'<td class="grid-cell ten_nt C canfocus" style="display:none;" tabstop="0" tabindex="147">'+item.ten_nt+'</td>' + //28
															'<td class="grid-cell thue_suat N txt-right canfocus" style="" tabindex="154">'+numberWithCommas(item.thue_suat)+'</td>' + //29
															'<td class="grid-cell tt N txt-right canfocus" style="" tabindex="159">'+numberWithCommas(item.tt)+'</td>' + //30
															'<td class="grid-cell dien_giai C canfocus" style="" tabstop="0" tabindex="162">'+((item.dien_giai) == undefined ? " " : item.dien_giai) +'</td>' + //31
														'</tr>';
													
													
													tsoluong = tsoluong + item.so_luong;																															
																						
														
												t_tien_nt2_FCL = t_tien_nt2_FCL + parseFloat(item.tien_nt2);
												t_tien2_FCL = t_tien2_FCL + parseFloat(item.tien2);
												t_tt_FCL = t_tt_FCL + parseFloat(item.tt);
											});

											
											$('#t_tien_nt2_FCL').val(numberWithCommas(t_tien_nt2_FCL));
											$('#t_tien2_FCL').val(numberWithCommas(t_tien2_FCL));
											$('#t_tt_FCL').val(numberWithCommas(t_tt_FCL));
											
											
											// show row data to be edited or view single row
											document.getElementById("BODY_FCL_1").innerHTML = "";
											// get the current table body html as a string, and append the new row
											var html = document.getElementById("BODY_FCL_1").innerHTML + rows;
											// set the table body to the new html code
											document.getElementById("BODY_FCL_1").innerHTML = html;
											
											
											var $checkboxes = $('#devel-generate-content-formFCL li input[type="checkbox"]');
											$checkboxes.change(function(){
												checkMadkphi('cheFCL1');
												checkMadkphi('cheFCL2');
												checkMadkphi('cheFCL3');
												checkMadkphi('cheFCL4');
												
												
												var rows = "";																						
												var i = 1;											
												var t_tien_nt2_FCL = 0;
												var t_tt_FCL = 0;	
												var dataTamp = [];
												tsoluong = 0;
												t_tien2_FCL = 0;
												
												
												if (check_ma_dk_phi1 != 0) {
													for (var i = 0; i <= dataMain.length - 1; i++)
													{
														if (dataMain[i].ma_dk_phi == "1")
														dataTamp.push(dataMain[i]);
													}
												}											
												if (check_ma_dk_phi2 != 0) {
													for (var i = 0; i <= dataMain.length - 1; i++)
													{
														if (dataMain[i].ma_dk_phi == "2")
														dataTamp.push(dataMain[i]);
													}
												}											
												if (check_ma_dk_phi3 != 0) {
													for (var i = 0; i <= dataMain.length - 1; i++)
													{
														if (dataMain[i].ma_dk_phi == "3")
														dataTamp.push(dataMain[i]);
													}
												}
												if (check_ma_dk_phi4 != 0) {
													for (var i = 0; i <= dataMain.length - 1; i++)
													{
														if (dataMain[i].ma_dk_phi == "4")
														dataTamp.push(dataMain[i]);
													}
												}

												
												dataTamp.forEach(function (item, num) {
													var loai_phi = (item.ma_dk_phi == "1") ? "Cước vận chuyển" : (item.ma_dk_phi == "2") ? "Phí nhập khẩu" : (item.ma_dk_phi == "3") ? "Phí xuất khẩu" : "Phụ phí";
													
													
													rows += '<tr onclick="addRowHandlers(`BODY_FCL_1`);" id="editableTableDiv_FCL">' +
																'<td class="grid-cell id N txt-right canfocus" style="display:none;" tabstop="0" tabindex="127">'+item.id+'</td>' + //0
																'<td class="grid-cell line I txt-right canfocus" style="display:none;" tabstop="0" tabindex="128">'+item.line_bg+'</td>' + //1
																'<td class="grid-cell ma_dk_phi C canfocus" style="display:none;" tabindex="133">' + item.ma_dk_phi +'</td>' + //2
																'<td class="grid-cell ty_gia N txt-right canfocus" style="display:none;" tabindex="148">'+item.ty_gia+'</td>' + //3
																'<td class="grid-cell gia1 N txt-right canfocus" style="display:none;" tabstop="0" tabindex="149">'+item.gia1+'</td>' + //4
																'<td class="grid-cell gia2 N txt-right canfocus" style="display:none;" tabstop="0" tabindex="150">'+item.gia2+'</td>' + //5
																'<td class="grid-cell tien1 N txt-right canfocus" style="display:none;" tabstop="0" tabindex="151">'+item.tien1+'</td>' + //6
																'<td class="grid-cell tien2 N txt-right canfocus" style="display:none;" tabstop="0" tabindex="152">'+item.tien2+'</td>' + //7							
																'<td class="grid-cell thue_nt N txt-right canfocus" style="display:none;" tabstop="0" tabindex="155">'+item.thue_nt+'</td>' + //8
																'<td class="grid-cell thue N txt-right canfocus" style="display:none;" tabstop="0" tabindex="156">'+item.thue+'</td>' + //9
																'<td class="grid-cell tc_tien2 N txt-right canfocus" style="display:none;" tabstop="0" tabindex="157">'+item.tc_tien2+'</td>' + //10
																'<td class="grid-cell tc_tien_nt2 N txt-right canfocus" style="display:none;" tabstop="0" tabindex="158">'+item.tc_tien_nt2+'</td>' + //11
																'<td class="grid-cell tt_nt N txt-right canfocus" style="display:none;" tabstop="0" tabindex="160">'+item.tt_nt+'</td>' + //12
																'<td class="grid-cell tien_ln N txt-right canfocus" style="display:none;" tabindex="161">'+item.tien_ln+'</td>' + //13
																'<td class="grid-cell gia_nt1 N txt-right canfocus" style="display:none;" tabindex="140">'+item.gia_nt1+'</td>' + //14
																'<td class="grid-cell tien_nt1 N txt-right canfocus" style="display:none;" tabindex="141">'+item.tien_nt1+'</td>' + //15											


																'<td class="txt-right" style="position: relative; z-index: 9;">'+(num + 1)+'</td>' + //15
																'<td class="grid-cell ma_phi C canfocus" style="" tabindex="129">'+item.ma_phi+'</td>' + //17
																'<td class="grid-cell ten_phi C canfocus" style="" tabstop="0" tabindex="130">'+item.ten_phi+'</td>' + //18
																'<td class="grid-cell ten_phi C canfocus" style="" tabstop="0" tabindex="130">'+loai_phi+'</td>' + //19
																'<td class="grid-cell ma_cong C canfocus" style="" tabindex="131">'+item.ma_cong+'</td>' + //20
																//'<td class="grid-cell ten_cong C canfocus" style="display:none;" tabstop="0" tabindex="132">'+item.ten_cong+'</td>' + //21
																'<td class="grid-cell ma_dvt C canfocus" style="" tabindex="135">'+item.ma_dvt+'</td>' + //22
																//'<td class="grid-cell ten_dvt C canfocus" style="display:none;" tabstop="0" tabindex="136">'+item.ten_dvt+'</td>' + //23
																'<td class="grid-cell so_luong N txt-right canfocus" style="" tabindex="137">'+item.so_luong+'</td>' + //24
																'<td class="grid-cell gia_nt2 N txt-right canfocus" style="" tabindex="142">'+numberWithCommas(item.gia_nt2)+'</td>' + //25
																'<td class="grid-cell tien_nt2 N txt-right canfocus" style="" tabindex="143">'+numberWithCommas(item.tien_nt2)+'</td>' + //26
																'<td class="grid-cell ma_nt C canfocus" style="" tabindex="146">'+item.ma_nt+'</td>' + //27
																//'<td class="grid-cell ten_nt C canfocus" style="display:none;" tabstop="0" tabindex="147">'+item.ten_nt+'</td>' + //28
																'<td class="grid-cell thue_suat N txt-right canfocus" style="" tabindex="154">'+numberWithCommas(item.thue_suat)+'</td>' + //29
																'<td class="grid-cell tt N txt-right canfocus" style="" tabindex="159">'+numberWithCommas(item.tt)+'</td>' + //30
																'<td class="grid-cell dien_giai C canfocus" style="" tabstop="0" tabindex="162">'+((item.dien_giai) == undefined ? " " : item.dien_giai) +'</td>' + //31
															'</tr>';
																
																
														tsoluong = tsoluong + item.so_luong;
														
														
													t_tien_nt2_FCL = t_tien_nt2_FCL + parseFloat(item.tien_nt2);
													t_tien2_FCL = t_tien2_FCL + parseFloat(item.tien2);
													t_tt_FCL = t_tt_FCL + parseFloat(item.tt);
												});

												
												$('#t_tien_nt2_FCL').val(numberWithCommas(t_tien_nt2_FCL));
												$('#t_tien2_FCL').val(numberWithCommas(t_tien2_FCL));
												$('#t_tt_FCL').val(numberWithCommas(t_tt_FCL));
												
												
												// show row data to be edited or view single row
												document.getElementById("BODY_FCL_1").innerHTML = "";
												// get the current table body html as a string, and append the new row
												var html = document.getElementById("BODY_FCL_1").innerHTML + rows;
												// set the table body to the new html code
												document.getElementById("BODY_FCL_1").innerHTML = html;
											});

																						
											$('#btnLuuFCL').unbind().click(function (e) {
												var m = new Memvars();	
												var p = window.location.href.toString();
												p = p.substring(0, p.indexOf("Main/")) + 'AppService/EService.asmx/' + "GetData";//GetValue		
												var controller = "st_Insert_MDetail_FCL";

												
												var msthue = $('#inpMsthue_FCL').val();
												var nguoilh = $('#inpNguoilh_FCL').val();
												var diachi = $('#inpDiachi_FCL').val();
												var dienthoai = ($('#inpSdt_FCL').val()).replace(/[^0-9a-zA-Z]+/g,'');
												var email = $('#inpEmail_FCL').val();
												var dscong = $('#inpDscong_FCL').val();
												var macty = "";
												var tencty1 = $('#inpTenkh_FCL').val();
												var tencty2 = $('#inpTenqt_FCL').val();

												
												m.val('ngay_hl', 'C', formatDate(ngayhl));
												m.val('ngay_hhl', 'C', formatDate(ngayhhl));
												m.val('ma_noi_di', 'C', cangDi);
												m.val('ma_noi_den', 'C', cangDen);
												m.val('ma_hang', 'C', makh);
												m.val('ma_ngv', 'C', checkFCL);

												
												m.val('ma_so_thue', 'C', msthue);
												m.val('dien_thoai', 'C', dienthoai);
												m.val('email', 'C', email);
												m.val('nguoi_lh', 'C', nguoilh);
												m.val('ten_kh', 'C', tencty1);
												m.val('ten_kh2', 'C', tencty2);
												m.val('dia_chi', 'C', diachi);
												m.val('ds_cong', 'C', str);
												m.val('ma_nt', 'C', mant);
												m.val('ty_gia', 'I', tygia);
												m.val('ds_ngay', 'C', lvc);
												
												
												m.val('status', 'C', '1');
												m.val('dien_giai', 'C', diengiai);
												m.val('so_ngay_vc', 'I', tgvc);
												m.val('cvc_yn', 'I', check_ma_dk_phi1);
												m.val('xk_yn', 'I', check_ma_dk_phi3);
												m.val('nk_yn', 'I', check_ma_dk_phi2);
												m.val('pp_yn', 'I', check_ma_dk_phi4);
												m.val('idcuoc', 'I', idFCL);
												m.val('linecuoc', 'I', line);
												m.val('unit_id', 'I', unitid);
												m.val('t_so_luong', 'I', tsoluong);
												m.val('t_tien2', 'I', t_tien2_FCL);
												
											
												if ($("#inpSdt_FCL").valid()) {												
													$.ajax({
														type: "POST",
														url: p,
														header: '',
														data: JSON.stringify({ controller: controller, oMemvar: m.val() }),
														contentType: "application/json; charset=utf-8",
														dataType: "json",
														timeout: 30000,
														success: function(data, textStatus, jqXHR) {
															// When AJAX call is successfuly
															console.log('AJAX call successful.');
															console.log(data);
														},
														error: function(jqXHR, textStatus, errorThrown) {
															// When AJAX call has failed
															console.log('AJAX call failed.');
															console.log(textStatus + ': ' + errorThrown);
														},
														complete: function() {
															// When AJAX call is complete, will fire upon success or when error is thrown
															console.log('AJAX call completed');
														}														
													}).done(function(data) {
														$(".success-form").show();
														setTimeout(function(){
															$(".success-form").fadeOut(); 
															closePopup("DIR_FCL_Dir", "");
														}, 1000);
													}).fail(function(jqXHR, textStatus, errorThrown) {
														// If fail
														console.log(textStatus + ': ' + errorThrown);
														$(".fail-form").show();
														setTimeout(function(){
															$(".fail-form").fadeOut(); 
															//closePopup("DIR_FCL_Dir", "");
														}, 1000);
													});
												}										
											});									
										}
									});	
								});
							} else {	
								document.getElementById("CHECK_FCL_0").innerHTML = "";
								document.getElementById("TABLE_FCL_0").classList.add("dis-none");
								document.getElementById("container_table_FCL").classList.remove("dis-none");
				
				
								var row = "";
								row = 	'<table style="width: 100%;">' +
											'<thead>' +
												'<tr class="tr-msg" "onclick="var s = this.parentNode.querySelector(`tr.selected`); s && s.classList.remove(`selected`); this.classList.add(`selected`);">' +
														'<td class="grid-cell text-center C canfocus" style="font-size: 16px; background-color: #ff6400; padding: 10px; color: white;" tabindex="1"> Không có báo giá phù hợp <br /> <a class="rowEditDataFCL" style="font-size: 24px; cursor: pointer; color: #d78430;"> Gửi yêu cầu báo giá </a></td>' + //0
													'</tr>' +
												'</thead>' +
											'</table>';													
									
									
								// get the current table body html as a string, and append the new row
								var html = document.getElementById("CHECK_FCL_0").innerHTML + row;
								// set the table body to the new html code
								document.getElementById("CHECK_FCL_0").innerHTML = html;
								// show row data to be edited or view single row	
								
								
								//A.Trọng, A.Trung, Khải, Tú, Lễ, Phát <span class="Highlight">Đẹp Trai</span>&nbsp;Nhất Thế Gian.
								showText('.msg-toast', 'Vui lòng chọn <span class="Highlight">YÊU CẦU BÁO GIÁ</span>&nbsp; với mức giá mới.');
								
								
								function showText(id, text) {
									$(id).html(text);
									$(id).show();
									setTimeout(function(){
										$(id).fadeOut(); 
									}, 5000);
								}
			
			
								$(".tr-msg").click(function (e) {
									showText('.msg-toast', 'Vui lòng chọn <span class="Highlight">YÊU CẦU BÁO GIÁ</span>&nbsp; với mức giá mới.');
								});
								
								
								$(".rowEditDataFCL").click(function (e) {
									layoutQuoteFCL(e);
								});									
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
			
			
			
			$("body").on('click', '#btnSchemaTRUCK', function (e) {
				//e.preventDefault();
				//e.stopPropagation();							
			
				
				var m = new Memvars();	
				var p = window.location.href.toString();
				p = p.substring(0, p.indexOf("Main/")) + 'AppService/EService.asmx/' + "GetData";//GetValue				
				var controller = "st_loading_qoute_master_FCL";		
				
				
				var str = "", cangDi, tenDi, cangDen, tenDen, tgDi, tgDen, timeNow; 
				str = ($('#content-cong2').attr('title')) == null ? "" : ($('#content-cong2').attr('title')).toString();		
				cangDi = ($('#fq_fromTRUCK').val()).toString();
				tenDi = ($('#fq_TextfromTRUCK').val()).toString();
				cangDen = ($('#fq_toTRUCK').val()).toString();
				tenDen = ($('#fq_TexttoTRUCK').val()).toString();
				tgDi = $('#cf-FromTRUCK').val().toString();
				tgDen = $('#cf-ToTRUCK').val().toString();
				var curDate = new Date();
				var curDay = ("0" + curDate.getDate()).slice(-2);
				var curMonth = ("0" + (curDate.getMonth() + 1)).slice(-2);
				var curYear = curDate.getFullYear();
				timeNow = (curDay + "/" + curMonth + "/" + curYear).toString();	
				
				
				m.val('ngay_ct1', 'C', formatDate(tgDi));
				m.val('ngay_ct2','C', formatDate(tgDen));
				m.val('ngay_ct','C', formatDate(timeNow));
				m.val('ma_noi_di','C', cangDi);
				m.val('ma_noi_den','C', cangDen);
				m.val('ds_cong','C', str);
				m.val('ifreight','C', checkTRUCK);	


				var checkDateValid = dateCheck(formatDate(tgDi),formatDate(tgDen),formatDate(timeNow));
				if(checkDateValid)
				{
					checkDateValid = true;	
					document.getElementById("checkDateTRUCK").style.display = "none";
				}
				else
				{
					checkDateValid = false;		
					document.getElementById("checkDateTRUCK").style.display = "block";
				}

				
				if (str.length <= 0) {
					document.getElementById("checkContainer2").style.display = "block";
				}
				
				
				if (str.length > 0 && $('#form_TRUCK').valid() && checkDateValid == true) {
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
							var row = "";
							var i = 1;
							if ((msg.d).length > 0) {
								document.getElementById("BODY_TRUCK_0").innerHTML = "";
								document.getElementById("msg_TRUCK").innerHTML = "";
								document.getElementById("CHECK_TRUCK_0").innerHTML = "";
								document.getElementById("container_table_TRUCK").classList.remove("dis-none");
								document.getElementById("TABLE_TRUCK_0").classList.remove("dis-none");
							
													
								addRowTable(msg.d, "TRUCK");
								
								
								$(".rowEditDataTRUCK").click(function (e) {		
									var m = new Memvars();	
									var p = window.location.href.toString();
									p = p.substring(0, p.indexOf("Main/")) + 'AppService/EService.asmx/' + "GetData";//GetValue		
									var controller = "st_loading_qoute_detail_FCL";
									
									
									document.getElementById("Body_Header_TRUCK").innerHTML = "";
									showPopup('DIR_TRUCK_Dir', 'resize_TRUCK', e);
							
					
									var idTRUCK = $(this).find('td').eq(0).html();				
									var makh = $('#td_makh_' + idTRUCK).html();
									var tenkh = $('#td_tenkh_' + idTRUCK).html();
									var line = parseInt($('#td_line_' + idTRUCK).html());
									var unitid = parseInt($('#td_unitid_' + idTRUCK).html());
									var ngayhl = $('#td_ngayhl_' + idTRUCK).html();
									var ngayhhl = $('#td_ngayhhl_' + idTRUCK).html();
									var mant = $('#td_mant_' + idTRUCK).html();
									var tygia = $('#td_tygia_' + idTRUCK).html();
									var diengiai = $('#td_diengiai_' + idTRUCK).html();
									var lvc = $('#td_dsngay_' + idTRUCK).html();
									var tgvc = $('#td_songay_' + idTRUCK).html();
									
									
									m.val('ngay_ct1', 'C', formatDate(tgDi));
									m.val('ngay_ct2','C', formatDate(tgDen));
									m.val('ngay_ct','C', formatDate(timeNow));
									m.val('ma_noi_di','C', cangDi);
									m.val('ma_noi_den','C', cangDen);
									m.val('id','I', parseInt(idTRUCK));
									m.val('line','I', line);
									m.val('id_yc','I', 0);
									m.val('unit_id','I', unitid);
									m.val('ds_cong','C', str);
									m.val('ifreight','C', checkTRUCK);
									m.val('iC','I', 1);
									m.val('iN','I', 1);
									m.val('iX','I', 1);
									m.val('iP','I', 1);
									m.val('table','C', "");
									m.val('print','I', 1);
									
									
									var content = '<div class="modal-left-300">' +
													'<div class="form-group">' +
														'<div class="col-xs-24 col-120 text-left">' +
															'<label class="control-label ds_cong">Container</label>' +
														'</div>' +
														'<div class="col-xs-24 col-fill-120">' +
															'<input id="inpDscong_TRUCK" title="' + str + '" value="'+str+'" spellcheck="false" type="text" class="input-field ds_cong C Lookup form-control materail-input C" style="text-transform: uppercase;" disabled="disabled" maxlength="500" tabindex="104">' +
														'</div>' +
													'</div>' +
													'<div class="form-group">' +
														'<div class="col-xs-24 col-120 text-left">' +
															'<label class="control-label ds_ngay">Lịch vận chuyển</label>' +
														'</div>' +
														'<div class="col-xs-24 col-100">' +
															'<input value="'+lvc+'" spellcheck="false" type="text" class="input-field ds_ngay C Lookup form-control materail-input C" style="text-transform: uppercase;" disabled="" maxlength="500" tabindex="108">' +
														'</div>' +
														'<div class="col-xs-24 col-100 text-left">' +
															'<label class="control-label ngay_hl">Hiệu lực từ/ đến:</label>' +
														'</div>' +
														'<div class="col-xs-24 col-100">' +
															'<input value="'+ngayhl+'" spellcheck="false" type="text" class="input-field ngay_hl D  form-control materail-input D" style="" disabled="" tabindex="109">' +
															'<span class="btn-lookup btn-calendar"></span>' +
														'</div>' +
														'<div class="col-xs-24 col-fill-420">' +
															'<input value="'+ngayhhl+'" spellcheck="false" type="text" class="input-field ngay_hld D  form-control materail-input D" style="" disabled="" tabindex="110">' +
															'<span class="btn-lookup btn-calendar"></span>' +
														'</div>' +
													'</div>' +
													'<div class="form-group text-left">' +
														'<div class="col-xs-24 col-120">' +
															'<label class="control-label dien_giai">Diễn giải</label>' +
														'</div>' +
														'<div class="col-xs-24 col-fill-120">' +
															'<input value="'+diengiai+'" spellcheck="false" type="text" class="input-field dien_giai C  form-control materail-input C" style="" disabled="" maxlength="256" tabindex="111">' +
														'</div>' +
													'</div>' +
												'</div>' +
												'<div class="modal-right-300">' +
													'<div class="form-group">' +
														'<div class="col-xs-24 col-60 text-left">' +
															'<label class="control-label ma_nt">Tỷ giá</label>' +
														'</div>' +
														'<div class="col-xs-24 col-80">' + 
															'<input value="' + mant + '" spellcheck="false" type="text" class="input-field ma_nt N  txt-right form-control materail-input N" tabstop="0" style="" disabled="disabled" maxlength="11" tabindex="122">' +
														'</div>' +
														'<div class="col-xs-24 col-fill-140">' +
															'<input value="'+ numberWithCommas(tygia) + '" spellcheck="false" type="text" class="input-field ty_gia N  txt-right form-control materail-input N" tabstop="0" style="" disabled="disabled" maxlength="11" tabindex="122">' +
														'</div>' +
													'</div>' +
													'<div class="form-group">' +
														'<div class="col-xs-24 col-120 text-left">' +
															'<label class="control-label status">Trạng thái</label>' +
														'</div>' +
														'<div class="col-xs-24 col-fill-120">' + 
															'<input value="' + status + '" spellcheck="false" type="text" class="input-field ty_gia N  txt-right form-control materail-input N" tabstop="0" style="" disabled="disabled" maxlength="11" tabindex="122">' +
														'</div>' +
													'</div>' +
													'<div class="form-group">' +
														'<div class="col-xs-24 col-160 text-left">' +
															'<label class="control-label so_ngay_vc">T.Gian v.chuyển (ngày)</label>' +
														'</div>' +
														'<div class="col-xs-24 col-fill-160">' +
															'<input value="'+ tgvc +'" spellcheck="false" type="text" class="input-field so_ngay_vc N  txt-right form-control materail-input N" style="" disabled="" tabindex="126">' +
														'</div>' +
													'</div>' +
												'</div>';
																				
											
											// get the current table body html as a string, and append the new row
											var html = document.getElementById("Body_Header_TRUCK").innerHTML + content;
											// set the table body to the new html code
											document.getElementById("Body_Header_TRUCK").innerHTML = html;
											// show row data to be edited or view single row			
											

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
											var strDetail = "";										
											var i = 1;
											var tsoluong = 0;
											var t_tien_nt2_TRUCK = 0;
											var t_tien2_TRUCK = 0;
											var t_tt_TRUCK = 0;										
											var dataMain = msg.d;			
											var dataTamp = [];													
											var check_ma_dk_phi1 = 1, check_ma_dk_phi2 = 1, check_ma_dk_phi3 = 1, check_ma_dk_phi4 = 1;
											
											
											function checkMadkphi(id) {											
												if (id == "cheTRUCK1") {
													if ($("#" + id).is(":checked")) {
														check_ma_dk_phi1 = 1;
													} else {
														check_ma_dk_phi1 = 0;
													}
												}
												/*
												if (id == "cheTRUCK2") {
													if ($("#" + id).is(":checked")) {
														check_ma_dk_phi2 = 1;
													} else {
														check_ma_dk_phi2 = 0;
													}
												}
												if (id == "cheTRUCK3") {
													if ($("#" + id).is(":checked")) {
														check_ma_dk_phi3 = 1;
													} else {
														check_ma_dk_phi3 = 0;
													}
												}
												*/
												if (id == "cheTRUCK4") {
													if ($("#" + id).is(":checked")) {
														check_ma_dk_phi4 = 1;
													} else {
														check_ma_dk_phi4 = 0;
													}
												}
											}


											checkMadkphi('cheTRUCK1');
											//checkMadkphi('cheTRUCK2');
											//checkMadkphi('cheTRUCK3');	
											checkMadkphi('cheTRUCK4');											


											if (check_ma_dk_phi1 != 0) {
												for (var i = 0; i <= dataMain.length - 1; i++)
												{
													if (dataMain[i].ma_dk_phi == "1")
													dataTamp.push(dataMain[i]);
												}
											}
											if (check_ma_dk_phi2 != 0) {
												for (var i = 0; i <= dataMain.length - 1; i++)
												{
													if (dataMain[i].ma_dk_phi == "2")
													dataTamp.push(dataMain[i]);
												}
											}										
											if (check_ma_dk_phi3 != 0) {
												for (var i = 0; i <= dataMain.length - 1; i++)
												{
													if (dataMain[i].ma_dk_phi == "3")
													dataTamp.push(dataMain[i]);
												}
											}	
											if (check_ma_dk_phi4 != 0) {
												for (var i = 0; i <= dataMain.length - 1; i++)
												{
													if (dataMain[i].ma_dk_phi == "4")
													dataTamp.push(dataMain[i]);
												}
											}											
											
											
											dataTamp.forEach(function (item, num) {									
												var loai_phi = (item.ma_dk_phi == "1") ? "Cước vận chuyển" : (item.ma_dk_phi == "2") ? "Phí nhập khẩu" : (item.ma_dk_phi == "3") ? "Phí xuất khẩu" : "Phụ phí";
												
												
												rows += '<tr onclick="addRowHandlers(`BODY_TRUCK_1`);" id="editableTableDiv_TRUCK">' +
															'<td class="grid-cell id N txt-center canfocus" style="display:none;" tabstop="0" tabindex="127">'+item.id+'</td>' + //0
															'<td class="grid-cell line I txt-right canfocus" style="display:none;" tabstop="0" tabindex="128">'+item.line_bg+'</td>' + //1
															'<td class="grid-cell ma_dk_phi C canfocus" style="display:none;" tabindex="133">' + item.ma_dk_phi +'</td>' + //2
															'<td class="grid-cell ty_gia N txt-right canfocus" style="display:none;" tabindex="148">'+item.ty_gia+'</td>' + //3
															'<td class="grid-cell gia1 N txt-right canfocus" style="display:none;" tabstop="0" tabindex="149">'+item.gia1+'</td>' + //4
															'<td class="grid-cell gia2 N txt-right canfocus" style="display:none;" tabstop="0" tabindex="150">'+item.gia2+'</td>' + //5
															'<td class="grid-cell tien1 N txt-right canfocus" style="display:none;" tabstop="0" tabindex="151">'+item.tien1+'</td>' + //6
															'<td class="grid-cell tien2 N txt-right canfocus" style="display:none;" tabstop="0" tabindex="152">'+item.tien2+'</td>' + //7							
															'<td class="grid-cell thue_nt N txt-right canfocus" style="display:none;" tabstop="0" tabindex="155">'+item.thue_nt+'</td>' + //8
															'<td class="grid-cell thue N txt-right canfocus" style="display:none;" tabstop="0" tabindex="156">'+item.thue+'</td>' + //9
															'<td class="grid-cell tc_tien2 N txt-right canfocus" style="display:none;" tabstop="0" tabindex="157">'+item.tc_tien2+'</td>' + //10
															'<td class="grid-cell tc_tien_nt2 N txt-right canfocus" style="display:none;" tabstop="0" tabindex="158">'+item.tc_tien_nt2+'</td>' + //11
															'<td class="grid-cell tt_nt N txt-right canfocus" style="display:none;" tabstop="0" tabindex="160">'+item.tt_nt+'</td>' + //12
															'<td class="grid-cell tien_ln N txt-right canfocus" style="display:none;" tabindex="161">'+item.tien_ln+'</td>' + //13
															'<td class="grid-cell gia_nt1 N txt-right canfocus" style="display:none;" tabindex="140">'+item.gia_nt1+'</td>' + //14
															'<td class="grid-cell tien_nt1 N txt-right canfocus" style="display:none;" tabindex="141">'+item.tien_nt1+'</td>' + //15											


															'<td class="txt-center" style="position: relative; z-index: 9;">'+(num + 1)+'</td>' + //15
															'<td class="grid-cell ma_phi C canfocus" style="" tabindex="129">'+item.ma_phi+'</td>' + //17
															'<td class="grid-cell ten_phi C canfocus" style="" tabstop="0" tabindex="130">'+item.ten_phi+'</td>' + //18
															'<td class="grid-cell ten_phi C canfocus" style="" tabstop="0" tabindex="130">'+loai_phi+'</td>' + //19
															'<td class="grid-cell ma_cong C canfocus" style="" tabindex="131">'+item.ma_cong+'</td>' + //20
															//'<td class="grid-cell ten_cong C canfocus" style="display:none;" tabstop="0" tabindex="132">'+item.ten_cong+'</td>' + //21
															'<td class="grid-cell ma_dvt C canfocus" style="" tabindex="135">'+item.ma_dvt+'</td>' + //22
															//'<td class="grid-cell ten_dvt C canfocus" style="display:none;" tabstop="0" tabindex="136">'+item.ten_dvt+'</td>' + //23
															'<td class="grid-cell so_luong N txt-right canfocus" style="" tabindex="137">'+item.so_luong+'</td>' + //24
															'<td class="grid-cell gia_nt2 N txt-right canfocus" style="" tabindex="142">'+numberWithCommas(item.gia_nt2)+'</td>' + //25
															'<td class="grid-cell tien_nt2 N txt-right canfocus" style="" tabindex="143">'+numberWithCommas(item.tien_nt2)+'</td>' + //26
															'<td class="grid-cell ma_nt C canfocus" style="" tabindex="146">'+item.ma_nt+'</td>' + //27
															//'<td class="grid-cell ten_nt C canfocus" style="display:none;" tabstop="0" tabindex="147">'+item.ten_nt+'</td>' + //28
															'<td class="grid-cell thue_suat N txt-right canfocus" style="" tabindex="154">'+numberWithCommas(item.thue_suat)+'</td>' + //29
															'<td class="grid-cell tt N txt-right canfocus" style="" tabindex="159">'+numberWithCommas(item.tt)+'</td>' + //30
															'<td class="grid-cell dien_giai C canfocus" style="" tabstop="0" tabindex="162">'+((item.dien_giai) == undefined ? " " : item.dien_giai) +'</td>' + //31
														'</tr>';
													
													
													tsoluong = tsoluong + item.so_luong;																															
																						
														
												t_tien_nt2_TRUCK = t_tien_nt2_TRUCK + parseFloat(item.tien_nt2);
												t_tien2_TRUCK = t_tien2_TRUCK + parseFloat(item.tien2);
												t_tt_TRUCK = t_tt_TRUCK + parseFloat(item.tt);
											});

											
											$('#t_tien_nt2_TRUCK').val(numberWithCommas(t_tien_nt2_TRUCK));
											$('#t_tien2_TRUCK').val(numberWithCommas(t_tien2_TRUCK));
											$('#t_tt_TRUCK').val(numberWithCommas(t_tt_TRUCK));
											
											
											// show row data to be edited or view single row
											document.getElementById("BODY_TRUCK_1").innerHTML = "";
											// get the current table body html as a string, and append the new row
											var html = document.getElementById("BODY_TRUCK_1").innerHTML + rows;
											// set the table body to the new html code
											document.getElementById("BODY_TRUCK_1").innerHTML = html;
											
											
											var $checkboxes = $('#devel-generate-content-formTRUCK li input[type="checkbox"]');
											$checkboxes.change(function(){
												checkMadkphi('cheTRUCK1');
												//checkMadkphi('cheTRUCK2');
												//checkMadkphi('cheTRUCK3');
												checkMadkphi('cheTRUCK4');
												
												
												var rows = "";																						
												var i = 1;											
												var t_tien_nt2_TRUCK = 0;
												var t_tt_TRUCK = 0;	
												var dataTamp = [];
												tsoluong = 0;
												t_tien2_TRUCK = 0;
												
												
												if (check_ma_dk_phi1 != 0) {
													for (var i = 0; i <= dataMain.length - 1; i++)
													{
														if (dataMain[i].ma_dk_phi == "1")
														dataTamp.push(dataMain[i]);
													}
												}											
												if (check_ma_dk_phi2 != 0) {
													for (var i = 0; i <= dataMain.length - 1; i++)
													{
														if (dataMain[i].ma_dk_phi == "2")
														dataTamp.push(dataMain[i]);
													}
												}											
												if (check_ma_dk_phi3 != 0) {
													for (var i = 0; i <= dataMain.length - 1; i++)
													{
														if (dataMain[i].ma_dk_phi == "3")
														dataTamp.push(dataMain[i]);
													}
												}
												if (check_ma_dk_phi4 != 0) {
													for (var i = 0; i <= dataMain.length - 1; i++)
													{
														if (dataMain[i].ma_dk_phi == "4")
														dataTamp.push(dataMain[i]);
													}
												}

												
												dataTamp.forEach(function (item, num) {
													var loai_phi = (item.ma_dk_phi == "1") ? "Cước vận chuyển" : (item.ma_dk_phi == "2") ? "Phí nhập khẩu" : (item.ma_dk_phi == "3") ? "Phí xuất khẩu" : "Phụ phí";
													
													
													rows += '<tr onclick="addRowHandlers(`BODY_TRUCK_1`);" id="editableTableDiv_TRUCK">' +
																'<td class="grid-cell id N txt-right canfocus" style="display:none;" tabstop="0" tabindex="127">'+item.id+'</td>' + //0
																'<td class="grid-cell line I txt-right canfocus" style="display:none;" tabstop="0" tabindex="128">'+item.line_bg+'</td>' + //1
																'<td class="grid-cell ma_dk_phi C canfocus" style="display:none;" tabindex="133">' + item.ma_dk_phi +'</td>' + //2
																'<td class="grid-cell ty_gia N txt-right canfocus" style="display:none;" tabindex="148">'+item.ty_gia+'</td>' + //3
																'<td class="grid-cell gia1 N txt-right canfocus" style="display:none;" tabstop="0" tabindex="149">'+item.gia1+'</td>' + //4
																'<td class="grid-cell gia2 N txt-right canfocus" style="display:none;" tabstop="0" tabindex="150">'+item.gia2+'</td>' + //5
																'<td class="grid-cell tien1 N txt-right canfocus" style="display:none;" tabstop="0" tabindex="151">'+item.tien1+'</td>' + //6
																'<td class="grid-cell tien2 N txt-right canfocus" style="display:none;" tabstop="0" tabindex="152">'+item.tien2+'</td>' + //7							
																'<td class="grid-cell thue_nt N txt-right canfocus" style="display:none;" tabstop="0" tabindex="155">'+item.thue_nt+'</td>' + //8
																'<td class="grid-cell thue N txt-right canfocus" style="display:none;" tabstop="0" tabindex="156">'+item.thue+'</td>' + //9
																'<td class="grid-cell tc_tien2 N txt-right canfocus" style="display:none;" tabstop="0" tabindex="157">'+item.tc_tien2+'</td>' + //10
																'<td class="grid-cell tc_tien_nt2 N txt-right canfocus" style="display:none;" tabstop="0" tabindex="158">'+item.tc_tien_nt2+'</td>' + //11
																'<td class="grid-cell tt_nt N txt-right canfocus" style="display:none;" tabstop="0" tabindex="160">'+item.tt_nt+'</td>' + //12
																'<td class="grid-cell tien_ln N txt-right canfocus" style="display:none;" tabindex="161">'+item.tien_ln+'</td>' + //13
																'<td class="grid-cell gia_nt1 N txt-right canfocus" style="display:none;" tabindex="140">'+item.gia_nt1+'</td>' + //14
																'<td class="grid-cell tien_nt1 N txt-right canfocus" style="display:none;" tabindex="141">'+item.tien_nt1+'</td>' + //15											


																'<td class="txt-right" style="position: relative; z-index: 9;">'+(num + 1)+'</td>' + //15
																'<td class="grid-cell ma_phi C canfocus" style="" tabindex="129">'+item.ma_phi+'</td>' + //17
																'<td class="grid-cell ten_phi C canfocus" style="" tabstop="0" tabindex="130">'+item.ten_phi+'</td>' + //18
																'<td class="grid-cell ten_phi C canfocus" style="" tabstop="0" tabindex="130">'+loai_phi+'</td>' + //19
																'<td class="grid-cell ma_cong C canfocus" style="" tabindex="131">'+item.ma_cong+'</td>' + //20
																//'<td class="grid-cell ten_cong C canfocus" style="display:none;" tabstop="0" tabindex="132">'+item.ten_cong+'</td>' + //21
																'<td class="grid-cell ma_dvt C canfocus" style="" tabindex="135">'+item.ma_dvt+'</td>' + //22
																//'<td class="grid-cell ten_dvt C canfocus" style="display:none;" tabstop="0" tabindex="136">'+item.ten_dvt+'</td>' + //23
																'<td class="grid-cell so_luong N txt-right canfocus" style="" tabindex="137">'+item.so_luong+'</td>' + //24
																'<td class="grid-cell gia_nt2 N txt-right canfocus" style="" tabindex="142">'+numberWithCommas(item.gia_nt2)+'</td>' + //25
																'<td class="grid-cell tien_nt2 N txt-right canfocus" style="" tabindex="143">'+numberWithCommas(item.tien_nt2)+'</td>' + //26
																'<td class="grid-cell ma_nt C canfocus" style="" tabindex="146">'+item.ma_nt+'</td>' + //27
																//'<td class="grid-cell ten_nt C canfocus" style="display:none;" tabstop="0" tabindex="147">'+item.ten_nt+'</td>' + //28
																'<td class="grid-cell thue_suat N txt-right canfocus" style="" tabindex="154">'+numberWithCommas(item.thue_suat)+'</td>' + //29
																'<td class="grid-cell tt N txt-right canfocus" style="" tabindex="159">'+numberWithCommas(item.tt)+'</td>' + //30
																'<td class="grid-cell dien_giai C canfocus" style="" tabstop="0" tabindex="162">'+((item.dien_giai) == undefined ? " " : item.dien_giai) +'</td>' + //31
															'</tr>';
																
																
														tsoluong = tsoluong + item.so_luong;
														
														
													t_tien_nt2_TRUCK = t_tien_nt2_TRUCK + parseFloat(item.tien_nt2);
													t_tien2_TRUCK = t_tien2_TRUCK + parseFloat(item.tien2);
													t_tt_TRUCK = t_tt_TRUCK + parseFloat(item.tt);
												});

												
												$('#t_tien_nt2_TRUCK').val(numberWithCommas(t_tien_nt2_TRUCK));
												$('#t_tien2_TRUCK').val(numberWithCommas(t_tien2_TRUCK));
												$('#t_tt_TRUCK').val(numberWithCommas(t_tt_TRUCK));
												
												
												// show row data to be edited or view single row
												document.getElementById("BODY_TRUCK_1").innerHTML = "";
												// get the current table body html as a string, and append the new row
												var html = document.getElementById("BODY_TRUCK_1").innerHTML + rows;
												// set the table body to the new html code
												document.getElementById("BODY_TRUCK_1").innerHTML = html;
											});

																						
											$('#btnLuuTRUCK').unbind().click(function (e) {
												var m = new Memvars();	
												var p = window.location.href.toString();
												p = p.substring(0, p.indexOf("Main/")) + 'AppService/EService.asmx/' + "GetData";//GetValue		
												var controller = "st_Insert_MDetail_FCL";

												
												var msthue = $('#inpMsthue_TRUCK').val();
												var nguoilh = $('#inpNguoilh_TRUCK').val();
												var diachi = $('#inpDiachi_TRUCK').val();
												var dienthoai = ($('#inpSdt_TRUCK').val()).replace(/[^0-9a-zA-Z]+/g,'');
												var email = $('#inpEmail_TRUCK').val();
												var dscong = $('#inpDscong_TRUCK').val();
												var macty = "";
												var tencty1 = $('#inpTenkh_TRUCK').val();
												var tencty2 = $('#inpTenqt_TRUCK').val();

												
												m.val('ngay_hl', 'C', formatDate(ngayhl));
												m.val('ngay_hhl', 'C', formatDate(ngayhhl));
												m.val('ma_noi_di', 'C', cangDi);
												m.val('ma_noi_den', 'C', cangDen);
												m.val('ma_hang', 'C', makh);
												m.val('ma_ngv', 'C', checkTRUCK);

												
												m.val('ma_so_thue', 'C', msthue);
												m.val('dien_thoai', 'C', dienthoai);
												m.val('email', 'C', email);
												m.val('nguoi_lh', 'C', nguoilh);
												m.val('ten_kh', 'C', tencty1);
												m.val('ten_kh2', 'C', tencty2);
												m.val('dia_chi', 'C', diachi);
												m.val('ds_cong', 'C', str);
												m.val('ma_nt', 'C', mant);
												m.val('ty_gia', 'I', tygia);
												m.val('ds_ngay', 'C', lvc);
												
												
												m.val('status', 'C', '1');
												m.val('dien_giai', 'C', diengiai);
												m.val('so_ngay_vc', 'I', tgvc);
												m.val('cvc_yn', 'I', check_ma_dk_phi1);
												//m.val('xk_yn', 'I', check_ma_dk_phi3);
												//m.val('nk_yn', 'I', check_ma_dk_phi2);
												m.val('pp_yn', 'I', check_ma_dk_phi4);
												m.val('idcuoc', 'I', idTRUCK);
												m.val('linecuoc', 'I', line);
												m.val('unit_id', 'I', unitid);
												m.val('t_so_luong', 'I', tsoluong);
												m.val('t_tien2', 'I', t_tien2_TRUCK);
												
											
												if ($("#inpSdt_TRUCK").valid()) {												
													$.ajax({
														type: "POST",
														url: p,
														header: '',
														data: JSON.stringify({ controller: controller, oMemvar: m.val() }),
														contentType: "application/json; charset=utf-8",
														dataType: "json",
														timeout: 30000,
														success: function(data, textStatus, jqXHR) {
															// When AJAX call is successfuly
															console.log('AJAX call successful.');
															console.log(data);
														},
														error: function(jqXHR, textStatus, errorThrown) {
															// When AJAX call has failed
															console.log('AJAX call failed.');
															console.log(textStatus + ': ' + errorThrown);
														},
														complete: function() {
															// When AJAX call is complete, will fire upon success or when error is thrown
															console.log('AJAX call completed');
														}														
													}).done(function(data) {
														$(".success-form").show();
														setTimeout(function(){
															$(".success-form").fadeOut(); 
															closePopup("DIR_TRUCK_Dir", "");
														}, 1000);
													}).fail(function(jqXHR, textStatus, errorThrown) {
														// If fail
														console.log(textStatus + ': ' + errorThrown);
														$(".fail-form").show();
														setTimeout(function(){
															$(".fail-form").fadeOut(); 
															//closePopup("DIR_TRUCK_Dir", "");
														}, 1000);
													});
												}										
											});									
										}
									});	
								});
							} else {	
								document.getElementById("CHECK_TRUCK_0").innerHTML = "";
								document.getElementById("TABLE_TRUCK_0").classList.add("dis-none");
								document.getElementById("container_table_TRUCK").classList.remove("dis-none");
				
				
								var row = "";
								row = 	'<table style="width: 100%;">' +
											'<thead>' +
												'<tr class="tr-msg" "onclick="var s = this.parentNode.querySelector(`tr.selected`); s && s.classList.remove(`selected`); this.classList.add(`selected`);">' +
														'<td class="grid-cell text-center C canfocus" style="font-size: 16px; background-color: #ff6400; padding: 10px; color: white;" tabindex="1"> Không có báo giá phù hợp <br /> <a class="rowEditDataTRUCK" style="font-size: 24px; cursor: pointer; color: #d78430;"> Gửi yêu cầu báo giá </a></td>' + //0
													'</tr>' +
												'</thead>' +
											'</table>';													
									
									
								// get the current table body html as a string, and append the new row
								var html = document.getElementById("CHECK_TRUCK_0").innerHTML + row;
								// set the table body to the new html code
								document.getElementById("CHECK_TRUCK_0").innerHTML = html;
								// show row data to be edited or view single row	
								
								
								//A.Trọng, A.Trung, Khải, Tú, Lễ, Phát <span class="Highlight">Đẹp Trai</span>&nbsp;Nhất Thế Gian.
								showText('.msg-toast', 'Vui lòng chọn <span class="Highlight">YÊU CẦU BÁO GIÁ</span>&nbsp; với mức giá mới.');
								
								
								function showText(id, text) {
									$(id).html(text);
									$(id).show();
									setTimeout(function(){
										$(id).fadeOut(); 
									}, 5000);
								}
			
			
								$(".tr-msg").click(function (e) {
									showText('.msg-toast', 'Vui lòng chọn <span class="Highlight">YÊU CẦU BÁO GIÁ</span>&nbsp; với mức giá mới.');
								});
								
								
								$(".rowEditDataTRUCK").click(function (e) {
									layoutQuoteTRUCK(e);
								});									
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
			
			
			function layoutQuoteFCL(e) {
			
			
				showPopup('DIR_BaogiaFCL_Dir', 'resize_BaogiaFCL', e);		

				
				var str = "", cangDi, tenDi, cangDen, tenDen, tgDi, tgDen, timeNow; 
				str = ($('#content-cong').attr('title')) == null ? "" : ($('#content-cong').attr('title')).toString();		
				cangDi = ($('#fq_fromFCL').val()).toString();
				tenDi = ($('#fq_TextfromFCL').val()).toString();
				cangDen = ($('#fq_toFCL').val()).toString();
				tenDen = ($('#fq_TexttoFCL').val()).toString();
				tgDi = $('#cf-FromFCL').val().toString();
				tgDen = $('#cf-ToFCL').val().toString();
				var curDate = new Date();
				var curDay = ("0" + curDate.getDate()).slice(-2);
				var curMonth = ("0" + (curDate.getMonth() + 1)).slice(-2);
				var curYear = curDate.getFullYear();
				timeNow = (curDay + "/" + curMonth + "/" + curYear).toString();	
				
				
				var dataTamp = [];
				var dscong = str.split(",");																	
				var row = "";
				var i = 1;
				console.log(dscong);
				if (dscong != '') {
					for (var cong of dscong)
					{
						for (var data of DataCong)
						{
							if (cong == data.ma_cong)
							{
								dataTamp.push(data);
							}										
						}
					}
				} else {
					for (var data of DataCong)
						{
							dataTamp.push(data);										
						}
				}
				
				
				$("#inp_CangDi_BaogiaFCL").val(cangDi);
				$("#txt_CangDi_BaogiaFCL").val(tenDi);
				$("#inp_CangDen_BaogiaFCL").val(cangDen);
				$("#txt_CangDen_BaogiaFCL").val(tenDen);
				
				
				for (var item of dataTamp) {
					row += '<tr>' +
								'<td class="txt-center" style="position: relative; z-index: 9; left: 0px;">' + i + '</td>' + //0
								'<td class="grid-cell ma_cong" style="">' + //1
									'<input spellcheck="false" type="text" class="grid-input-field ma_cong C Lookup" value="' + item.ma_cong + '" style="text-transform: uppercase;" maxlength="32" tabindex="92">' +
									'<span class="icon-lookup btn-lookup" data-toggle="modal"></span>' +
								'</td>' +
								'<td class="grid-cell ten_cong C canfocus" style="" tabstop="0" tabindex="93">' + item.ten_cong + '</td>' + //2
								'<td class="grid-cell ten_loai C canfocus" style="" tabstop="0" tabindex="95">' + item.ten_loai + '</td>' + //3
								'<td class="grid-cell so_luong" style="">' + //4
									'<input spellcheck="false" id="inp_SLCongFCL_' + item.ma_cong +'" type="text" class="readValueSL rowEditDataCong_FCL grid-input-field so_luong N txt-right" value="1" style="" maxlength="13" tabindex="96"></td>' +
								'<td class="grid-cell ty_trong" style="">' + //5
									'<input spellcheck="false" id="inp_TyTrongFCL_' + item.ma_cong +'" type="text" class="readValueTyT rowEditDataCong_FCL grid-input-field ty_trong N txt-right" value="0" style="" maxlength="13" tabindex="97">' +
								'</td>' +
								'<td class="grid-cell tong_trong N txt-right canfocus" style="" tabstop="0" tabindex="98">' + //6
									'<input spellcheck="false" id="inp_TongTrongFCL_' + item.ma_cong + '" type="text" disabled class="readValueTT rowEditDataCong_FCL grid-input-field tong_trong N txt-right" value="0" style="" maxlength="13" tabindex="97">' +
								'</td>' + 
								'<td class="grid-cell soc_yn txt-center" style="">' + //7
									'<div class="checkbox">' +
										'<label>' +
											'<input type="checkbox" class="grid-input-field soc_yn B txt-center" tabindex="99">' +
											'<span class="checkbox-material">' +
												'<span class="check"></span>' +
											'</span>' +
										'</label>' +
									'</div>' +
								'</td>' +
								'<td class="grid-cell dien_giai" style="">' + //8
									'<input spellcheck="false" type="text" class="grid-input-field dien_giai C " value="" style="" maxlength="256" tabindex="113">' +
								'</td>' +
								
								
								'<td class="grid-cell id N txt-right canfocus" style="display:none;" tabstop="0" tabindex="90"></td>' + //9
								'<td class="grid-cell line I txt-right canfocus" style="display:none;" tabstop="0" tabindex="91"></td>' + //10
								'<td class="grid-cell ma_loai C canfocus" style="display:none;" tabstop="0" tabindex="94">' + item.ma_loai + '</td>' + //11
								'<td class="grid-cell ct_km" style="display:none;"><select' + //12
										'class="grid-input-field ct_km C Combobox txt-center" undefined="" tabstop="0" tabindex="100">' +
										'<option value="0" selected="">Hàng bán</option>' +
										'<option value="1">Hàng KM</option>' +
									'</select></td>' +
								'<td class="grid-cell gia_nt1 N txt-right canfocus" style="display:none;" tabstop="0" tabindex="101"></td>' + //13
								'<td class="grid-cell gia_nt2" style="display:none;"><input spellcheck="false" type="text"' + //14
										'class="grid-input-field gia_nt2 N  txt-right" tabstop="0" value="0.00" style="" maxlength="13"' +
										'tabindex="102"></td>' +
								'<td class="grid-cell tien_nt2" style="display:none;"><input spellcheck="false" type="text"' + //15
										'class="grid-input-field tien_nt2 N  txt-right" tabstop="0" value="0.00" style="" maxlength="13"' +
										'tabindex="103"></td>' +
								'<td class="grid-cell tl_ck" style="display:none;"><input spellcheck="false" type="text"' + //16
										'class="grid-input-field tl_ck N  txt-right" tabstop="0" value="0.00" style="" maxlength="13"' +
										'tabindex="104"></td>' +
								'<td class="grid-cell ck_nt" style="display:none;"><input spellcheck="false" type="text"' + //17
										'class="grid-input-field ck_nt N  txt-right" tabstop="0" value="0.00" style="" maxlength="13"' +
										'tabindex="105"></td>' +
								'<td class="grid-cell thue_suat" style="display:none;"><input spellcheck="false" type="text"' + //18
										'class="grid-input-field thue_suat N  txt-right" tabstop="0" value="0" style="" maxlength="13"' +
										'tabindex="106"></td>' +
								'<td class="grid-cell thue_nt" style="display:none;"><input spellcheck="false" type="text"' + //19
										'class="grid-input-field thue_nt N  txt-right" tabstop="0" value="0.00" style="" maxlength="13"' +
										'tabindex="107"></td>' +
								'<td class="grid-cell gia1 N txt-right canfocus" style="display:none;" tabstop="0" tabindex="108"></td>' + //20
								'<td class="grid-cell gia2" style="display: none;"><input spellcheck="false" type="text"' + //21
										'class="grid-input-field gia2 N  txt-right" tabstop="0" value="0.0" style="" maxlength="13"' +
										'tabindex="109"></td>' +
								'<td class="grid-cell tien2" style="display: none;"><input spellcheck="false" type="text"' + //22
										'class="grid-input-field tien2 N  txt-right" tabstop="0" value="0" style="" maxlength="13"' +
										'tabindex="110"></td>' +
								'<td class="grid-cell ck" style="display:none;"><input spellcheck="false" type="text"' + //23
										'class="grid-input-field ck N  txt-right" tabstop="0" value="0" style="" maxlength="13"' +
										'tabindex="111"></td>' +
								'<td class="grid-cell thue" style="display:none;"><input spellcheck="false" type="text"' + //24
										'class="grid-input-field thue N  txt-right" tabstop="0" value="0" style="" maxlength="13"' +
										'tabindex="112"></td>' +
							'</tr>';
					
					
					i++;
							
							
					// get the current table body html as a string, and append the new row
					//var html3 = document.getElementById("BODY_BaogiaFCL_1").innerHTML + row3;
					// set the table body to the new html code
					document.getElementById("BODY_BaogiaFCL_1").innerHTML = row;
				};
				
				
				$('#TABLE_BAOGIA_FCL_1 tbody .rowEditDataCong_FCL').on('change', function (e) {										
					var macong = $(this).closest('tr').find('td').eq(1).find('input').val();
					var soluong = $(this).closest('tr').find('td').eq(4).find('input').val();
					var tytrong = $(this).closest('tr').find('td').eq(5).find('input').val();
					var tongtrong = soluong * tytrong;										
					$('#inp_TongTrongFCL_' + macong).val(tongtrong);
				});
				
				
				$('#btnLuuBaogiaFCL').unbind().click(function (e) {								

						
					var ngayhl = formatDate($('#inpNgayhl_BaogiaFCL').val());	
					var ngayhhl = formatDate($('#inpNgayhhl_BaogiaFCL').val());
					var ngayct = formatDate(timeNow);			
					var msthue = $('#inpMsthue_BaogiaFCL').val();	
					var dienthoai = ($('#inpSdt_BaogiaFCL').val()).replace(/[^0-9a-zA-Z]+/g,'');;
					var email = $('#inpEmail_BaogiaFCL').val();
					var nguoilh = $('#inpNguoilh_BaogiaFCL').val();
					var tenkh = $('#inpTenkh_BaogiaFCL').val();
					var tenkh2 = $('#inpTenqt_BaogiaFCL').val();
					var diachi = $('#inpDiachi_BaogiaFCL').val();
					var status = "1";
					var diengiai = $('#inpDiengiai_BaogiaFCL').val();
					var t_tien2_fcl = 0;
					var t_tien_nt2_fcl = 0;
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
					var ttongtrong = 0;
					var mact = 'YG1';
					var strMaster = "";


					strMaster = "insert into s11(id, unit_id, ma_ct, ngay_ct, ngay_lct, i_so_ct, so_ct, " + 
							"ten_kh, ten_kh2, ma_so_thue, nguoi_lh, dia_chu, dien_thoai, email, " +
							"ma_nk, ma_ngv, ma_gd, ma_tt, ma_nt, ty_gia, ma_cong, " + 
							"ma_loai, ma_noi_di, ma_noi_den, ma_dk_gh, ma_dk_nh, ma_qg, ma_ttp, " + 
							"ma_hang, ma_kh, ma_phi, ngay_hl, ngay_hld, status, ong_ba, " + 
							"dien_giai, ma_nvbh, ma_dc, ma_ptvc, ma_pttt, ma_ptgh, dia_chi, " + 
							"cvc_yn, xk_yn, nk_yn, pp_yn, t_so_luong, t_tien_nt, t_tien, " + 
							"t_tien_nt2, t_tien2, t_ck_nt, t_ck, t_hh_nt, t_hh, t_tong_trong, " + 
							"t_thue_nt, t_thue, t_tt_nt, t_tt, user_id0, user_id2, datetime0, datetime2) " +
							
							
							"select @id, 1, '" + mact + "', '" + formatDate(timeNow) + "', '" + formatDate(timeNow) + "', @i_so_ct, @so_ct, " + 
							"N'" + tenkh + "', N'" + tenkh2 + "', '" + msthue + "', N'" + nguoilh + "', N'', '" + dienthoai + "', '" + email + "', " +
							"'', 1, '', '', '', 1, '" + str + "', " + 
							"'', '" + cangDi + "', '" + cangDen + "', '', '', '', '', " +
							"'', '', '', '" + formatDate(timeNow) + "', '" + formatDate(timeNow) + "', '" + status + "', '', " +
							"N'" + diengiai + "', '', '', '', '', '', N'" + diachi + "', " +
							"1, 1, 1, 1, " + tsoluong + ", 0, 0, " +
							"0, 0, 0, 0, 0, 0, " + ttongtrong + ", " +
							"0, 0, 0, 0, @user_id0, @user_id2, '" + formatDate(timeNow) + "', '" + formatDate(timeNow) + "';"
						
						
					var strDetail = "";
					var myTab = document.querySelectorAll('#TABLE_BAOGIA_FCL_1 tbody tr .readValueTT');
					Array.from(myTab).forEach(input => {
						var tds = input.closest('tr').children;
						var stt = tds[0].textContent;
						var macong = tds[1].firstChild.value;
						var tencong = tds[2].textContent;
						var tenloai = tds[3].textContent;
						var soluong = tds[4].firstChild.value;
						tsoluong = tsoluong + soluong;
						var tytrong = tds[5].firstChild.value;
						var tongtrong = input.value;
						ttongtrong = ttongtrong + tongtrong;
						var soc = 0;
						if (tds[7].childNodes[0].children[0].childNodes[0].checked) {
							soc = 1;
						} else { 
							soc = 0;
						}
						var mota = tds[8].firstChild.value;
						var maloai = tds[11].textContent;
						
						var cmd = "insert into v11(id, line, unit_id, ma_kh, ma_noi_di, ma_noi_den, ma_nt, " + 
						"ngay_ct, so_ct, dien_giai, ma_cong, dvt, ma_dvt, soc_yn, " + 
						"ma_loai, ma_vt, ma_kho, ma_lo, ma_vi_tri, he_so, so_luong, " + 
						"ty_trong, tong_trong, ct_km, gia, gia_nt, tien, tien_nt, " + 
						"gia1, gia_nt1, gia2, gia_nt2, tien2, tien_nt2, tl_ck, " + 
						"ck, ck_nt, thue_suat, thue_nt, thue, ma_bp, ma_vv, " +
						"status) " +
						
						
						"select @id, " + stt + ", 1, '', '" + cangDi + "', '" + cangDen + "', '', " +
						"'" + formatDate(timeNow) + "', @so_ct, N'" + mota + "', '" + macong + "', '', '', " + soc + ", " +
						"'" + maloai + "', '', '', '', '', 0, " + soluong + ", " +
						tytrong + ", " + tongtrong + ", 1, 0, 0, 0, 0, " +
						"0, 0, 0, 0, 0, 0, 0, " +
						"0, 0, 0, 0, 0, '', '', " +
						"'" + status + "';"
						strDetail += cmd;				
					});

					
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
							
							
					if ($("#inpSdt_BaogiaFCL").valid()) {	
						$.ajax({
							type: "POST",
							url: p,
							header: '',
							data: JSON.stringify({ controller: controller, oMemvar: m.val() }),
							contentType: "application/json; charset=utf-8",
							dataType: "json",
							timeout: 30000,
							success: function(data, textStatus, jqXHR) {
								// When AJAX call is successfuly
								console.log('AJAX call successful.');
								console.log(data);
							},
							error: function(jqXHR, textStatus, errorThrown) {
								// When AJAX call has failed
								console.log('AJAX call failed.');
								console.log(textStatus + ': ' + errorThrown);
							},
							complete: function() {
								// When AJAX call is complete, will fire upon success or when error is thrown
								console.log('AJAX call completed');
							}														
						}).done(function(data) {
							$(".success-form").show();
							setTimeout(function(){
								$(".success-form").fadeOut(); 
								closePopup("DIR_BaogiaFCL_Dir", "");
							}, 1000);
						}).fail(function(jqXHR, textStatus, errorThrown) {
							// If fail
							console.log(textStatus + ': ' + errorThrown);
							$(".fail-form").show();
							setTimeout(function(){
								$(".fail-form").fadeOut(); 
								//closePopup("DIR_BaogiaFCL_Dir", "");
							}, 1000);
						});
					};
					
					/*
					var tableData = [];
					var obj = {};
						
							
					obj.ma_cang_di = cangDi;	
					obj.ma_cang_den = cangDen;	
					obj.ngay_hl = ($.datepicker.formatDate('yy/mm/dd', new Date(Date($('#inpNgayhl_BaogiaFCL'))))).replaceAll('/', '');	
					obj.ngay_hhl = ($.datepicker.formatDate('yy/mm/dd', new Date(Date($('#inpNgayhhl_BaogiaFCL'))))).replaceAll('/', '');
					obj.ngay_ct = ($.datepicker.formatDate('yy/mm/dd', new Date(Date(timeNow)))).replaceAll('/', '');											
					obj.ma_so_thue = $('#inpMsthue_BaogiaFCL').val();	
					obj.dien_thoai = ($('#inpSdt_BaogiaFCL').val()).replace(/[^0-9a-zA-Z]+/g,'');;
					obj.email = $('#inpEmail_BaogiaFCL').val();
					obj.nguoi_lh = $('#inpNguoilh_BaogiaFCL').val();
					obj.ten_kh = $('#inpTenkh_BaogiaFCL').val();
					obj.ten_kh2 = $('#inpTenqt_BaogiaFCL').val();
					obj.dia_chi = $('#inpDiachi_BaogiaFCL').val();
					obj.status = "1";
					obj.dien_giai = $('#inpDiengiai_BaogiaFCL').val();
					tableData.push(obj);
					var myTab = document.querySelectorAll('#TABLE_BAOGIA_FCL_1 tbody tr .readValueTT');									
					Array.from(myTab).forEach(input => {				
						var tds = input.closest('tr').children;
						obj = {};
						obj.stt = tds[0].textContent;											
						obj.ma_cong = tds[1].firstChild.value;			
						obj.ten_cong = tds[2].textContent;
						obj.ten_loai = tds[3].textContent;
						obj.so_luong = tds[4].firstChild.value;
						obj.ty_trong = tds[5].firstChild.value;
						obj.tong_trong = input.value;
						obj.soc = tds[7].childNodes[0].children[0].childNodes[0].checked;
						obj.mo_ta = tds[8].firstChild.value;
						tableData.push(obj);
					});
					*/
				});
			};
			
			
			function layoutQuoteTRUCK(e) {
			
			
				showPopup('DIR_BaogiaTRUCK_Dir', 'resize_BaogiaTRUCK', e);		

				
				var str = "", cangDi, tenDi, cangDen, tenDen, tgDi, tgDen, timeNow; 
				str = ($('#content-cong2').attr('title')) == null ? "" : ($('#content-cong2').attr('title')).toString();		
				cangDi = ($('#fq_fromTRUCK').val()).toString();
				tenDi = ($('#fq_TextfromTRUCK').val()).toString();
				cangDen = ($('#fq_toTRUCK').val()).toString();
				tenDen = ($('#fq_TexttoTRUCK').val()).toString();
				tgDi = $('#cf-FromTRUCK').val().toString();
				tgDen = $('#cf-ToTRUCK').val().toString();
				var curDate = new Date();
				var curDay = ("0" + curDate.getDate()).slice(-2);
				var curMonth = ("0" + (curDate.getMonth() + 1)).slice(-2);
				var curYear = curDate.getFullYear();
				timeNow = (curDay + "/" + curMonth + "/" + curYear).toString();	
				
				
				var dataTamp = [];
				var dscong = str.split(",");																	
				var row = "";
				var i = 1;
				console.log(dscong);
				if (dscong != '') {
					for (var cong of dscong)
					{
						for (var data of DataCong)
						{
							if (cong == data.ma_cong)
							{
								dataTamp.push(data);
								console.log(data);
							}										
						}
					}
				} else {
					for (var data of DataCong)
						{
							dataTamp.push(data);										
						}
				}
				
				
				$("#inp_CangDi_BaogiaTRUCK").val(cangDi);
				$("#txt_CangDi_BaogiaTRUCK").val(tenDi);
				$("#inp_CangDen_BaogiaTRUCK").val(cangDen);
				$("#txt_CangDen_BaogiaTRUCK").val(tenDen);
				
				
				for (var item of dataTamp) {
					row += '<tr>' +
								'<td class="txt-center" style="position: relative; z-index: 9; left: 0px;">' + i + '</td>' + //0
								'<td class="grid-cell ma_cong" style="">' + //1
									'<input spellcheck="false" type="text" class="grid-input-field ma_cong C Lookup" value="' + item.ma_cong + '" style="text-transform: uppercase;" maxlength="32" tabindex="92">' +
									'<span class="icon-lookup btn-lookup" data-toggle="modal"></span>' +
								'</td>' +
								'<td class="grid-cell ten_cong C canfocus" style="" tabstop="0" tabindex="93">' + item.ten_cong + '</td>' + //2
								'<td class="grid-cell ten_loai C canfocus" style="" tabstop="0" tabindex="95">' + item.ten_loai + '</td>' + //3
								'<td class="grid-cell so_luong" style="">' + //4
									'<input spellcheck="false" id="inp_SLCongTRUCK_' + item.ma_cong +'" type="text" class="readValueSL rowEditDataCong_TRUCK grid-input-field so_luong N txt-right" value="1" style="" maxlength="13" tabindex="96"></td>' +
								'<td class="grid-cell ty_trong" style="">' + //5
									'<input spellcheck="false" id="inp_TyTrongTRUCK_' + item.ma_cong +'" type="text" class="readValueTyT rowEditDataCong_TRUCK grid-input-field ty_trong N txt-right" value="0" style="" maxlength="13" tabindex="97">' +
								'</td>' +
								'<td class="grid-cell tong_trong N txt-right canfocus" style="" tabstop="0" tabindex="98">' + //6
									'<input spellcheck="false" id="inp_TongTrongTRUCK_' + item.ma_cong + '" type="text" disabled class="readValueTT rowEditDataCong_TRUCK grid-input-field tong_trong N txt-right" value="0" style="" maxlength="13" tabindex="97">' +
								'</td>' + 
								'<td class="grid-cell soc_yn txt-center" style="">' + //7
									'<div class="checkbox">' +
										'<label>' +
											'<input type="checkbox" class="grid-input-field soc_yn B txt-center" tabindex="99">' +
											'<span class="checkbox-material">' +
												'<span class="check"></span>' +
											'</span>' +
										'</label>' +
									'</div>' +
								'</td>' +
								'<td class="grid-cell dien_giai" style="">' + //8
									'<input spellcheck="false" type="text" class="grid-input-field dien_giai C " value="" style="" maxlength="256" tabindex="113">' +
								'</td>' +
								
								
								'<td class="grid-cell id N txt-right canfocus" style="display:none;" tabstop="0" tabindex="90"></td>' + //9
								'<td class="grid-cell line I txt-right canfocus" style="display:none;" tabstop="0" tabindex="91"></td>' + //10
								'<td class="grid-cell ma_loai C canfocus" style="display:none;" tabstop="0" tabindex="94">' + item.ma_loai + '</td>' + //11
								'<td class="grid-cell ct_km" style="display:none;"><select' + //12
										'class="grid-input-field ct_km C Combobox txt-center" undefined="" tabstop="0" tabindex="100">' +
										'<option value="0" selected="">Hàng bán</option>' +
										'<option value="1">Hàng KM</option>' +
									'</select></td>' +
								'<td class="grid-cell gia_nt1 N txt-right canfocus" style="display:none;" tabstop="0" tabindex="101"></td>' + //13
								'<td class="grid-cell gia_nt2" style="display:none;"><input spellcheck="false" type="text"' + //14
										'class="grid-input-field gia_nt2 N  txt-right" tabstop="0" value="0.00" style="" maxlength="13"' +
										'tabindex="102"></td>' +
								'<td class="grid-cell tien_nt2" style="display:none;"><input spellcheck="false" type="text"' + //15
										'class="grid-input-field tien_nt2 N  txt-right" tabstop="0" value="0.00" style="" maxlength="13"' +
										'tabindex="103"></td>' +
								'<td class="grid-cell tl_ck" style="display:none;"><input spellcheck="false" type="text"' + //16
										'class="grid-input-field tl_ck N  txt-right" tabstop="0" value="0.00" style="" maxlength="13"' +
										'tabindex="104"></td>' +
								'<td class="grid-cell ck_nt" style="display:none;"><input spellcheck="false" type="text"' + //17
										'class="grid-input-field ck_nt N  txt-right" tabstop="0" value="0.00" style="" maxlength="13"' +
										'tabindex="105"></td>' +
								'<td class="grid-cell thue_suat" style="display:none;"><input spellcheck="false" type="text"' + //18
										'class="grid-input-field thue_suat N  txt-right" tabstop="0" value="0" style="" maxlength="13"' +
										'tabindex="106"></td>' +
								'<td class="grid-cell thue_nt" style="display:none;"><input spellcheck="false" type="text"' + //19
										'class="grid-input-field thue_nt N  txt-right" tabstop="0" value="0.00" style="" maxlength="13"' +
										'tabindex="107"></td>' +
								'<td class="grid-cell gia1 N txt-right canfocus" style="display:none;" tabstop="0" tabindex="108"></td>' + //20
								'<td class="grid-cell gia2" style="display: none;"><input spellcheck="false" type="text"' + //21
										'class="grid-input-field gia2 N  txt-right" tabstop="0" value="0.0" style="" maxlength="13"' +
										'tabindex="109"></td>' +
								'<td class="grid-cell tien2" style="display: none;"><input spellcheck="false" type="text"' + //22
										'class="grid-input-field tien2 N  txt-right" tabstop="0" value="0" style="" maxlength="13"' +
										'tabindex="110"></td>' +
								'<td class="grid-cell ck" style="display:none;"><input spellcheck="false" type="text"' + //23
										'class="grid-input-field ck N  txt-right" tabstop="0" value="0" style="" maxlength="13"' +
										'tabindex="111"></td>' +
								'<td class="grid-cell thue" style="display:none;"><input spellcheck="false" type="text"' + //24
										'class="grid-input-field thue N  txt-right" tabstop="0" value="0" style="" maxlength="13"' +
										'tabindex="112"></td>' +
							'</tr>';
					
					
					i++;
							
							
					// get the current table body html as a string, and append the new row
					//var html3 = document.getElementById("BODY_BaogiaTRUCK_1").innerHTML + row3;
					// set the table body to the new html code
					document.getElementById("BODY_BaogiaTRUCK_1").innerHTML = row;
				};
				
				
				$('#TABLE_BAOGIA_TRUCK_1 tbody .rowEditDataCong_TRUCK').on('change', function (e) {										
					var macong = $(this).closest('tr').find('td').eq(1).find('input').val();
					var soluong = $(this).closest('tr').find('td').eq(4).find('input').val();
					var tytrong = $(this).closest('tr').find('td').eq(5).find('input').val();
					var tongtrong = soluong * tytrong;										
					$('#inp_TongTrongTRUCK_' + macong).val(tongtrong);
				});
				
				
				$('#btnLuuBaogiaTRUCK').unbind().click(function (e) {								

						
					var ngayhl = formatDate($('#inpNgayhl_BaogiaTRUCK').val());	
					var ngayhhl = formatDate($('#inpNgayhhl_BaogiaTRUCK').val());
					var ngayct = formatDate(timeNow);			
					var msthue = $('#inpMsthue_BaogiaTRUCK').val();	
					var dienthoai = ($('#inpSdt_BaogiaTRUCK').val()).replace(/[^0-9a-zA-Z]+/g,'');;
					var email = $('#inpEmail_BaogiaTRUCK').val();
					var nguoilh = $('#inpNguoilh_BaogiaTRUCK').val();
					var tenkh = $('#inpTenkh_BaogiaTRUCK').val();
					var tenkh2 = $('#inpTenqt_BaogiaTRUCK').val();
					var diachi = $('#inpDiachi_BaogiaTRUCK').val();
					var status = "1";
					var diengiai = $('#inpDiengiai_BaogiaTRUCK').val();
					var t_tien2_fcl = 0;
					var t_tien_nt2_fcl = 0;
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
					var ttongtrong = 0;
					var mact = 'YG1';
					var strMaster = "";
					var check_ma_dk_phi1 = 1, check_ma_dk_phi4 = 1;
					
					function checkMadkphi(id) {											
						if (id == "cheBaogiaTRUCK1") {
							if ($("#" + id).is(":checked")) {
								check_ma_dk_phi1 = 1;
							} else {
								check_ma_dk_phi1 = 0;
							}
						}
						if (id == "cheBaogiaTRUCK4") {
							if ($("#" + id).is(":checked")) {
								check_ma_dk_phi4 = 1;
							} else {
								check_ma_dk_phi4 = 0;
							}
						}
					}
					
					checkMadkphi('cheBaogiaTRUCK1');
					checkMadkphi('cheBaogiaTRUCK4');
					
					
					var $checkboxes = $('#devel-generate-content-formTRUCK li input[type="checkbox"]');
					$checkboxes.change(function(){
						checkMadkphi('cheBaogiaTRUCK1');
						checkMadkphi('cheBaogiaTRUCK4');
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
							
							
							"select @id, 1, '" + mact + "', '" + formatDate(timeNow) + "', '" + formatDate(timeNow) + "', @i_so_ct, @so_ct, " + 
							"N'" + tenkh + "', N'" + tenkh2 + "', '" + msthue + "', N'" + nguoilh + "', N'', '" + dienthoai + "', '" + email + "', " +
							"'', 1, '', '', '', 1, '" + str + "', " + 
							"'', '" + cangDi + "', '" + cangDen + "', '', '', '', '', " +
							"'', '', '', '" + formatDate(timeNow) + "', '" + formatDate(timeNow) + "', '" + status + "', '', " +
							"N'" + diengiai + "', '', '', '', '', '', N'" + diachi + "', " +
							check_ma_dk_phi1 + ", 0, 0, " + check_ma_dk_phi4 + ", " + tsoluong + ", 0, 0, " +
							"0, 0, 0, 0, 0, 0, " + ttongtrong + ", " +
							"0, 0, 0, 0, @user_id0, @user_id2, '" + formatDate(timeNow) + "', '" + formatDate(timeNow) + "';"
						
						
					var strDetail = "";
					var myTab = document.querySelectorAll('#TABLE_BAOGIA_TRUCK_1 tbody tr .readValueTT');
					Array.from(myTab).forEach(input => {
						var tds = input.closest('tr').children;
						var stt = tds[0].textContent;
						var macong = tds[1].firstChild.value;
						var tencong = tds[2].textContent;
						var tenloai = tds[3].textContent;
						var soluong = tds[4].firstChild.value;
						tsoluong = tsoluong + soluong;
						var tytrong = tds[5].firstChild.value;
						var tongtrong = input.value;
						ttongtrong = ttongtrong + tongtrong;
						var soc = 0;
						if (tds[7].childNodes[0].children[0].childNodes[0].checked) {
							soc = 1;
						} else { 
							soc = 0;
						}
						var mota = tds[8].firstChild.value;
						var maloai = tds[11].textContent;
						
						var cmd = "insert into v11(id, line, unit_id, ma_kh, ma_noi_di, ma_noi_den, ma_nt, " + 
						"ngay_ct, so_ct, dien_giai, ma_cong, dvt, ma_dvt, soc_yn, " + 
						"ma_loai, ma_vt, ma_kho, ma_lo, ma_vi_tri, he_so, so_luong, " + 
						"ty_trong, tong_trong, ct_km, gia, gia_nt, tien, tien_nt, " + 
						"gia1, gia_nt1, gia2, gia_nt2, tien2, tien_nt2, tl_ck, " + 
						"ck, ck_nt, thue_suat, thue_nt, thue, ma_bp, ma_vv, " +
						"status) " +
						
						
						"select @id, " + stt + ", 1, '', '" + cangDi + "', '" + cangDen + "', '', " +
						"'" + formatDate(timeNow) + "', @so_ct, N'" + mota + "', '" + macong + "', '', '', " + soc + ", " +
						"'" + maloai + "', '', '', '', '', 0, " + soluong + ", " +
						tytrong + ", " + tongtrong + ", 1, 0, 0, 0, 0, " +
						"0, 0, 0, 0, 0, 0, 0, " +
						"0, 0, 0, 0, 0, '', '', " +
						"'" + status + "';"
						strDetail += cmd;				
					});

					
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
							
							
					if ($("#inpSdt_BaogiaTRUCK").valid()) {	
						$.ajax({
							type: "POST",
							url: p,
							header: '',
							data: JSON.stringify({ controller: controller, oMemvar: m.val() }),
							contentType: "application/json; charset=utf-8",
							dataType: "json",
							timeout: 30000,
							success: function(data, textStatus, jqXHR) {
								// When AJAX call is successfuly
								console.log('AJAX call successful.');
								console.log(data);
							},
							error: function(jqXHR, textStatus, errorThrown) {
								// When AJAX call has failed
								console.log('AJAX call failed.');
								console.log(textStatus + ': ' + errorThrown);
							},
							complete: function() {
								// When AJAX call is complete, will fire upon success or when error is thrown
								console.log('AJAX call completed');
							}														
						}).done(function(data) {
							$(".success-form").show();
							setTimeout(function(){
								$(".success-form").fadeOut(); 
								closePopup("DIR_BaogiaTRUCK_Dir", "");
							}, 1000);
						}).fail(function(jqXHR, textStatus, errorThrown) {
							// If fail
							console.log(textStatus + ': ' + errorThrown);
							$(".fail-form").show();
							setTimeout(function(){
								$(".fail-form").fadeOut(); 
								//closePopup("DIR_BaogiaTRUCK_Dir", "");
							}, 1000);
						});
					};
					
					/*
					var tableData = [];
					var obj = {};
						
							
					obj.ma_cang_di = cangDi;	
					obj.ma_cang_den = cangDen;	
					obj.ngay_hl = ($.datepicker.formatDate('yy/mm/dd', new Date(Date($('#inpNgayhl_BaogiaTRUCK'))))).replaceAll('/', '');	
					obj.ngay_hhl = ($.datepicker.formatDate('yy/mm/dd', new Date(Date($('#inpNgayhhl_BaogiaTRUCK'))))).replaceAll('/', '');
					obj.ngay_ct = ($.datepicker.formatDate('yy/mm/dd', new Date(Date(timeNow)))).replaceAll('/', '');											
					obj.ma_so_thue = $('#inpMsthue_BaogiaTRUCK').val();	
					obj.dien_thoai = ($('#inpSdt_BaogiaTRUCK').val()).replace(/[^0-9a-zA-Z]+/g,'');;
					obj.email = $('#inpEmail_BaogiaTRUCK').val();
					obj.nguoi_lh = $('#inpNguoilh_BaogiaTRUCK').val();
					obj.ten_kh = $('#inpTenkh_BaogiaTRUCK').val();
					obj.ten_kh2 = $('#inpTenqt_BaogiaTRUCK').val();
					obj.dia_chi = $('#inpDiachi_BaogiaTRUCK').val();
					obj.status = "1";
					obj.dien_giai = $('#inpDiengiai_BaogiaTRUCK').val();
					tableData.push(obj);
					var myTab = document.querySelectorAll('#TABLE_BAOGIA_TRUCK_1 tbody tr .readValueTT');									
					Array.from(myTab).forEach(input => {				
						var tds = input.closest('tr').children;
						obj = {};
						obj.stt = tds[0].textContent;											
						obj.ma_cong = tds[1].firstChild.value;			
						obj.ten_cong = tds[2].textContent;
						obj.ten_loai = tds[3].textContent;
						obj.so_luong = tds[4].firstChild.value;
						obj.ty_trong = tds[5].firstChild.value;
						obj.tong_trong = input.value;
						obj.soc = tds[7].childNodes[0].children[0].childNodes[0].checked;
						obj.mo_ta = tds[8].firstChild.value;
						tableData.push(obj);
					});
					*/
				});
			};
			
			
			$("body").on('click', '#btnSchemaLCL', function (e) {
				var m = new Memvars();	
				var p = window.location.href.toString();
				p = p.substring(0, p.indexOf("Main/")) + 'AppService/EService.asmx/' + "GetData";//GetValue		
				var controller = "st_loading_qoute_master_LCL";
				var cangDi, cangDen, tenDi, tenDen, tgDi, tgDen, timeNow, tTrLuong, tTyKhoi;
				
				
                cangDi = ($('#fq_fromLCL').val()).toString().toUpperCase();
				tenDi = ($('#fq_TextfromLCL').val()).toString();
                cangDen = ($('#fq_toLCL').val()).toString().toUpperCase();
				tenDen = ($('#fq_TexttoLCL').val()).toString();
                tgDi = $('#cf-FromLCL').val().toString();
                tgDen = $('#cf-ToLCL').val().toString();			
				tTrLuong = $('#fq_weightLCL').val().toString();
                tTyKhoi = $('#fq_volumeLCL').val().toString();
				
				
				var curDate = new Date();
				var curDay = ("0" + curDate.getDate()).slice(-2);
				var curMonth = ("0" + (curDate.getMonth() + 1)).slice(-2);
				var curYear = curDate.getFullYear();
				timeNow = (curDay + "/" + curMonth + "/" + curYear).toString();			
				
				
				m.val('ngay_ct1', 'C', formatDate(tgDi));
				m.val('ngay_ct2','C', formatDate(tgDen));
				m.val('ngay_ct','C', formatDate(timeNow));
				m.val('ma_noi_di','C', cangDi);
				m.val('ma_noi_den','C', cangDen);
				m.val('ifreight','C',checkLCL);


				var checkDateValid = dateCheck(formatDate(tgDi),formatDate(tgDen),formatDate(timeNow));
				if(checkDateValid)
				{
					checkDateValid = true;	
					document.getElementById("checkDateLCL").style.display = "none";
				}
				else
				{
					checkDateValid = false;		
					document.getElementById("checkDateLCL").style.display = "block";
				}
				
				
				if ($('#form_LCL').valid() && checkDateValid == true) {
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
							var row = "";
							var i = 1;
							if ((msg.d).length > 0) {
								document.getElementById("BODY_LCL_0").innerHTML = "";
								document.getElementById("msg_LCL").innerHTML = "";
								document.getElementById("CHECK_LCL_0").innerHTML = "";
								document.getElementById("container_table_LCL").classList.remove("dis-none");
								document.getElementById("TABLE_LCL_0").classList.remove("dis-none");
						
						
								addRowTable(msg.d, "LCL");																																										
									
									
								$(".rowEditDataLCL").click(function (e) {
									var m = new Memvars();	
									var p = window.location.href.toString();
									p = p.substring(0, p.indexOf("Main/")) + 'AppService/EService.asmx/' + "GetData";//GetValue											
									var controller = "st_loading_qoute_detail_LCL";		


									showPopup('DIR_LCL_Dir', 'resize_LCL', e);
									document.getElementById("Body_Header_LCL").innerHTML = "";										
					
									
									var idLCL = $(this).find('td').eq(0).html();
									var makh = $('#td_makh_' + idLCL).html();
									var tenkh = $('#td_tenkh_' + idLCL).html();
									var line = parseInt($('#td_line_' + idLCL).html());
									var unitid = parseInt($('#td_unitid_' + idLCL).html());
									var ngayhl = $('#td_ngayhl_' + idLCL).html();
									var ngayhhl = $('#td_ngayhhl_' + idLCL).html();
									var mant = $('#td_mant_' + idLCL).html();
									var tygia = $('#td_tygia_' + idLCL).html();
									var diengiai = $('#td_diengiai_' + idLCL).html();
									var lvc = $('#td_dsngay_' + idLCL).html();
									var tgvc = $('#td_songay_' + idLCL).html();
								
									
									m.val('ngay_ct1', 'C', formatDate(tgDi));
									m.val('ngay_ct2','C', formatDate(tgDen));
									m.val('ngay_ct','C', formatDate(timeNow));
									m.val('ma_noi_di','C', cangDi);
									m.val('ma_noi_den','C', cangDen);
									m.val('id','I', parseInt(idLCL));
									m.val('line','I', line);
									m.val('id_yc','I', 0);
									m.val('unit_id','I', unitid);
									m.val('t_trong_luong','C', parseInt(tTrLuong));
									m.val('t_ty_khoi','C', parseFloat(tTyKhoi));
									m.val('ifreight','C', checkLCL);
									m.val('iC','I', 1);
									m.val('iN','I', 1);
									m.val('iX','I', 1);
									m.val('iP','I', 1);
									m.val('table','C', "");
									m.val('print','I', 1);
																

									var content = '<div class="modal-left-300">' +
													'<div class="form-group">' +
														'<div class="col-xs-24 col-120 text-left">' +
															'<label class="control-label ds_cong">Trọng lượng</label>' +
														'</div>' +
														'<div class="col-xs-24 col-120">' +
															'<input id="inpTrongLuong_LCL" value="'+tTrLuong+'" spellcheck="false" type="text" class="input-field ds_cong C Lookup form-control materail-input C" style="text-transform: uppercase;" maxlength="500" tabindex="104">' +
														'</div>' +
														'<div class="col-xs-24 col-100 text-left">' +
															'<label class="control-label ds_cong">Tỷ khối</label>' +
														'</div>' +
														'<div class="col-xs-24 col-120">' +
															'<input id="inpTyKhoi_LCL" value="'+tTyKhoi+'" spellcheck="false" type="text" class="input-field ds_cong C Lookup form-control materail-input C" style="text-transform: uppercase;" maxlength="500" tabindex="104">' +
														'</div>' +
													'</div>' +
													'<div class="form-group">' +
														'<div class="col-xs-24 col-120 text-left">' +
															'<label class="control-label ds_ngay">Lịch vận chuyển</label>' +
														'</div>' +
														'<div class="col-xs-24 col-100">' +
															'<input value="'+lvc+'" spellcheck="false" type="text" class="input-field ds_ngay C Lookup form-control materail-input C" style="text-transform: uppercase;" disabled="" maxlength="500" tabindex="108">' +
														'</div>' +
														'<div class="col-xs-24 col-100 text-left">' +
															'<label class="control-label ngay_hl">Hiệu lực từ/ đến:</label>' +
														'</div>' +
														'<div class="col-xs-24 col-100">' +
															'<input value="'+ngayhl+'" spellcheck="false" type="text" class="input-field ngay_hl D  form-control materail-input D" style="" disabled="" tabindex="109">' +
															'<span class="btn-lookup btn-calendar"></span>' +
														'</div>' +
														'<div class="col-xs-24 col-fill-420">' +
															'<input value="'+ngayhhl+'" spellcheck="false" type="text" class="input-field ngay_hld D  form-control materail-input D" style="" disabled="" tabindex="110">' +
															'<span class="btn-lookup btn-calendar"></span>' +
														'</div>' +
													'</div>' +
													'<div class="form-group text-left">' +
														'<div class="col-xs-24 col-120">' +
															'<label class="control-label dien_giai">Diễn giải</label>' +
														'</div>' +
														'<div class="col-xs-24 col-fill-120">' +
															'<input value="'+diengiai+'" spellcheck="false" type="text" class="input-field dien_giai C  form-control materail-input C" style="" disabled="" maxlength="256" tabindex="111">' +
														'</div>' +
													'</div>' +
												'</div>' +
												'<div class="modal-right-300">' +
													'<div class="form-group">' +
														'<div class="col-xs-24 col-60 text-left">' +
															'<label class="control-label ma_nt">Tỷ giá</label>' +
														'</div>' +
														'<div class="col-xs-24 col-80">' + 
															'<input value="' + mant + '" spellcheck="false" type="text" class="input-field ma_nt N  txt-right form-control materail-input N" tabstop="0" style="" disabled="disabled" maxlength="11" tabindex="122">' +
														'</div>' +
														'<div class="col-xs-24 col-fill-140">' +
															'<input value="'+ numberWithCommas(tygia) + '" spellcheck="false" type="text" class="input-field ty_gia N  txt-right form-control materail-input N" tabstop="0" style="" disabled="disabled" maxlength="11" tabindex="122">' +
														'</div>' +
													'</div>' +
													'<div class="form-group">' +
														'<div class="col-xs-24 col-120 text-left">' +
															'<label class="control-label status">Trạng thái</label>' +
														'</div>' +
														'<div class="col-xs-24 col-fill-120">' + 
															'<input value="' + status + '" spellcheck="false" type="text" class="input-field ty_gia N  txt-right form-control materail-input N" tabstop="0" style="" disabled="disabled" maxlength="11" tabindex="122">' +
														'</div>' +
													'</div>' +
													'<div class="form-group">' +
														'<div class="col-xs-24 col-160 text-left">' +
															'<label class="control-label so_ngay_vc">T.Gian v.chuyển (ngày)</label>' +
														'</div>' +
														'<div class="col-xs-24 col-fill-160">' +
															'<input value="'+ tgvc +'" spellcheck="false" type="text" class="input-field so_ngay_vc N  txt-right form-control materail-input N" style="" disabled="" tabindex="126">' +
														'</div>' +
													'</div>' +
												'</div>';		
									
											
											// get the current table body html as a string, and append the new row
											var html = document.getElementById("Body_Header_LCL").innerHTML + content;
											// set the table body to the new html code
											document.getElementById("Body_Header_LCL").innerHTML = html;
											// show row data to be edited or view single row		

												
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
												var strDetail = "";										
												var i = 1;
												var t_tien_nt2_LCL = 0;
												var t_tien2_LCL = 0;
												var t_tt_LCL = 0;										
												var dataMain = msg.d;			
												var dataTamp = [];	
												var tsoluong = 0;												
												var check_ma_dk_phi1 = 1, check_ma_dk_phi2 = 1, check_ma_dk_phi3 = 1, check_ma_dk_phi4 = 1;
												
												
												function checkMadkphi(id) {											
													if (id == "cheLCL1") {
														if ($("#" + id).is(":checked")) {
															check_ma_dk_phi1 = 1;
														} else {
															check_ma_dk_phi1 = 0;
														}
													}												
													if (id == "cheLCL2") {
														if ($("#" + id).is(":checked")) {
															check_ma_dk_phi2 = 1;
														} else {
															check_ma_dk_phi2 = 0;
														}
													}												
													if (id == "cheLCL3") {
														if ($("#" + id).is(":checked")) {
															check_ma_dk_phi3 = 1;
														} else {
															check_ma_dk_phi3 = 0;
														}
													}											
													if (id == "cheLCL4") {
														if ($("#" + id).is(":checked")) {
															check_ma_dk_phi4 = 1;
														} else {
															check_ma_dk_phi4 = 0;
														}
													}
												}


												checkMadkphi('cheLCL1');
												checkMadkphi('cheLCL2');
												checkMadkphi('cheLCL3');	
												checkMadkphi('cheLCL4');													


												if (check_ma_dk_phi1 != 0) {
													for (var i = 0; i <= dataMain.length - 1; i++)
													{
														if (dataMain[i].ma_dk_phi == "1")
														dataTamp.push(dataMain[i]);
													}
												}											
												if (check_ma_dk_phi2 != 0) {
													for (var i = 0; i <= dataMain.length - 1; i++)
													{
														if (dataMain[i].ma_dk_phi == "2")
														dataTamp.push(dataMain[i]);
													}
												}													
												if (check_ma_dk_phi3 != 0) {
													for (var i = 0; i <= dataMain.length - 1; i++)
													{
														if (dataMain[i].ma_dk_phi == "3")
														dataTamp.push(dataMain[i]);
													}
												}		
												if (check_ma_dk_phi4 != 0) {
													for (var i = 0; i <= dataMain.length - 1; i++)
													{
														if (dataMain[i].ma_dk_phi == "4")
														dataTamp.push(dataMain[i]);
													}
												}												
												
												
												dataTamp.forEach(function (item, num) {											
													var loai_phi = (item.ma_dk_phi == "1") ? "Cước vận chuyển" : (item.ma_dk_phi == "2") ? "Phí nhập khẩu" : (item.ma_dk_phi == "3") ? "Phí xuất khẩu" : "Phụ phí";
													
													
													rows += '<tr onclick="addRowHandlers(`BODY_LCL_1`);">' +
																'<td class="grid-cell id N txt-right canfocus" style="display:none;" tabstop="0" tabindex="127">'+item.id+'</td>' + //0
																'<td class="grid-cell line I txt-right canfocus" style="display:none;" tabstop="0" tabindex="128">'+item.line_bg+'</td>' + //1
																'<td class="grid-cell ma_dk_phi C canfocus" style="display:none;" tabindex="133">' + item.ma_dk_phi +'</td>' + //2
																'<td class="grid-cell ty_gia N txt-right canfocus" style="display:none;" tabindex="148">'+item.ty_gia+'</td>' + //3
																'<td class="grid-cell gia1 N txt-right canfocus" style="display:none;" tabstop="0" tabindex="149">'+item.gia1+'</td>' + //4
																'<td class="grid-cell gia2 N txt-right canfocus" style="display:none;" tabstop="0" tabindex="150">'+item.gia2+'</td>' + //5
																'<td class="grid-cell tien1 N txt-right canfocus" style="display:none;" tabstop="0" tabindex="151">'+item.tien1+'</td>' + //6
																'<td class="grid-cell tien2 N txt-right canfocus" style="display:none;" tabstop="0" tabindex="152">'+item.tien2+'</td>' + //7							
																'<td class="grid-cell thue_nt N txt-right canfocus" style="display:none;" tabstop="0" tabindex="155">'+item.thue_nt+'</td>' + //8
																'<td class="grid-cell thue N txt-right canfocus" style="display:none;" tabstop="0" tabindex="156">'+item.thue+'</td>' + //9
																'<td class="grid-cell tc_tien2 N txt-right canfocus" style="display:none;" tabstop="0" tabindex="157">'+item.tc_tien2+'</td>' + //10
																'<td class="grid-cell tc_tien_nt2 N txt-right canfocus" style="display:none;" tabstop="0" tabindex="158">'+item.tc_tien_nt2+'</td>' + //11
																'<td class="grid-cell tt_nt N txt-right canfocus" style="display:none;" tabstop="0" tabindex="160">'+item.tt_nt+'</td>' + //12
																'<td class="grid-cell tien_ln N txt-right canfocus" style="display:none;" tabindex="161">'+item.tien_ln+'</td>' + //13
																'<td class="grid-cell gia_nt1 N txt-right canfocus" style="display:none;" tabindex="140">'+item.gia_nt1+'</td>' + //14
																'<td class="grid-cell tien_nt1 N txt-right canfocus" style="display:none;" tabindex="141">'+item.tien_nt1+'</td>' + //15											


																'<td class="txt-right" style="position: relative; z-index: 9;">'+(num + 1)+'</td>' + //15
																'<td class="grid-cell ma_phi C canfocus" style="" tabindex="129">'+item.ma_phi+'</td>' + //17
																'<td class="grid-cell ten_phi C canfocus" style="" tabstop="0" tabindex="130">'+item.ten_phi+'</td>' + //18
																'<td class="grid-cell ten_phi C canfocus" style="" tabstop="0" tabindex="130">'+loai_phi+'</td>' + //19
																//'<td class="grid-cell ma_cong C canfocus" style="" tabindex="131">'+item.ma_cong+'</td>' + //20
																//'<td class="grid-cell ten_cong C canfocus" style="display:none;" tabstop="0" tabindex="132">'+item.ten_cong+'</td>' + //21
																'<td class="grid-cell ma_dvt C canfocus" style="" tabindex="135">'+item.ma_dvt+'</td>' + //22
																//'<td class="grid-cell ten_dvt C canfocus" style="display:none;" tabstop="0" tabindex="136">'+item.ten_dvt+'</td>' + //23
																'<td class="grid-cell so_luong N txt-right canfocus" style="" tabindex="137">'+item.so_luong+'</td>' + //24
																'<td class="grid-cell gia_nt2 N txt-right canfocus" style="" tabindex="142">'+numberWithCommas(item.gia_nt2)+'</td>' + //25
																'<td class="grid-cell tien_nt2 N txt-right canfocus" style="" tabindex="143">'+numberWithCommas(item.tien_nt2)+'</td>' + //26
																'<td class="grid-cell ma_nt C canfocus" style="" tabindex="146">'+item.ma_nt+'</td>' + //27
																//'<td class="grid-cell ten_nt C canfocus" style="display:none;" tabstop="0" tabindex="147">'+item.ten_nt+'</td>' + //28
																'<td class="grid-cell thue_suat N txt-right canfocus" style="" tabindex="154">'+numberWithCommas(item.thue_suat)+'</td>' + //29
																'<td class="grid-cell tt N txt-right canfocus" style="" tabindex="159">'+numberWithCommas(item.tt)+'</td>' + //30
																'<td class="grid-cell dien_giai C canfocus" style="" tabstop="0" tabindex="162">'+((item.dien_giai) == undefined ? " " : item.dien_giai) +'</td>' + //31
															'</tr>';

													tsoluong = tsoluong + item.so_luong;
													t_tien_nt2_LCL = t_tien_nt2_LCL + parseFloat(item.tien_nt2);
													t_tien2_LCL = t_tien2_LCL + parseFloat(item.tien2);
													t_tt_LCL = t_tt_LCL + parseFloat(item.tt);
												});
												
												
												$('#t_tien_nt2_LCL').val(numberWithCommas(t_tien_nt2_LCL));
												$('#t_tien2_LCL').val(numberWithCommas(t_tien2_LCL));
												$('#t_tt_LCL').val(numberWithCommas(t_tt_LCL));
												
												
												// show row data to be edited or view single row
												document.getElementById("BODY_LCL_1").innerHTML = "";
												// get the current table body html as a string, and append the new row
												var html = document.getElementById("BODY_LCL_1").innerHTML + rows;
												// set the table body to the new html code
												document.getElementById("BODY_LCL_1").innerHTML = html;	


												var $checkboxes = $('#devel-generate-content-formLCL li input[type="checkbox"]');
												$checkboxes.change(function(){
													checkMadkphi('cheLCL1');
													checkMadkphi('cheLCL2');
													checkMadkphi('cheLCL3');
													checkMadkphi('cheLCL4');
													
													
													var rows = "";												
													var i = 1;
													var t_tien_nt2_LCL = 0;													
													var t_tt_LCL = 0;	
													var dataTamp = [];
													t_tien2_LCL = 0;
													tsoluong = 0;
													
													
													if (check_ma_dk_phi1 != 0) {
														for (var i = 0; i <= dataMain.length - 1; i++)
														{
															if (dataMain[i].ma_dk_phi == "1")
															dataTamp.push(dataMain[i]);
														}
													}
													
													if (check_ma_dk_phi2 != 0) {
														for (var i = 0; i <= dataMain.length - 1; i++)
														{
															if (dataMain[i].ma_dk_phi == "2")
															dataTamp.push(dataMain[i]);
														}
													}
													
													if (check_ma_dk_phi3 != 0) {
														for (var i = 0; i <= dataMain.length - 1; i++)
														{
															if (dataMain[i].ma_dk_phi == "3")
															dataTamp.push(dataMain[i]);
														}
													}
													
													if (check_ma_dk_phi4 != 0) {
														for (var i = 0; i <= dataMain.length - 1; i++)
														{
															if (dataMain[i].ma_dk_phi == "4")
															dataTamp.push(dataMain[i]);
														}
													}

													
													dataTamp.forEach(function (item, num) {
														var loai_phi = (item.ma_dk_phi == "1") ? "Cước vận chuyển" : (item.ma_dk_phi == "2") ? "Phí nhập khẩu" : (item.ma_dk_phi == "3") ? "Phí xuất khẩu" : "Phụ phí";
														
														
														rows += '<tr onclick="addRowHandlers(`BODY_LCL_1`);" id="editableTableDiv_LCL">' +
																	'<td class="grid-cell id N txt-right canfocus" style="display:none;" tabstop="0" tabindex="127">'+item.id+'</td>' + //0
																	'<td class="grid-cell line I txt-right canfocus" style="display:none;" tabstop="0" tabindex="128">'+item.line_bg+'</td>' + //1
																	'<td class="grid-cell ma_dk_phi C canfocus" style="display:none;" tabindex="133">' + item.ma_dk_phi +'</td>' + //2
																	'<td class="grid-cell ty_gia N txt-right canfocus" style="display:none;" tabindex="148">'+item.ty_gia+'</td>' + //3
																	'<td class="grid-cell gia1 N txt-right canfocus" style="display:none;" tabstop="0" tabindex="149">'+item.gia1+'</td>' + //4
																	'<td class="grid-cell gia2 N txt-right canfocus" style="display:none;" tabstop="0" tabindex="150">'+item.gia2+'</td>' + //5
																	'<td class="grid-cell tien1 N txt-right canfocus" style="display:none;" tabstop="0" tabindex="151">'+item.tien1+'</td>' + //6
																	'<td class="grid-cell tien2 N txt-right canfocus" style="display:none;" tabstop="0" tabindex="152">'+item.tien2+'</td>' + //7							
																	'<td class="grid-cell thue_nt N txt-right canfocus" style="display:none;" tabstop="0" tabindex="155">'+item.thue_nt+'</td>' + //8
																	'<td class="grid-cell thue N txt-right canfocus" style="display:none;" tabstop="0" tabindex="156">'+item.thue+'</td>' + //9
																	'<td class="grid-cell tc_tien2 N txt-right canfocus" style="display:none;" tabstop="0" tabindex="157">'+item.tc_tien2+'</td>' + //10
																	'<td class="grid-cell tc_tien_nt2 N txt-right canfocus" style="display:none;" tabstop="0" tabindex="158">'+item.tc_tien_nt2+'</td>' + //11
																	'<td class="grid-cell tt_nt N txt-right canfocus" style="display:none;" tabstop="0" tabindex="160">'+item.tt_nt+'</td>' + //12
																	'<td class="grid-cell tien_ln N txt-right canfocus" style="display:none;" tabindex="161">'+item.tien_ln+'</td>' + //13
																	'<td class="grid-cell gia_nt1 N txt-right canfocus" style="display:none;" tabindex="140">'+item.gia_nt1+'</td>' + //14
																	'<td class="grid-cell tien_nt1 N txt-right canfocus" style="display:none;" tabindex="141">'+item.tien_nt1+'</td>' + //15											


																	'<td class="txt-right" style="position: relative; z-index: 9;">'+(num + 1)+'</td>' + //15
																	'<td class="grid-cell ma_phi C canfocus" style="" tabindex="129">'+item.ma_phi+'</td>' + //17
																	'<td class="grid-cell ten_phi C canfocus" style="" tabstop="0" tabindex="130">'+item.ten_phi+'</td>' + //18
																	'<td class="grid-cell ten_phi C canfocus" style="" tabstop="0" tabindex="130">'+loai_phi+'</td>' + //19
																	//'<td class="grid-cell ma_cong C canfocus" style="" tabindex="131">'+item.ma_cong+'</td>' + //20
																	//'<td class="grid-cell ten_cong C canfocus" style="display:none;" tabstop="0" tabindex="132">'+item.ten_cong+'</td>' + //21
																	'<td class="grid-cell ma_dvt C canfocus" style="" tabindex="135">'+item.ma_dvt+'</td>' + //22
																	//'<td class="grid-cell ten_dvt C canfocus" style="display:none;" tabstop="0" tabindex="136">'+item.ten_dvt+'</td>' + //23
																	'<td class="grid-cell so_luong N txt-right canfocus" style="" tabindex="137">'+item.so_luong+'</td>' + //24
																	'<td class="grid-cell gia_nt2 N txt-right canfocus" style="" tabindex="142">'+numberWithCommas(item.gia_nt2)+'</td>' + //25
																	'<td class="grid-cell tien_nt2 N txt-right canfocus" style="" tabindex="143">'+numberWithCommas(item.tien_nt2)+'</td>' + //26
																	'<td class="grid-cell ma_nt C canfocus" style="" tabindex="146">'+item.ma_nt+'</td>' + //27
																	//'<td class="grid-cell ten_nt C canfocus" style="display:none;" tabstop="0" tabindex="147">'+item.ten_nt+'</td>' + //28
																	'<td class="grid-cell thue_suat N txt-right canfocus" style="" tabindex="154">'+numberWithCommas(item.thue_suat)+'</td>' + //29
																	'<td class="grid-cell tt N txt-right canfocus" style="" tabindex="159">'+numberWithCommas(item.tt)+'</td>' + //30
																	'<td class="grid-cell dien_giai C canfocus" style="" tabstop="0" tabindex="162">'+((item.dien_giai) == undefined ? " " : item.dien_giai) +'</td>' + //31
																'</tr>';
																											
														
														tsoluong = tsoluong + item.so_luong;	
														t_tien_nt2_LCL = t_tien_nt2_LCL + parseFloat(item.tien_nt2);
														t_tien2_LCL = t_tien2_LCL + parseFloat(item.tien2);
														t_tt_LCL = t_tt_LCL + parseFloat(item.tt);
													});

													
													$('#t_tien_nt2_LCL').val(numberWithCommas(t_tien_nt2_LCL));
													$('#t_tien2_LCL').val(numberWithCommas(t_tien2_LCL));
													$('#t_tt_LCL').val(numberWithCommas(t_tt_LCL));
													
													
													// show row data to be edited or view single row
													document.getElementById("BODY_LCL_1").innerHTML = "";
													// get the current table body html as a string, and append the new row
													var html = document.getElementById("BODY_LCL_1").innerHTML + rows;
													// set the table body to the new html code
													document.getElementById("BODY_LCL_1").innerHTML = html;
												});
												


												$('#btnLuuLCL').unbind().click(function (e) {
													var m = new Memvars();	
													var p = window.location.href.toString();
													p = p.substring(0, p.indexOf("Main/")) + 'AppService/EService.asmx/' + "GetData";//GetValue	
													var controller = "st_Insert_MDetail_LCL";


													var msthue = $('#inpMsthue_LCL').val();
													var nguoilh = $('#inpNguoilh_LCL').val();
													var diachi = $('#inpDiachi_LCL').val();
													var dienthoai = ($('#inpSdt_LCL').val()).replace(/[^0-9a-zA-Z]+/g,'');
													var email = $('#inpEmail_LCL').val();
													var trongluong = $('#inpTrongLuong_LCL').val();
													var tykhoi = $('#inpTyKhoi_LCL').val();
													var macty = "";
													var tencty1 = $('#inpTenkh_LCL').val();
													var tencty2 = $('#inpTenqt_LCL').val();
									
													
													m.val('ngay_hl', 'C', formatDate(ngayhl));
													m.val('ngay_hhl', 'C', formatDate(ngayhhl));
													m.val('ma_noi_di', 'C', cangDi);
													m.val('ma_noi_den', 'C', cangDen);
													m.val('ma_hang', 'C', makh);
													m.val('ma_ngv', 'C', checkLCL);
													m.val('t_tong_trong', 'I', parseInt(tTrLuong));
													m.val('t_tong_khoi', 'I', parseInt(tTyKhoi));

													
													m.val('ma_so_thue', 'C', msthue);
													m.val('dien_thoai', 'C', dienthoai);
													m.val('email', 'C', email);
													m.val('nguoi_lh', 'C', nguoilh);
													m.val('ten_kh', 'C', tencty1);
													m.val('ten_kh2', 'C', tencty2);
													m.val('dia_chi', 'C', diachi);
													m.val('ma_nt', 'C', mant);
													m.val('ty_gia', 'I', tygia);
													m.val('ds_ngay', 'C', lvc);
													
													
													m.val('status', 'C', '1');
													m.val('dien_giai', 'C', diengiai);
													m.val('so_ngay_vc', 'I', tgvc);
													m.val('cvc_yn', 'I', check_ma_dk_phi1);
													m.val('xk_yn', 'I', check_ma_dk_phi3);
													m.val('nk_yn', 'I', check_ma_dk_phi2);
													m.val('pp_yn', 'I', check_ma_dk_phi4);
													m.val('idcuoc', 'I', idLCL);
													m.val('linecuoc', 'I', line);
													m.val('unit_id', 'I', unitid);
													m.val('t_so_luong', 'I', tsoluong);
													m.val('t_tien2', 'I', t_tien2_LCL);
													
													
													if ($("#inpSdt_LCL").valid()) {
														$.ajax({
															type: "POST",
															url: p,
															header: '',
															data: JSON.stringify({ controller: controller, oMemvar: m.val() }),
															contentType: "application/json; charset=utf-8",
															dataType: "json",
															timeout: 30000,
															success: function(data, textStatus, jqXHR) {
																// When AJAX call is successfuly
																console.log('AJAX call successful.');
																console.log(data);
															},
															error: function(jqXHR, textStatus, errorThrown) {
																// When AJAX call has failed
																console.log('AJAX call failed.');
																console.log(textStatus + ': ' + errorThrown);
															},
															complete: function() {
																// When AJAX call is complete, will fire upon success or when error is thrown
																console.log('AJAX call completed');
															}														
														}).done(function(data) {
															$(".success-form").show();
															setTimeout(function(){
																$(".success-form").fadeOut(); 
																closePopup("DIR_LCL_Dir", "");
															}, 1000);
														}).fail(function(jqXHR, textStatus, errorThrown) {
															// If fail
															console.log(textStatus + ': ' + errorThrown);
															$(".fail-form").show();
															setTimeout(function(){
																$(".fail-form").fadeOut(); 
																//closePopup("DIR_LCL_Dir", "");
															}, 1000);
														});
													}	
												});									
											}
										});	
									});
								} 
								else {	
								document.getElementById("CHECK_LCL_0").innerHTML = "";
								document.getElementById("TABLE_LCL_0").classList.add("dis-none");
								document.getElementById("container_table_LCL").classList.remove("dis-none");
				
				
								var row = "";
								row = 	'<table style="width: 100%;">' +
											'<thead>' +
												'<tr class="tr-msg" "onclick="var s = this.parentNode.querySelector(`tr.selected`); s && s.classList.remove(`selected`); this.classList.add(`selected`);">' +
														'<td class="grid-cell text-center C canfocus" style="font-size: 16px; background-color: #ff6400; padding: 10px; color: white;" tabindex="1"> Không có báo giá phù hợp <br /> <a class="rowEditDataLCL" style="font-size: 24px; cursor: pointer; color: #d78430;"> Gửi yêu cầu báo giá </a></td>' + //0
													'</tr>' +
												'</thead>' +
											'</table>';																					
									

								// get the current table body html as a string, and append the new row
								var html = document.getElementById("CHECK_LCL_0").innerHTML + row;
								// set the table body to the new html code
								document.getElementById("CHECK_LCL_0").innerHTML = html;
								
								
								// show row data to be edited or view single row	
								//A.Trọng, A.Trung, Khải, Tú, Lễ, Phát <span class="Highlight">Đẹp Trai</span>&nbsp;Nhất Thế Gian.
								showText('.msg-toast', 'Vui lòng chọn <span class="Highlight">YÊU CẦU BÁO GIÁ</span>&nbsp; với mức giá mới.');
								
								
								function showText(id, text) {
									$(id).html(text);
									$(id).show();
									setTimeout(function(){
										$(id).fadeOut(); 
									}, 5000);
								}
								
								
								$(".tr-msg").click(function (e) {
									showText('.msg-toast', 'Vui lòng chọn <span class="Highlight">YÊU CẦU BÁO GIÁ</span>&nbsp; với mức giá mới.');
								});
								
								
								$(".rowEditDataLCL").click(function (e) {					
									layoutQuoteLCL(e);
								});									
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
			
			
			function layoutQuoteLCL(e) {
				showPopup('DIR_BaogiaLCL_Dir', 'resize_BaogiaLCL', e);
				
				
				var row = "";
				var i = 1;
				var cangDi, cangDen, tenDi, tenDen, tgDi, tgDen, timeNow, tTrLuong, tTyKhoi;
				
				
                cangDi = ($('#fq_fromLCL').val()).toString().toUpperCase();
				tenDi = ($('#fq_TextfromLCL').val()).toString();
                cangDen = ($('#fq_toLCL').val()).toString().toUpperCase();
				tenDen = ($('#fq_TexttoLCL').val()).toString();
                tgDi = $('#cf-FromLCL').val().toString();
                tgDen = $('#cf-ToLCL').val().toString();			
				tTrLuong = $('#fq_weightLCL').val().toString();
                tTyKhoi = $('#fq_volumeLCL').val().toString();
				
				
				var curDate = new Date();
				var curDay = ("0" + curDate.getDate()).slice(-2);
				var curMonth = ("0" + (curDate.getMonth() + 1)).slice(-2);
				var curYear = curDate.getFullYear();
				timeNow = (curDay + "/" + curMonth + "/" + curYear).toString();	
				
				
				$("#inp_CangDi_BaogiaLCL").val(cangDi);
				$("#txt_CangDi_BaogiaLCL").val(tenDi);
				$("#inp_CangDen_BaogiaLCL").val(cangDen);
				$("#txt_CangDen_BaogiaLCL").val(tenDen);
				
				
				row += '<tr>' +
							'<td class="txt-right" style="position: relative; z-index: 9; left: 0px;">' + i + '</td>' + //0
							'<td class="grid-cell ma_kien" style="">' + //1
								'<input spellcheck="false" id="inpMakien_LCL" type="text" class="grid-input-field ma_kien C Lookup" value="" style="text-transform: uppercase; display: initial;" maxlength="32" tabindex="75">' +
								'<span class="icon-lookup btn-lookup" style="display: initial;" data-toggle="modal" id="icon-dmkienLCL" onclick="showPopup(`DIR_LCL_Kien`, `resize_LCL_Kien`, event)"></span>' +
							'</td>' +
							'<td class="grid-cell ten_kien C canfocus" id="inpTenkien_LCL" style="" tabstop="0" tabindex="76"></td>' + //2
							'<td class="grid-cell so_luong" style="">' + //3
								'<input spellcheck="false" id="inp_SLKienLCL" type="text" class="readValueSL rowEditDataKien_LCL grid-input-field so_luong N txt-right" value="1" style="" maxlength="13" tabindex="96"></td>' +
							'<td class="grid-cell ty_trong" style="">' + //4
								'<input spellcheck="false" id="inp_TyTrongLCL" type="text" class="readValueTyT rowEditDataKien_LCL grid-input-field ty_trong N txt-right" value="0" style="" maxlength="13" tabindex="97">' +
							'</td>' +
							'<td class="grid-cell tong_trong N txt-right canfocus" style="" tabstop="0" tabindex="98">' + //5
								'<input spellcheck="false" id="inp_TongTrongLCL" type="text" disabled class="readValueTT rowEditDataKien_LCL grid-input-field tong_trong N txt-right" value="0" style="" maxlength="13" tabindex="97">' +
							'</td>' + 
							'<td class="grid-cell ty_khoi" style="">' + //6
								'<input spellcheck="false" type="text" class="grid-input-field ty_khoi N  txt-right" value="' + tTyKhoi + '" style="" maxlength="13" tabindex="82">' +
							'</td>' +
							'<td class="grid-cell tong_khoi N txt-right canfocus" style="" tabstop="0" tabindex="83">' +
								'<input spellcheck="false" type="text" class="grid-input-field tong_khoi N  txt-right" value="' + tTrLuong + '" style="" maxlength="13" tabindex="82">' +
							'</td>' + //7
							'<td class="grid-cell ma_nhomhang focus" style="">' + //8
								'<select class="grid-input-field ma_nhomhang C Combobox txt-center" undefined="" tabstop="0" tabindex="84">' +
									'<option value="1" selected="">Hàng thường</option>' +
									'<option value="2">Hành lạnh</option>' +
									'<option value="3">Hành nguy hiểm</option>' +
									'<option value="4">Khác</option>' +
								'</select>' +
							'</td>' +
							'<td class="grid-cell tt_imo" style="">' + //9
								'<input spellcheck="false" type="text" class="grid-input-field tt_imo C " value="" style="" maxlength="100" tabindex="85">' +
							'</td>' +
							'<td class="grid-cell so_un" style="">' + //10
								'<input spellcheck="false" type="text" class="grid-input-field so_un C " value="" style="" maxlength="100" tabindex="86">' +
							'</td>' +
							'<td class="grid-cell dien_giai" style="">' + //11
								'<input spellcheck="false" type="text" class="grid-input-field dien_giai C " value="" style="" maxlength="256" tabindex="100">' +
							'</td>' +
							'<td class="grid-cell id N txt-right canfocus" style="display:none;" tabstop="0" tabindex="73"></td>' +
							'<td class="grid-cell line I txt-right canfocus" style="display:none;" tabstop="0" tabindex="74"></td>' +
							'<td class="grid-cell ma_cong C canfocus" style="display:none;" tabstop="0" tabindex="77"></td>' +
							'<td class="grid-cell ten_cong C canfocus" style="display:none;" tabstop="0" tabindex="78"></td>' +
							'<td class="grid-cell ct_km" style="display:none;">' +
								'<select class="grid-input-field ct_km C Combobox txt-center" undefined="" tabstop="0" tabindex="87">' +
									'<option value="0" selected="">Hàng bán</option>' +
									'<option value="1">Hàng KM</option>' +
								'</select>' +
							'</td>' +												
							'<td class="grid-cell gia_nt1 N txt-right canfocus" style="display:none;" tabstop="0" tabindex="88"></td>' +
							'<td class="grid-cell gia_nt2" style="display:none;"><input spellcheck="false" type="text" class="grid-input-field gia_nt2 N  txt-right" tabstop="0" value="0.00" style="" maxlength="13" tabindex="89"></td>' +
							'<td class="grid-cell tien_nt2" style="display:none;"><input spellcheck="false" type="text" class="grid-input-field tien_nt2 N  txt-right" tabstop="0" value="0.00" style="" maxlength="13" tabindex="90"></td>' +
							'<td class="grid-cell tl_ck" style="display:none;"><input spellcheck="false" type="text" class="grid-input-field tl_ck N  txt-right" tabstop="0" value="0.00" style="" maxlength="13" tabindex="91"></td>' +
							'<td class="grid-cell ck_nt" style="display:none;"><input spellcheck="false" type="text" class="grid-input-field ck_nt N  txt-right" tabstop="0" value="0.00" style="" maxlength="13" tabindex="92"></td>' +
							'<td class="grid-cell thue_suat" style="display:none;"><input spellcheck="false" type="text" class="grid-input-field thue_suat N  txt-right" tabstop="0" value="0" style="" maxlength="13" tabindex="93"></td>' +
							'<td class="grid-cell thue_nt" style="display:none;"><input spellcheck="false" type="text" class="grid-input-field thue_nt N  txt-right" tabstop="0" value="0.00" style="" maxlength="13" tabindex="94"></td>' +
							'<td class="grid-cell gia1 N txt-right canfocus" style="display:none;" tabstop="0" tabindex="95"></td>' +
							'<td class="grid-cell gia2" style="display: none;"><input spellcheck="false" type="text" class="grid-input-field gia2 N  txt-right" tabstop="0" value="0.0" style="" maxlength="13" tabindex="96"></td>' +
							'<td class="grid-cell tien2" style="display: none;"><input spellcheck="false" type="text" class="grid-input-field tien2 N  txt-right" tabstop="0" value="0" style="" maxlength="13" tabindex="97"></td>' +
							'<td class="grid-cell ck" style="display:none;"><input spellcheck="false" type="text" class="grid-input-field ck N  txt-right" tabstop="0" value="0" style="" maxlength="13" tabindex="98"></td>' +
							'<td class="grid-cell thue" style="display:none;"><input spellcheck="false" type="text" class="grid-input-field thue N  txt-right" tabstop="0" value="0" style="" maxlength="13" tabindex="99"></td>' +
						'</tr>';
					
				i++;
						

				// set the table body to the new html code
				document.getElementById("BODY_BaogiaLCL_1").innerHTML = row;
				
				
				$('#TABLE_BAOGIA_LCL_1 tbody .rowEditDataKien_LCL').on('change', function (e) {										
					//var makien = $(this).closest('tr').find('td').eq(1).find('input').val();
					var soluong = $(this).closest('tr').find('td').eq(3).find('input').val();
					var tytrong = $(this).closest('tr').find('td').eq(4).find('input').val();
					var tongtrong = soluong * tytrong;
					$('#inp_TongTrongLCL').val(tongtrong);
					
				});
				
					
				$('#btnLuuBaogiaLCL').unbind().click(function (e) {		
					var ngayhl = formatDate($('#inpNgayhl_BaogiaLCL').val());	
					var ngayhhl = formatDate($('#inpNgayhhl_BaogiaLCL').val());
					var ngayct = formatDate(timeNow);			
					var msthue = $('#inpMsthue_BaogiaLCL').val();	
					var dienthoai = ($('#inpSdt_BaogiaLCL').val()).replace(/[^0-9a-zA-Z]+/g,'');;
					var email = $('#inpEmail_BaogiaLCL').val();
					var nguoilh = $('#inpNguoilh_BaogiaLCL').val();
					var tenkh = $('#inpTenkh_BaogiaLCL').val();
					var tenkh2 = $('#inpTenqt_BaogiaLCL').val();
					var diachi = $('#inpDiachi_BaogiaLCL').val();
					var status = "1";
					var diengiai = $('#inpDiengiai_BaogiaLCL').val();
					var t_tien2_fcl = 0;
					var t_tien_nt2_fcl = 0;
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
					var ttongtrong = 0;
					var ttongkhoi = 0;
					var ttykhoi = 0;
					var mact = 'YG2';
					var strMaster = "";


					strMaster = "insert into s12(id, unit_id, ma_ct, ngay_ct, ngay_lct, i_so_ct, so_ct, " + 												
							"ma_nk, ma_ngv, ma_gd, ma_tt, ma_nt, ty_gia, t_tong_khoi, " + 
							"ten_kh, ten_kh2, ma_so_thue, nguoi_lh, dia_chu, dien_thoai, email, " +
							"ma_noi_di, ma_noi_den, ma_dk_gh, ma_dk_nh, " + 
							"ma_hang, ma_kh, ngay_hl, ngay_hld, status, ong_ba, " + 
							"dien_giai, ma_nvbh, ma_dc, ma_ptvc, ma_pttt, ma_ptgh, dia_chi, " + 
							"cvc_yn, xk_yn, nk_yn, pp_yn, t_so_luong, t_tien_nt, t_tien, " + 
							"t_tien_nt2, t_tien2, t_ck_nt, t_ck, t_tong_trong, " + 
							"t_thue_nt, t_thue, t_tt_nt, t_tt, user_id0, user_id2, datetime0, datetime2, t_phi) " +
							
							
							"select @id, 1, '" + mact + "', '" + formatDate(timeNow) + "', '" + formatDate(timeNow) + "', @i_so_ct, @so_ct, " + 
							"'', 1, '', '', '', 1, " + ttongkhoi + ", " + 
							"N'" + tenkh + "', N'" + tenkh2 + "', '" + msthue + "', N'" + nguoilh + "', N'', '" + dienthoai + "', '" + email + "', " +
							"'" + cangDi + "', '" + cangDen + "', '', '', " +
							"'', '', '" + formatDate(timeNow) + "', '" + formatDate(timeNow) + "', '" + status + "', '', " +
							"N'" + diengiai + "', '', '', '', '', '', N'" + diachi + "', " +
							"1, 1, 1, 1, " + tsoluong + ", 0, 0, " +
							"0, 0, 0, 0, " + ttongtrong + ", " +
							"0, 0, 0, 0, @user_id0, @user_id2, '" + formatDate(timeNow) + "', '" + formatDate(timeNow) + "', 0;"

						
					var strDetail = "";
					var myTab = document.querySelectorAll('#TABLE_BAOGIA_LCL_1 tbody tr .readValueTT');
					Array.from(myTab).forEach(input => {
						var tds = input.closest('tr').children;
						var stt = tds[0].textContent;
						var makien = tds[1].firstChild.value;
						var tenkien = tds[2].textContent;
						var soluong = tds[3].firstChild.value;
						tsoluong = tsoluong + soluong;
						var tytrong = tds[4].firstChild.value;
						var tongtrong = input.value;
						ttongtrong = ttongtrong + tongtrong;
						var tykhoi = tds[6].firstChild.value;
						ttykhoi = ttykhoi + tykhoi;
						var tongkhoi = tds[7].firstChild.value;
						ttongkhoi = ttongkhoi + tongkhoi;
						for (var item of tds[8].children)
						{
							var nhomhang = item[item.options.selectedIndex].textContent;
						}
						var ttimo = tds[9].textContent;
						var soun = tds[10].textContent;											
						var mota = tds[11].firstChild.value;

						
						var cmd = "insert into v12(id, line, unit_id, ma_kh, ma_nt, " + 
						"ngay_ct, so_ct, dien_giai, ma_noi_di, ma_noi_den, ma_kien, " +
						"ty_khoi, tong_khoi, so_kien, ma_nhomhang, tt_imo, so_un, ma_cong, " +
						"dvt, ma_dvt, soc_yn, ma_vt, ma_kho, ma_lo, ma_vi_tri, he_so, so_luong, " +
						"ty_trong, tong_trong, ct_km, gia, gia_nt, tien, tien_nt, " + 
						"gia1, gia_nt1, gia2, gia_nt2, tien2, tien_nt2, tl_ck, " + 
						"ck, ck_nt, thue_suat, thue_nt, thue, ma_bp, ma_vv, status) " +
						
						"select @id, " + stt + ", 1, '', '', " +
						"'" + formatDate(timeNow) + "', @so_ct, N'" + mota + "', '" + cangDi + "', '" + cangDen + "', '" + makien + "', " +
						ttykhoi + ", " + ttongkhoi + ", 1, N'" + nhomhang + "', N'" + ttimo + "', N'" + soun + "', '', " + 
						"'', '', 1, '', '', '', '', 0, " + soluong + ", " +
						tytrong + ", " + tongtrong + ", 1, 0, 0, 0, 0, " +
						"0, 0, 0, 0, 0, 0, 0, " +
						"0, 0, 0, 0, 0, '', '', '" + status + "';"
						strDetail += cmd;				
					});
					
					
					/*
					var tableData = [];
					var obj = {};
					obj.ma_cang_di = cangDi;	
					obj.ma_cang_den = cangDen;	
					obj.ngay_hl = ($.datepicker.formatDate('yy/mm/dd', new Date(Date($('#inpNgayhl_BaogiaLCL'))))).replaceAll('/', '');	
					obj.ngay_hhl = ($.datepicker.formatDate('yy/mm/dd', new Date(Date($('#inpNgayhhl_BaogiaLCL'))))).replaceAll('/', '');
					obj.ngay_ct = ($.datepicker.formatDate('yy/mm/dd', new Date(Date(timeNow)))).replaceAll('/', '');											
					obj.ma_so_thue = $('#inpMsthue_BaogiaLCL').val();	
					obj.dien_thoai = ($('#inpSdt_BaogiaLCL').val()).replace(/[^0-9a-zA-Z]+/g,'');;
					obj.email = $('#inpEmail_BaogiaLCL').val();
					obj.nguoi_lh = $('#inpNguoilh_BaogiaLCL').val();
					obj.ten_kh = $('#inpTenkh_BaogiaLCL').val();
					obj.ten_kh2 = $('#inpTenqt_BaogiaLCL').val();
					obj.dia_chi = $('#inpDiachi_BaogiaLCL').val();
					obj.status = "1";
					obj.so_ct = "YG1";
					obj.dien_giai = $('#inpDiengiai_BaogiaLCL').val();
					tableData.push(obj);
					var myTab = document.querySelectorAll('#TABLE_BAOGIA_LCL_1 tbody tr .readValueTT');									
					Array.from(myTab).forEach(input => {				
						var tds = input.closest('tr').children;
						obj = {};
						obj.stt = tds[0].textContent;											
						obj.ma_kien = tds[1].firstChild.value;			
						obj.ten_kien = tds[2].textContent;
						obj.so_luong = tds[3].firstChild.value;
						obj.ty_trong = tds[4].firstChild.value;
						obj.tong_trong = input.value;;
						obj.ty_khoi = tds[6].firstChild.value;
						obj.tong_khoi = tds[7].firstChild.value;
						for (var item of tds[8].children)
						{
							obj.nhom_hang = item[item.options.selectedIndex].textContent;
						}
						obj.tt_imo = tds[9].textContent;
						obj.so_un = tds[10].textContent;											
						obj.mo_ta = tds[11].firstChild.value;
						tableData.push(obj);
					});
					console.log(tableData);
					*/

					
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
							
							
					if ($("#inpSdt_BaogiaLCL").valid()) {	
						$.ajax({
							type: "POST",
							url: p,
							header: '',
							data: JSON.stringify({ controller: controller, oMemvar: m.val() }),
							contentType: "application/json; charset=utf-8",
							dataType: "json",
							timeout: 30000,
							success: function(data, textStatus, jqXHR) {
								// When AJAX call is successfuly
								console.log('AJAX call successful.');
								console.log(data);
							},
							error: function(jqXHR, textStatus, errorThrown) {
								// When AJAX call has failed
								console.log('AJAX call failed.');
								console.log(textStatus + ': ' + errorThrown);
							},
							complete: function() {
								// When AJAX call is complete, will fire upon success or when error is thrown
								console.log('AJAX call completed');
							}														
						}).done(function(data) {
							$(".success-form").show();
							setTimeout(function(){
								$(".success-form").fadeOut(); 
								closePopup("DIR_BaogiaLCL_Dir", "");
							}, 1000);
						}).fail(function(jqXHR, textStatus, errorThrown) {
							// If fail
							console.log(textStatus + ': ' + errorThrown);
							$(".fail-form").show();
							setTimeout(function(){
								$(".fail-form").fadeOut(); 
								//closePopup("DIR_BaogiaLCL_Dir", "");
							}, 1000);
						});
					};
				});
			};
			
			
			$("body").on('click', '#btnSchemaAIR', function (e) {
				//e.preventDefault();
				//e.stopPropagation();
				

				var m = new Memvars();	
				var p = window.location.href.toString();
				p = p.substring(0, p.indexOf("Main/")) + 'AppService/EService.asmx/' + "GetData";//GetValue		
				var controller = "st_loading_qoute_master_AIR";
				var cangDi, cangDen, tenDi, tenDen, tgDi, tgDen, timeNow, tTrLuong, tTyKhoi;
				
				
                cangDi = ($('#fq_fromAIR').val()).toString().toUpperCase();
				tenDi = ($('#fq_TextfromAIR').val()).toString();
                cangDen = ($('#fq_toAIR').val()).toString().toUpperCase();
				tenDen = ($('#fq_TexttoAIR').val()).toString();
                tgDi = $('#cf-FromAIR').val().toString();
                tgDen = $('#cf-ToAIR').val().toString();
				tTrLuong = $('#fq_weightAIR').val().toString();
                tTyKhoi = $('#fq_volumeAIR').val().toString();
				
				
				var curDate = new Date();
				var curDay = ("0" + curDate.getDate()).slice(-2);
				var curMonth = ("0" + (curDate.getMonth() + 1)).slice(-2);
				var curYear = curDate.getFullYear();
				timeNow = (curDay + "/" + curMonth + "/" + curYear).toString();		
				
				
				m.val('ngay_ct1', 'C', formatDate(tgDi));
				m.val('ngay_ct2','C', formatDate(tgDen));
				m.val('ngay_ct','C', formatDate(timeNow));
				m.val('ma_noi_di','C', cangDi);
				m.val('ma_noi_den','C', cangDen);
				m.val('t_trong_luong','I', tTrLuong);
				m.val('ifreight','C',checkAIR);


				var checkDateValid = dateCheck(formatDate(tgDi),formatDate(tgDen),formatDate(timeNow));
				if(checkDateValid)
				{
					checkDateValid = true;	
					document.getElementById("checkDateAIR").style.display = "none";
				}
				else
				{
					checkDateValid = false;		
					document.getElementById("checkDateAIR").style.display = "block";
				}
				
				
				if ($('#form_AIR').valid() && checkDateValid == true) {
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
							var row = "";
							var i = 1;
							if ((msg.d).length > 0) {
								document.getElementById("BODY_AIR_0").innerHTML = "";
								document.getElementById("msg_AIR").innerHTML = "";
								document.getElementById("CHECK_AIR_0").innerHTML = "";
								document.getElementById("container_table_AIR").classList.remove("dis-none");
								document.getElementById("TABLE_AIR_0").classList.remove("dis-none");
						
						
								addRowTable(msg.d, "AIR");																																										
									
									
								$(".rowEditDataAIR").click(function (e) {
									showPopup('DIR_AIR_Dir', 'resize_AIR', e);
									document.getElementById("Body_Header_AIR").innerHTML = "";
									
									
									var m = new Memvars();	
									var p = window.location.href.toString();
									p = p.substring(0, p.indexOf("Main/")) + 'AppService/EService.asmx/' + "GetData";//GetValue												
									var controller = "st_loading_qoute_detail_AIR";																
					
									
									var idAIR = $(this).find('td').eq(0).html();
									var makh = $('#td_makh_' + idAIR).html();
									var tenkh = $('#td_tenkh_' + idAIR).html();
									var line = parseInt($('#td_line_' + idAIR).html());
									var unitid = parseInt($('#td_unitid_' + idAIR).html());
									var ngayhl = $('#td_ngayhl_' + idAIR).html();
									var ngayhhl = $('#td_ngayhhl_' + idAIR).html();
									var mant = $('#td_mant_' + idAIR).html();
									var tygia = $('#td_tygia_' + idAIR).html();
									var diengiai = $('#td_diengiai_' + idAIR).html();
									var lvc = $('#td_dsngay_' + idAIR).html();
									var tgvc = $('#td_songay_' + idAIR).html();
								
									
									m.val('ngay_ct1', 'C', formatDate(tgDi));
									m.val('ngay_ct2','C', formatDate(tgDen));
									m.val('ngay_ct','C', formatDate(timeNow));
									m.val('ma_noi_di','C', cangDi);
									m.val('ma_noi_den','C', cangDen);
									m.val('id','I', parseInt(idAIR));
									m.val('line','I', line);
									m.val('id_yc','I', 0);
									m.val('unit_id','I', unitid);
									m.val('t_trong_luong','C', parseInt(tTrLuong));
									m.val('t_ty_khoi','C', parseFloat(tTyKhoi));
									m.val('ifreight','C', checkAIR);
									m.val('iC','I', 1);
									m.val('iN','I', 1);
									m.val('iX','I', 1);
									m.val('iP','I', 1);
									m.val('table','C', "");
									m.val('print','I', 1);										
									

									var content = '<div class="modal-left-300">' +
													'<div class="form-group">' +
														'<div class="col-xs-24 col-120 text-left">' +
															'<label class="control-label ds_cong">Trọng lượng</label>' +
														'</div>' +
														'<div class="col-xs-24 col-120">' +
															'<input id="inpTrongLuong_AIR" value="'+tTrLuong+'" spellcheck="false" type="text" class="input-field ds_cong C Lookup form-control materail-input C" style="text-transform: uppercase;" maxlength="500" tabindex="104">' +
														'</div>' +
														'<div class="col-xs-24 col-100 text-left">' +
															'<label class="control-label ds_cong">Tỷ khối</label>' +
														'</div>' +
														'<div class="col-xs-24 col-120">' +
															'<input id="inpTyKhoi_AIR" value="'+tTyKhoi+'" spellcheck="false" type="text" class="input-field ds_cong C Lookup form-control materail-input C" style="text-transform: uppercase;" maxlength="500" tabindex="104">' +
														'</div>' +
													'</div>' +
													'<div class="form-group">' +
														'<div class="col-xs-24 col-120 text-left">' +
															'<label class="control-label ds_ngay">Lịch vận chuyển</label>' +
														'</div>' +
														'<div class="col-xs-24 col-100">' +
															'<input value="'+lvc+'" spellcheck="false" type="text" class="input-field ds_ngay C Lookup form-control materail-input C" style="text-transform: uppercase;" disabled="" maxlength="500" tabindex="108">' +
														'</div>' +
														'<div class="col-xs-24 col-100 text-left">' +
															'<label class="control-label ngay_hl">Hiệu lực từ/ đến:</label>' +
														'</div>' +
														'<div class="col-xs-24 col-100">' +
															'<input value="'+ngayhl+'" spellcheck="false" type="text" class="input-field ngay_hl D  form-control materail-input D" style="" disabled="" tabindex="109">' +
															'<span class="btn-lookup btn-calendar"></span>' +
														'</div>' +
														'<div class="col-xs-24 col-fill-420">' +
															'<input value="'+ngayhhl+'" spellcheck="false" type="text" class="input-field ngay_hld D  form-control materail-input D" style="" disabled="" tabindex="110">' +
															'<span class="btn-lookup btn-calendar"></span>' +
														'</div>' +
													'</div>' +
													'<div class="form-group text-left">' +
														'<div class="col-xs-24 col-120">' +
															'<label class="control-label dien_giai">Diễn giải</label>' +
														'</div>' +
														'<div class="col-xs-24 col-fill-120">' +
															'<input value="'+diengiai+'" spellcheck="false" type="text" class="input-field dien_giai C  form-control materail-input C" style="" disabled="" maxlength="256" tabindex="111">' +
														'</div>' +
													'</div>' +
												'</div>' +
												'<div class="modal-right-300">' +
													'<div class="form-group">' +
														'<div class="col-xs-24 col-60 text-left">' +
															'<label class="control-label ma_nt">Tỷ giá</label>' +
														'</div>' +
														'<div class="col-xs-24 col-80">' + 
															'<input value="' + mant + '" spellcheck="false" type="text" class="input-field ma_nt N  txt-right form-control materail-input N" tabstop="0" style="" disabled="disabled" maxlength="11" tabindex="122">' +
														'</div>' +
														'<div class="col-xs-24 col-fill-140">' +
															'<input value="'+ numberWithCommas(tygia) + '" spellcheck="false" type="text" class="input-field ty_gia N  txt-right form-control materail-input N" tabstop="0" style="" disabled="disabled" maxlength="11" tabindex="122">' +
														'</div>' +
													'</div>' +
													'<div class="form-group">' +
														'<div class="col-xs-24 col-120 text-left">' +
															'<label class="control-label status">Trạng thái</label>' +
														'</div>' +
														'<div class="col-xs-24 col-fill-120">' + 
															'<input value="' + status + '" spellcheck="false" type="text" class="input-field ty_gia N  txt-right form-control materail-input N" tabstop="0" style="" disabled="disabled" maxlength="11" tabindex="122">' +
														'</div>' +
													'</div>' +
													'<div class="form-group">' +
														'<div class="col-xs-24 col-160 text-left">' +
															'<label class="control-label so_ngay_vc">T.Gian v.chuyển (ngày)</label>' +
														'</div>' +
														'<div class="col-xs-24 col-fill-160">' +
															'<input value="'+ tgvc +'" spellcheck="false" type="text" class="input-field so_ngay_vc N  txt-right form-control materail-input N" style="" disabled="" tabindex="126">' +
														'</div>' +
													'</div>' +
												'</div>';		
									
											
										// get the current table body html as a string, and append the new row
										var html = document.getElementById("Body_Header_AIR").innerHTML + content;
										// set the table body to the new html code
										document.getElementById("Body_Header_AIR").innerHTML = html;
										// show row data to be edited or view single row		
												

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
												var strDetail = "";										
												var i = 1;
												var tsoluong = 0;
												var t_tien_nt2_AIR = 0;
												var t_tien2_AIR = 0;
												var t_tt_AIR = 0;										
												var dataMain = msg.d;			
												var dataTamp = [];
												var check_ma_dk_phi1 = 1, check_ma_dk_phi2 = 1, check_ma_dk_phi3 = 1, check_ma_dk_phi4 = 1;
											
												
												function checkMadkphi(id) {											
													if (id == "cheAIR1") {
														if ($("#" + id).is(":checked")) {
															check_ma_dk_phi1 = 1;
														} else {
															check_ma_dk_phi1 = 0;
														}
													}
													
													if (id == "cheAIR2") {
														if ($("#" + id).is(":checked")) {
															check_ma_dk_phi2 = 1;
														} else {
															check_ma_dk_phi2 = 0;
														}
													}									
													if (id == "cheAIR3") {
														if ($("#" + id).is(":checked")) {
															check_ma_dk_phi3 = 1;
														} else {
															check_ma_dk_phi3 = 0;
														}
													}													
													if (id == "cheAIR4") {
														if ($("#" + id).is(":checked")) {
															check_ma_dk_phi4 = 1;
														} else {
															check_ma_dk_phi4 = 0;
														}
													}
												}


												checkMadkphi('cheAIR1');
												checkMadkphi('cheAIR2');
												checkMadkphi('cheAIR3');	
												checkMadkphi('cheAIR4');												


												if (check_ma_dk_phi1 != 0) {
													for (var i = 0; i <= dataMain.length - 1; i++)
													{
														if (dataMain[i].ma_dk_phi == "1")
														dataTamp.push(dataMain[i]);
													}
												}											
												if (check_ma_dk_phi2 != 0) {
													for (var i = 0; i <= dataMain.length - 1; i++)
													{
														if (dataMain[i].ma_dk_phi == "2")
														dataTamp.push(dataMain[i]);
													}
												}												
												if (check_ma_dk_phi3 != 0) {
													for (var i = 0; i <= dataMain.length - 1; i++)
													{
														if (dataMain[i].ma_dk_phi == "3")
														dataTamp.push(dataMain[i]);
													}
												}	
												if (check_ma_dk_phi4 != 0) {
													for (var i = 0; i <= dataMain.length - 1; i++)
													{
														if (dataMain[i].ma_dk_phi == "4")
														dataTamp.push(dataMain[i]);
													}
												}												
												
												
												dataTamp.forEach(function (item, num) {											
													var loai_phi = (item.ma_dk_phi == "1") ? "Cước vận chuyển" : (item.ma_dk_phi == "2") ? "Phí nhập khẩu" : (item.ma_dk_phi == "3") ? "Phí xuất khẩu" : "Phụ phí";
													
													
													rows += '<tr onclick="addRowHandlers(`BODY_AIR_1`);">' +
																
													
																'<td class="grid-cell id N txt-right canfocus" style="display:none;" tabstop="0" tabindex="127">'+item.id+'</td>' + //0
																'<td class="grid-cell line I txt-right canfocus" style="display:none;" tabstop="0" tabindex="128">'+item.line_bg+'</td>' + //1
																'<td class="grid-cell ma_dk_phi C canfocus" style="display:none;" tabindex="133">' + item.ma_dk_phi +'</td>' + //2
																'<td class="grid-cell ty_gia N txt-right canfocus" style="display:none;" tabindex="148">'+item.ty_gia+'</td>' + //3
																'<td class="grid-cell gia1 N txt-right canfocus" style="display:none;" tabstop="0" tabindex="149">'+item.gia1+'</td>' + //4
																'<td class="grid-cell gia2 N txt-right canfocus" style="display:none;" tabstop="0" tabindex="150">'+item.gia2+'</td>' + //5
																'<td class="grid-cell tien1 N txt-right canfocus" style="display:none;" tabstop="0" tabindex="151">'+item.tien1+'</td>' + //6
																'<td class="grid-cell tien2 N txt-right canfocus" style="display:none;" tabstop="0" tabindex="152">'+item.tien2+'</td>' + //7							
																'<td class="grid-cell thue_nt N txt-right canfocus" style="display:none;" tabstop="0" tabindex="155">'+item.thue_nt+'</td>' + //8
																'<td class="grid-cell thue N txt-right canfocus" style="display:none;" tabstop="0" tabindex="156">'+item.thue+'</td>' + //9
																'<td class="grid-cell tc_tien2 N txt-right canfocus" style="display:none;" tabstop="0" tabindex="157">'+item.tc_tien2+'</td>' + //10
																'<td class="grid-cell tc_tien_nt2 N txt-right canfocus" style="display:none;" tabstop="0" tabindex="158">'+item.tc_tien_nt2+'</td>' + //11
																'<td class="grid-cell tt_nt N txt-right canfocus" style="display:none;" tabstop="0" tabindex="160">'+item.tt_nt+'</td>' + //12
																'<td class="grid-cell tien_ln N txt-right canfocus" style="display:none;" tabindex="161">'+item.tien_ln+'</td>' + //13
																'<td class="grid-cell gia_nt1 N txt-right canfocus" style="display:none;" tabindex="140">'+item.gia_nt1+'</td>' + //14
																'<td class="grid-cell tien_nt1 N txt-right canfocus" style="display:none;" tabindex="141">'+item.tien_nt1+'</td>' + //15											


																'<td class="txt-right" style="position: relative; z-index: 9;">'+(num + 1)+'</td>' + //15
																'<td class="grid-cell ma_phi C canfocus" style="" tabindex="129">'+item.ma_phi+'</td>' + //17
																'<td class="grid-cell ten_phi C canfocus" style="" tabstop="0" tabindex="130">'+item.ten_phi+'</td>' + //18
																'<td class="grid-cell ten_phi C canfocus" style="" tabstop="0" tabindex="130">'+loai_phi+'</td>' + //19
																//'<td class="grid-cell ma_cong C canfocus" style="" tabindex="131">'+item.ma_cong+'</td>' + //20
																//'<td class="grid-cell ten_cong C canfocus" style="display:none;" tabstop="0" tabindex="132">'+item.ten_cong+'</td>' + //21
																'<td class="grid-cell ma_dvt C canfocus" style="" tabindex="135">'+item.ma_dvt+'</td>' + //22
																//'<td class="grid-cell ten_dvt C canfocus" style="display:none;" tabstop="0" tabindex="136">'+item.ten_dvt+'</td>' + //23
																'<td class="grid-cell so_luong N txt-right canfocus" style="" tabindex="137">'+item.so_luong+'</td>' + //24
																'<td class="grid-cell gia_nt2 N txt-right canfocus" style="" tabindex="142">'+numberWithCommas(item.gia_nt2)+'</td>' + //25
																'<td class="grid-cell tien_nt2 N txt-right canfocus" style="" tabindex="143">'+numberWithCommas(item.tien_nt2)+'</td>' + //26
																'<td class="grid-cell ma_nt C canfocus" style="" tabindex="146">'+item.ma_nt+'</td>' + //27
																//'<td class="grid-cell ten_nt C canfocus" style="display:none;" tabstop="0" tabindex="147">'+item.ten_nt+'</td>' + //28
																'<td class="grid-cell thue_suat N txt-right canfocus" style="" tabindex="154">'+numberWithCommas(item.thue_suat)+'</td>' + //29
																'<td class="grid-cell tt N txt-right canfocus" style="" tabindex="159">'+numberWithCommas(item.tt)+'</td>' + //30
																'<td class="grid-cell dien_giai C canfocus" style="" tabstop="0" tabindex="162">'+((item.dien_giai) == undefined ? " " : item.dien_giai) +'</td>' + //31
															'</tr>';
													
													
														tsoluong = tsoluong + item.so_luong;
														

													t_tien_nt2_AIR = t_tien_nt2_AIR + parseFloat(item.tien_nt2);
													t_tien2_AIR = t_tien2_AIR + parseFloat(item.tien2);
													t_tt_AIR = t_tt_AIR + parseFloat(item.tt);
												});
												
												
												$('#t_tien_nt2_AIR').val(numberWithCommas(t_tien_nt2_AIR));
												$('#t_tien2_AIR').val(numberWithCommas(t_tien2_AIR));
												$('#t_tt_AIR').val(numberWithCommas(t_tt_AIR));
												
												
												// show row data to be edited or view single row
												document.getElementById("BODY_AIR_1").innerHTML = "";
												// get the current table body html as a string, and append the new row
												var html = document.getElementById("BODY_AIR_1").innerHTML + rows;
												// set the table body to the new html code
												document.getElementById("BODY_AIR_1").innerHTML = html;	


												var $checkboxes = $('#devel-generate-content-formAIR li input[type="checkbox"]');
												$checkboxes.change(function(){																						
													checkMadkphi('cheAIR1');
													checkMadkphi('cheAIR2');
													checkMadkphi('cheAIR3');
													checkMadkphi('cheAIR4');
													
													
													var rows = "";											
													var i = 1;
													var t_tien_nt2_AIR = 0;													
													var t_tt_AIR = 0;	
													var dataTamp = [];
													t_tien2_AIR = 0;
													tsoluong = 0;
													
													
													if (check_ma_dk_phi1 != 0) {
														for (var i = 0; i <= dataMain.length - 1; i++)
														{
															if (dataMain[i].ma_dk_phi == "1")
															dataTamp.push(dataMain[i]);
														}
													}													
													if (check_ma_dk_phi2 != 0) {
														for (var i = 0; i <= dataMain.length - 1; i++)
														{
															if (dataMain[i].ma_dk_phi == "2")
															dataTamp.push(dataMain[i]);
														}
													}													
													if (check_ma_dk_phi3 != 0) {
														for (var i = 0; i <= dataMain.length - 1; i++)
														{
															if (dataMain[i].ma_dk_phi == "3")
															dataTamp.push(dataMain[i]);
														}
													}
													if (check_ma_dk_phi4 != 0) {
														for (var i = 0; i <= dataMain.length - 1; i++)
														{
															if (dataMain[i].ma_dk_phi == "4")
															dataTamp.push(dataMain[i]);
														}
													}

													
													dataTamp.forEach(function (item, num) {
														var loai_phi = (item.ma_dk_phi == "1") ? "Cước vận chuyển" : (item.ma_dk_phi == "2") ? "Phí nhập khẩu" : (item.ma_dk_phi == "3") ? "Phí xuất khẩu" : "Phụ phí";
														
														
														rows += '<tr onclick="addRowHandlers(`BODY_AIR_1`);" id="editableTableDiv_LCL">' +
																	'<td class="grid-cell id N txt-right canfocus" style="display:none;" tabstop="0" tabindex="127">'+item.id+'</td>' + //0
																	'<td class="grid-cell line I txt-right canfocus" style="display:none;" tabstop="0" tabindex="128">'+item.line_bg+'</td>' + //1
																	'<td class="grid-cell ma_dk_phi C canfocus" style="display:none;" tabindex="133">' + item.ma_dk_phi +'</td>' + //2
																	'<td class="grid-cell ty_gia N txt-right canfocus" style="display:none;" tabindex="148">'+item.ty_gia+'</td>' + //3
																	'<td class="grid-cell gia1 N txt-right canfocus" style="display:none;" tabstop="0" tabindex="149">'+item.gia1+'</td>' + //4
																	'<td class="grid-cell gia2 N txt-right canfocus" style="display:none;" tabstop="0" tabindex="150">'+item.gia2+'</td>' + //5
																	'<td class="grid-cell tien1 N txt-right canfocus" style="display:none;" tabstop="0" tabindex="151">'+item.tien1+'</td>' + //6
																	'<td class="grid-cell tien2 N txt-right canfocus" style="display:none;" tabstop="0" tabindex="152">'+item.tien2+'</td>' + //7							
																	'<td class="grid-cell thue_nt N txt-right canfocus" style="display:none;" tabstop="0" tabindex="155">'+item.thue_nt+'</td>' + //8
																	'<td class="grid-cell thue N txt-right canfocus" style="display:none;" tabstop="0" tabindex="156">'+item.thue+'</td>' + //9
																	'<td class="grid-cell tc_tien2 N txt-right canfocus" style="display:none;" tabstop="0" tabindex="157">'+item.tc_tien2+'</td>' + //10
																	'<td class="grid-cell tc_tien_nt2 N txt-right canfocus" style="display:none;" tabstop="0" tabindex="158">'+item.tc_tien_nt2+'</td>' + //11
																	'<td class="grid-cell tt_nt N txt-right canfocus" style="display:none;" tabstop="0" tabindex="160">'+item.tt_nt+'</td>' + //12
																	'<td class="grid-cell tien_ln N txt-right canfocus" style="display:none;" tabindex="161">'+item.tien_ln+'</td>' + //13
																	'<td class="grid-cell gia_nt1 N txt-right canfocus" style="display:none;" tabindex="140">'+item.gia_nt1+'</td>' + //14
																	'<td class="grid-cell tien_nt1 N txt-right canfocus" style="display:none;" tabindex="141">'+item.tien_nt1+'</td>' + //15											


																	'<td class="txt-right" style="position: relative; z-index: 9;">'+(num + 1)+'</td>' + //15
																	'<td class="grid-cell ma_phi C canfocus" style="" tabindex="129">'+item.ma_phi+'</td>' + //17
																	'<td class="grid-cell ten_phi C canfocus" style="" tabstop="0" tabindex="130">'+item.ten_phi+'</td>' + //18
																	'<td class="grid-cell ten_phi C canfocus" style="" tabstop="0" tabindex="130">'+loai_phi+'</td>' + //19
																	//'<td class="grid-cell ma_cong C canfocus" style="" tabindex="131">'+item.ma_cong+'</td>' + //20
																	//'<td class="grid-cell ten_cong C canfocus" style="display:none;" tabstop="0" tabindex="132">'+item.ten_cong+'</td>' + //21
																	'<td class="grid-cell ma_dvt C canfocus" style="" tabindex="135">'+item.ma_dvt+'</td>' + //22
																	//'<td class="grid-cell ten_dvt C canfocus" style="display:none;" tabstop="0" tabindex="136">'+item.ten_dvt+'</td>' + //23
																	'<td class="grid-cell so_luong N txt-right canfocus" style="" tabindex="137">'+item.so_luong+'</td>' + //24
																	'<td class="grid-cell gia_nt2 N txt-right canfocus" style="" tabindex="142">'+numberWithCommas(item.gia_nt2)+'</td>' + //25
																	'<td class="grid-cell tien_nt2 N txt-right canfocus" style="" tabindex="143">'+numberWithCommas(item.tien_nt2)+'</td>' + //26
																	'<td class="grid-cell ma_nt C canfocus" style="" tabindex="146">'+item.ma_nt+'</td>' + //27
																	//'<td class="grid-cell ten_nt C canfocus" style="display:none;" tabstop="0" tabindex="147">'+item.ten_nt+'</td>' + //28
																	'<td class="grid-cell thue_suat N txt-right canfocus" style="" tabindex="154">'+numberWithCommas(item.thue_suat)+'</td>' + //29
																	'<td class="grid-cell tt N txt-right canfocus" style="" tabindex="159">'+numberWithCommas(item.tt)+'</td>' + //30
																	'<td class="grid-cell dien_giai C canfocus" style="" tabstop="0" tabindex="162">'+((item.dien_giai) == undefined ? " " : item.dien_giai) +'</td>' + //31
																'</tr>';
																											
															
															tsoluong = tsoluong + item.so_luong;
														
														
														t_tien_nt2_AIR = t_tien_nt2_AIR + parseFloat(item.tien_nt2);
														t_tien2_AIR = t_tien2_AIR + parseFloat(item.tien2);
														t_tt_AIR = t_tt_AIR + parseFloat(item.tt);
													});
													
													
													$('#t_tien_nt2_AIR').val(numberWithCommas(t_tien_nt2_AIR));
													$('#t_tien2_AIR').val(numberWithCommas(t_tien2_AIR));
													$('#t_tt_AIR').val(numberWithCommas(t_tt_AIR));
													
													
													// show row data to be edited or view single row
													document.getElementById("BODY_AIR_1").innerHTML = "";
													// get the current table body html as a string, and append the new row
													var html = document.getElementById("BODY_AIR_1").innerHTML + rows;
													// set the table body to the new html code
													document.getElementById("BODY_AIR_1").innerHTML = html;
												});
												


												$('#btnLuuAIR').unbind().click(function (e) {
													var m = new Memvars();	
													var p = window.location.href.toString();
													p = p.substring(0, p.indexOf("Main/")) + 'AppService/EService.asmx/' + "GetData";//GetValue	
													var controller = "st_Insert_MDetail_AIR";


													var msthue = $('#inpMsthue_AIR').val();
													var nguoilh = $('#inpNguoilh_AIR').val();
													var diachi = $('#inpDiachi_AIR').val();
													var dienthoai = ($('#inpSdt_AIR').val()).replace(/[^0-9a-zA-Z]+/g,'');
													var email = $('#inpEmail_AIR').val();
													var trongluong = $('#inpTrongLuong_AIR').val();
													var tykhoi = $('#inpTyKhoi_AIR').val();
													var macty = "";
													var tencty1 = $('#inpTenkh_AIR').val();
													var tencty2 = $('#inpTenqt_AIR').val();
													
																									
													m.val('ngay_hl', 'C', formatDate(ngayhl));
													m.val('ngay_hhl', 'C', formatDate(ngayhhl));
													m.val('ma_noi_di', 'C', cangDi);
													m.val('ma_noi_den', 'C', cangDen);
													m.val('ma_hang', 'C', makh);
													m.val('ma_ngv', 'C', checkAIR);
													m.val('t_tong_trong', 'I', parseInt(tTrLuong));
													m.val('t_tong_khoi', 'I', parseInt(tTyKhoi));

													
													m.val('ma_so_thue', 'C', msthue);
													m.val('dien_thoai', 'C', dienthoai);
													m.val('email', 'C', email);
													m.val('nguoi_lh', 'C', nguoilh);
													m.val('ten_kh', 'C', tencty1);
													m.val('ten_kh2', 'C', tencty2);
													m.val('dia_chi', 'C', diachi);
													m.val('ma_nt', 'C', mant);
													m.val('ty_gia', 'I', tygia);
													m.val('ds_ngay', 'C', lvc);
													
													
													m.val('status', 'C', '1');
													m.val('dien_giai', 'C', diengiai);
													m.val('so_ngay_vc', 'I', tgvc);
													m.val('cvc_yn', 'I', check_ma_dk_phi1);
													m.val('xk_yn', 'I', check_ma_dk_phi3);
													m.val('nk_yn', 'I', check_ma_dk_phi2);
													m.val('pp_yn', 'I', check_ma_dk_phi4);
													m.val('idcuoc', 'I', idAIR);
													m.val('linecuoc', 'I', line);
													m.val('unit_id', 'I', unitid);
													m.val('t_so_luong', 'I', tsoluong);
													m.val('t_tien2', 'I', t_tien2_AIR);
												
													
													if ($("#inpSdt_AIR").valid()) {
														$.ajax({
															type: "POST",
															url: p,
															header: '',
															data: JSON.stringify({ controller: controller, oMemvar: m.val() }),
															contentType: "application/json; charset=utf-8",
															dataType: "json",
															timeout: 30000,
															success: function(data, textStatus, jqXHR) {
																// When AJAX call is successfuly
																console.log('AJAX call successful.');
																console.log(data);
															},
															error: function(jqXHR, textStatus, errorThrown) {
																// When AJAX call has failed
																console.log('AJAX call failed.');
																console.log(textStatus + ': ' + errorThrown);
															},
															complete: function() {
																// When AJAX call is complete, will fire upon success or when error is thrown
																console.log('AJAX call completed');
															}														
														}).done(function(data) {
															$(".success-form").show();
															setTimeout(function(){
																$(".success-form").fadeOut(); 
																closePopup("DIR_AIR_Dir", "");
															}, 1000);
														}).fail(function(jqXHR, textStatus, errorThrown) {
															// If fail
															console.log(textStatus + ': ' + errorThrown);
															$(".fail-form").show();
															setTimeout(function(){
																$(".fail-form").fadeOut(); 
																//closePopup("DIR_AIR_Dir", "");
															}, 1000);
														});
													}
												});									
											}
										});	
									});
								} 
								else {	
								document.getElementById("CHECK_AIR_0").innerHTML = "";
								document.getElementById("TABLE_AIR_0").classList.add("dis-none");
								document.getElementById("container_table_AIR").classList.remove("dis-none");
				
				
								var row = "";
								row = 	'<table style="width: 100%;">' +
											'<thead>' +
												'<tr class="tr-msg" "onclick="var s = this.parentNode.querySelector(`tr.selected`); s && s.classList.remove(`selected`); this.classList.add(`selected`);">' +
														'<td class="grid-cell text-center C canfocus" style="font-size: 16px; background-color: #ff6400; padding: 10px; color: white;" tabindex="1"> Không có báo giá phù hợp <br /> <a class="rowEditDataAIR" style="font-size: 24px; cursor: pointer; color: #d78430;"> Gửi yêu cầu báo giá </a></td>' + //0
													'</tr>' +
												'</thead>' +
											'</table>';													
									
									
								// get the current table body html as a string, and append the new row
								var html = document.getElementById("CHECK_AIR_0").innerHTML + row;
								// set the table body to the new html code
								document.getElementById("CHECK_AIR_0").innerHTML = html;
								// show row data to be edited or view single row	
								//A.Trọng, A.Trung, Khải, Tú, Lễ, Phát <span class="Highlight">Đẹp Trai</span>&nbsp;Nhất Thế Gian.
								showText('.msg-toast', 'Vui lòng chọn <span class="Highlight">YÊU CẦU BÁO GIÁ</span>&nbsp; với mức giá mới.');
								
								
								function showText(id, text) {
									$(id).html(text);
									$(id).show();
									setTimeout(function(){
										$(id).fadeOut(); 
									}, 5000);
								}
								
								
								$(".tr-msg").click(function (e) {
									showText('.msg-toast', 'Vui lòng chọn <span class="Highlight">YÊU CẦU BÁO GIÁ</span>&nbsp; với mức giá mới.');
								});
								
								
								$(".rowEditDataAIR").click(function (e) {
									layoutQuoteAIR(e);
								});									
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
		});
		
		
		function layoutQuoteAIR(e) {
			showPopup('DIR_BaogiaAIR_Dir', 'resize_BaogiaAIR', e);
			
			
			var cangDi, cangDen, tenDi, tenDen, tgDi, tgDen, timeNow, tTrLuong, tTyKhoi;	
			cangDi = ($('#fq_fromAIR').val()).toString().toUpperCase();
			tenDi = ($('#fq_TextfromAIR').val()).toString();
			cangDen = ($('#fq_toAIR').val()).toString().toUpperCase();
			tenDen = ($('#fq_TexttoAIR').val()).toString();
			tgDi = $('#cf-FromAIR').val().toString();
			tgDen = $('#cf-ToAIR').val().toString();
			tTrLuong = $('#fq_weightAIR').val().toString();
			tTyKhoi = $('#fq_volumeAIR').val().toString();						
			var curDate = new Date();
			var curDay = ("0" + curDate.getDate()).slice(-2);
			var curMonth = ("0" + (curDate.getMonth() + 1)).slice(-2);
			var curYear = curDate.getFullYear();
			timeNow = (curDay + "/" + curMonth + "/" + curYear).toString();	
			
			
			$("#inp_CangDi_BaogiaAIR").val(cangDi);
			$("#txt_CangDi_BaogiaAIR").val(tenDi);
			$("#inp_CangDen_BaogiaAIR").val(cangDen);
			$("#txt_CangDen_BaogiaAIR").val(tenDen);
			
			
			var row = "";
			var i = 1;
									
			
			row += '<tr>' +
						'<td class="txt-right" style="position: relative; z-index: 9; left: 0px;">' + i + '</td>' + //0
						'<td class="grid-cell ma_kien" style="">' + //1
							'<input spellcheck="false" id="inpMakien_AIR" type="text" class="grid-input-field ma_kien C Lookup" value="" style="text-transform: uppercase; display: initial;" maxlength="32" tabindex="75">' +
							'<span class="icon-lookup btn-lookup" style="display: initial;" data-toggle="modal" id="icon-dmkienAIR" onclick="showPopup(`DIR_AIR_Kien`, `resize_AIR_Kien`, event)"></span>' +
						'</td>' +
						'<td class="grid-cell ten_kien C canfocus" id="inpTenkien_AIR" style="" tabstop="0" tabindex="76"></td>' + //2
						'<td class="grid-cell so_luong" style="">' + //3
							'<input spellcheck="false" id="inp_SLKienAIR" type="text" class="readValueSL rowEditDataKien_AIR grid-input-field so_luong N txt-right" value="1" style="" maxlength="13" tabindex="96"></td>' +
						'<td class="grid-cell ty_trong" style="">' + //4
							'<input spellcheck="false" id="inp_TyTrongAIR" type="text" class="readValueTyT rowEditDataKien_AIR grid-input-field ty_trong N txt-right" value="0" style="" maxlength="13" tabindex="97">' +
						'</td>' +
						'<td class="grid-cell tong_trong N txt-right canfocus" style="" tabstop="0" tabindex="98">' + //5
							'<input spellcheck="false" id="inp_TongTrongAIR" type="text" disabled class="readValueTT rowEditDataKien_AIR grid-input-field tong_trong N txt-right" value="0" style="" maxlength="13" tabindex="97">' +
						'</td>' + 
						'<td class="grid-cell ty_khoi" style="">' + //6
							'<input spellcheck="false" type="text" class="grid-input-field ty_khoi N  txt-right" value="' + tTyKhoi + '" style="" maxlength="13" tabindex="82">' +
						'</td>' +
						'<td class="grid-cell tong_khoi N txt-right canfocus" style="" tabstop="0" tabindex="83">' +
							'<input spellcheck="false" type="text" class="grid-input-field tong_khoi N  txt-right" value="' + tTrLuong + '" style="" maxlength="13" tabindex="82">' +
						'</td>' + //7
						'<td class="grid-cell ma_nhomhang focus" style="">' + //8
							'<select class="grid-input-field ma_nhomhang C Combobox txt-center" undefined="" tabstop="0" tabindex="84">' +
								'<option value="1" selected="">Hàng thường</option>' +
								'<option value="2">Hành lạnh</option>' +
								'<option value="3">Hành nguy hiểm</option>' +
								'<option value="4">Khác</option>' +
							'</select>' +
						'</td>' +
						'<td class="grid-cell tt_imo" style="">' + //9
							'<input spellcheck="false" type="text" class="grid-input-field tt_imo C " value="" style="" maxlength="100" tabindex="85">' +
						'</td>' +
						'<td class="grid-cell so_un" style="">' + //10
							'<input spellcheck="false" type="text" class="grid-input-field so_un C " value="" style="" maxlength="100" tabindex="86">' +
						'</td>' +
						'<td class="grid-cell dien_giai" style="">' + //11
							'<input spellcheck="false" type="text" class="grid-input-field dien_giai C " value="" style="" maxlength="256" tabindex="100">' +
						'</td>' +
						'<td class="grid-cell id N txt-right canfocus" style="display:none;" tabstop="0" tabindex="73"></td>' +
						'<td class="grid-cell line I txt-right canfocus" style="display:none;" tabstop="0" tabindex="74"></td>' +
						'<td class="grid-cell ma_cong C canfocus" style="display:none;" tabstop="0" tabindex="77"></td>' +
						'<td class="grid-cell ten_cong C canfocus" style="display:none;" tabstop="0" tabindex="78"></td>' +
						'<td class="grid-cell ct_km" style="display:none;">' +
							'<select class="grid-input-field ct_km C Combobox txt-center" undefined="" tabstop="0" tabindex="87">' +
								'<option value="0" selected="">Hàng bán</option>' +
								'<option value="1">Hàng KM</option>' +
							'</select>' +
						'</td>' +												
						'<td class="grid-cell gia_nt1 N txt-right canfocus" style="display:none;" tabstop="0" tabindex="88"></td>' +
						'<td class="grid-cell gia_nt2" style="display:none;"><input spellcheck="false" type="text" class="grid-input-field gia_nt2 N  txt-right" tabstop="0" value="0.00" style="" maxlength="13" tabindex="89"></td>' +
						'<td class="grid-cell tien_nt2" style="display:none;"><input spellcheck="false" type="text" class="grid-input-field tien_nt2 N  txt-right" tabstop="0" value="0.00" style="" maxlength="13" tabindex="90"></td>' +
						'<td class="grid-cell tl_ck" style="display:none;"><input spellcheck="false" type="text" class="grid-input-field tl_ck N  txt-right" tabstop="0" value="0.00" style="" maxlength="13" tabindex="91"></td>' +
						'<td class="grid-cell ck_nt" style="display:none;"><input spellcheck="false" type="text" class="grid-input-field ck_nt N  txt-right" tabstop="0" value="0.00" style="" maxlength="13" tabindex="92"></td>' +
						'<td class="grid-cell thue_suat" style="display:none;"><input spellcheck="false" type="text" class="grid-input-field thue_suat N  txt-right" tabstop="0" value="0" style="" maxlength="13" tabindex="93"></td>' +
						'<td class="grid-cell thue_nt" style="display:none;"><input spellcheck="false" type="text" class="grid-input-field thue_nt N  txt-right" tabstop="0" value="0.00" style="" maxlength="13" tabindex="94"></td>' +
						'<td class="grid-cell gia1 N txt-right canfocus" style="display:none;" tabstop="0" tabindex="95"></td>' +
						'<td class="grid-cell gia2" style="display: none;"><input spellcheck="false" type="text" class="grid-input-field gia2 N  txt-right" tabstop="0" value="0.0" style="" maxlength="13" tabindex="96"></td>' +
						'<td class="grid-cell tien2" style="display: none;"><input spellcheck="false" type="text" class="grid-input-field tien2 N  txt-right" tabstop="0" value="0" style="" maxlength="13" tabindex="97"></td>' +
						'<td class="grid-cell ck" style="display:none;"><input spellcheck="false" type="text" class="grid-input-field ck N  txt-right" tabstop="0" value="0" style="" maxlength="13" tabindex="98"></td>' +
						'<td class="grid-cell thue" style="display:none;"><input spellcheck="false" type="text" class="grid-input-field thue N  txt-right" tabstop="0" value="0" style="" maxlength="13" tabindex="99"></td>' +
					'</tr>';
				
				
			i++;
					
					
			// set the table body to the new html code
			document.getElementById("BODY_BaogiaAIR_1").innerHTML = row;
			
			
			$('#TABLE_BAOGIA_AIR_1 tbody .rowEditDataKien_AIR').on('change', function (e) {										
				//var makien = $(this).closest('tr').find('td').eq(1).find('input').val();
				var soluong = $(this).closest('tr').find('td').eq(3).find('input').val();
				var tytrong = $(this).closest('tr').find('td').eq(4).find('input').val();
				var tongtrong = soluong * tytrong;
				$('#inp_TongTrongAIR').val(tongtrong);										
			});
			
			
			$('#btnLuuBaogiaAIR').unbind().click(function (e) {		
				var ngayhl = formatDate($('#inpNgayhl_BaogiaAIR').val());	
				var ngayhhl = formatDate($('#inpNgayhhl_BaogiaAIR').val());
				var ngayct = formatDate(timeNow);			
				var msthue = $('#inpMsthue_BaogiaAIR').val();	
				var dienthoai = ($('#inpSdt_BaogiaAIR').val()).replace(/[^0-9a-zA-Z]+/g,'');;
				var email = $('#inpEmail_BaogiaAIR').val();
				var nguoilh = $('#inpNguoilh_BaogiaAIR').val();
				var tenkh = $('#inpTenkh_BaogiaAIR').val();
				var tenkh2 = $('#inpTenqt_BaogiaAIR').val();
				var diachi = $('#inpDiachi_BaogiaAIR').val();
				var status = "1";
				var diengiai = $('#inpDiengiai_BaogiaAIR').val();
				var t_tien2_fcl = 0;
				var t_tien_nt2_fcl = 0;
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
				var ttongtrong = 0;
				var ttongkhoi = 0;
				var ttykhoi = 0;
				var mact = 'YG3';
				var strMaster = "";


				strMaster = "insert into s13(id, unit_id, ma_ct, ngay_ct, ngay_lct, i_so_ct, so_ct, " + 												
						"ma_nk, ma_ngv, ma_gd, ma_tt, ma_nt, ty_gia, t_tong_khoi, " + 
						"ten_kh, ten_kh2, ma_so_thue, nguoi_lh, dia_chu, dien_thoai, email, " +
						"ma_noi_di, ma_noi_den, ma_dk_gh, ma_dk_nh, " + 
						"ma_hang, ma_kh, ngay_hl, ngay_hld, status, ong_ba, " + 
						"dien_giai, ma_nvbh, ma_dc, ma_ptvc, ma_pttt, ma_ptgh, dia_chi, " + 
						"cvc_yn, xk_yn, nk_yn, pp_yn, t_so_luong, t_tien_nt, t_tien, " + 
						"t_tien_nt2, t_tien2, t_ck_nt, t_ck, t_tong_trong, " + 
						"t_thue_nt, t_thue, t_tt_nt, t_tt, user_id0, user_id2, datetime0, datetime2) " +
						
						
						"select @id, 1, '" + mact + "', '" + formatDate(timeNow) + "', '" + formatDate(timeNow) + "', @i_so_ct, @so_ct, " + 
						"'', 1, '', '', '', 1, " + ttongkhoi + ", " + 
						"N'" + tenkh + "', N'" + tenkh2 + "', '" + msthue + "', N'" + nguoilh + "', N'', '" + dienthoai + "', '" + email + "', " +
						"'" + cangDi + "', '" + cangDen + "', '', '', " +
						"'', '', '" + formatDate(timeNow) + "', '" + formatDate(timeNow) + "', '" + status + "', '', " +
						"N'" + diengiai + "', '', '', '', '', '', N'" + diachi + "', " +
						"1, 1, 1, 1, " + tsoluong + ", 0, 0, " +
						"0, 0, 0, 0, " + ttongtrong + ", " +
						"0, 0, 0, 0, @user_id0, @user_id2, '" + formatDate(timeNow) + "', '" + formatDate(timeNow) + "';"

					
				var strDetail = "";
				var myTab = document.querySelectorAll('#TABLE_BAOGIA_AIR_1 tbody tr .readValueTT');
				Array.from(myTab).forEach(input => {
					var tds = input.closest('tr').children;
					var stt = tds[0].textContent;
					var makien = tds[1].firstChild.value;
					var tenkien = tds[2].textContent;
					var soluong = tds[3].firstChild.value;
					tsoluong = tsoluong + soluong;
					var tytrong = tds[4].firstChild.value;
					var tongtrong = input.value;
					ttongtrong = ttongtrong + tongtrong;
					var tykhoi = tds[6].firstChild.value;
					ttykhoi = ttykhoi + tykhoi;
					var tongkhoi = tds[7].firstChild.value;
					ttongkhoi = ttongkhoi + tongkhoi;
					for (var item of tds[8].children)
					{
						var nhomhang = item[item.options.selectedIndex].textContent;
					}
					var ttimo = tds[9].textContent;
					var soun = tds[10].textContent;											
					var mota = tds[11].firstChild.value;

					
					var cmd = "insert into v13(id, line, unit_id, ma_kh, ma_nt, " + 
					"ngay_ct, so_ct, dien_giai, ma_noi_di, ma_noi_den, ma_kien, " +
					"ty_khoi, tong_khoi, so_kien, ma_nhomhang, tt_imo, so_un, ma_cong, " +
					"dvt, ma_dvt, soc_yn, ma_vt, ma_kho, ma_lo, ma_vi_tri, he_so, so_luong, " +
					"ty_trong, tong_trong, ct_km, gia, gia_nt, tien, tien_nt, " + 
					"gia1, gia_nt1, gia2, gia_nt2, tien2, tien_nt2, tl_ck, " + 
					"ck, ck_nt, thue_suat, thue_nt, thue, ma_bp, ma_vv, status) " +
					
					"select @id, " + stt + ", 1, '', '', " +
					"'" + formatDate(timeNow) + "', @so_ct, N'" + mota + "', '" + cangDi + "', '" + cangDen + "', '" + makien + "', " +
					ttykhoi + ", " + ttongkhoi + ", 1, N'" + nhomhang + "', N'" + ttimo + "', N'" + soun + "', '', " + 
					"'', '', 1, '', '', '', '', 0, " + soluong + ", " +
					tytrong + ", " + tongtrong + ", 1, 0, 0, 0, 0, " +
					"0, 0, 0, 0, 0, 0, 0, " +
					"0, 0, 0, 0, 0, '', '', '" + status + "';"
					strDetail += cmd;				
				});										

				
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
						
						
				if ($("#inpSdt_BaogiaAIR").valid()) {	
					$.ajax({
						type: "POST",
						url: p,
						header: '',
						data: JSON.stringify({ controller: controller, oMemvar: m.val() }),
						contentType: "application/json; charset=utf-8",
						dataType: "json",
						timeout: 30000,
						success: function(data, textStatus, jqXHR) {
							// When AJAX call is successfuly
							console.log('AJAX call successful.');
							console.log(data);
						},
						error: function(jqXHR, textStatus, errorThrown) {
							// When AJAX call has failed
							console.log('AJAX call failed.');
							console.log(textStatus + ': ' + errorThrown);
						},
						complete: function() {
							// When AJAX call is complete, will fire upon success or when error is thrown
							console.log('AJAX call completed');
						}														
					}).done(function(data) {
						$(".success-form").show();
						setTimeout(function(){
							$(".success-form").fadeOut(); 
							closePopup("DIR_BaogiaAIR_Dir", "");
						}, 1000);
					}).fail(function(jqXHR, textStatus, errorThrown) {
						// If fail
						console.log(textStatus + ': ' + errorThrown);
						$(".fail-form").show();
						setTimeout(function(){
							$(".fail-form").fadeOut(); 
							//closePopup("DIR_BaogiaAIR_Dir", "");
						}, 1000);
					});
				};
			});
		}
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
		const 	tabs = document.querySelectorAll('[data-role="tab"]'),
				tabContents = document.querySelectorAll(".tab-panel");


		tabs.forEach((tab) => {
			tab.addEventListener("click", () => {
				const target = document.querySelector(tab.dataset.target);

				tabContents.forEach((tc) => {
					tc.classList.remove("is-active");
					/*
					var idDi = $('#' + tc.id).data('di');
					var idDen = $('#' + tc.id).data('den');
					var idCong = $('#' + tc.id).data('cong');
					$("#" + idDi).empty();
					$("#" + idDen).empty();
					if (idCong != "undefined") {
						$("#" + idCong).empty();
					}
					*/
				});
				target.classList.add("is-active");
				var targetNameDi = $('#' + target.id).data('namedi');
				var targetNameDen = $('#' + target.id).data('nameden');
				var targetDi = $('#' + target.id).data('di');
				var targetDen = $('#' + target.id).data('den');
				var targetTextFrom1 = $('#' + target.id).data('fromma');
				var targetTextFrom2 = $('#' + target.id).data('fromtext');
				var targetTextTo1 = $('#' + target.id).data('toma');
				var targetTextTo2 = $('#' + target.id).data('totext');
				
				/*
				console.log(targetNameDi);
				console.log(targetNameDen);
				console.log(targetDi);
				console.log(targetDen);
				console.log(targetTextFrom1);
				console.log(targetTextFrom2);
				console.log(targetTextTo1);
				console.log(targetTextTo2);
				*/
				
				dmcang(targetDi, targetNameDi, targetTextFrom1, targetTextFrom2);
				dmcang(targetDen, targetNameDen, targetTextTo1, targetTextTo2);
				
				/*
				if (($("#" + targetDi).children().length == 0)) {
					console.log(targetDi);
					dmcang(targetDi);
				};
				if (($("#" + targetDen).children().length == 0)) {
					console.log(targetDen);
					dmcang(targetDen);
				};
				if (targetCong != "undefined") {
					if (($("#" + targetCong).children().length == 0)) {
						console.log(targetCong);
						dmcang(targetCong);
					};
				}
				*/
				tabs.forEach((t) => {
					t.classList.remove("is-active");
					//console.log(t);
				});
				tab.classList.add("is-active");
				//console.log(tab);
			});
		});
	</script>


	<script>
		var DataCong = [];
		function dmcong(id, id2) {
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
					var i = 1;
					DataCong = msg.d;
					for (let item of msg.d) {
						/*Table row*/
						var row = "";
						var row2 = "";
						
						row += 	"<tr>" +
									"<td class='txt-left' style='position: relative; z-index: 1;'>" +
										"<input type='checkbox' name='option_" + item.ma_cong + "' id='optID" + item.ma_cong + "' value='" + item.ma_cong + "' />" + 
									"</td>" +
									"<td class='grid-cell N txt-left canfocus' style='' tabstop='0' tabindex='2'>" + 
										"<label for='option_" + item.ma_cong + "'>"+ item.ma_cong + "</label>" +
									"</td>" +
									"<td class='grid-cell N txt-left canfocus' style='' tabstop='0' tabindex='3'>" + 
										"<label title='" + item.ten_cong + "' for='option_" + item.ten_cong + "'>"+ item.ten_cong + "</label>" +
									"</td>" +
								"</tr>";	
						// get the current table body html as a string, and append the new row
						var html = document.getElementById(id).innerHTML + row;
						// set the table body to the new html code
						document.getElementById(id).innerHTML = html;	

						
						row2 += '<option value="' + item.ma_cong + '">' + item.ten_cong + '</option>';

						// get the current table body html as a string, and append the new row
						var html2 = document.getElementById(id2).innerHTML + row2;
						// set the table body to the new html code
						document.getElementById(id2).innerHTML = html2;
						
						
						
					}				
				},
				error: function (e) {
				// loi o day
					console.log(e);
				}
			});			 
		};	

		
		function dmkien(dir, text) {		
			var m = new Memvars();	
			var p = window.location.href.toString();
			p = p.substring(0, p.indexOf("Main/")) + 'AppService/EService.asmx/' + "GetData";//GetValue			
			var controller = 'dmkien';
			
			if (($("#TABLE_" + dir + "_Kien0 tbody").children().length == 0)) {
				$("#overlay-Kien" + dir).fadeIn(300);
			};	
			
			if (($("#TABLE_" + dir + "_Kien0 tbody").children().length == 0)) {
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
						var data = msg.d;
						
						
						function format(d) {
							return (
								'<table class="table mb-0" style="width: 100%;">' +
									'<tr class="table-primary">' +
										"<td style='width: 30%;'>Mã loại:</td>" +
										"<td style='width: 70%;'>" +
											d.ma_loai +
										"</td>" +
									"</tr>" +
									'<tr class="table-primary">' +
										"<td style='width: 30%;'>Status:</td>" +
										"<td style='width: 70%;'>" + d.status + + "</td>" +
									"</tr>" +
								"</table>"
							);
						};

						var table = $("#TABLE_" + dir + "_Kien0").DataTable({
							/*
							'createdRow': function( row, data, dataIndex ) {
								$(row).addClass('rowEditDataKh_' + dir);
							},
							*/
							data: data,
							columns: [
								{
									className: "details-control",
									orderable: false,
									data: null,
									defaultContent: '<i class="material-icons">expand_more</i>'
								},
								{ data: "ma_kien", className: 'rowEditDataKien_' + dir },
								{ data: "ten_kien" },
								{ data: "ten_kien2" },
								{ data: "ma_loai", visible: false },
							],
							order: [[1, "asc"]]
						});

						$("#TABLE_" + dir + "_Kien0 tbody").on("click", "td.details-control", function() {
							var tr = $(this).closest("tr");
							var row = table.row(tr);

							if (row.child.isShown()) {
								row.child.hide();
								tr.removeClass("shown");
							} else {
								row.child(format(row.data()), "p-0").show();
								tr.addClass("shown");
							}
						});
						
						$('#TABLE_' + dir +'_Kien0 tbody').on('click', 'td.rowEditDataKien_' + dir, function (e) {
							closePopup("DIR_" + dir + "_Kien", e);
							
							var makien = $(this).closest('tr').find('td').eq(1).html();
							var tenkien = $(this).closest('tr').find('td').eq(2).html();
							
							$('#inpMakien_' + dir).val(makien);
							$('#inpTenkien_' + dir).html(tenkien);
							//console.log(makh + ", " + tenkh + ", " + tenkh2 + ", " + diachi + ", " + masothue + ", " + nguoilh + ", " + dienthoai + ", " + email);
						});

					},
					error: function (e) {
					// loi o day
						console.log(e);
					}
				}).done(function() {
					setTimeout(function(){
						$("#overlay-Kien" + dir).fadeOut(300);
					},500);	
				});
			};
		};	
		
		
		/*List.js*/
		function dmkh(dir, text) {
			var m = new Memvars();	
			var p = window.location.href.toString();
			p = p.substring(0, p.indexOf("Main/")) + 'AppService/EService.asmx/' + "GetData";//GetValue			
			var controller = 'dmkh';
			
			if (($("#TABLE_" + dir + "_Khachhang0 tbody").children().length == 0)) {
				$("#overlay-Baogia" + dir).fadeIn(300);
			};	
			
			if (($("#TABLE_" + dir + "_Khachhang0 tbody").children().length == 0)) {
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
						var data = msg.d;
						
						
						function format(d) {
							return (
								'<table class="table mb-0" style="width: 100%;">' +
									'<tr class="table-primary">' +
										"<td style='width: 30%;'>Mã số thuế:</td>" +
										"<td style='width: 70%;'>" +
											d.ma_so_thue +
										"</td>" +
									"</tr>" +
									'<tr class="table-primary">' +
										"<td style='width: 30%;'>Người liên hệ:</td>" +
										"<td style='width: 70%;'>" + d.nguoi_lh + + "</td>" +
									"</tr>" +
									'<tr class="table-primary">' +
										"<td style='width: 30%;'>Điện thoại:</td>" +
										"<td style='width: 70%;'>" + d.dien_giai + + "</td>" +
									"</tr>" +
									'<tr class="table-primary">' +
										"<td style='width: 30%;'>Email:</td>" +
										"<td style='width: 70%;'>" + d.e_mail + + "</td>" +
									"</tr>" +
								"</table>"
							);
						}

						var table = $("#TABLE_" + dir + "_Khachhang0").DataTable({
							/*
							'createdRow': function( row, data, dataIndex ) {
								$(row).addClass('rowEditDataKh_' + dir);
							},
							*/
							data: data,
							columns: [
								{
									className: "details-control",
									orderable: false,
									data: null,
									defaultContent: '<i class="material-icons">expand_more</i>'
								},
								{ data: "ma_kh", className: 'rowEditDataKh_' + dir },
								{ data: "ten_kh" },
								{ data: "ten_kh2" },
								{ data: "dia_chi" },
								{ data: "ma_so_thue", visible: false },
								{ data: "nguoi_lh", visible: false },
								{ data: "dien_thoai", visible: false },
								{ data: "e_mail", visible: false },
							],
							order: [[1, "asc"]]
						});

						$("#TABLE_" + dir + "_Khachhang0 tbody").on("click", "td.details-control", function() {
							var tr = $(this).closest("tr");
							var row = table.row(tr);

							if (row.child.isShown()) {
								row.child.hide();
								tr.removeClass("shown");
							} else {
								row.child(format(row.data()), "p-0").show();
								tr.addClass("shown");
							}
						});
						
						$("#TABLE_" + dir + "_Khachhang0 tbody").on('click', 'td.rowEditDataKh_' + dir, function (e) {
							//var data = table.row(this).data();
						 
							//alert('You clicked on ' + data[0] + "'s row");
							
							closePopup("DIR_" + dir + "_Khachhang", e);
							
							var makh = $(this).closest('tr').find('td').eq(1).html();
							var tenkh = $(this).closest('tr').find('td').eq(2).html();
							var tenkh2 = $(this).closest('tr').find('td').eq(3).html();
							var diachi = $(this).closest('tr').find('td').eq(4).html();
							var masothue = $(this).closest('tr').find('td').eq(5).html();
							var nguoilh = $(this).closest('tr').find('td').eq(6).html();
							var dienthoai = $(this).closest('tr').find('td').eq(7).html();
							var email = $(this).closest('tr').find('td').eq(8).html();
							
							$('#inpMakh_' + text).val(makh);
							$('#inpMsthue_' + text).val(masothue);
							$('#inpSdt_' + text).val(dienthoai);
							$('#inpEmail_' + text).val(email);
							$('#inpNguoilh_' + text).val(nguoilh);
							$('#inpTenkh_' + text).val(tenkh);
							$('#inpTenqt_' + text).val(tenkh2);
							$('#inpDiachi_' + text).val(diachi);
							//console.log(makh + ", " + tenkh + ", " + tenkh2 + ", " + diachi + ", " + masothue + ", " + nguoilh + ", " + dienthoai + ", " + email);
						});
						
						/*
						var $list = $("#TABLE_" + dir + "_Khachhang1");

						for (let item of testArray) {
							var row = '<tr class="rowEditDataKh'+dir+'" onclick="var s = this.parentNode.querySelector(`tr.selected`); s && s.classList.remove(`selected`); this.classList.add(`selected`);">' +								
											'<td class="minify sortID txt-center" style="position: relative; z-index: 1;"></td>' + //0
											'<td class="sortCode ma_kh txt-left" style="" tabindex="2">'+item.ma_kh+'</td>' + //1
											'<td class="minify textright sortName1 grid-cell ten_kh C canfocus txt-left" style="" tabindex="3">'+item.ten_kh+'</td>' + //2
											'<td class="minify textright sortName2 grid-cell ten_kh2 C canfocus txt-left" style="" tabindex="4">'+item.ten_kh2+'</td>' + //3
											'<td class="minify textright sortNameAddress grid-cell dia_chi C canfocus txt-left" style="" tabindex="5">'+item.dia_chi+'</td>' + //4	
											'<td class="grid-cell ma_so_thue C canfocus txt-left" style="display: none;" tabindex="6">'+item.ma_so_thue+'</td>' + //5	
											'<td class="grid-cell nguoi_lh C canfocus txt-left" style="display: none;" tabindex="7">'+item.nguoi_lh+'</td>' + //6
											'<td class="grid-cell dien_thoai C canfocus txt-left" style="display: none;" tabindex="8">'+item.dien_thoai+'</td>' + //7
											'<td class="grid-cell email C canfocus txt-left" style="display: none;" tabindex="9">'+item.e_mail+'</td>' + //8
										'</tr>';
							$list.append(row);
							
							$(".rowEditDataKh" + dir).unbind().click(function (e) {
								console.log(".rowEditDataKh" + dir);
								closePopup("DIR_" + dir + "_Khachhang", e);
								
								var makh = $(this).find('td').eq(1).html();
								var tenkh = $(this).find('td').eq(2).html();
								var tenkh2 = $(this).find('td').eq(3).html();
								var diachi = $(this).find('td').eq(4).html();
								var masothue = $(this).find('td').eq(5).html();
								var nguoilh = $(this).find('td').eq(6).html();
								var dienthoai = $(this).find('td').eq(7).html();
								var email = $(this).find('td').eq(8).html();
								
								$('#inpMakh_' + text).val(makh);
								$('#inpMsthue_' + text).val(masothue);
								$('#inpSdt_' + text).val(dienthoai);
								$('#inpEmail_' + text).val(email);
								$('#inpNguoilh_' + text).val(nguoilh);
								$('#inpTenkh_' + text).val(tenkh);
								$('#inpTenqt_' + text).val(tenkh2);
								$('#inpDiachi_' + text).val(diachi);
								//$('#inpEmail_' + text).prop('title', tenkho);
								//console.log(makho + ", " + removeVietnameseTones(tenkho) + ", " + maqg + ", " + tenqg);
							});	
						}

						var pagingRows = 6;
						var paginationOptions = {
							innerWindow: 1,
							left: 0,
							right: 0
						};
						var options = {
							valueNames: ["sortID", "sortCode", "sortName1", "sortName2", "sortAddress"],
							page: pagingRows,
							plugins: [ListPagination(paginationOptions)]
						};
						var tableList = new List("tableID_FCL", options);
						$(".jTablePageNext").on("click", function () {
							var list = $(".pagination").find("li");
							$.each(list, function (position, element) {
								if ($(element).is(".active")) {
									$(list[position + 1]).trigger("click");
								}
							});
						});
						$(".jTablePagePrev").on("click", function () {
							var list = $(".pagination").find("li");
							$.each(list, function (position, element) {
								if ($(element).is(".active")) {
									$(list[position - 1]).trigger("click");
								}
							});
						});	
						*/
					},
					error: function (e) {
					// loi o day
						console.log(e);
					}
				}).done(function() {
					setTimeout(function(){
						$("#overlay-Baogia" + dir).fadeOut(300);
					},500);	
				});
			};
		};			
		
		
		/* Lazy Loading
		function dmkh(dir, text) {
			var m = new Memvars();	
			var p = window.location.href.toString();
			p = p.substring(0, p.indexOf("Main/")) + 'AppService/EService.asmx/' + "GetData";//GetValue			
			var controller = 'dmkh';
			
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
					var testArray = msg.d;
					
					var positionInArray = 0;
					var loadCount = 20;
					var $list = $("#TABLE_" + dir + "_Khachhang1");

					function loadItems() {
						for (var i = positionInArray; i < positionInArray + loadCount; i++) {
							if (i >= testArray.length) {
								$('#div').off("scroll.loadEvent");
								break;
							}
							buildItem(testArray[i]);
						}
						positionInArray += loadCount;
					}

					function buildItem(item) {
						var item = '<tr class="rowEditDataKh'+dir+'" onclick="var s = this.parentNode.querySelector(`tr.selected`); s && s.classList.remove(`selected`); this.classList.add(`selected`);">' +								
										'<td class="txt-center" style="position: relative; z-index: 1;"></td>' + //0
										'<td class="ma_kh txt-left" style="" tabindex="2">'+item.ma_kh+'</td>' + //1
										'<td class="grid-cell ten_kh C canfocus txt-left" style="" tabindex="3">'+item.ten_kh+'</td>' + //2
										'<td class="grid-cell ten_kh2 C canfocus txt-left" style="" tabindex="4">'+item.ten_kh2+'</td>' + //3
										'<td class="grid-cell dia_chi C canfocus txt-left" style="" tabindex="5">'+item.dia_chi+'</td>' + //4	
										'<td class="grid-cell ma_so_thue C canfocus txt-left" style="display: none;" tabindex="6">'+item.ma_so_thue+'</td>' + //5	
										'<td class="grid-cell nguoi_lh C canfocus txt-left" style="display: none;" tabindex="7">'+item.nguoi_lh+'</td>' + //6
										'<td class="grid-cell dien_thoai C canfocus txt-left" style="display: none;" tabindex="8">'+item.dien_thoai+'</td>' + //7
										'<td class="grid-cell email C canfocus txt-left" style="display: none;" tabindex="9">'+item.e_mail+'</td>' + //8
									'</tr>';
						$list.append(item);
						
						$(".rowEditDataKh" + dir).click(function (e) {
							console.log(".rowEditDataKh" + dir);
							closePopup("DIR_" + dir + "_Khachhang", e);
							
							var makh = $(this).find('td').eq(1).html();
							var tenkh = $(this).find('td').eq(2).html();
							var tenkh2 = $(this).find('td').eq(3).html();
							var diachi = $(this).find('td').eq(4).html();
							var masothue = $(this).find('td').eq(5).html();
							var nguoilh = $(this).find('td').eq(6).html();
							var dienthoai = $(this).find('td').eq(7).html();
							var email = $(this).find('td').eq(8).html();
							
							$('#inpMakh_' + text).val(makh);
							$('#inpMsthue_' + text).val(masothue);
							$('#inpSdt_' + text).val(dienthoai);
							$('#inpEmail_' + text).val(email);
							$('#inpNguoilh_' + text).val(nguoilh);
							$('#inpTenkh_' + text).val(tenkh);
							$('#inpTenqt_' + text).val(tenkh2);
							$('#inpDiachi_' + text).val(diachi);
							//$('#inpEmail_' + text).prop('title', tenkho);
							//console.log(makho + ", " + removeVietnameseTones(tenkho) + ", " + maqg + ", " + tenqg);
						});	
					}

					function populateByScroll() {
						var scrollTop = $('#div').scrollTop() + $('#div').height();
						var listBottom = $list.offset().top + $list.outerHeight(true);
						if (scrollTop >= listBottom) loadItems();
					}

					loadItems();
					$('#div').on("scroll.loadEvent", populateByScroll);
					
				},
				error: function (e) {
				// loi o day
					console.log(e);
				}
			});			 
		};		
		*/


		function dmcang(id1, name, text1, text2) {
			var m = new Memvars();	
			var p = window.location.href.toString();
			p = p.substring(0, p.indexOf("Main/")) + 'AppService/EService.asmx/' + "GetData";//GetValue			
			var controller = 'KHO3';


			if (($("#" + id1).children().length == 0)) {
				$(".overlay-multi-tabs").fadeIn(300);
			};						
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
					var row = "";
					var i = 1;
					for (let item of msg.d) {
						/*Table row*/
						
						row += '<tr class="rowEditDataCang'+name+'" onclick="var s = this.parentNode.querySelector(`tr.selected`); s && s.classList.remove(`selected`); this.classList.add(`selected`);">' +								
							'<td class="txt-center" style="position: relative; z-index: 1;">'+i+'</td>' + //0
							'<td class="ma_kho txt-left" style="" tabindex="2">'+item.ma_kho+'</td>' + //1
							'<td class="grid-cell ten_kho C canfocus txt-left" style="" tabindex="3">'+item.ten_kho+'</td>' + //2
							'<td class="grid-cell ten_qg C canfocus txt-left" style="" tabindex="4">'+item.ten_qg+'</td>' + //3
							'<td class="grid-cell ma_qg C canfocus txt-left" style="display: none;" tabindex="5">'+item.ma_qg+'</td>' + //4							
						'</tr>';
						i++;
						/*
						row += 	"<tr>" +
									"<td class='txt-left' style='position: relative; z-index: 1;'>" +
										"<input type='checkbox' class='immer' data-id='" + item.ten_kho + "' onclick='selectOnlyThis(this)' name='myCheckbox' value='" + item.ma_kho + "' />" + 
									"</td>" +
									"<td class='grid-cell N txt-left canfocus' style='' tabstop='0' tabindex='2'>" + 
										"<label for='option_" + item.ma_kho + "'>"+ item.ma_kho + "</label>" +
									"</td>" +
									"<td class='grid-cell N txt-left canfocus' style='' tabstop='0' tabindex='3'>" + 
										"<label title='" + item.ten_kho + "' for='option_" + item.ten_kho + "'>"+ item.ten_kho + "</label>" +
									"</td>" +
									"<td class='grid-cell N txt-left canfocus' style='' tabstop='0' tabindex='3'>" + 
										"<label title='" + item.ten_qg + "' for='option_" + item.ma_qg + "'>"+ item.ten_qg + "</label>" +
									"</td>" +
								"</tr>";
						*/
					}
					if (($("#" + id1).children().length == 0)) {
						setDscang(id1, row);
					};	
					
					$(".rowEditDataCang" + name).click(function (e) {
						closePopup('DIR_' + name, e);
						var makho = $(this).find('td').eq(1).html();
						var tenkho = $(this).find('td').eq(2).html();
						var maqg = $(this).find('td').eq(3).html();
						var tenqg = $(this).find('td').eq(4).html();
						
						$('#' + text1).val(makho);
						$('#' + text2).val(tenkho);
						$('#' + text2).prop('title', tenkho);
						console.log(makho + ", " + removeVietnameseTones(tenkho) + ", " + maqg + ", " + tenqg);
					});	
				},
				error: function (e) {
					// loi o day
					console.log(e);
				},				
			}).done(function() {
				setTimeout(function(){
					$(".overlay-multi-tabs").fadeOut(300);
				},500);
			});	
		}
		
		
		function setDscang(id, arr) {
			// get the current table body html as a string, and append the new row
			var html = document.getElementById(id).innerHTML + arr;
			// set the table body to the new html code
			document.getElementById(id).innerHTML = html;			
		}
		
		
		const dragging = ($id) => {
			const $mover = document.getElementById($id);
			const $grabzone = $mover.querySelector(".grab-zone");
			const $grabbot = $mover.querySelector(".grab-bot");

			let dragStartX = 0;
			let dragStartY = 0;

			$grabzone.onmousedown = (event) => {
				$mover.draggable = true;
				$mover.classList.add("dragging");
			};
			$grabbot.onmousedown = (event) => {
				$mover.draggable = true;
				$mover.classList.add("dragging");
			};
			$mover.ondragstart = (event) => {
				dragStartX = event.clientX;
				dragStartY = event.clientY;
			};
			$mover.ondragend = (event) => {
				if (event.target.id !== $mover.id) {
					event.preventDefault();
					return false;
				}
				$mover.style.left = $mover.offsetLeft - (dragStartX - event.clientX) + "px";
				$mover.style.top = $mover.offsetTop - (dragStartY - event.clientY) + "px";

				$mover.draggable = false;
				$mover.classList.remove("dragging");
			};
		};
		
		
		function draggerDiv(id) {
			$('#' + id).bind('click', function(){
				if($(this).data('dragging')) return;
				//$(this).toggleClass('orange');
			});

			$('#' + id).draggable({
				start: function(event, ui){
					$(this).data('dragging', true);
				},
				stop: function(event, ui){
					setTimeout(function(){
						$(event.target).data('dragging', false);
					}, 1);
				}
			});
		};
	
		
		function numberWithCommas(x) {
			var parts = x.toString().split(".");
			parts[0] = parts[0].replace(/\B(?=(\d{3})+(?!\d))/g, ",");
			return parts.join(".");
		}
		
		
		const $formFCL = document.getElementById("form_FCL");
		const $formLCL = document.getElementById("form_LCL");
		const $formAIR = document.getElementById("form_AIR");
		const $formTRUCK = document.getElementById("form_TRUCK");
		$formFCL.onsubmit = (e) => e.preventDefault();
		$formLCL.onsubmit = (e) => e.preventDefault();
		$formAIR.onsubmit = (e) => e.preventDefault();
		$formTRUCK.onsubmit = (e) => e.preventDefault();
		const $formFCL1 = document.getElementById("form_FCL1");
		const $formBaogiaFCL = document.getElementById("form_BaogiaFCL1");
		const $formTRUCK1 = document.getElementById("form_TRUCK1");
		const $formBaogiaTRUCK = document.getElementById("form_BaogiaTRUCK1");
		const $formLCL1 = document.getElementById("form_LCL1");
		const $formBaogiaLCL = document.getElementById("form_BaogiaLCL1");
		const $formAIR1 = document.getElementById("form_AIR1");
		const $formBaogiaAIR = document.getElementById("form_BaogiaAIR1");
		$formFCL1.onsubmit = (e) => e.preventDefault();
		$formBaogiaFCL.onsubmit = (e) => e.preventDefault();		
		$formTRUCK1.onsubmit = (e) => e.preventDefault();
		$formBaogiaTRUCK.onsubmit = (e) => e.preventDefault();	
		$formLCL1.onsubmit = (e) => e.preventDefault();
		$formBaogiaLCL.onsubmit = (e) => e.preventDefault();
		$formAIR1.onsubmit = (e) => e.preventDefault();
		$formBaogiaAIR.onsubmit = (e) => e.preventDefault();
	</script>
	
	
	<script>
		$(document).ready(function () {
		
			$('.client-single').on('click', function (event) {
				event.preventDefault();

				var active = $(this).hasClass('active');

				var parent = $(this).parents('.testi-wrap');

				if (!active) {
					var activeBlock = parent.find('.client-single.active');

					var currentPos = $(this).attr('data-position');

					var newPos = activeBlock.attr('data-position');

					activeBlock.removeClass('active').removeClass(newPos).addClass('inactive').addClass(currentPos);
					activeBlock.attr('data-position', currentPos);

					$(this).addClass('active').removeClass('inactive').removeClass(currentPos).addClass(newPos);
					$(this).attr('data-position', newPos);

				}
			});
		}(jQuery));


		function getTax(o, name) {
			//var p = document._dir;
			var m = new Memvars();	
			var p = window.location.href.toString();
			
			
			var tax = ($('#inpMsthue_' + name).val()).trim();
			//console.log(tax);

		  
			$.invoke('GetTax', { taxCode: tax }, this, 30000, function (result) {
				if (result) {
					var obj = JSON.parse(result);
					if (Object.keys(obj).length === 0 && obj.constructor === Object) {
						//console.log(obj);
						$('#inpTenkh_' + name).val(obj.Name);
						$('#inpTenkh_' + name).prop('title', obj.Name);
						$('#inpTenqt_' + name).val(obj.Other);
						$('#inpTenqt_' + name).prop('title', obj.Other);
						$('#inpDiachi_' + name).val(obj.Address);
						$('#inpDiachi_' + name).prop('title', obj.Address);
						$('#inpNguoilh_' + name).val(obj.Contact);
						$('#inpNguoilh_' + name).prop('title', obj.Contact);
						$('#inpSdt_' + name).val(obj.Telephone);
						showText('.msg-toast', 'Mã số thuế <span class="Highlight">không tồn tại</span>&nbsp; hãy nhập lại.');
						function showText(id, text) {
							$(id).html(text);
							$(id).show();
							setTimeout(function(){
								$(id).fadeOut(); 
							}, 5000);
						}
					} else {
						//console.log(obj);
						$('#inpTenkh_' + name).val(obj.Name);
						$('#inpTenkh_' + name).prop('title', obj.Name);
						$('#inpTenqt_' + name).val(obj.Other);
						$('#inpTenqt_' + name).prop('title', obj.Other);
						$('#inpDiachi_' + name).val(obj.Address);
						$('#inpDiachi_' + name).prop('title', obj.Address);
						$('#inpNguoilh_' + name).val(obj.Contact);
						$('#inpNguoilh_' + name).prop('title', obj.Contact);
						var num = obj.Telephone; 
						if (num.length > 0) {
							$('#inpSdt_' + name).val('(' + num.substring(0,3) + ') ' + num.substring(3,6) + ' ' + num.substring(6,10));
						} else {
							$('#inpSdt_' + name).val("");
						}
					}
				}
			}, function (event) {} );
		}
		
		
		const slides = document.querySelectorAll(".slide2");
		for (const slide of slides) {
			slide.addEventListener("click", () => {
				removeActiveClass();
				slide.classList.add("active");
			});
		}


		function removeActiveClass() {
			slides.forEach((slide2) => {
				slide2.classList.remove("active");
			});
		}
		
		
		var checkFCL = 0;//"NK";
		var checkLCL = 0;//"NK";
		var checkAIR = 0;//"NK";
		var checkTRUCK = 0;//"NK";
		function onChangeChecked(id) {
			if (id == "tabs-home3") {
				if ($('input[name=radioNameFCL]:checked', '#' + id).filter(":checked"))
				{
					//console.log($('input[name=radioName]:checked', '#' + id).val());
					var checkFCL = $('input[name=radioNameFCL]:checked', '#' + id).val();
					console.log(checkFCL);
				} else {
					checkFCL == "NK";
					console.log(checkFCL);
				}
			} else if (id == "tabs-profile3") { 
				if ($('input[name=radioNameLCL]:checked', '#' + id).filter(":checked"))
				{
					//console.log($('input[name=radioName]:checked', '#' + id).val());
					var checkLCL = $('input[name=radioNameLCL]:checked', '#' + id).val();
					console.log(checkLCL);
				} else {
					checkLCL == "NK";
					console.log(checkLCL);
				}
			} else if (id == "tabs-messages3") {
				if ($('input[name=radioNameAIR]:checked', '#' + id).filter(":checked"))
				{
					//console.log($('input[name=radioName]:checked', '#' + id).val());
					var checkAIR = $('input[name=radioNameAIR]:checked', '#' + id).val();
					console.log(checkAIR);
				} else {
					checkAIR == "NK";
					console.log(checkAIR);
				}
			}
			else {
				if ($('input[name=radioNameTRUCK]:checked', '#' + id).filter(":checked"))
				{
					//console.log($('input[name=radioName]:checked', '#' + id).val());
					var checkTRUCK = $('input[name=radioNameTRUCK]:checked', '#' + id).val();
					console.log(checkTRUCK);
				} else {
					checkTRUCK == "NK";
					console.log(checkTRUCK);
				}
			}
		}
		
		
		function formatDate(date) {
			var d = new Date(date),
				month = '' + (d.getMonth() + 1),
				day = '' + d.getDate(),
				year = d.getFullYear();

			if (month.length < 2) 
				month = '0' + month;
			if (day.length < 2) 
				day = '0' + day;

			return [month, day, year].join('/');
		}
		
		
		function formatPhone(id) {
			document.getElementById(id).addEventListener('input', function (e) {
				var x = e.target.value.replace(/\D/g, '').match(/(\d{0,3})(\d{0,3})(\d{0,4})/);
				e.target.value = !x[2] ? x[1] : '(' + x[1] + ') ' + x[2] + (x[3] ? '-' + x[3] : '');
			});
		}
		
		
		//You may use vanilla JS, I just chose jquery


		function showPopup(id, idresize, e) {
			e.preventDefault();
			$('#' + id).addClass('opened');
			$("body").css({"overflow":"auto"});
			dragging(idresize);
		}
		
		
		function closePopup(id, e) {
			if (e != "") {
				e.preventDefault();
			}

			$('#' + id).removeClass('opened');
			$("body").css({
				"width": "100%",
				"max-width": "100%",
				"display": "block",
				"padding": "0",
				"margin": "0",
				"overflow-x": "hidden !important",
				"overflow": "auto"
			});
		}
		
		
		function validateFormCang(name, text, text2, id, e) {
			e.preventDefault();
			var selectedOptions = document.forms[name];
			var txt = "";
			var i;
			var num = selectedOptions.length;
			
			for (i = 0; i < selectedOptions.length - 128; i++) {
				if (selectedOptions[i].checked) {
					txt = txt + selectedOptions[i].value;
				}
			}
			
			var txt2 = $('.immer').map(function() {
				if (this.checked) {
					return $(this).data('id');
				}
			}).get();

					
			$('#' + text).val(txt);
			$('#' + text2).val(txt2);
			closePopup(id, e);
		}
		
		
		///////////////////////Continue////////////////////////
		function validateFormCong(name, text, id, e, content) {
			e.preventDefault();
			var selectedOptions = document.forms[name];
			var txt = "";
			var i;
			var num = selectedOptions.length;
			const items = document.querySelectorAll('#' + content + '.container option');
			//console.log(items);
			/*
			for (let i = 0; i < items.length; i++) {
				items[i].className = '';
			}
			*/
			for (i = 0; i < selectedOptions.length; i++) {
				
				if (selectedOptions[i].checked) {
					$(items[i-4]).addClass('selected');
					if (i != num - 1) {
						txt = txt + selectedOptions[i].value + ",";						
					}
					else {
						txt = txt + selectedOptions[i].value;
					}
				}
				else 
				{
					$(items[i-4]).removeClass('selected');
				}
			}
			//$('#' + text).val(txt.substring(0, txt.length - 1));
			if (txt.length <= 50)
			{
				var resultStr = txt.substring(0, txt.length - 1);
				$('#' + text).html(resultStr);
				$('#' + text).prop('title', resultStr);
			}
			else 
			{
				var resultStr = txt.substring(0, txt.length - 1);
				$('#' + text).html(resultStr.substring(0, 50) + "...");
				$('#' + text).prop('title', resultStr);
			}
			//console.log($('#' + text).attr('title'));
			closePopup(id, e);
			return false;
		}
		
		
		function selectOnlyThis(id){
			var myCheckbox = document.getElementsByName("myCheckbox");
			Array.prototype.forEach.call(myCheckbox,function(el){
				el.checked = false;
			});
			id.checked = true;
		}
		
		
		function searchTable(search, table) {
			var value = removeVietnameseTones($(search).val().toLowerCase());
			console.log(value);
			$("#" + table + " tr").filter(function() {
				$(this).toggle(removeVietnameseTones($(this).text().toLowerCase()).indexOf(value) > -1)
			});
		}
		
		
		function setDatetime(id) {
			var slides = document.getElementsByClassName(id);
			for (var i = 0; i < slides.length; i++) {
				//console.log(slides.item(i).id);
				$('#' + slides.item(i).id).datepicker({ 
					autoclose: true, 
					todayHighlight: true,
					format: 'dd/mm/yyyy'
				}).datepicker('update', new Date());
			}		
		};
		
		
		function setDatetimeFocus(icon, focus) {
			$('#' + icon).click(function() {
				$("#" + focus).focus();
			});	
		};
		
		
		// Created by @conmarap.

		Array.prototype.search = function(elem) {
			for(var i = 0; i < this.length; i++) {
				if(this[i] == elem) return i;
			}
			
			return -1;
		};


		var Multiselect = function(selector) {
			if(!$(selector)) {
				console.error("ERROR: Element %s does not exist.", selector);
				return;
			}

			this.selector = selector;
			this.selections = [];

			(function(that) {
				that.events();
			})(this);
		};


		Multiselect.prototype = {
			open: function(that) {
				var target = $(that).parent().attr("data-target");

				// If we are not keeping track of this one's entries, then
				// start doing so.
				if(!this.selections) {
					this.selections = [ ];
				}

				$(this.selector + ".multiselect").toggleClass("active");
			},

			close: function() {
				$(this.selector + ".multiselect").removeClass("active");
			},

			events: function() {
				var that = this;

				$(document).on("click", that.selector + ".multiselect > .title", function(e) {
					if(e.target.className.indexOf("close-icon") < 0) {
						that.open();
					}
				});

				$(document).on("click", that.selector + ".multiselect option", function(e) {
					var selection = $(this).attr("value");
					var target = $(this).parent().parent().attr("data-target");

					var io = that.selections.search(selection);

					if(io < 0) that.selections.push(selection);
					else that.selections.splice(io, 1);

					that.selectionStatus();
					that.setSelectionsString();
				});

				$(document).on("click", that.selector + ".multiselect > .title > .close-icon", function(e) {
					that.clearSelections();
				});

				$(document).click(function(e) {
					if(e.target.className.indexOf("title") < 0) {
						if(e.target.className.indexOf("text") < 0) {
							if(e.target.className.indexOf("-icon") < 0) {
								if(e.target.className.indexOf("selected") < 0 ||
								   e.target.localName != "option") {
									that.close();
								}
							}
						}
					}
				});
			},

			selectionStatus: function() {
				var obj = $(this.selector + ".multiselect");

				if(this.selections.length) obj.addClass("selection");
				else obj.removeClass("selection");
			},

			clearSelections: function() {
				this.selections = [];
				this.selectionStatus();
				this.setSelectionsString();
			},

			getSelections: function() {
				return this.selections;
			},

			setSelectionsString: function() {
				var selects = this.getSelectionsString().split(", ");
				$(this.selector + ".multiselect > .title").attr("title", selects);
				$('#content-cong').attr("title", selects);
				$('#content-cong2').attr("title", selects);

				var opts = $(this.selector + ".multiselect option");

				if(selects.length > 6) {
					var _selects = this.getSelectionsString().split(", ");
					_selects = _selects.splice(0, 6);
					$(this.selector + ".multiselect > .title > .text")
						.text(_selects + " [...]");
				}
				else {
					$(this.selector + ".multiselect > .title > .text")
						.text(selects);
				}
			
				const items = document.querySelectorAll('#TABLE_FCL_Cong1 tr td input');
				const items2 = document.querySelectorAll('#TABLE_TRUCK_Cong1 tr td input');
				for(var i = 0; i < opts.length; i++) {
					$(opts[i]).removeClass("selected");					
					$(items[i]).prop('checked', false);
					$(items2[i]).prop('checked', false);
				}

				for(var j = 0; j < selects.length; j++) {
					var select = selects[j];
					//console.log(items);
					const items = document.querySelectorAll('#TABLE_FCL_Cong1 tr td input');
					const items2 = document.querySelectorAll('#TABLE_TRUCK_Cong1 tr td input');
					for(var i = 0; i < opts.length; i++) {
						if($(opts[i]).attr("value") == select) {
							$(opts[i]).addClass("selected");
							//$(items[i]).checked;	
							$(items[i]).prop('checked', true);
							$(items2[i]).prop('checked', true);
							//$('#' + text).prop('title', resultStr);
							//console.log(items[i]);							
							break;
						}
					}
				}
			},

			getSelectionsString: function() {
				if(this.selections.length > 0)
					return this.selections.join(", ");
				else return "";
			},

			setSelections: function(arr) {
				if(!arr[0]) {
					error("ERROR: This does not look like an array.");
					return;
				}

				this.selections = arr;
				this.selectionStatus();
				this.setSelectionsString();
			},
		};


		$(document).ready(function() {
			var multi = new Multiselect("#countries");
			var multi2 = new Multiselect("#countries2");
			$("#content-cong").on('DOMSubtreeModified',function(){
				// text change handler
				//console.log($("#content-cong").text());
				if ($("#content-cong").length > 0)
				{
					document.getElementById("checkContainer").style.display = "none";
				} else {
					document.getElementById("checkContainer").style.display = "block";
				}
			});
			$("#content-cong2").on('DOMSubtreeModified',function(){
				// text change handler
				//console.log($("#content-cong").text());
				if ($("#content-cong2").length > 0)
				{
					document.getElementById("checkContainer2").style.display = "none";
				} else {
					document.getElementById("checkContainer2").style.display = "block";
				}
			});
		});


		function removeVietnameseTones(str) {
			str = str.replace(/à|á|ạ|ả|ã|â|ầ|ấ|ậ|ẩ|ẫ|ă|ằ|ắ|ặ|ẳ|ẵ/g,"a"); 
			str = str.replace(/è|é|ẹ|ẻ|ẽ|ê|ề|ế|ệ|ể|ễ/g,"e"); 
			str = str.replace(/ì|í|ị|ỉ|ĩ/g,"i"); 
			str = str.replace(/ò|ó|ọ|ỏ|õ|ô|ồ|ố|ộ|ổ|ỗ|ơ|ờ|ớ|ợ|ở|ỡ/g,"o"); 
			str = str.replace(/ù|ú|ụ|ủ|ũ|ư|ừ|ứ|ự|ử|ữ/g,"u"); 
			str = str.replace(/ỳ|ý|ỵ|ỷ|ỹ/g,"y"); 
			str = str.replace(/đ/g,"d");
			str = str.replace(/À|Á|Ạ|Ả|Ã|Â|Ầ|Ấ|Ậ|Ẩ|Ẫ|Ă|Ằ|Ắ|Ặ|Ẳ|Ẵ/g, "A");
			str = str.replace(/È|É|Ẹ|Ẻ|Ẽ|Ê|Ề|Ế|Ệ|Ể|Ễ/g, "E");
			str = str.replace(/Ì|Í|Ị|Ỉ|Ĩ/g, "I");
			str = str.replace(/Ò|Ó|Ọ|Ỏ|Õ|Ô|Ồ|Ố|Ộ|Ổ|Ỗ|Ơ|Ờ|Ớ|Ợ|Ở|Ỡ/g, "O");
			str = str.replace(/Ù|Ú|Ụ|Ủ|Ũ|Ư|Ừ|Ứ|Ự|Ử|Ữ/g, "U");
			str = str.replace(/Ỳ|Ý|Ỵ|Ỷ|Ỹ/g, "Y");
			str = str.replace(/Đ/g, "D");
			// Some system encode vietnamese combining accent as individual utf-8 characters
			// Một vài bộ encode coi các dấu mũ, dấu chữ như một kí tự riêng biệt nên thêm hai dòng này
			str = str.replace(/\u0300|\u0301|\u0303|\u0309|\u0323/g, ""); // ̀ ́ ̃ ̉ ̣  huyền, sắc, ngã, hỏi, nặng
			str = str.replace(/\u02C6|\u0306|\u031B/g, ""); // ˆ ̆ ̛  Â, Ê, Ă, Ơ, Ư
			// Remove extra spaces
			// Bỏ các khoảng trắng liền nhau
			str = str.replace(/ + /g," ");
			str = str.trim();
			// Remove punctuations
			// Bỏ dấu câu, kí tự đặc biệt
			str = str.replace(/!|@|%|\^|\*|\(|\)|\+|\=|\<|\>|\?|\/|,|\.|\:|\;|\'|\"|\&|\#|\[|\]|~|\$|_|`|-|{|}|\||\\/g," ");
			return str;
		}
		

		//$('#TABLE_FCL_Cong0').dataTable();
		//Select row table
		$('#TABLE_FCL_Cong0').on('click', 'tr', function() {
		  var $row = $(this),
			isSelected = $row.hasClass('selected')
		  $row.toggleClass('selected')
			.find(':checkbox').prop('checked', !isSelected);
		});
		
	
		// Problem : Checkbox !== select row
		$("#selectAll, #unselectAll").on("click", function() {
		  var selectAll = this.id === 'selectAll';
		  $("#TABLE_FCL_Cong0 tr :checkbox").prop('checked', selectAll);
		});
		
		/*
		$("#selectAll, #unselectAll").on("click", function() {
		  var selectAll = this.id === 'selectAll';
		  $("#TABLE_FCL_Cong0 tr :checkbox").prop('checked', selectAll);
		});
		*/
		
		function colCheckBox() {
			const colCheckboxes = document.querySelectorAll(".col-checkbox");

			colCheckboxes.forEach((element) => {
				// Set checked by Default
				element.checked = true;
				element.addEventListener("change", (event) => {
					const checked = event.target.checked;
					const colName = element.getAttribute("data-col");

					hideShowTableCol(colName, checked);
				});
			});

			function hideShowTableCol(colName, checked) {
				const cells = document.querySelectorAll(`.${colName}`);
				cells.forEach((cell) => {
					cell.style.display = checked ? "table-cell" : "none";
				});
			}				
		}


		function showDiv(lblId, ipId, element) {
			document.getElementById(lblId).style.display = element.value == "KC" ? 'block' : 'none';
			document.getElementById(ipId).style.display = element.value == "KC" ? 'block' : 'none';
		}		
		
		
		function myGeeks() {
            var x = document.getElementById("lbl_tab9");
              
            if (x.innerHTML === "Search Quote") {
                x.innerHTML = "Hide";
            } else {
                x.innerHTML = "Search Quote";
            }
        }	
	</script>
</asp:Content>