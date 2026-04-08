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
<%!String name, email, place, pack; %>
<%
place=request.getParameter("bagan");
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

Cookie ckpack=new Cookie("pack",pack);
response.addCookie(ckpack);
%>
    <h1 class="header">Budget Package</h1>
    <ul class="header1">
        <li>Duration: 3 Days/2 Nights</li>
        <li>Start/End: Magway/Bagan</li>
        <li>Vehicle: Mini-Bus</li>
        <li>Accomodation: Guest House</li>
        <li>Meals: Lunch & Dinner</li>
        <li>Locations: 10+ places to visit arranged by the Agency</li>
        <li><h4>85,000 mmk per person</h4></li>
        <form action="register.jsp">
        <input type="hidden" name="pack" value="Budget">
        <button class="button">Book</button></form>
        <form action="bagan.jsp"><button class="button">Cancel</button></form>
    </ul>
    <hr>
    
    <div class="header1">
        <h2><center>Best Places to Visit in Bagan</center></h2>
        As the recorded document, there are 4446 Buddhist temples, pagodas, and monasteries in Bagan existed from the 11th to 13th century. 
        However, many historical sites in Bagan have been badly damaged by climate through time. Nowadays, 3822 maintaining pagodas and ruins offer us one of the world's richest archaeological sites to visit in Bagan tour packages.
         All visitors go to Bagan wanting to see the time-honored works here. Each of the sanctuaries in Bagan has its own mark, so it is not fair to say which the temple or pagoda is the best to visit.
          In a Bagan tour, visitors can enjoy various activities and a collection of worth visiting Bagan attractions:
    </div><br><br>

    <div>
        <table>
            <tr>
        <td><h2><center>Shwezigon Pagoda</center></h2>
        <center><img src="shwezigon.jpg" alt=""></center></td>
        <td><p>Among thousands of sacred ancient pagodas in Bagan, Myanmar, Shwezigon - a renowned pagoda that is most attracted to tourists while traveling to Bagan. The temple reflects the ancient religious architecture and sanctuary of Myanmar.
             Obviously, your Bagan day tour will not miss an opportunity to transfer you to this impressive pagoda. Built-in the 11th century, this is a model pagoda for temples built later in Myanmar. This pagoda, a Buddhist religious place, is believed to enshrine the forehead and collarbone of Gautama Buddha.
             For outstanding architecture, luxury and splendor, many tourists comment that Shwezigon is similar to the famous Shwedagon Pagoda in Yangon.
            Therefore, the charm of the pagoda will definitely captivate your soul.
        </p></td>
    </tr>
        <tr>
            <td><p>
            King Anawrahta had managed to acquire a Buddha tooth relic from the King of Sri Lanka. When the relic arrived by boat the King waded into the waters of the Irrawaddy river to welcome the relic. Initially the relic was enshrined in the Royal Palace, until a pagoda to hold it was built.
            According to ancient chronicles, the tooth was then put in a shrine on the back of a white elephant, which was then set loose. Wherever the elephant would stop and kneel down, the pagoda was to be build. The elephant stopped at the spot where currently the Shwezigon pagoda stands.
            Miraculously a second tooth appeared, which was likewise put on top of an elephant, that this time stopped and kneeled down further South on the banks of the Irrawaddy river.
            At this spot the Lawkananda pagoda was built and the relic was enshrined within it.
        </p></td>
            <td><h2><center>Lawka Nanda Pagoda</center></h2>
            <center><img src="lawkananda.jpg" alt=""></center><br></td>
        </tr>

        <tr>
        <td><h2><center>Tant Kyi Taung Pagoda</center></h2>
        <center><img src="tantkyitaung.jpg" alt=""></center></td>
        <td><p>This pagoda included one of the Swal Daw Lay Su (The Four Buddha Tooth)means that is you visit and pray four pagodas within one day before noon ,the wish you make will be fulfilled. The another three are in Shwe Zi Gon,Law Ka Nandar and Tuyin Taung. Very nice mountain view and can see Ayeyaawaddy River on this pagoda.To reach to this Pagoda ,you have to take a car and boat.
            It take about 45 minutes to arrive pagoda from Bagan Buu Hpaya or Law Ka Nanda pagoda Side,because it is located at the another side of Bagan.
            You must see the Bagan beautiful sunrise and sunset from this Buddha temple. Once here the White Elephant is popular, also quite rare, so don't miss to take a photo.
        </p></td>
        </tr>

        <tr>
        
        <td><p>Similar to Tantkyi Taung Pagoda, another famous pagoda in the Bagan region is the Tuyin Taung Pagoda. Tuyin Taung Pagoda was built during A.D 1059 by King Anawrahta. King Vizaraba from Sri Lanka donated one of Buddha's tooth relic and King Anawrahta duplicated with another one and embedded in the sacred place inside this pagoda.
           There are 32 statues of elephants made in ratio to different directions at the base of the pagoda. It is an octagonal shaped designed platform on which the pagoda resides. Many years passed by but still the pagoda is maintained by time to time.
           There is a saying that if one could go and pay homage to Shwezigon pagoda, Tantkyi Taung pagoda, Tuyin Taung pagoda and Lawka Nandar pagoda in a single day, a wish comes true.   
        </p></td>
        <td><h2><center>Tuyin Taung Pagoda</center></h2>
        <center><img src="tuyintaung.jpg" alt=""></center></td>
         </tr>

         <tr>
        
    </div>
</table>
    <div class="footer1">
        <p><a href="#">Privacy Policy</a>&nbsp;&nbsp;&nbsp;<a href="#">Terms and Conditions</a>&nbsp;&nbsp;&nbsp;<a href="#">Contact us</a></p>
        <h3>&copy;Travel & Explore 2023</h3>
      </div>

</body>
</html>