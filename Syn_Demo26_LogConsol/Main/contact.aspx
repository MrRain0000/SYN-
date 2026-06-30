<%@ Page Title="" Language="vb" AutoEventWireup="false" MasterPageFile="~/Main/MasterPageDemo.Master" Inherits="ISWIFT.Sys.Web.APage" %>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentHeader" runat="server">
 <style>@import url('https://fonts.googleapis.com/css2?family=Poppins:wght@100;200;300;400;500;600;700;800;900&display=swap');
*{
    margin: 0;
    padding: 0;
    box-sizing: border-box;
    font-family: 'Poppins', sans-serif;
}

.container{
    min-height: 63vh;
   
    display: flex;
    justify-content: center;
    align-items: center;
	margin-bottom:15px;

}

.container form{
    width: 570px;
    height: 400px;
    display: flex;
    justify-content: center;
    box-shadow: 20px 20px 50px rgba(0,0,0,0.5);
    border-radius: 15px;
    background: rgba(255,255,255,0.1);
    backdrop-filter: blur(10px);
    flex-wrap: wrap;
}

.container form h1{
    color: #fff;
    font-weight: 500;
    margin-top: 20px;
    width: 500px;
    text-align: center;
}

.container form input{
    width: 290px;
    height: 40px;
    padding-left: 10px;
    outline: none;
    border: none;
    font-size: 15px;
    margin-bottom: 10px;
    background: none;
    border-bottom: 2px solid #fff;
}

.container form input::placeholder{
    color: #ddd;
}

 

.container form h4{
    color: #fff;
    font-weight: 300;
    width: 600px;
    margin-top: 20px;
}

.container form textarea{
    background: none;
    border: none;
    border-bottom: 2px solid #fff;
    color: #fff;
    font-weight: 200;
    font-size: 15px;
    padding: 10px;
    outline: none;
    
    max-width: 600px;
    min-height: 80px;
    max-height: 80px;

}

textarea::-webkit-scrollbar{
    width: 1em;
}

textarea::-webkit-scrollbar-thumb{
    background-color: rgba(194,194,194,0.713);
}

.container form #button{
    border: none;
    background: #fff;
    border-radius: 5px;
     
    font-weight: 600;
    font-size: 20px;
    color: #333;
    width: 100px;
    padding: 0;
    
    margin-bottom: 30px;
    transition: 0.3s;
	 
}

.container form #button:hover{
    opacity: 0.7;
}

</style> 
  <style>
    
    * {
  -webkit-box-sizing: border-box;
  box-sizing: border-box
}

body {
background: #fff;
 
 
   font-family: "Poppins", -apple-system, BlinkMacSystemFont, "Segoe UI", Roboto, "Helvetica Neue", Arial, sans-serif, "Apple Color Emoji", "Segoe UI Emoji", "Segoe UI Symbol", "Noto Color Emoji";
  
}

/* Đảm bảo biểu mẫu liên hệ phản hồi trên màn hình nhỏ */
@media (max-width: 768px) {
  .container form {
    padding: 20px; /* Thêm padding để tránh bị chồng chéo trên điện thoại */
	

     

  }
    .control-label.footer-heading{
  width: 357px;
  }
  .container form h1 {
    font-size: 24px; /* Điều chỉnh kích thước tiêu đề */
  }
  
  .container form input[type="text"],
  .container form input[type="email"],
  .container form textarea {
    width: 100%; /* Điều chỉnh chiều rộng của các trường nhập liệu */
    margin-bottom: 10px; /* Khoảng cách giữa các trường */
  }
  
  .container form textarea {
    height: 120px; /* Điều chỉnh chiều cao của ô văn bản */
	 
	color: #fff;
  }
  .map {
  display:none;
  }
  .t1 {
  display:none;
  }
}

   </style> 
   
   
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentBody" runat="server">
 
<header>
<div class="carousel-inner" style="height: 600px;">
    <div class="carousel-item active">
      <video class="banner-background banner-video" playsinline="" autoplay="" muted="" loop="" alt="First slide" style="width: 100%;">
        <source src="../Images/video/truck.mp4" alt="First slide"style="width: 100%;">
      </video>
       
      
      <div class="carousel-caption d-none d-md-block" style="top:30%">
        <h1>WINWAY LOGISTICS</h1>
        <p>CLIENT SATISFACTION IS OUR BUSINESS</p>
      </div>
    </div>
    </div>

    
 

 
<body>
  <section class="contact">
    <div class="content " style="text-align:center;">
      <h2>Contact Us </h2>
      <p>Let us know how can we help.</p>
    </div>
     
   <div class="container" style="background:url('../Js/Schema/images/bg.png'); color:antiquewhite;">
        <form action="https://formsubmit.co/info.winwaylog@gmail.com" method="POST">
            <h1 class="t1">Contact Us Form</h1>
            <input type="text" id="firstName" placeholder="First Name" required>
            <input type="text" id="lastName" placeholder="Last Name" required>
            <input type="email" id="email" placeholder="Email" required>
            <input type="text" id="mobile" placeholder="Mobile" required>
             
            <textarea placeholder="Nhập câu hỏi" required></textarea>
            <input type="submit" value="Send" id="button">
        </form>
    </div> 
<div class="">	
</div>  
	 <div class="contactInfo">
     
      </div>
  <iframe src="https://www.google.com/maps/embed?pb=!1m14!1m8!1m3!1d7838.697830760535!2d106.746679!3d10.784566!3m2!1i1024!2i768!4f13.1!3m3!1m2!1s0x31752574b2a53059%3A0x790a93730db85c2b!2sThe%20Sun%20Avenue%20-%20Th%C3%A1p%20SAV2!5e0!3m2!1svi!2sus!4v1686115079948!5m2!1svi!2sus" width="800" height="600" style="border:0;" allowfullscreen="" loading="lazy" class="map" referrerpolicy="no-referrer-when-downgrade"></iframe> </section>
</body>


  
   <!---banner-->
   <script>
    function sendmail() {
  var name = $("#Name").val();
  var email = $("#Email").val();
  var message = $("#Message").val();

  var Body =
    "Name: " + name + "<br>Email: " + email + "<br>Message: " + message;

  Email.send({
    SecureToken: "fbf31702-bb7f-4a4e-9c1c-4ccf17ee777f",
    To: email,
    From: "contact@sitesoch.com",
    Subject: "New message" + name,
    Body: Body
  }).then((message) => {
    //console.log (message);
    if (message == "OK") {
      alert("Your mail has been send. Thank you for connecting.");
    } else {
      console.error(message);
      alert("There is error at sending message. ");
    }
  });
}

   </script>
</asp:Content>
 