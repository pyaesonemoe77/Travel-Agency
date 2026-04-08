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
place=request.getParameter("mandalay");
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
        <li>Start/End: Magway/Mandalay</li>
        <li>Vehicle: VIP air-con Bus</li>
        <li>Accomodation: A three-star Hotel</li>
        <li>Meals: Breakfast, Lunch, Dinner</li>
        <li>Locations: 15+ places to visit arranged by the Agency, Inwa & Sagaing</li>
        <li><h4>300,000 mmk per person</h4></li>
        <form action="register.jsp">
        <input type="hidden" name="pack" value="Luxury">
        <button class="button">Book</button></form>
        <form action="mandalay.jsp"><button class="button">Cancel</button></form>
    </ul>
    <hr>
    
    <div class="header1">
        <h2><center>Best Places to Visit in Mandalay</center></h2>
        Mandalay is the second-largest city in Myanmar, after Yangon. Located on the east bank of the Irrawaddy River. Mandalay was founded in 1857 by King Mindon, replacing Amarapura as the new royal capital of the Konbaung dynasty. It was Burma's final royal capital before the kingdom's annexation by the British Empire in 1885. Under British rule, Mandalay remained commercially and culturally important despite the rise of Yangon, the new capital of British Burma.
        The city suffered extensive destruction during the Japanese conquest of Burma in the Second World War. In 1948, Mandalay became part of the newly independent Union of Burma. Today, Mandalay is the economic centre of Upper Myanmar and considered the centre of Burmese culture. A continuing influx of illegal Chinese immigrants, mostly from Yunnan, since the late 20th century, has reshaped the city's ethnic makeup and increased commerce with China. Despite Naypyidaw's recent rise, Mandalay remains Upper Myanmar's main commercial, educational and health center.
    </div><br><br>

    <div>
        <table>
            <tr>
        <td><h2><center>Kuthodaw Pagoda</center></h2>
        <center><img src="kuthodaw.jpg" alt=""></center></td>
        <td><p>Kuthodaw Pagoda is modelled on Shwezigon pagoda in Bagan. The world's largest book is situated inside the pagoda and there are 729 marble slabs in the complex. Each shrine includes one marble slab having 153cm tall with the wide of 107cm and inscribed with the text of Tripitaka namely the Sutta Pitaka, the Vinaya Pitaka and Abhodhamma Pitaka on both sides. The white shrine lies in row around the compound of the pagoda with wide corridors to walk through. At the centre of the compound is a golden stupa with 72m height.
             The Kuthodaw Pagoda is also a listed item in UNESCO World heritage sites and is registered in2013.
        </p></td>
        </tr>
        <tr>
            <td><p>
                According to legend, this image's story came during the ancient kingdoms of Myanmar. To spread Buddhism, the Gautama Buddha visited Dhanyawadi (the ancient capital city of Rakhine State), and then welcomed and paid homage by Rakhine King, Princess, and local people. They deeply immersed in the Buddha’s teachings and so, the King requested to leave his image for people to worship. For this, Buddha molded a lifelike Image for the devotion of all the people. After looking the own lifelike Image, Buddha imbued the image with his spiritual essence for about 7 times and stated that this image would last for 5000 years instead of him. And later, the crown prince of the Konbaung Dynasty, Thato Minsaw conquered Rakhine and brought the Image to Amarapura and then moved it to Mandalay.
                 Nowadays, many local people and foreigners believed it as one of the most famous pilgrimage sites of Mandalay.
        </p></td>
            <td><h2><center>Mahamyatmuni Pagoda</center></h2>
            <center><img src="mahamyatmuni.jpg" alt=""></center><br></td>
        </tr>

        <tr>
        <td><h2><center>Mandalay Royal Palace</center></h2>
        <center><img src="palace.jpg" alt=""></center></td>
        <td><p>The formal name of Mandalay Royal Palace is Mya Nan San Kyaw. It is surrounded by four 2km-long walls with a total of 48 turrets and 12 gates which is a symbol of 12 months per year, 4 bridges representing 4/5 weeks per month, and by a moat which has 64m wide and 4.5m deep. Each of 12 gates represent each sign of the zodiac. Much of the palace was destroyed during the World War II by fire and has been rebuilt in 1990-95. The citadel is bounded by a charming 60m-wide moat with many bridges which keeps the large complex including audience halls, throne halls, a monastery, a watch tower, a court building, a tooth relic building. It is also surrounded by high walls, moat, water, and gardens.
             The British army used the royal halls as military workplace, camps.
        </p></td>
        </tr>

        <tr>
        
        <td><p>U Pein's Bridge, the longest teak footbridge is spanning in the width of the Taungthaman Lake. This winding which has 1.2 kilometre marvel long is 200 years olds. However, U Bein Bridge is still sturdy, in particular, a testament to the strength of the teak used in its construction. The story began in 1859 when King Mindon decided to move his capital from Amarapura to Mandalay. As wanted to reuse as much material from Amarapura as possible for the construction of Mandalay.
             During the relocation of the new capital the local mayor of Amarapura was able to salvage some of the teak wood from Inwa Palace. With over 1000 pillars, U Bein began constructing the bridge across Taungthaman Lake. This reduced the time people took to move between two banks of the lake.
             Then the name U Bein was set as the name of the bridge. The structure of the bridge seems to be flat type but actually slight curve. The U Bein Bridge is supported by over a thousand teak pillars. However, time after time, some pillars have been worn by the water and need concrete supports. The surface planks are from the old royal palace of Inwa, a former Myanmar capital; therefore, this U Bein has a great historical story.
        </p></td>
        <td><h2><center>U Pein's Bridge</center></h2>
        <center><img src="upein.jpg" alt=""></center></td>
         </tr>

         <tr>
        <td><h2><center>Inwa</center></h2>
        <center><img src="inwa.jpg" alt=""></center></td>
        <td><p>Inwa formerly known as "Ava", is an ancient imperial capital of successive Burmese kingdoms from the 14th to 19th centuries. Throughout history, it was sacked and rebuilt numerous times. The capital city was finally abandoned after it was destroyed by a series of major earthquakes in March 1839. Though only a few traces of its former grandeur remain today, the former capital is a popular day-trip tourist destination from Mandalay.
        </p></td>
    </tr>

        <tr>
        <td><p>
            Sagaing, town, central upper Myanmar (Burma), on the Irrawaddy River. It lies opposite the historical site of Ava and 10 miles (16 km) southwest of Mandalay. Once the capital of Myanmar (1760-64), it occupies the southern end of a north-south ridge dotted with white pagodas, including the round-domed Kaunghmudaw, built in 1636. The Irrawaddy parallels the ridge and turns westward at Sagaing, at which a bridge (3,940 feet [1,200 m]) crosses to Ava on the east bank; it is the only bridge across the Irrawaddy and carries the Mandalay-Myitkyinā railway and road traffic.
             Sagaing is essentially a river port trading in cotton, sesame, salt, and fruit. It is also at the head of a rail line west to Monywa on the Chindwin River.
        </p></td>
        <td><h2><center>Sagaing</center></h2>
        <center><img src="myatheintan.jpg" alt=""></center></td>
    </tr>
    </div>
</table>
    <div class="footer1">
        <p><a href="#">Privacy Policy</a>&nbsp;&nbsp;&nbsp;<a href="#">Terms and Conditions</a>&nbsp;&nbsp;&nbsp;<a href="#">Contact us</a></p>
        <h3>&copy;Travel & Explore 2023</h3>
      </div>

</body>
</html>