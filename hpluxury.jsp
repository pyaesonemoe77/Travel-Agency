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
</style>
</head>
<body>

<%!String name, email, place; %>
<%
place=request.getParameter("hpaan");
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
<h1 class="header">Luxury Package</h1>
<ul class="header1">
    <li>Duration: 3 Days/2 Nights</li>
    <li>Start/End: Magway/Hpa-An</li>
    <li>Vehicle: VIP Air-con Bus</li>
    <li>Accomodation: A three-star Hotel</li>
    <li>Meals: Breakfast, Lunch, Dinner</li>
    <li>Locations: 15+ places to visit arranged by the Agency, KyaukKaLat Pagoda & KawKaThaung Cave</li>
    <li><h4>300,000 mmk per person</h4></li>
    <form action="register.jsp">
    <input type="hidden" name="pack" value="Luxury">
    <button class="button">Book</button></form>
    <form action="hpaan.jsp"><button class="button">Cancel</button></form>
</ul>
<hr>
<div class="header1">
    <h2><center>Best Places to Visit in Hpa-An</center></h2>
    The capital city of Kayin State, Hpa An is a pretty riverside town surrounded by dramatic limestone karst mountains. Although it is the capital city of a state and located only only 5.5 hours' drive from Yangon, Hpa An is a laid back town which helps travellers to rewind and take a much-deserved break from daily life.
     The Than Lwin River and the surrounding lush green paddy fields present a picture postcard scenery, especially during sunset. Several caves surround the town, some of which have been converted into pagodas. From natural swimming pools to pagodas perched precariously on rocks, Hpa An offers a lot of things to explore during a vacation in this town.
</div><br><br>

<div>
    <table>
    <tr>
    <td><h2><center>Mount Zwegabin</center></h2>
    <center><img src="zwegabin.jpg" alt=""></center></td>
    <td><p>Mt. Zwegabin at 722 metres height is one of the most sacred mountains in Myanmar. Although the 2-hour climb to the top is steep, the effort is rewarded by the fabulous views from Kayin's most famous landmark. Visitors who wish to enjoy the sunset can spend the night in the monastery atop the mountain.
         Thousands of large statues of Buddha can be seen at the foot of the mountain.
    </p></td>
    </tr>

    <tr>
    <td><p>
        Mount Taung Wine (literally translates to 'round mountain'), is a mountain in Myanmar. It is located to the east of Hpa-An, Kayin State. The top of Taung Wine is 313 metres (1027 ft) above sea level. At the summit of Taung Wine Hill, Lawkawidu Pagoda marks the top.
         Taung Wine is a tourist destination and famous for its views and natural environment. After passing through 3 scenic spots while climbing, there is a steel stairway that has a slight resemblance to the Stairway to Heaven stairs in Hawaii, that goes up to the top of the mountain.
    </p></td>
    <td><h2><center>Taung Wine Pagoda</center></h2>
    <center><img src="taungwine.jpg" alt=""></center><br></td>
    </tr>

    <tr>
    <td><h2><center>Kyone Htaw Waterfall</center></h2>
    <center><img src="kyonehtaw.jpg" alt=""></center></td>
    <td><p>Kyone Htaw waterfall is next to Htiklawtho and is located at HoaingBwe town in Kayin State. KyoneHtaw waterfall is surrounded by a pristine forest. The waterfall is becoming a popular attraction for both local and forgein tourists who are drawn by the naturally green-coloured water.
         The best time to visit is at the drier times of the year.
    </p></td>
    </tr>

    <tr>
    <td><p>Saddan Cave is located at the southernmost part of Zwekabin mountain range, on the eastern bank of Thanlwin river, around 32 km from Hpa An. It has a two-sided mouth in a rectangular shape with is 107 metres long and 10 metres high. It is a walkthrough cave hosting dozens of Buddha statues, a couple of pagodas and some newer day wall carvings.
    </p></td>
    <td><h2><center>Saddan Cave</center></h2>
    <center><img src="saddan.jpg" alt=""></center></td>
    </tr>

    <tr>
    <td><h2><center>KyaukKaLat Pagoda</center></h2>
    <center><img src="kyaukkalat.jpg" alt=""></center></td>
    <td><p>KyaukKaLat is a pagoda perched atop a sheer rock that rises out of an artificial lake. It is topped with a golden stupa making it unique. It was built near Hpa-An and surrounded by mountains and farmland. From the rock there are great views of the surrounding countryside and near by Mount Zwegabin. Many people visit to enjoy the sunset from there.
    </p></td>
    </tr>

    <tr>
    <td><p>Kawkathaung Cave is located around 1 km south of Hpa An. It is semicircular in shape with a width of 30 metres. The cave has 28 images of Buddha in the row on both sides of the entrance. This stunning cave has innumerable stalactites and stalagmites presenting a breathtaking view to visitors.  
    </p></td>
    <td><h2><center>KawKaThaung Cave</center></h2>
    <center><img src="kawkathaung.jpg" alt=""></center></td>
    </tr>
</div>
</table>
<div class="footer1">
    <p><a href="#">Privacy Policy</a>&nbsp;&nbsp;&nbsp;<a href="#">Terms and Conditions</a>&nbsp;&nbsp;&nbsp;<a href="#">Contact us</a></p>
    <h3>&copy;Travel & Explore 2023</h3>
  </div>

</body>
</html>