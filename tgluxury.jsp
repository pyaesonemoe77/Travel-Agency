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

<%!String name, email,place; %>
<%
place=request.getParameter("taunggyi");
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

Cookie ckPlace=new Cookie("place",place);
response.addCookie(ckPlace);
%>
<h1 class="header">Luxury Package</h1>
<ul class="header1">
    <li>Duration: 3 Days/2 Nights</li>
    <li>Start/End: Magway/Taunggyi</li>
    <li>Vehicle: VIP Air-con Bus</li>
    <li>Accomodation: A three-star Hotel</li>
    <li>Meals: Breakfast, Lunch, Dinner</li>
    <li>Locations: 15+ places to visit arranged by the Agency, Inle Lake & Pindaya</li>
    <li><h4>300,000 mmk per person</h4></li>
    <form action="register.jsp">
    <input type="hidden" name="pack" value="Luxury">
    <button class="button">Book</button></form>
    <form action="taunggyi.jsp"><button class="button">Cancel</button></form>
</ul>
<hr>
<div class="header1">
    <h2><center>Best Places to Visit in Taunggyi</center></h2>
    Set spectacularly on a mountain ridge, Taunggyi the capital of Shan State and home to a large number of traditional ethnic tribes, including the Intha and the Pa-O - who in fact outnumber Shan here.
    The city hosts a bustling market, where you will find large numbers of Pa-O, instantly recognisable by the colourful towels that the women wear on their heads. There are also a variety of tasty local Shan dishes to be tried out, as well as a range of wines at the nearby Aythaya vineyard. 
    The dazzling fire balloon festival that takes place in November and the thousands of pagodas that can be found nearby at Kakku are other reasons to visit 
</div><br><br>

<div>
    <table>
    <tr>
    <td><h2><center>Kaku Pagoda</center></h2>
    <center><img src="kaku.jpg" alt=""></center></td>
    <td><p>The Kaku pagodas is a pagoda complex in the hills overlooking the valley South East of Inle Lake. The remote site, only recently opened to visitors, is located in Pa-Oh territory, a people related to the Karen.
    </p></td>
    </tr>

    <tr>
    <td><p> On the southern outskirts of town, this huge white temple complex has a gilded corncob stupa that pays tribute to the Ananda Pahto in Bagan. Local people celebrate Thindingyut and also Tasaung Taing Yellow Rope Offering ceremony every year.
    </p></td>
    <td><h2><center>Sulamuni Pagoda</center></h2>
    <center><img src="sulamuni.jpg" alt=""></center><br></td>
    </tr>

    <tr>
    <td><h2><center>St.Joseph's Cathedral</center></h2>
    <center><img src="st.jpg" alt=""></center></td>
    <td><p>St. Joseph's Cathedral,also known simply as the Taunggyi Cathedral, is the seat of the Roman Catholic Archdiocese of Taunggyi, in the Shan State of Myanmar. The cathedral church is located on 82nd Street between 25th & 26th Streets in Taunggyi.
        It was established as the Parish of St. Joseph in 1873, and rebuilt in 1951. It was elevated to cathedral status upon the erection of the Diocese of Taunggyi in 1961, and remained cathedral when Pope John Paul II created Taunggyi as a metropolitan archdiocese in 1998 through the bull Ipso optime.
         Cathedral has undergone several renovations and restorations. It is under the pastoral responsibility of Bishop Basilio Athai.
    </p></td>
    </tr>

    <tr>
    <td><p>Htan San Cave was discovered by a young monk. Like all caves it was transformed into a buddhist temple, but this one is less overstuffed with buddhas than others. Its a large passage up to 10 m high and it has a cave river, which makes the floor wet and slippery. This seems to be the reason why you are allowed to keep your shoes, quite a thing for westerners. There are spacious chambers which are 100 m wide and 10 m high.
         And there is a lot of clay which is formed into small pagodas by worshippers, who place them on the walls as meritorious deeds. The caretaker of the cave is an elderly novice. According to legend he vowed to cut off a finger if he was successful in his meditation. He was successful and the finger came off. This was actually not a wise decision, as you can only become a full monk if you are whole and complete. So he stayed a novice. For some reason such stories are rather common in Myanmar.
    </p></td>
    <td><h2><center>HtanSan Caves</center></h2>
    <center><img src="htansan.jpg" alt=""></center></td>
    </tr>

    <tr>
    <td><h2><center>Inle Lake</center></h2>
    <center><img src="inle.jpg" alt=""></center></td>
    <td><p>Inle Lake is the second largest lake in Myanmar and is located at the heart of the country. The lake is surrounded by mountains on all sides offering a breathtaking natural view. The area is rich in animals and plant species and you can see some of the rarest species here. The lake is home to several ethnic tribes of Myanmar who follow well-preserved traditions and cultures.
         Inle Lake is one of the must-visit places in Myanmar. A visit will provide you with an opportunity to interact with locals and learn some of their traditional ways of planting, fishing, cooking and making handicrafts. The villagers are warm and friendly who are keen to to open up to tourists. You will feel their warmth when you interact with them. Explore Inle and discover nature as you have never seen before.
    </p></td>
    </tr>

    <tr>
   <td><p>The Pindaya cave is an important pilgrimage site for Burmese Buddhists and an attractive, unusual sights for tourists.
        The cave is set in a limestone hill in Central Burma not far from Inle Lake. The hill contains three caves, only one of which is open to the public. This cave that is about 150 meters long contains thousands of Buddha images in various styles and from different eras from the early Konbaung dynasty era to present day.
        Every small corner and nook of the cave is cramped with Buddha images up to the ceiling. Between the images are also a number of small pagodas as well as stalagmites and stalactites.
        During the course of several centuries thousands of Buddha images have been put inside the cave. Many statues bear the name of the person who donated it. The number of images is constantly growing since people are still adding more, by now there about 9,000. 
    </p></td> 
    <td><h2><center>Pindaya Caves</center></h2>
    <center><img src="pindaya.jpg" alt=""></center></td>
    </tr>
    
</div>
</table>
<div class="footer1">
    <p><a href="#">Privacy Policy</a>&nbsp;&nbsp;&nbsp;<a href="#">Terms and Conditions</a>&nbsp;&nbsp;&nbsp;<a href="#">Contact us</a></p>
    <h3>&copy;Travel & Explore 2023</h3>
  </div>

</body>
</html>