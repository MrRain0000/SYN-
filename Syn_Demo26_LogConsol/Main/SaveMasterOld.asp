<%@ Master Language="VB" AutoEventWireup="false" CodeBehind="MasterPage.Master.vb" Inherits="ISWIFT.Web.MasterPage" %>

<!DOCTYPE html>

<html>
<head runat="server">
    <title>Iswift Solution</title>
    <link href="..\images\favicon.ico" rel="icon">
    <link href="assets/img/apple-touch-icon.png" rel="apple-touch-icon">

    <link href="/Css/bootstrap.css" rel="stylesheet" type="text/css" media="all">
    <!--//booststrap end-->
    <!-- font-awesome icons -->
        <link href="/Css/font-awesome.css" rel="stylesheet">
    <!-- //font-awesome icons -->
    <!--stylesheets-->
    <link href="../Css/External/style2.css" rel="stylesheet" type="text/css" media="all">
    <link rel="stylesheet" href="/Css/flexslider.css" type="text/css" media="screen" />
    <!-- banner text slider-->
    <!--//style sheet end here-->
    <!-- //lightbox files -->
    <link rel="stylesheet" href="../Css/lightbox.css">
    <!-- //lightbox files -->
    <link href="//fonts.googleapis.com/css?family=Poppins:300,400,500,600,700" rel="stylesheet">
    <!-- Map-->
    <script src="../Js/jquery-2.2.4.min.js"></script>
    <script src="../Js/jquery-ui.min.js"></script>
    <!-- Leaflet -->
    <script src="https://unpkg.com/leaflet@1.4.0/dist/leaflet.js" integrity="sha512-QVftwZFqvtRNi0ZyCtsznlKSWOStnDORoefr1enyq5mVL4tmKB3S/EnC3rRJcxCPavG10IcrVGSmPh6Qw5lwrg==" crossorigin=""></script>
    <link rel="stylesheet" href="https://unpkg.com/leaflet@1.4.0/dist/leaflet.css" integrity="sha512-puBpdR0798OZvTTbP4A8Ix/l+A4dHDD0DGqYW6RQ+9jxkRFclaxxQb/SJAWZfWAkuyeQUytO7+7N4QKrDh+drA==" crossorigin=""/>
    <!-- Map -->
    <link rel="stylesheet" href="https://unpkg.com/leaflet.markercluster@1.0.3/dist/MarkerCluster.css">
    <link rel="stylesheet" href="https://unpkg.com/leaflet.markercluster@1.0.3/dist/MarkerCluster.Default.css">
    <script src="https://unpkg.com/leaflet.markercluster@1.3.0/dist/leaflet.markercluster.js"></script>
    <script src='https://unpkg.com/leaflet.markercluster@1.3.0/dist/leaflet.markercluster-src.js'></script>
    <!--Search-->
    <link rel="stylesheet" type="text/css"  href="../Css/leaflet-search.src.css" />
    <script src="../Js/leaflet-search.src.js"></script>
    <!--Routing-->
    <link rel="stylesheet" href="https://unpkg.com/leaflet-routing-machine@3.2.12/dist/leaflet-routing-machine.css" />
    <script src="https://unpkg.com/leaflet-routing-machine@3.2.12/dist/leaflet-routing-machine.js"></script>
    <!--Geo-->
    <link rel="stylesheet" href="https://unpkg.com/leaflet-control-geocoder/dist/Control.Geocoder.css" />
    <script src="https://unpkg.com/leaflet-control-geocoder/dist/Control.Geocoder.js"></script>
    <!--Location-->
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/leaflet.locatecontrol@v0.74.0/dist/L.Control.Locate.min.css" />
    <script src="https://cdn.jsdelivr.net/npm/leaflet.locatecontrol@v0.74.0/dist/L.Control.Locate.min.js" charset="utf-8"></script>

</head>
<body>
    <div class="banner-w3  ">

        <div class="w3-agile-logo">
            <div class="container">
                <div class=" head-wl">
                    <div class="headder-w3">
                        <a href="#" class="logo me-auto">
                            <img src="../images/ic_logo.png" style="margin-left: -71px; width: 200px; ,height: 65px;"></a>
                    </div>

                    <div class="w3-header-top-right-text">
                        <h6 class="caption"></h6>
                        <p></p>
                    </div>

                    <div class="w3-header-top-right-text">
                        <h6 class="caption"></h6>
                        <p></p>
                    </div>

                    <div class="w3-header-top-right-text">
                        <h6 class="caption">Liên Hệ </h6>
                        <p>0931 318 348</p>
                    </div>

                    <div class="email-right">
                        <h6 class="caption">Email </h6>
                        <p><a href="mailto:mail@example.com" class="info">info@iswift.com.vn</a></p>

                    </div>


                    <div class="agileinfo-social-grids">
                        <h6 class="caption">Follow Us</h6>
                        <ul>
                            <li><a href="#"><span class="fa fa-facebook"></span></a></li>
                            <li><a href="#"><span class="fa fa-twitter"></span></a></li>
                            <li><a href="#"><span class="fa fa-rss"></span></a></li>
                     <!---       <li><a href="#"><span class="fa fa-vk"></span></a></li>  --->

                        </ul>
                    </div>

                    <div class="clearfix"></div>
                </div>
            </div>

        </div>
        <div class="top-nav">
            <nav class="navbar navbar-default navbar-fixed-top">

                <!-- //header -->
                <div class="container">
                    <div class="navbar-header">
                        <button type="button" class="navbar-toggle collapsed" data-toggle="collapse" data-target="#navbar" aria-expanded="false" aria-controls="navbar">
                            <span class="sr-only">Toggle navigation</span>
                            <span class="icon-bar"></span>
                            <span class="icon-bar"></span>
                            <span class="icon-bar"></span>
                        </button>
                    </div>

                    <div id="navbar" class="navbar-collapse collapse">
                        <ul class="nav navbar-nav ">
                            <li><a href="#">Trang chủ</a></li>
                            <li><a href="#about" class="scroll">Về chúng tôi</a></li>
                            <li><a href="#services" class="scroll">Dịch vụ</a></li>
                            <li><a href="Login.aspx">Đăng nhập</a></li>
                         
                            <!--	<li><a href="#team" class="scroll">Team</a></li>
						    <li><a href="#gallery" class="scroll">Gallery</a></li>  ---->
                            <li><a href="#contact" class="scroll">Liên hệ</a></li>
							<li><a href="https://iswift.com.vn/Main/Schema.aspx">Báo giá</a></li>
							<li><a href="http://blog.iswift.com.vn/Home/Index" >Tin tức</a></li>

                        </ul>
                    </div>

                </div>
                <div class="clearfix"></div>
            </nav>
        </div>
        <asp:ContentPlaceHolder ID="ContentPlaceHolder1" runat="server"></asp:ContentPlaceHolder>
        <div class="container">
            <!-- header -->
            <header>

                <div class="flexslider-info ">
                    <section class="slider">
                        <div class="flexslider">
                            <ul class="slides">
                                <li>
                                    <div class="w3l-info"   <img src="../Images/aKhoi.png" alt="" />>
                                        <h4>Welcome To Iswift Solution</h4>
                                        <p>CÙNG KẾT NỐI - CÙNG THÀNH CÔNG</p>
                                       
                                    </div>
                                </li>
                                <li>
                                    <div class="w3l-info" >
                                        <h4>Around The World</h4>
                                        <p>CHUYÊN NGHIỆP - TẬN TÂM - TIN CẬY  </p>
                                      
                                    </div>
                                </li>
                                <li>
                                    <div class="w3l-info">
                                        <h4>The Best Transport</h4>
                                        <p>CHI PHÍ HỢP LÝ - HIỆU QUẢ</p>
 
                                    </div>
                                </li>
                            </ul>
                        </div>
                    </section>
                </div>
            </header>
        </div>
        <div class="clearfix"></div>
    </div>

    <!-- //header -->
    <!-- banner-text -->

    <!-- modal -->
    <div class="modal about-modal fade" id="myModal" tabindex="-1" role="dialog">
        <div class="modal-dialog" role="document">
            <div class="modal-content">
                <div class="modal-header">
                    <button type="button" class="close" data-dismiss="modal" aria-label="Close"><span aria-hidden="true">&times;</span></button>
                    <h4 class="modal-title">Iswift Solution</h4>
                </div>
                <div class="modal-body">
                    <div class="out-info">
                        <img src="../images/ic_logo.png" alt="" />
                        <p>Iswift Solution tự hào là giải pháp logistics được xây dựng phù hợp với thị trường Việt Nam, đáp ứng được những yêu cầu của các doanh nghiệp lớn, vừa và nhỏ với các loại hình dịch vụ khác nhau. Ngoài ra, Iswift tập trung vào áp dụng các công nghệ mới nhất về giải thuật thông minh nhằm cung cấp cho khách hàng các giải pháp nâng cao sự tối ưu về nguồn lực và quản lý. Đặc biệt, các doanh nghiệp trong chuỗi cung ứng có thể liên kết và hợp tác về dòng thông tin hiệu quả thông qua các cổng truyền thông tin như FTP, Web service…</p>
                    </div>
                </div>
            </div>
        </div>
    </div>
    <!-- //modal -->
    <!-- //banner-text end -->
    
    <!--about-->

    <div class="about" id="about">
        <div class="container">
            <h3 class="title">Về chúng tôi</h3>
            <div class="about-banner-grids ">
                <div class="col-md-4 left-of-about">
                    <div class=" about-matter-left">
                        <p>
                            ISWIFT cam kết đem lại những giải pháp logistics & chuỗi cung ứng hiện đại – linh hoạt nhất. Giúp doanh nghiệp số hoá nhanh chóng các thách thức logistics.

                        </p>

                    </div>
                    <div class="stats-cout agileits w3layouts">
                        <div class="col-md-6 col-sm-6 col-xs-6 agileits w3layouts stats-grid stats-grid-1">
                            <div class=" agileits-w3layouts counter">500</div>
                            <div class="stat-info-w3ls">
                                <h4 class="agileits w3layouts">Khách hàng
                                    <h4>
                            </div>
                        </div>
                        <div class="col-md-6 col-sm-6 col-xs-6 agileits w3layouts stats-grid stats-grid-2">

                            <div class=" agileits-w3layouts counter">2000000</div>
                            <div class="stat-info-w3ls">
                                <h4 class="agileits w3layouts ">Vận Đơn</h4>
                            </div>
                        </div>
                        <div class="col-md-6 col-sm-6 col-xs-6 stats-grid agileits w3layouts stats-grid-3">

                            <div class=" agileits-w3layouts counter">1020</div>
                            <div class="stat-info-w3ls">
                                <h4 class="agileits w3layouts ">Dự án</h4>
                            </div>
                        </div>

                        <!--	<div class="col-md-6 col-sm-6 col-xs-6 stats-grid agileits w3layouts stats-grid-4">

							<div class=" agileits-w3layouts counter">1010</div>
							<div class="stat-info-w3ls">
								<h4 class="agileits w3layouts">Awards</h4>
							</div>
						</div>-->
                        <div class="clearfix"></div>
                    </div>
                    <div class="clearfix"></div>
                </div>
                <div class="col-md-4 about-pic">
                </div>
                <div class="col-md-4 right-of-about">
                    <div class=" stats-info-right">
                        <div class="stats-info-text">
                            <h4>5</h4>
                            <h5>years of</h5>
                            <p>experience</p>
                        </div>
                    </div>

                    <div class="about-matter-right">
                        <p>
                            Startup Việt Nam tiên phong về phát triển các giải pháp công nghệ thông tin phục vụ cho hoạt động vận hành logistics
                        </p>
                        <p>Iswift đồng hành cùng doanh nghiệp Việt Nam xây dựng mạng lưới logistics trở thành một hệ sinh thái mà các doanh nghiệp có thể chia sẻ, tối ưu hóa nguồn lực cũng như nâng cao năng lực cạnh tranh.</p>
                    </div>
                    <div class="clearfix"></div>
                </div>
            </div>
        </div>
    </div>
    <!--//about-->
    <!--Map-->
    <h3 class="title">Seaport Map </h3>
    <div class=" contact-top">
        <section id="portfolio" class="portfolio">
                <div id="Map"></div>
                <style>
		            #Map {
			            width:100%!important; height: 80vh;
		            }
        
                </style>
                <script type="text/javascript">

                    $(document).ready(function () {

                        var m = new Memvars();

                        var controller = 'PT';

                        var p = window.location.href.toString();
                        p = p.substring(0, p.indexOf("Main/")) + 'AppService/EService.asmx/' + "GetData";//GetValue
                        //Goi Map
                        var mapObj = null;
                        var defaultCoord = [10.882914225174689, 106.65449135343488]; // coord mặc định, HCM
                        var zoomLevel = 14; // Mức phóng to bản đồ
                        var mapConfig = {
                            attributionControl: false, // để ko hiện watermark nữa, nếu bị liên hệ đòi thì nhớ open nha
                            center: defaultCoord, // vị trí map mặc định hiện tại
                            zoom: zoomLevel,
                            zoomControl: false,
                        };

                        mapObj = L.map('Map', mapConfig);

                        // xài free từ OpenStreetMap
                        L.tileLayer('https://tile.openstreetmap.org/{z}/{x}/{y}.png', {
                            attribution: '&copy; <a href="https://www.openstreetmap.org/copyright">OpenStreetMap</a> contributors'
                        }).addTo(mapObj);
                        L.control.zoom({
                            position: 'bottomright'
                        }).addTo(mapObj);

                        $.ajax({
                            type: "POST",
                            url: p,
                            header: '',

                            data: JSON.stringify({ controller: controller, oMemvar: m.val() }),
                            contentType: "application/json; charset=utf-8",
                            dataType: "json",
                            timeout: 30000,
                            success: function (data) {
                                //Convert từ dạng json sang Geojson
                                var geoJsonData = [];
                                for (var i = 0; i < data.d.length; i++) {
                                    geoJsonData.push(
                                        {
                                            "type": "Feature",
                                            "geometry": {
                                                "type": "Point",
                                                "coordinates": [data.d[i].tdy, data.d[i].tdx]
                                            },
                                            "properties": {
                                                "id": data.d[i].ma_kho,
                                                "name": data.d[i].ten_kho,
                                                "maqg": data.d[i].ma_qg,
                                                "tdx": data.d[i].tdx,
                                                "tdy": data.d[i].tdy,
                                            }
                                        }
                                    );

                                }
                                //Make icon marker
                                const basicPortIcon = L.icon({
                                    iconUrl: '../Images/marker-icon-grey (1).png',
                                    iconSize: [20, 30],
                                });
                                const basicSearchIcon = L.icon({
                                    iconUrl: '../Images/marker-icon-2x-red.png',
                                    iconSize: [25, 35],
                                });
                                //Create marker
                                const lightData = L.geoJSON(geoJsonData, {
                                    onEachFeature: function (feature, layer) {
                                        let coord = feature.geometry.coordinates;
                                        const popupContent =
                                            "<b style='color:red;font-size:18px'>" + feature.properties.name + "</b>" + "<br>" +
                                            "<div style='font-size:18px'>" +
                                            "<b>Tọa độ :</b>" + feature.properties.tdx + "," + feature.properties.tdy + "<br>" +
                                            "<b>Mã cảng :</b>" + feature.properties.id + "<br>" +
                                            "<b>Mã quốc gia:</b>" + feature.properties.maqg + "<br>" +
                                            "<button class='btn btn-info gpsphat' data-lat='" + coord[1] + "' data-lng='" + coord[0] + "'>Chỉ đường</button>" +
                                            "</div>"
                                        layer.bindPopup(popupContent);
                                    },
                                    pointToLayer: function (feature, latlng) {
                                        return L.marker(latlng, { icon: basicPortIcon });
                                    },
                                });
                                const markers = L.markerClusterGroup().addLayer(lightData);
                                // marker cluster
                                mapObj.addLayer(markers);
                                var searchMarker = null;
                                //Search Map
                                var searchControl = L.control.search({
                                    textPlaceholder: 'Nhập cảng muốn tìm...',
                                    textErr: 'Không tìm thấy',
                                    layer: markers,
                                    propertyName: 'name',
                                    zoom: 16,
                                    initial: false,
                                    autoCollapse: false,
                                    collapsed: false,
                                    autoType: false,
                                    position: 'topleft',
                                    marker: false,
                                    moveToLocation: function (latlng, title, map) {
                                        map.setView(latlng, 17); // access the zoom
                                        console.log(latlng);
                                        searchMarker = L.marker(latlng, { icon: basicSearchIcon, circle: false }).addTo(map).openPopup();
                                    },
                                });
                                //Xu ly su kien search
                                searchControl.on('search:locationfound', function (e) {
                                    if (e.layer._popup)
                                        e.layer.openPopup();
                                }),
                                    searchControl.on('search:cancel', function (e) {
                                        if (searchMarker && mapObj.hasLayer(searchMarker)) {
                                            searchMarker.removeFrom(mapObj);
                                            return;
                                        }
                                        if (e.layer._popup)
                                            e.layer.closePopup();
                                });
                                mapObj.addControl(searchControl);
                                var lc = L.control.locate({
                                    position: 'topright',
                                    strings: {
                                        title: "Show me where I am, yo!"
                                    }
                                }).addTo(mapObj);
                                //lc.start();
                                //Xu Ly Button
                                $(document).on("click", ".gpsphat", function () {
                                    let latLng = [$(this).data('lat'), $(this).data('lng')];
                                    control.spliceWaypoints(control.getWaypoints().length - 1, 1, latLng);
                                })
                            },
                            error: function (e) {
                                // loi o day
                                console.log(e);
                            }
                        });
                    });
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
        </section>
    </div>
    <!--//Map-->
    <div class="clearfix"></div>
    <br />
    <br />
    <!--services-section-->

    <div class="services" id="services">
        <div class="container">
            <h3 class="title clr">Dịch Vụ</h3>
            <div class="agileits-banner-grids text-center">
                <div class="banner-bottom-girds">
                    <div class="col-md-3  col-sm-6 col-xs-6  agileits-banner-grid">
                        <span class="fa fa-truck banner-icon" aria-hidden="true"></span>
                        <h4>Đường bộ</h4>
                        <p class="text-justify">Mọi hành trình vận chuyển hàng hóa đều được lên kế hoạch, dự phòng và tối ưu hóa đường đi để đảm bảo mục tiêu thời gian với chi phí hợp lý.</p>
                    </div>
                    <div class="col-md-3  col-sm-6 col-xs-6 agileits-banner-grid">
                        <span class="fa fa-ship banner-icon" aria-hidden="true"></span>
                        <h4>Vận chuyển đường thủy</h4>
                        <p class="text-justify">Chúng tôi có thể cung cấp cho bạn đầy đủ các dịch vụ vận chuyển hàng hóa đường biển quốc tế phù hợp với nhu cầu của bạn.</p>
                    </div>
                    <div class="col-md-3  col-sm-6 col-xs-6  agileits-banner-grid">
                        <span class="fa fa-plane banner-icon" aria-hidden="true"></span>
                        <h4>Vận tải hàng không</h4>
                        <p class="text-justify">Khả năng hiển thị trực tuyến vượt trội và truy cập tức thì vào bộ đầy đủ thông tin chi tiết về vận chuyển lô hàng quốc tế và thủ tục hải quan.</p>
                    </div>
                    <div class="col-md-3  col-sm-6 col-xs-6  clr1 agileits-banner-grid">
                        <span class="fa  fa-bus  banner-icon" aria-hidden="true"></span>
                        <h4>Giải pháp vận chuyển theo yêu cầu</h4>
                        <p class="text-justify">Mỗi lĩnh vực ngành đều có những yêu cầu riêng về quản lý logistics. ISWIFT có thể thiết kế một kế hoạch duy nhất là dịch vụ phù hợp nhất cho công ty của bạn.</p>
                    </div>
                    <div class="clearfix"></div>
                </div>

                <div class="service-top">


                    <div class="col-md-8 services-matter">
                        <p>
                            Iswift Solution là giải pháp toàn diện cho chuỗi vận hành logistics, giải quyết các vấn đề về sự phức tạp trong chuỗi về dòng thông tin, dòng hàng hoá và dòng tài chính. Đồng thời, giải pháp Iswift ecosystem nâng cao chất lượng dịch vụ logistics về sự chính xác, đảm bảo về mặt thời gian cũng như các dịch vụ hỗ trợ khác, từ đó cải thiện sự hài lòng khách hàng và phát triển, mở rộng thị trường trong và ngoài nước.
                        </p>
                        <div class="w3_read-buttn ">
                            <a href="#" data-toggle="modal" data-target="#myModal">ĐỌC THÊM</a>
                        </div>
                    </div>
                    <div class="col-md-4 service-image-grid ">
                    </div>
                    <div class="clearfix"></div>

                </div>

            </div>
        </div>
    </div>
    <!--//service-->
    <!-- Team section -->
    <section class="team" id="team">
        <div class="container">
            <div class="about-head text-center ">
                <h3 class="title">Nhân sự</h3>
            </div>

            <div class="team-grid-top">
                <div class="col-md-3  team1">
                    <div class="inner-team1">

                        <h3>Trung Pham</h3>

                        <div class="team-social">
                            <a href="#"><span class="fa fa-twitter"></span></a>
                            <a href="#"><span class="fa fa-linkedin"></span></a>
                            <a href="#"><span class="fa fa-facebook"></span></a>
                        </div>
                        <img src="../Images/aTrung.jpg" alt="" />
                    </div>
                </div>
                <div class="col-md-3 team1">
                    <div class="inner-team1">
                        
                        <h3>Khoi Ho</h3>

                        <div class="team-social">
                            <a href="#"><span class="fa fa-twitter"></span></a>
                            <a href="#"><span class="fa fa-linkedin"></span></a>
                            <a href="https://www.facebook.com/Vo.Thanh.Phat.2000/"><span class="fa fa-facebook"></span></a>
                        </div>
                        <img src="../Images/aKhoi.png" alt="" />
                    </div>
                </div>
                <div class="col-md-3 team1">
                    <div class="inner-team1">

                        <h3>Loc Tran</h3>

                        <div class="team-social">
                            <a href="#"><span class="fa fa-twitter"></span></a>
                            <a href="#"><span class="fa fa-linkedin"></span></a>
                            <a href="#"><span class="fa fa-pinterest-p"></span></a>
                        </div>
                        <img src="../Images/aLoc.jpg" alt="" />
                    </div>
                </div>

                <div class="col-md-3 team1">
                    <div class="inner-team1">

                        <h3>Tue Tran</h3>

                        <div class="team-social">
                            <a href="#"><span class="fa fa-twitter"></span></a>
                            <a href="#"><span class="fa fa-linkedin"></span></a>
                            <a href="#"><span class="fa fa-pinterest-p"></span></a>
                        </div>
                        <img src="../Images/aTue.jpg" alt="" />
                    </div>
                </div>
                <div class="clearfix"></div>
            </div>


        </div>
    </section>
    <!-- //Team section -->

    <!-- gallery -->
    <div class="gallery" id="gallery">
        <h3 class="title">Our Gallery</h3>
        <div class="gallery-grids-top">
            <div class="gallery-grids">
                <div class="col-md-6 col-sm-6 gallery-grid-top">
                    <div class="gallery-grid-top-img">
                        <a class="example-image-link" href="../Images/aTrong.jpg" data-lightbox="example-set" data-title="">
                            <img class="example-image" src="../Images/aTrong.jpg" alt="" /></a>
                    </div>
                </div>

                <div class="col-md-6 col-sm-6  gallery-right">
                    <div class="gallery-right-grid">
                        <div class="col-md-6 col-sm-6  gallery-grid-img">
                            <a class="example-image-link" href="../Images/g6.jpg" data-lightbox="example-set" data-title="">
                                <img class="example-image" src="../Images/g6.jpg" alt=""></a>
                        </div>
                        <div class="col-md-6 col-sm-6 gallery-grid-img">
                            <a class="example-image-link" href="../Images/g7.jpg" data-lightbox="example-set" data-title="">
                                <img class="example-image" src="../Images/g7.jpg" alt=""></a>
                        </div>

                    </div>
                    <div class="gallery-right-grid gallery-right-top-grid">
                        <div class="col-md-6 col-sm-6 gallery-grid-img">
                            <a class="example-image-link" href="../Images/g8.jpg" data-lightbox="example-set" data-title="">
                                <img class="example-image" src="../Images/g8.jpg" alt=""></a>
                        </div>
                        <div class="col-md-6 col-sm-6 gallery-grid-img">
                            <a class="example-image-link" href="../Images/g9.jpg" data-lightbox="example-set" data-title="">
                                <img class="example-image" src="../Images/g9.jpg" alt=""></a>
                        </div>

                    </div>
                    <div class="clearfix"></div>
                </div>
                <div class="clearfix"></div>
            </div>
        </div>
    </div>

    <!------
    <div class="testimonials" id="testimonials" style="background-color:rgba(0, 0, 0, 0.02)">
        <div class="container">

            <h3 class="title">Khách hàng </h3>

            <div class="carousel slide" data-ride="carousel" id="quote-carousel">
                <!-- Bottom Carousel Indicators -->
           <!---     <ol class="carousel-indicators">
                    <li data-target="#quote-carousel" data-slide-to="0" class="active">
                        <img class="img-responsive " src="../Images/t11.jpg" alt="">
                    </li>
                    <li data-target="#quote-carousel" data-slide-to="1">
                        <img class="img-responsive" src="../Images/shark.jfif" alt="">
                    </li>
                    <li data-target="#quote-carousel" data-slide-to="2">
                        <img class="img-responsive" src="../Images/t33.jpg" alt="">
                    </li>
                </ol>

                <!-- Carousel Slides / Quotes -->
    <!----            <div class="carousel-inner text-center">

                    <!-- Quote 1  -->
        <!----            <div class="item active">
                        <blockquote>
                            <div class="row">
                                <div class=" left-matter">
                                    <p>
                                        Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna
											aliqua. Ut enim ad minim veniam, quis nostrud exercitation ullamco laboris nisi ut aliquip ex ea commodo!
                                    </p>
                                    <h5>kelly ove</h5>
                                </div>


                            </div>
                        </blockquote>
                    </div>
                    <!-- Quote 2 --->
       <!----                 <div class="item">
                        <blockquote>
                            <div class="row">
                                <div class=" left-matter">

                                    <p>
                                        Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna
											aliqua. Ut enim ad minim veniam, quis nostrud exercitation ullamco laboris nisi ut aliquip ex ea commodo
                                    </p>
                                    <h5>Phạm Thanh Hưng</h5>
                                </div>
                            </div>
                        </blockquote>
                    </div>
                    <!-- Quote 3 --->
     <!----                   <div class="item">
                        <blockquote>
                            <div class="row">
                                <div class=" left-matter">

                                    <p>
                                        Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna
											aliqua. Ut enim ad minim veniam, quis nostrud exercitation ullamco laboris nisi ut aliquip ex ea commodo
                                    </p>
                                    <h5>--James</h5>
                                </div>
                            </div>
                        </blockquote>
                    </div>

                </div>

                <!-- Carousel Buttons Next/Prev --->
       <!----             <a data-slide="prev" href="#quote-carousel" class="left carousel-control"><span class="fa fa-chevron-left"></span></a>
                <a data-slide="next" href="#quote-carousel" class="right carousel-control"><span class="fa fa-chevron-right"></span></a>
            </div>
        </div>
    </div>
    <!-- testimonials -->   
    <br>
    <!-- MAPc vxs -->
    <div class="contact" id="contact">
        <div class="container">
            <h3 class="title ">Liên Hệ </h3>
            <span style="font-size: 130%;">&nbsp;&nbsp; Điền thông tin vào đăng ký dưới đây, Iswift sẽ liên lạc để hỗ trợ các vấn đề khách hàng quan tâm.</span>


            <div class="col-md-6  col-sm-6 contact-form">
                <form action="#" method="post">
                    <div class=" form-right form-left">
                        <input type="text" name="name" placeholder="Tên" required="">
                    </div>
                    <div class=" form-right ">
                        <input type="text" name="Last name" placeholder="Họ" required="">
                    </div>
                    <div class="form-right form-left">
                        <input type="email" name="Email" placeholder="Email" required="">
                    </div>
                    <div class="form-right ">
                        <input class="phone" type="text" name="phone" placeholder="Số điện thoại" required="">
                    </div>
                </form>

            </div>
            <div class="col-md-6 col-sm-6 msg-text">
                <form action="#" method="post">
                    <textarea name="Message" placeholder="Lời nhắn & thắc mắc" required=""></textarea>
                    <input type="submit" value="SUBMIT">

                    <div class="clearfix"></div>
                </form>
            </div>
            <div class="clearfix"></div>



            <div class="contact-icons">
                <div class=" col-md-4 col-sm-5 footer_grid_left">
                    <div class="icon_grid_left">
                        <span class="fa fa-map-marker" aria-hidden="true"></span>
                    </div>
                    <h5>Địa chỉ</h5>
                    <p>120 Thới An 13, quận 12<span>Thành Phố Hồ Chí Minh</span></p>
                </div>
                <div class=" col-md-4 col-sm-3 footer_grid_left">

                    <div class="icon_grid_left">
                        <span class="fa fa-volume-control-phone" aria-hidden="true"></span>
                    </div>
                    <h5>Hotline</h5>
                    <p>0931 318 348 <span></span></p>
                </div>
                <div class=" col-md-4 col-sm-4  footer_grid_left">
                    <div class="icon_grid_left">

                        <span class="fa fa-envelope" aria-hidden="true"></span>
                    </div>
                    <h5>Email </h5>
                    <p>
                        <a href="mailto:info@example.com">info@iswift.com.vn</a>
                        <span><a href="mailto:info@example.com"></a></span>
                    </p>
                </div>
            </div>
        </div>
    </div>


    <!--//contact-->
    <footer>
        <div class="container">
            <div class="col-md-3 header-side">
                <a href="index.html" class="logo me-auto">
                    <img src="../images/ic_logo.png" style="width: 200px; ,height: 65px;"></a>

            </div>
            <div class="col-md-7 header-side">
                <p>©2022 ISWIFT. All Rights Reserved | Design by <a href="#" target="_blank">Iswift</a></p>
            </div>
            <div class="col-md-2 header-side">
                <div class="buttom-social-grids">

                    <ul>
                        <li><a href="#"><span class="fa fa-facebook"></span></a></li>
                        <li><a href="#"><span class="fa fa-twitter"></span></a></li>
                        <li><a href="#"><span class="fa fa-rss"></span></a></li>
                        <li><a href="#"><span class="fa fa-vk"></span></a></li>
                    </ul>
                </div>
            </div>
        </div>
    </footer>
</body>
    <!--js working-->
    <script type='text/javascript' src='../Js/jquery-2.2.3.min.js'></script>
    <script src="../Js/bootstrap.js"></script>
    <!-- //js  working-->
    <!--FlexSlider banner-->

    <script defer src="../Js/jquery.flexslider.js"></script>
    <script type="text/javascript">
		$(window).load(function () {
			$('.flexslider').flexslider({
			        animation: "slide",
			                start: function (slider) {
                                $('body').removeClass('loading');
                                }
                                });
                                });
    </script>
    <!--End-slider-script-->
    <!-- OnScroll-Number-Increase-JavaScript -->
    <script src="../Js/jquery.waypoints.min.js"></script>
    <script src="../Js/jquery.countup.js"></script>
    <script>
		$('.counter').countUp();
    </script>
    <!-- //OnScroll-Number-Increase-JavaScript -->
    <!-- light box gallery -->
    <script src="../Js/lightbox-plus-jquery.min.js"></script>
    <!-- //light box gallery -->
    <!-- start-smoth-scrolling -->
    <script type="text/javascript" src="../Js/move-top.js"></script>
    <script type="text/javascript" src="../Js/easing.js"></script>
    <script type="text/javascript">
		jQuery(document).ready(function ($) {
			$(".scroll").click(function (event) {
				event.preventDefault();
				$('html,body').animate({
				        scrollTop: $(this.hash).offset().top
				        }, 900);
				        });
				        });
    </script>
    <!-- start-smoth-scrolling -->
    <!-- here stars scrolling icon -->
    	<script type="text/javascript">
		$(document).ready(function () {

			var defaults = {
				containerID: 'toTop', // fading element id
				containerHoverID: 'toTopHover', // fading element hover id
				scrollSpeed: 1200,
				easingType: 'linear'
			};


			$().UItoTop({
				easingType: 'easeOutQuart'
			});

		});
	</script>
    </html>