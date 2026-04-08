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
    <h1 class="header">Normal Package</h1>
    <ul class="header1">
        <li>Duration: 3 Days/2 Nights</li>
        <li>Start/End: Magway/Ngapli</li>
        <li>Vehicle: Air-con Bus</li>
        <li>Accomodation: A one-star Hotel</li>
        <li>Meals: Breakfast, Lunch, Dinner</li>
        <li>Locations: Ngapli Beach & surroundig islands</li>
        <li><h4>160,000 mmk per person</h4></li>
        <form action="register.jsp">
        <input type="hidden" name="pack" value="Normal">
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
        
    </tr>
    </div>
</table>
    <div class="footer1">
        <p><a href="#">Privacy Policy</a>&nbsp;&nbsp;&nbsp;<a href="#">Terms and Conditions</a>&nbsp;&nbsp;&nbsp;<a href="#">Contact us</a></p>
        <h3>&copy;Travel & Explore 2023</h3>
      </div>

</body>
</html>