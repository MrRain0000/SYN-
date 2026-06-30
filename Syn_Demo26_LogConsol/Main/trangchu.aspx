<%@ Page Title="" Language="vb" AutoEventWireup="false" MasterPageFile="~/Main/Master.Master" Inherits="ISWIFT.Sys.Web.APage" %>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentHeader" runat="server">
    
  
   
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentBody" runat="server">
 

 <div id="pageOverlay" ></div>
	<div class="site-blocks-cover overlay" style="background-image: url(../Js/Schema/images/vn1.jpg); height: 100%; display: block;" data-aos="fade" data-stellar-background-ratio="0.5">
		
		<div class="container">
			<div class="row align-items-center justify-content-center text-center" style="height: 100%;">

				<div class="col-md-12" data-aos="fade-up" data-aos-delay="400" style="margin: 100px 0;">
					<h1 style="color:#d78430 !important" class="text-white font-weight-light mb-5 text-uppercase font-weight-bold">Logistics Solutions Demo</h1>
						<div class="tabs-wrapper">
							<ul class="nav-tabs">
								<li class="nav-item tab is-active flaticon-sea-ship-with-containers "data-role="tab" data-target="#tabs-home3">
									Quote FCL
								</li>

								<li class="nav-item tab  " data-role="tab" data-target="#tabs-profile3">
								<label class="icon-ship"></label>	Quote LCL
								</li>

								<li class="nav-item tab " data-role="tab" data-target="#tabs-messages3">
								<label class="icon-plane"></label>	Quote AIR
								</li>
							</ul>

							<div class="tab-content">
								<div class="tab-panel is-active" id="tabs-home3">
									<form method="post">
										<div class="form-group text-primary" style="text-align:left"> 
											<label class="icon-ship"></label>&nbsp;&nbsp;<label for="from">Port of Departure</label>
											<input type="text" class="form-control btn-block" id="fq_fromFCL" name="fq_fromFCL" placeholder="Từ" />
										</div>
										<div class="form-group text-primary" style="text-align:left;">
											<label class="icon-anchor"></label>&nbsp;&nbsp;<label for="to">Destination Port</label>
											<input type="text" class="form-control btn-block" id="fq_toFCL" name="fq_toFCL" placeholder="Đến" />
										</div>
										<div class="form-group text-primary" style="text-align:left">
											<label class="flaticon-frontal-truck"></label>&nbsp;
											<label for="to">Container List</label></br>
											<div id="output"></div>
											<form method="get">
												<select data-placeholder=" " name="tags[]" multiple class="form-control chosen-select" id="multi-cong">
												 
												</select>
												<!-- <input class="btn btn-primary text-white "style="line-height:" type="submit"> -->
											</form>
										</div>
										 
										<div class="form-group col-12 d-inline-flex" style="padding-left: 0; padding-right: 0;">
											<div class="form-control-wrap col-6 text-primary" style="padding-left: 0; text-align: left; width: 30%;">
												<label class="icon-date_range"></label>&nbsp;&nbsp;<label for="timedi" style="font-family: 'Roboto', arial, sans-serif; font-weight: 300;">Date From </label>
												<input type="text" id="cf-FromFCL" placeholder="MM/dd/yyyy" class="form-control datepicker px-3">
											</div>
											<div class="form-control-wrap col-6 text-primary" style="padding-right: 0; text-align: left; width: 30%;">
												<label class="icon-calendar-check-o"></label>&nbsp;&nbsp;<label for="timeden" style="font-family: 'Roboto', arial, sans-serif; font-weight: 300;">Date To </label>
												<input type="text" id="cf-ToFCL" placeholder="MM/dd/yyyy" class="form-control datepicker px-3">
											</div>
										</div>
										
										<div class="form-group col-12 d-inline-flex" style="padding-left: 0; padding-right: 0;">
											<div class="form-control-wrap col-2 text-primary" style="padding-left: 0;"> 
												<label class="icon-download"></label>&nbsp;&nbsp;<label> Import </label>
											</div>
											<div class="form-control-wrap col-1-5 text-primary" style="padding-right: 0;">
												<label class="switch">
													<input type="checkbox" name="switchFCL">
													<span class="slider round"></span>
												</label>										
											</div>
											<div class="form-control-wrap col-2 text-primary " style="padding-right: 0;">
												<label class="icon-public"></label>&nbsp;&nbsp;<label> Export </label>
											</div>
										</div>
							   
										<div class="form-group">
											<input type="submit" class="btn btn-primary text-white py-2 px-4 btn-block" style="margin-right: auto; margin-left: auto;" id="btnSchemaFCL" value="Thực hiện" />
										</div>
										
										
										<div class="form-group">
											<div class="table-responsive">
											  <table class="table_FCL table table-condensed table-striped fixed_header" id="table_FCL">
												
											  </table>
											</div>
										</div>

									</form>
								</div>
								
								<div class="tab-panel" id="tabs-profile3">

									<form method="post">
										<div class="form-group text-primary" style="text-align:left">
											<label class="flaticon-barn"></label>&nbsp;&nbsp;<label for="from">Port of Departure</label>
											<input type="text" class="form-control btn-block" id="fq_fromLCL" name="fq_fromLCL" placeholder="Từ" />
										</div>
										<div class="form-group text-primary" style="text-align:left">
											<label class="flaticon-car"></label>&nbsp;&nbsp;<label for="to"> Destination Port</label>
											<input type="text" class="form-control btn-block" id="fq_toLCL" name="fq_toLCL" placeholder="Đến" />
										</div>
										
										

										<div class="form-group col-12 d-inline-flex" style="padding-left: 0; padding-right: 0;">
											<div class="form-control-wrap col-6 text-primary  flaticon-car" style="text-align:left; padding-left: 0;">					
												<label for="to">Weight</label>		</br>
												<input type="number" class="form-control btn-block" id="fq_weightLCL" name="fq_weightLCL" placeholder="0" />
												
											</div>
											<div class="form-control-wrap col-6 text-primary  flaticon-car" style="text-align:left; padding-right: 0;">					
												<label for="to">Total blocks</label>		</br>
												<input type="number" class="form-control btn-block" id="fq_volumeLCL" name="fq_volumeLCL" placeholder="0" />
												
											</div>
										</div>


										<div class="form-group col-12 d-inline-flex" style="padding-left: 0; padding-right: 0;">
											<div class="form-control-wrap col-6 text-primary" style="padding-left: 0; text-align: left; width: 30%;">
												<label class="icon-date_range"></label>&nbsp;&nbsp;<label for="timedi" style="font-family: 'Roboto', arial, sans-serif; font-weight: 300;">Date From </label>
												<input type="text" id="cf-FromLCL" placeholder="MM/dd/yyyy" class="form-control datepicker px-3">
											</div>
											<div class="form-control-wrap col-6 text-primary" style="padding-right: 0; text-align: left; width: 30%;">
												<label class="icon-calendar-check-o"></label>&nbsp;&nbsp;<label for="timeden" style="font-family: 'Roboto', arial, sans-serif; font-weight: 300;">Date To </label>
												<input type="text" id="cf-ToLCL" placeholder="MM/dd/yyyy" class="form-control datepicker px-3">
											</div>
										</div>
										
										<div class="form-group col-12 d-inline-flex" style="padding-left: 0; padding-right: 0;">
											<div class="form-control-wrap col-2 text-primary" style="padding-left: 0;"> 
												<label class="icon-download"></label>&nbsp;&nbsp;<label> Import </label>
											</div>
											<div class="form-control-wrap col-1-5 text-primary" style="padding-right: 0;">
												<label class="switch">
													<input type="checkbox" name="switchLCL">
													<span class="slider round"></span>
												</label>										
											</div>
											<div class="form-control-wrap col-2 text-primary " style="padding-right: 0;">
												<label class="icon-public"></label>&nbsp;&nbsp;<label> Export </label>
											</div>
										</div>

							   
										<div class="form-group">
											<input type="submit" class="btn btn-primary text-white py-2 px-4 btn-block" style="margin-right: auto; margin-left: auto;" id="btnSchemaLCL" value="Thực hiện" />
										</div>
										
										<div class="form-group">
											<div class="table-responsive">
											  <table class="table_LCL table table-condensed table-striped fixed_header" id="table_LCL">
												
											  </table>
											</div>
										</div>

									</form>
								</div>
								<div class="tab-panel" id="tabs-messages3">
									<form method="post">
										<div class="form-group text-primary" style="text-align:left">
											<label class="icon-plane"></label>&nbsp;&nbsp;<label for="from">Port of Departure</label>
											<input type="text" class="form-control btn-block" id="fq_fromAIR" name="fq_fromAIR" placeholder="Từ" />
										</div>
										<div class="form-group text-primary" style="text-align:left">
											<label class="icon-room"></label>&nbsp;&nbsp;<label for="to"> Destination Port</label>
											<input type="text" class="form-control btn-block" id="fq_toAIR" name="fq_toAIR" placeholder="Đến" />

										</div>
										<div class="form-group col-12 d-inline-flex" style="padding-left: 0; padding-right: 0;">
											<div class="form-control-wrap col-6 text-primary" style="text-align:left; padding-left: 0;">					
												<label class="icon-iso"></label>&nbsp;&nbsp;<label for="to">Weight</label></br>
												<input type="number" class="form-control btn-block" id="fq_weightAIR" name="fq_weightAIR" placeholder="0" />										
											</div>
											<div class="form-control-wrap col-6 text-primary  flaticon-car" style="text-align:left; padding-right: 0;">					
												<label for="to">Total blocks</label></br>
												<input type="number" class="form-control btn-block" id="fq_volumeAIR" name="fq_volumeAIR" placeholder="0" />
												
											</div>
										</div>

									 
										<div class="form-group col-12 d-inline-flex" style="padding-left: 0; padding-right: 0;">
											<div class="form-control-wrap col-6 text-primary" style="padding-left: 0; text-align: left; width: 30%;">
												<label class="icon-date_range"></label>&nbsp;&nbsp;<label for="timedi" style="font-family: 'Roboto', arial, sans-serif; font-weight: 300;">Date From </label>
												<input type="text" id="cf-FromAIR" placeholder="MM/dd/yyyy" class="form-control datepicker px-3">
											</div>
											<div class="form-control-wrap col-6 text-primary" style="padding-right: 0; text-align: left; width: 30%;">
												<label class="icon-calendar-check-o"></label>&nbsp;&nbsp;<label for="timeden" style="font-family: 'Roboto', arial, sans-serif; font-weight: 300;">Date To </label>
												<input type="text" id="cf-ToAIR" placeholder="MM/dd/yyyy" class="form-control datepicker px-3">
											</div>
										</div>
										
										<div class="form-group col-12 d-inline-flex" style="padding-left: 0; padding-right: 0;">
											<div class="form-control-wrap col-2 text-primary" style="padding-left: 0;"> 
												<label class="icon-download"></label>&nbsp;&nbsp;<label> Import </label>
											</div>
											<div class="form-control-wrap col-1-5 text-primary" style="padding-right: 0;">
												<label class="switch">
													<input type="checkbox" name="switchAIR">
													<span class="slider round"></span>
												</label>										
											</div>
											<div class="form-control-wrap col-2 text-primary " style="padding-right: 0;">
												<label class="icon-public"></label>&nbsp;&nbsp;<label> Export </label>
											</div>
										</div>

							   
										<div class="form-group">
											<input type="submit" class="btn btn-primary text-white py-2 px-4 btn-block" style="margin-right: auto; margin-left: auto;" id="btnSchemaAIR" value="Thực hiện" />
										</div>
										
										<div class="form-group">
											<div class="table-responsive">
											  <table class="table_AIR table table-condensed table-striped fixed_header" id="table_AIR">
												
											  </table>
											</div>
										</div>

										<!--										
										<div class="form-group gridtable">
											<table id="table_AIR" class="mdl-data-table mdl-js-data-table mdl-data-table--selectable mdl-shadow--2dp table_AIR no-footer table table-striped table-bordered" role="grid">
												<tr class="rowEditData odd" value="7930" role="row">
												  <td class="mdl-data-table__cell--non-numeric sorting_1">null</td>
												  <td >3</td>
												  <td >180</td>
												</tr>
												<tr class="rowEditData even" value="7931" role="row">
												  <td class="mdl-data-table__cell--non-numeric sorting_1">null</td>
												  <td >4</td>
												  <td >360</td>
												</tr>
												<tr class="rowEditData odd" value="7932" role="row">
												  <td class="mdl-data-table__cell--non-numeric sorting_1">null</td>
												  <td >5</td>
												  <td >540</td>
												</tr>
												<tr class="rowEditData even" value="7933" role="row">
												  <td class="mdl-data-table__cell--non-numeric sorting_1">null</td>
												  <td >6</td>
												  <td >120</td>
												</tr>
												<tr class="rowEditData odd" value="7934" role="row">
												  <td class="mdl-data-table__cell--non-numeric sorting_1">null</td>
												  <td >10</td>
												  <td >1440</td>
												</tr>
												<tr class="rowEditData even" value="7925" role="row">
												  <td class="mdl-data-table__cell--non-numeric sorting_1">Octagon</td>
												  <td >8</td>
												  <td >null</td>
												</tr>
												<tr class="rowEditData odd" value="7922" role="row">
												  <td class="mdl-data-table__cell--non-numeric sorting_1">pentagon</td>
												  <td >null</td>
												  <td >null</td>
												</tr>
												<tr class="rowEditData even" value="7926" role="row">
												  <td class="mdl-data-table__cell--non-numeric sorting_1">Pentagon</td>
												  <td >null</td>
												  <td >null</td>
												</tr>
												<tr class="rowEditData odd" value="7920" role="row">
												  <td class="mdl-data-table__cell--non-numeric sorting_1">square</td>
												  <td >4</td>
												  <td >null</td>
												</tr>
												<tr class="rowEditData even" value="7927" role="row">
												  <td class="mdl-data-table__cell--non-numeric sorting_1">Square</td>
												  <td >null</td>
												  <td >null</td>
												</tr>
												<tr class="rowEditData odd" value="7928" role="row">
												  <td class="mdl-data-table__cell--non-numeric sorting_1">Square</td>
												  <td >4</td>
												  <td >null</td>
												</tr>
												<tr class="rowEditData even" value="7921" role="row">
												  <td class="mdl-data-table__cell--non-numeric sorting_1">trapezoid</td>
												  <td >4</td>
												  <td >null</td>
												</tr>
												<tr class="rowEditData odd" value="7919" role="row">
												  <td class="mdl-data-table__cell--non-numeric sorting_1">triangle</td>
												  <td >3</td>
												  <td >null</td>
												</tr>
												<tr class="rowEditData even" value="7929" role="row">
												  <td class="mdl-data-table__cell--non-numeric sorting_1">Triangle</td>
												  <td >3</td>
												  <td >null</td>
												</tr>			
											</table>											
										</div>	
										-->										
									</form>
								</div>

							</div>

						</div>
				</div>
			</div>
		</div>
	</div>


 
	

	<div class="site-section" id="contact">
		<div class="container">
			



			<div class="row justify-content-center mb-5">
				<div class="col-md-7 text-center border-primary">
					<h2 class="mb-0 text-primary">What We Offer</h2>

					<%--<p class="color-black-opacity-5">Lorem ipsum dolor sit amet.</p>--%>
				</div>
			</div>
			<div class="row align-items-stretch">
				<div class="col-md-6 col-lg-4 mb-4 mb-lg-0">
					<div class="unit-4 d-flex">
						<div class="unit-4-icon mr-4"><span class="text-primary flaticon-frontal-truck"></span></div>
						<div>
							<h3>Logistics</h3>
						<p>Lorem ipsum dolor sit amet, consectetur adipiscing elit. Phasellus imperdiet, nulla et dictum interdum, nisi lorem egestas vitae scel<span id="dots">...</span>
						<span id="more">erisque enim ligula venenatis dolor. Maecenas nisl est, ultrices nec congue eget, auctor vitae massa. Fusce luctus vestibulum augue ut aliquet. Nunc sagittis dictum nisi, sed ullamcorper ipsum dignissim ac. In at libero sed nunc venenatis imperdiet sed ornare turpis. Donec vitae dui eget tellus gravida venenatis. Integer fringilla congue eros non fermentum. Sed dapibus pulvinar nibh tempor porta.</span></p>
<button onclick="myFunction()" id="myBtn" style="width: 100px;color: #db8400;">Read more</button>
						</div>
					</div>
				</div>
				<div class="col-md-6 col-lg-4 mb-4 mb-lg-0">
					<div class="unit-4 d-flex">
						<div class="unit-4-icon mr-4"><span class="text-primary flaticon-car"></span></div>
						<div>
							<h3>Trucking</h3>
							<p>Lorem ipsum dolor sit amet consectetur adipisicing elit. Perferendis quis molestiae vitae eligendi at<span id="dots">...</span></p>
							<p class="mb-0"><a onclick="myFunction()" id="myBtn1" >Learn More</a></p>
						 
						</div>
					</div>
				</div>
				<div class="col-md-6 col-lg-4 mb-4 mb-lg-0">
					<div class="unit-4 d-flex">
						<div class="unit-4-icon mr-4"><span class="text-primary icon-flash"></span></div>
						<div>
							<h3>NetWork System Service</h3>
							<p>Lorem ipsum dolor sit amet consectetur adipisicing elit. Perferendis quis molestiae vitae eligendi at.</p>
							<p class="mb-0"onclick="on()"><a  >Learn More</a></p>
	<div id="overlay2" onclick="off()">
  <div id="text2">NetWork System Service</div>
</div>
						</div>
					</div>
				</div>

			</div>
		</div>
	</div>


	<div class="site-section block-13">
		<!-- <div class="container"></div> -->


		<div class="owl-carousel nonloop-block-13">
			<div>
				<a href="#" class="unit-1 text-center">
					<img src="../Js/Schema/images/it.jpg" alt="Image" class="img-fluid">
					<div class="unit-1-text">
						<h3 class="unit-1-heading"> Design Website</h3>
						<p class="px-5">Web design or website design is simply the work of creating a website for an individual, company, business or organization.</p>
					 
					</div>
				</a>
			</div>

			<div>
				<a href="#" class="unit-1 text-center">
					<img src="../Js/Schema/images/net.jpg" alt="Image" class="img-fluid">
					<div class="unit-1-text">
						<h3 class="unit-1-heading">NetWork System Service</h3>
						<p class="px-5">A network operating system is an operating system designed specifically for network devices such as routers, switches or firewalls. </p>
					</div>
				</a>
			</div>

			<div>
				<a href="#" class="unit-1 text-center">
					<img src="../Js/Schema/images/img_3.jpg" alt="Image" class="img-fluid">
					<div class="unit-1-text">
						<h3 class="unit-1-heading">Logistics</h3>
						<p class="px-5">Transportation, storage and supply of goods. In non-military terms, this activity can be described as cargo storage, possibly using Chinese loanwords such as storage or transport.</p>
					</div>
				</a>
			</div>

			<div>
				<a href="#" class="unit-1 text-center">
					<img src="../Js/Schema/images/xt.jpg" alt="Image" class="img-fluid">
					<div class="unit-1-text">
						<h3 class="unit-1-heading">Trucking</h3>
						<p class="px-5">Trucking is a type of transport using land instead of using other modes of transport such as air, or sea. Goods when being transported...</p>
					</div>
				</a>
			</div>

			<div>
				<a href="#" class="unit-1 text-center">
					<img src="../Js/Schema/images/sale.jpg" alt="Image" class="img-fluid">
					<div class="unit-1-text">
						<h3 class="unit-1-heading">Sales and Warehouse</h3>
						<p class="px-5">Warehouse in logistics means warehouse or warehouse of goods. This is a real estate facility used for the storage and preservation of goods. </p>
					</div>
				</a>
			</div>


		</div>
	</div>




	<div class="site-section bg-light" id="services">
		<div class="container">
			<div class="row justify-content-center mb-5">
				<div class="col-md-7 text-center border-primary">
					<h2 class="font-weight-light text-primary">More Services</h2>
					<p class="color-black-opacity-5">We Offer The Following Services</p>
				</div>
			</div>
			<div class="row align-items-stretch">
				<div class="col-md-6 col-lg-4 mb-4 mb-lg-4">
					<div class="unit-4 d-flex">
						<div class="unit-4-icon mr-4"><span class="text-primary flaticon-frontal-truck "></span></div>
						<div>
							
							<h3>Logistics</h3>
							<p style="font-size: 14px;">Web design or website design is simply the work of creating a website for an individual, company, business or organization. There are two main methods for Web design: static Web design and dynamic Web design.</p>
					 
						</div>
					</div>
				</div>
				<div class="col-md-6 col-lg-4 mb-4 mb-lg-4">
					<div class="unit-4 d-flex">
						<div class="unit-4-icon mr-4"><span class="text-primary  flaticon-car"></span></div>
						<div>
							<h3>Trucking</h3>
							<p>Trucking is a type of transport using land instead of using other modes of transport such as air, or sea. Goods when being transported...</p>
				 
						</div>
					</div>
				</div>
				<div class="col-md-6 col-lg-4 mb-4 mb-lg-4">
					<div class="unit-4 d-flex">
						<div class="unit-4-icon mr-4"><span class="text-primary icon-laptop"></span></div>
						<div>
							<h3>Design Website </h3>
							<p>Lorem ipsum dolor sit amet consectetur adipisicing elit. Perferendis quis molestiae vitae eligendi at.</p>
							 
						</div>
					</div>
				</div>


				<div class="col-md-6 col-lg-4 mb-4 mb-lg-4">
					<div class="unit-4 d-flex">
						<div class="unit-4-icon mr-4"><span class="text-primary  icon-phonelink"></span></div>
						<div>
									<h3>Template</h3>
							<p>Lorem ipsum dolor sit amet consectetur adipisicing elit. Perferendis quis molestiae vitae eligendi at.</p>
							 
						</div>
					</div>
				</div>
				<div class="col-md-6 col-lg-4 mb-4 mb-lg-4">
					<div class="unit-4 d-flex">
						<div class="unit-4-icon mr-4"><span class="text-primary flaticon-barn"></span></div>
						<div>
					
							<h3>Sales and Warehouse</h3>
							<p>Lorem ipsum dolor sit amet consectetur adipisicing elit. Perferendis quis molestiae vitae eligendi at.</p>
							 
						</div>
					</div>
				</div>
				<div class="col-md-6 col-lg-4 mb-4 mb-lg-4">
					<div class="unit-4 d-flex">
						<div class="unit-4-icon mr-4"><span class="text-primary icon-internet-explorer "></span></div>
						<div>
							<h3>NetWork System Service</h3>
							<p>A network operating system is an operating system designed specifically for network devices such as routers, switches or firewalls.Share files and printers over the local network. </p>
								 
						</div>
					</div>
				</div>

			</div>
		</div>
	</div>

	<div class="site-blocks-cover overlay inner-page-cover" style="background-image: url(../Js/Schema/images/sg.jpg); background-attachment: fixed;">
		<div class="container">
			  <div id="owl-carousel-video" class="owl-carousel owl-theme owl-center owl-loaded">
    
       <video poster="../Js/Schema/images/ic_logo.png" controls="control" width="80%" height="600">
                      
 		<source src="../Js/Schema/images/Software Template 5.0.mp4" type="video/mp4">
    
	</video>
    <div class="item-video" data-merge="3"><a class="owl-video" href="https://www.youtube.com/watch?v=fzWzPXEhPvA"></a></div>
    <div class="item-video" data-merge="1"><a class="owl-video" href="https://www.youtube.com/watch?v=T-auHejvLJc"></a></div>
    <div class="item-video" data-merge="2"><a class="owl-video" href="https://www.youtube.com/watch?v=BU0HuZLGSuU"></a></div>
</div>
		</div>
	</div>

	<div class="site-section border-bottom" id="about">
		<div class="container">

			<div class="row justify-content-center mb-5">
				<div class="col-md-7 text-center border-primary">
					<h2 class="font-weight-light text-primary">Our Clients Say</h2>
				</div>
			</div>

			<div class="slide-one-item home-slider owl-carousel">
				 
					<div class="testimonial">
						<figure class="mb-4">
							<img src="../Js/Schema/images/ntl.jpg" alt="Image" class="img-fluid mb-3">
							<p>Nguyễn Trung Lễ</p>
						</figure>
						<blockquote>
							<p>&ldquo;Trong khi làm việc dưới áp lực, nhóm đã liên tục cải thiện chất lượng tổng thể của các sản phẩm được giao. Iswift đã chứng tỏ có thể đáp ứng các yêu cầu ngày càng tăng của chúng tôi theo thời gian và nhóm luôn tận tâm. Chắc chắn là một sự hài lòng.&rdquo;</p>
						</blockquote>
					</div>
				 
				<div>
					<div class="testimonial">
						<figure class="mb-4">
							<img src="../Js/Schema/images/person_2.jpg" alt="Image" class="img-fluid mb-3">
							<p>Christine Aguilar</p>
						</figure>
						<blockquote>
							<p>&ldquo;Đến hiện tại Iswift đã đồng hành với tôi khoảng thời gian 4 năm trên con đường xây dựng thương hiệu của tôi. Các bạn rất biết lắng nghe, tiếp thu ý kiến khách hàng. Càng ngày các sản phẩm của các bạn khiến tôi hài lòng hơn. Tôi sẽ đồng hành cũng Iswift trong tương lai.&rdquo;</p>
						</blockquote>
					</div>
				</div>

				<div>
					<div class="testimonial">
						<figure class="mb-4">
							<img src="../Js/Schema/images/person_4.jpg" alt="Image" class="img-fluid mb-3">
							<p>Trung Phạm</p>
						</figure>
						<blockquote>
							<p>&ldquo;Tôi rất yên tâm và tin tưởng khi được đồng hành cùng Iswift trên con đường phát triển thương hiệu của mình. Các bạn rất am hiểu mong muốn của khách hàng. Bên cạnh đó các bạn cũng tư vấn rất nhiệt tình dựa trên kiến thức chuyên môn chứ không hoàn toàn làm theo ý khách hàng. Đây là điều tôi cảm thấy ấn tượng nhất trong cách làm việc của các bạn.&rdquo;</p>
						</blockquote>
					</div>
				</div>

				<div>
					<div class="testimonial">
						<figure class="mb-4">
							<img src="../Js/Schema/images/person_5.jpg" alt="Image" class="img-fluid mb-3">
							<p>Bruce Rogers</p>
						</figure>
						<blockquote>
							<p>&ldquo;As a small business, I need an account manager that I can trust, and who understands my business. Iswift knows my business and provides an excellent service. When I phone him, he understands my query straightaway and doesn’t need to look up what my business is before he can answer..&rdquo;</p>
						</blockquote>
					</div>
				</div>

			</div>
		</div>
	</div>

<%--	<div class="site-section" id="industries">
		<div class="container">
			<div class="row justify-content-center mb-5">
				<div class="col-md-7 text-center border-primary">
					<h2 class="font-weight-light text-primary">Our Blog</h2>
					<p class="color-black-opacity-5">See Our Daily News &amp; Updates</p>
				</div>
			</div>
			<div class="row mb-3 align-items-stretch">
				<div class="col-md-6 col-lg-6 mb-4 mb-lg-4">
					<div class="h-entry">
						<img src="../Js/Schema/images/blog_1.jpg" alt="Image" class="img-fluid">
						<h2 class="font-size-regular"><a href="#">Sales and Warehouse Your Packages</a></h2>
						<div class="meta mb-4">by Theresa Winston <span class="mx-2">&bullet;</span> Jan 18, 2019 at 2:00 pm <span class="mx-2">&bullet;</span> <a href="#">News</a></div>
						<p>Lorem ipsum dolor sit amet consectetur adipisicing elit. Natus eligendi nobis ea maiores sapiente veritatis reprehenderit suscipit quaerat rerum voluptatibus a eius.</p>
					</div>
				</div>
				<div class="col-md-6 col-lg-6 mb-4 mb-lg-4">
					<div class="h-entry">
						<img src="../Js/Schema/images/blog_2.jpg" alt="Image" class="img-fluid">
						<h2 class="font-size-regular"><a href="#">Sales and Warehouse Your Packages</a></h2>
						<div class="meta mb-4">by Theresa Winston <span class="mx-2">&bullet;</span> Jan 18, 2019 at 2:00 pm <span class="mx-2">&bullet;</span> <a href="#">News</a></div>
						<p>Lorem ipsum dolor sit amet consectetur adipisicing elit. Natus eligendi nobis ea maiores sapiente veritatis reprehenderit suscipit quaerat rerum voluptatibus a eius.</p>
					</div>
				</div>
			</div>
		</div>
	</div>--%>

	<div class="site-section border-top">
		<div class="container">
			<div class="row text-center">
				<div class="col-md-12">
					<h2 class="mb-5 text-black">Contact us</h2>
					<p class="mb-0"><a href="/Main/contact.aspx" class="btn btn-primary py-3 px-5 text-white">Go </a></p>
				</div>
			</div>
		</div>
	</div>

  
   <!---banner-->
   
</asp:Content>
 