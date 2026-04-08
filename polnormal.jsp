<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Package</title>
<style>
    body{
        background-color: #E6E6FA;
    }
    main{
        margin: 0;
        padding: 0;
       
    }
    .header{
        font-family: Verdana, Geneva, Tahoma, sans-serif;
        font-weight: bold;
        color: rgb(22, 49, 49);
        text-align: center;
        background-color:  #B0C4DE;
        padding: 20px;
        margin: 0;
        
    }
    .header1{
        font-family:'Franklin Gothic Medium', 'Arial Narrow', Arial, sans-serif;
        font-size: large;
       
        

    }
    a{text-decoration: none;
    color: rgb(26, 39, 49);}
   a.active{color: aqua;}

   button{
    background-color: #E6E6FA;
    border-radius: 5px;
    padding: 5px 10px;
    margin: 4px 2px;
    text-decoration: none;
    cursor: pointer;
    font-size: 15px;
    
    
   }

   .button:hover{
    background-color: rgb(255, 255, 255);
   }

   .buttonactive{
    background-color:  rgb(255, 255, 255);
   }
   img{
       width: 600px;
       height: 400px;
    }
    footer {
font-family: Verdana, Geneva, Tahoma, sans-serif;
text-align: center;
padding: 20px;
background-color:  #E6E6FA;
color: rgb(22, 49, 49);
}
.footer1 {
font-family: Verdana, Geneva, Tahoma, sans-serif;
text-align: center;
background-color:  #B0C4DE;
color: rgb(22, 49, 49);
padding: 10px;
margin: 0;
}
td{text-align: justify;}
p{font-size: 20px;}
</style>
</head>
<body>
<%!String name, email, place; %>
<%
place=request.getParameter("pyinoolwin");
Cookie[] ck=request.getCookies();
if(ck!=null){
	for(Cookie c:ck){
		if(c.getName().equals("name")){
			 name=c.getValue();
			}
		if(c.getName().equals("email")){
			 email=c.getValue();
			}
	}
}
Cookie ckName=new Cookie("name",name);
response.addCookie(ckName);

Cookie ckEmail=new Cookie("email",email);
response.addCookie(ckEmail);

Cookie ckplace=new Cookie("place",place);
response.addCookie(ckplace);
%>
<h1 class="header">Normal Package</h1>
<ul class="header1">
    <li>Duration: 3 Days/2 Nights</li>
    <li>Start/End: Magway/Pyin Oo Lwin</li>
    <li>Vehicle: Air-con Bus</li>
    <li>Accomodation: A one-star Hotel</li>
    <li>Meals: Breakfast, Lunch, Dinner</li>
    <li>Locations: 15+ places to visit arranged by the Agency</li>
    <li><h4>160,000 mmk per person</h4></li>
    <form action="register.jsp">
    <input type="hidden" name="pack" value="Normal">
    <button class="button">Book</button></form>
    <form action="pyinoolwin.jsp"><button class="button"><a href="pyinoolwin.html">Cancel</a></button></form>
</ul>
<hr>
<div class="header1">
    <h2><center>Best Places to Visit in Pyin Oo Lwin</center></h2>
    Pyin Oo Lwin or Pyin U Lwin is a quaint hill station located about 67 kilometres east of Mandalay. It is a small town nestled in the Shan Hills, showing a strong influence of the colonial culture. It was the summer capital during British rule and has preserved its history over the years. The wooden structures and horse-driven carriages in Pyin Oo Lwin will surely take you back to old England.
     It is an ideal place to escape from the strong heat of Mandalay.
</div>
<div><br><br>
    <table>
    <tr>
    <td><h2><center>Peik Chin Myaung Cave</center></h2>
    <center><img src="peikchinmyaung.jpg" alt=""></center></td>
    <td><p>Peik Chin Myaung Cave (also known as Maha Nandamu Cave) is located on the Lashio road near Wetwun village, 12 miles east of Pyin Oo Lwin town. It is a limestone cave estimated between 230 million and 310 million years old. The cave is called Peik Chin Myaung as plenty of Peik Chin plants used to grow there. The entrance of the Peik Chin Myaung cave is about 20 ft wide and 1,600 ft long.
         The long cave is filled with so many Buddha images and pagodas in various sizes and position at every corners and niches.
    </p></td>
    </tr>

    <tr>
    <td><p>The building of this Pagoda has a history of its own. The reason was that three marble Buddha Images sculpted in Mandalay were being transported to their planned destination in China. On this journey, one of the Buddha statues fell down from the truck and could not be reloaded due to its weight. After many attempts, this Image was left behind and the other two were taken on their way.
         A local Buddhist monk decided he would try faith. He sat for 7 days on this image and preached to the locals and recited teachings of Buddha. After 7 days the image was apparently easily lifted and placed in its current location and the local people built a pagoda as an offering to Buddha.
    </p></td>
    <td><h2><center>Mahar Annt Htoo Kan Thar Pagoda</center></h2>
    <center><img src="maha.jpg" alt=""></center><br></td>
    </tr>

    <tr>
    <td><h2><center>Anisakan Waterfall</center></h2>
    <center><img src="anisakan.jpg" alt=""></center></td>
    <td><p>At an impressive 120m tall, this waterfall is genuinely extremely impressive and a little terrifying if you get up close. The spray from the waterfalls dampens everything in the area. The ominous plunge pool is not safe for swimming. A visit to Anisakan waterfall is a must do if you are in Pyin Oo Lwin.
    </p></td>
    </tr>

    <tr>
    <td><p> Purcell Tower stands in the heart of the town, Pyin Oo Lwin. The clock was one of the few made in 1934 by Gillete and Johnson Co. of England in commemoration of the Silver Jubilee of the reign of King George V of Britain.
    </p></td>
    <td><h2><center>Purcell Tower</center></h2>
    <center><img src="tower.jpg" alt=""></center></td>
    </tr>

    
</div>
</table>
<div class="footer1">
    <p><a href="#">Privacy Policy</a>&nbsp;&nbsp;&nbsp;<a href="#">Terms and Conditions</a>&nbsp;&nbsp;&nbsp;<a href="#">Contact us</a></p>
    <h3>&copy;Travel & Explore 2023</h3>

  </div>

</body>
</html>