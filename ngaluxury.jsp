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
place=request.getParameter("ngapli");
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
        <li>Start/End: Magway/Ngapli</li>
        <li>Vehicle: VIP air-con Bus</li>
        <li>Accomodation: A three-star Hotel</li>
        <li>Meals: Breakfast, Lunch, Dinner</li>
        <li>Locations: Ngapli Beach & surroundig islands, Mrauk-U, Sittwe</li>
        <li><h4>300,000 mmk per person</h4></li>
        <form action="register.jsp">
        <input type="hidden" name="pack" value="Luxury">
        <button class="button">Book</button></form>
        <form action="ngapli.jsp"><button class="button">Cancel</button></form>
    </ul>
    <hr>
    
    <div class="header1">
        <h2><center>Explore to the Sea</center></h2>
        We have mentioned about the ancient sites, caves, waterfalls, mountains and highlands in the previous packages. We are always trying to offer the new destinations and packages for our customers. Now, we are going to explore to the western coast
        of Myanmar to give you the experience about the sea. Our next itineiary is Ngapli Beach, Rakhine State.
    </div><br><br>

    <div>
        <table>
            <tr>
        <td><h2><center>Ngapli Beach</center></h2>
        <center><img src="ngapli.jpg" alt=""></center></td>
        <td><p>Ngapali Beach covers stretches for three kilometres along the Bay of Bengal. The water is clear and the beach clean, quiet and beautiful, making Ngapali Beach one of the best places in Myanmar to relax and unwind.
            Most of the hotels and restaurants in the area are built directly across from Ngapali Beach, making the area easy to navigate. There are several motorcycle rental shops close to the beach, providing a cheap and easy way to get around the area as a tourist.            
        </p></td>
        </tr>
        <tr>
            <td><p>
                Located near the southern end of Ngapali Beach, Jate Taw is a small fishing village. If you're an early riser, you might be able to spot the fishing boats bringing their catch back to shore in the early hours of the morning.
        </p></td>
            <td><h2><center>Jake Taw Fishing Village</center></h2>
            <center><img src="jaketaw.jpg" alt=""></center><br></td>
        </tr>

        <tr>
        <td><h2><center>Pearl Island</center></h2>
        <center><img src="pearl.jpg" alt=""></center></td>
        <td><p>Located a short distance off the southern end of Ngapali Beach, Pearl Island is a popular day trip destination. Boats travel between the beach and Pearl Island frequently, making it easy to access during the daytime.
            Pearl Island's clean, untouched beaches and clear water make it a popular snorkelling spot for people staying in Ngapali Beach.
        </p></td>
        </tr>

        <tr>
        
        <td><p>Located around six kilometres inland from Ngapali Beach, Thandwe is a small but important town on Myanmar's western coast. Thandwe Airport, which is located closer to Ngapali than Thandwe itself, is where you'll arrive if you're travelling to Ngapali by air.
        </p></td>
        <td><h2><center>Thandwe</center></h2>
        <center><img src="thandwe.jpg" alt=""></center></td>
         </tr>

         <tr>
        <td><h2><center>Mrauk-U</center></h2>
        <center><img src="mrauku.jpg" alt=""></center></td>
        <td><p>The abandoned city and hundreds of temples and pagodas at Mrauk U (also spelt Mrauk Oo and pronounced 'Myow Oo' or 'Mrow Oo', depending on Burmese or local Rakhine pronunciation) lie across rolling northern Rakhine State hilltops and form an awe-inspiring sight, whilst providing an experience quite unlike anything else in Myanmar.
        From the 15th to 18th centuries, Mrauk U was the capital of a mighty Arakan kingdom, frequently visited by foreign traders (including Portugese and Dutch), and this is reflected in the grandeur and scope of the structures dotted around its vicinity. But after the First Anglo-Burmese War in 1826, the British moved the regional trading centre down the Kaladan river to Sittwe, and Mrauk U went into decline.
         Today part of its allure lies in its isolation from the rest of the country; the lack of development; and that (for the moment) you are more likely to bump into a cow or a goat than into another tourist.
        </p></td>
    </tr>

        <tr>
        <td><p>
            Sittwe (sometimes spelt Sittway) is the capital of Rakhin State and a port city on the Bay of Bengal at the mouth of the Kaladan River. It was an important trade centre during colonial times (when it was known as Akyab). For most travellers it is a stop-off point on their way to Mrauk U, but its sea views over the Bay of Bengal, markets and spicy local dishes are interesting diversions.
    
        </p></td>
        <td><h2><center>Sittwe</center></h2>
        <center><img src="sittwe.jpg" alt=""></center></td>
    </tr>
    </div>
</table>
    <div class="footer1">
        <p><a href="#">Privacy Policy</a>&nbsp;&nbsp;&nbsp;<a href="#">Terms and Conditions</a>&nbsp;&nbsp;&nbsp;<a href="#">Contact us</a></p>
        <h3>&copy;Travel & Explore 2023</h3>
      </div>

</body>
</html>