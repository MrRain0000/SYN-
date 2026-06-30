<%@ Page Title="" Language="vb" AutoEventWireup="false" MasterPageFile="~/Main/MasterPageDemo.Master" Inherits="ISWIFT.Sys.Web.APage" %>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentHeader" runat="server">
       
	   <style>
        section {
    padding: 60px 0;
    min-height: 100vh;
}
a, a:hover, a:focus, a:active {
    text-decoration: none;
    outline: none;
}
ul {
    margin: 0;
    padding: 0;
    list-style: none;
}.bg-gray {
    background: linear-gradient(to right, rgb(158 255 252), rgb(255, 253, 228));
}

.site-heading h2 {
  display: block;
  font-weight: 700;
  margin-bottom: 10px;
  text-transform: uppercase;
}

.site-heading h2 span {
  color: #00918d;
}

.site-heading h4 {
  display: inline-block;
  padding-bottom: 20px;
  position: relative;
  text-transform: capitalize;
  z-index: 1;
}

.site-heading h4::before {
  background: #00918d none repeat scroll 0 0;
  bottom: 0;
  content: "";
  height: 2px;
  left: 50%;
  margin-left: -25px;
  position: absolute;
  width: 50px;
}

.site-heading {
  margin-bottom: 60px;
  overflow: hidden;
  margin-top: -5px;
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
  background: #00918d none repeat scroll 0 0;
  border-color: #00918d;
}

.we-offer-area .item {
  background: #ffffff none repeat scroll 0 0;
  border-left: 2px solid #00918d;
  -moz-box-shadow: 0 0 10px #cccccc;
  -webkit-box-shadow: 0 0 10px #cccccc;
  -o-box-shadow: 0 0 10px #cccccc;
  box-shadow: 0 0 10px #cccccc;
  overflow: hidden;
  padding: 30px;
  position: relative;
  z-index: 1;
}

.we-offer-area.text-center .item {
  background: #ffffff none repeat scroll 0 0;
  border: medium none;
  padding: 67px 40px 64px;
  height: 400px;
}

.we-offer-area.text-center .item i {
  background: #00918d none repeat scroll 0 0;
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
  border: 2px solid #00918d;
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
  background: #00918d none repeat scroll 0 0;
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
  color: #00918d;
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
  background: #00918d none repeat scroll 0 0;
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
  color: #00918d !important;
}

.we-offer-area.text-left .item i {
  background: #00918d none repeat scroll 0 0;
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
  border: 2px solid #00918d;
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
/***/
		html { height:100%; }
		body {
			min-height: 100%;
			height: auto !important;
      margin:0px;
		}
		.banner {
			background-color:  black;
		}
		#parallxWrapper {
			margin:auto;
			height:540px;
			width:1000px;
		}
		.parallxBackground {
			height:100%;
			background-image:url("https://i.imgur.com/tx2ELHt.jpg");
			border-radius:10px;
			padding:10px;
			-webkit-transform-style: preserve-3d;
			transform-style: preserve-3d;
		}
		.parallxLayerLogo {
			width:300px;
			height:225px;
			margin-top:50px;
			margin-left:50px;
			background-image:url("https://i.imgur.com/9A9KbR8.png");
			position:absolute;
			-webkit-transform:translateZ(90px);
			-webkit-transition: all 0.2s;
			transform:translateZ(90px);
			transition: all 0.2s;
		}
		.parallxLayer:hover {
			-webkit-transform:scale(1.05);
			-webkit-transform:translateZ(30px);
			transform:scale(1.05);
			transform:translateZ(30px);
			cursor:pointer;
		}
		.parallxLayerRStar{
			width:100px;
			height:90px;
			margin-left:880px;
			margin-top:450px;
			float:right;
			background-image:url("https://i.imgur.com/Mh37eRt.png");
			position:absolute;
			-webkit-transform:translateZ(20px);
			transform:translateZ(20px);
		}
		.parallxLayerShooter{
			width:1000px;
			height:694px;
			float:right;
			background-image:url("https://i.imgur.com/YWCpfik.png");
			position:absolute;
			-webkit-transform:translateZ(50px);
			transform:translateZ(50px);
		}		
		.parallxLayerRStar:hover {
			-webkit-transform:scale(1.05);
			-webkit-transform:translateZ(30px);
			transform:scale(1.05);
			transform:translateZ(30px);
			cursor:pointer;
		}


h2, .h2 {
    font-size: 30px;
}
h1, h2, h3 {
    margin-bottom: 10px;
    margin-top: 20px;
}

.lead {
    font-weight: 200;
    line-height: 1.4;
    margin-bottom: 20px;
}

body {
    color: #333333;
    font-family: "Helvetica Neue",Helvetica,Arial,sans-serif;
}

.col-md-8 {
  min-height: 1px;
    padding-left: 15px;
    padding-right: 15px;
}
/*Banner*/

    </style>
   <script>
    // Trigger class name on load
window.onload = function() {
  document.body.className += ' loaded'
};

   </script>
   <style>
      .container {
  width: 100%;
  max-width: 854px;
  min-width: 440px;
  margin: 0 auto;
}

.vid-container {
  background-color: pink;
  position: relative;
  padding-bottom: 52%;
  padding-top: 30px;
  height: 0;
}

.vid-container iframe,
.vid-container object,
.vid-container embed {
  position: absolute;
  top: 0;
  left: 0;
  width: 100%;
  height: 100%;
}

.vid-list-container {
  width: 100%;
  overflow: hidden;
  margin: 20px auto 0 auto;
  padding-bottom: 20px;
}

.vid-list {
  width: 1008px;
  position: relative;
  left: 0;
  top: 0;
}

.vid-item {
  display: block;
  width: 148px;
  height: 148px;
  float: left;
  margin: 0;
  padding: 10px;
}

.thumb {
  height: 84px;
}

.thumb img {
  width: 100%;
  position: relative;
  top: -13px;
}

.vid-item .desc {
  color: #21A1D2;
  font-size: 15px;
  margin-top: 5px;
}

.arrows {
  position: relative;
  width: 100%;
}

.arrow-left {
  color: #000;
  position: absolute;
   
  padding: 15px;
  left: -55px;
  top: -150px;
  z-index: 99;
  cursor: pointer;
}

.arrow-right {
  color: #000;
  position: absolute;
  
  padding: 15px;
  right: -55px;
  top: -150px;
  z-index: 100;
}

@media (max-width: 624px) {
  .arrows {
    position: relative;
    margin: 0 auto;
    width: 96px;
  }
  .arrows .arrow-left {
    left: 0;
    top: -20px;
  }
  .arrows .arrow-right {
    right: 0;
    top: -20px;
  }
}

   </style>
   <style>
   
   </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentBody" runat="server">
  <div id="carouselExampleIndicators" class="carousel slide" data-ride="carousel"  >
    <!---<ol class="carousel-indicators">
      <li data-target="#carouselExampleIndicators" data-slide-to="0" class="active"></li>
      <li data-target="#carouselExampleIndicators" data-slide-to="1"></li>
      <li data-target="#carouselExampleIndicators" data-slide-to="2"></li>
    </ol> --->
    <div class="carousel-inner" style="height: 600px;">
      <div class="carousel-item active">
       <img class="d-block w-100" src="../Js/Schema/images/gif2.gif"  alt="First slide" style="width:100%">
         
        
        <div class="carousel-caption d-none d-md-block" style="top:30%">
          <h1>CLIENT SATISFACTION IS OUR BUSINESS</h1>
          
        </div>
      </div>
      
      <div class="carousel-item">
        <img class="d-block w-100" src="../Js/Schema/images/sky.jpg" alt="First slide">
        <div class="carousel-caption d-none d-md-block" style="top:25%" >
          
          
        </div>
      
    </div>

    <a class="carousel-control-prev" href="#carouselExampleIndicators" role="button" data-slide="prev">
      <span class="carousel-control-prev-icon" aria-hidden="true"></span>
      <span class="sr-only">Previous</span>
    </a>
    <a class="carousel-control-next" href="#carouselExampleIndicators" role="button" data-slide="next">
      <span class="carousel-control-next-icon" aria-hidden="true"></span>
      <span class="sr-only">Next</span>
    </a>
  </div>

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
                    <div class="col-md-7 col-sm-6 equal-height">
                        <div class="item">
                            <i class="fas fa-ship"></i>
                            <h4></h4>
                            <h4  ><a href="#log">Logistics </a></h4>
                            <p>
                                   Transportation, storage and supply of goods. In non-military terms, this activity can be described as cargo storage, possibly using Chinese loanwords such as storage or transport.
                         
                            </p>
                        </div>
                        
                    </div>
                    <!-- End Single Item -->

                    <!-- Single Item -->
                    <div class="col-md-7 col-sm-6 equal-height">
                        <div class="item">
                            <i class="fas fa-shipping-fast"></i>
                           
                            <h4  ><a href="#truck">Trucking </a></h4>
                            <p>
                                Trucking is a type of transport using land instead of using other modes of transport such as air, or sea. Goods when being transported...
                             </p>
                        </div>
                    </div>
                    <!-- End Single Item -->

                    <!-- Single Item -->
                      <div class="col-md-7 col-sm-6 equal-height">
                        <div class="item">
                            <i class="fas fa-warehouse"></i>              
                            <h4  ><a href="#sale"> Sale and WareHouse</a></h4>
                            <p>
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
        </div>
    </section>
 

   
   <!----

     <section class="we-offer-area text-center bg-gray">
     <div class="row" id="template">
               <div class="col-fill-60">
                    <div class="site-heading text-center">
                        <h2>  <span>TEMPLATE</span></h2>
                        <h4>Lorem Ipsum is simply dummy text</h4>
                    </div>
           
                    <video poster="../Js/Schema/images/ic_logo.png" controls="control" width="80%" height="600">
                      
 		<source src="../Js/Schema/images/Software Template 5.0.mp4" type="video/mp4">
    
	</video>
                </div>
            </div>
   </section>   ---->
   
     <!---- <section class="we-offer-area text-center bg-gray">
     <div class="row" id="template">
               <div class="col-fill-60">
                    <div class="site-heading text-center">
                        <h2>  <span>TEMPLATE</span></h2>
                        <h4>Lorem Ipsum is simply dummy text</h4>
                    </div>
           
                  <div class="container">
  <div class="vid-container">
    <iframe id="vid_frame" src="../Js/Schema/images/Software Template 5.0.mp4" type="video/mp4" frameborder="0" width="560" height="315"></iframe>
  </div>
  <div class="vid-list-container">
    <div class="vid-list">
      <div class="vid-item" onClick="document.getElementById('vid_frame').src='../Js/Schema/images/Software Template 5.0.mp4'">
        <div class="thumb"><img src="../Js/Schema/images/hero_bg_1.jpg"/></div>
        <div class="desc">LOGISTICS </div>
      </div>
      <div class="vid-item" onClick="document.getElementById('vid_frame').src='https://vod-progressive.akamaized.net/exp=1685954140~acl=%2Fvimeo-prod-skyfire-std-us%2F01%2F205%2F13%2F326025148%2F1275830695.mp4~hmac=d72104984a7504258f92456ea8ff255120cccd4bd55303d1d69a3a6bbf545972/vimeo-prod-skyfire-std-us/01/205/13/326025148/1275830695.mp4'">
        <div class="thumb"><img src="../Js/Schema/images/Trucking.jpg"/></div>
        <div class="desc">TRUCKING</div>
      </div>
      <div class="vid-item" onClick="document.getElementById('vid_frame').src='../Js/Schema/images/Software Template 5.0.mp4'">
        <div class="thumb"><img src="../Js/Schema/images/ab2.jpg"/></div>
        <div class="desc">TEMPLATE</div>
      </div>
      <div class="vid-item" onClick="document.getElementById('vid_frame').src='https://vod-progressive.akamaized.net/exp=1685954210~acl=%2Fvimeo-prod-skyfire-std-us%2F01%2F3414%2F20%2F517074808%2F2403164509.mp4~hmac=1727be9b6ab2395c60747fe58fc8cd2331a638e047a4b5fbe95fc0bb217827ff/vimeo-prod-skyfire-std-us/01/3414/20/517074808/2403164509.mp4'">
        <div class="thumb"><img src="../Js/Schema/images/bg.png"/></div>
        <div class="desc">NETWORK SYSTEM</div>
      </div>
      <div class="vid-item" onClick="document.getElementById('vid_frame').src='https://vod-progressive.akamaized.net/exp=1685954270~acl=%2Fvimeo-prod-skyfire-std-us%2F01%2F2258%2F11%2F286292019%2F1080282180.mp4~hmac=445a0166485abf58f64c809485b4015369e9664127cf630aefa5cfcc13d422b8/vimeo-prod-skyfire-std-us/01/2258/11/286292019/1080282180.mp4'">
        <div class="thumb"><img src="../Js/Schema/images/pexels-pixabay-270360.jpg"/></div>
        <div class="desc">DESIGN WEBSITE</div>
      </div>
	   <div class="vid-item" onClick="document.getElementById('vid_frame').src='https://vod-progressive.akamaized.net/exp=1685954343~acl=%2Fvimeo-prod-skyfire-std-us%2F01%2F4458%2F16%2F422292578%2F1825865512.mp4~hmac=20c4020934fed7cc04b49d4382ad0e6d552f8c6689a276d3a51d82d20342a728/vimeo-prod-skyfire-std-us/01/4458/16/422292578/1825865512.mp4'">
        <div class="thumb"><img src="../Js/Schema/images/thung.jpg"/></div>
        <div class="desc">SELL AND WAREHOUSE</div>
      </div>
    </div>
  </div>
 <div class="arrows">
    <div class="arrow-left"><i class="fa fa-chevron-left fa-lg"></i></div>
    <div class="arrow-right"><i class="fa fa-chevron-right fa-lg"></i></div>
  </div>
  
 
</div>
                </div>
            </div>
   </section>
   -->
   <script> 
$(document).ready(function () {
        $(".arrow-right").bind("click", function (event) {
            event.preventDefault();
            $(".vid-list-container").stop().animate({
                scrollLeft: "+=336"
            }, 750);
        });
        $(".arrow-left").bind("click", function (event) {
            event.preventDefault();
            $(".vid-list-container").stop().animate({
                scrollLeft: "-=336"
            }, 750);
        });
    });
   </script>
</asp:Content>
 