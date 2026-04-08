<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Document</title>
    <style>
        body{
            background-color: #B0C4DE;
            padding: 0;
            margin: 0;  
        }
        main{
            margin: 0;
           
        }
        header{
            font-family: Verdana, Geneva, Tahoma, sans-serif;
            font-weight: bold;
            color: rgb(22, 49, 49);
            text-align: center;
            background-color:#E6E6FA;
            padding: 20px;
            
        }
        #header2{
            display: flex;
            flex-direction: row;
            width: 100%;   
        }

        #header3{
            font-family:'Franklin Gothic Medium', 'Arial Narrow', Arial, sans-serif;
            font-weight: bold;
            text-align:center;
        }

        .column {
            float: left;
            width: 100%;
            padding: 7px;
            background-color: #B0C4DE;
        }
        /*.col1{
            background-color:gold;
            width: 33.3%;
            
        }*/
        /*.col2{background-color: rgb(240, 234, 48);
            width: 33.3%;
        }*/
        /*.col3{background-color: rgb(193, 193, 69);
            width: 33.3%;
        }*/
        img{
           width: 100%;
           height: 300px;
           box-shadow: 4px 3px rgba(18, 8, 8, 0.2);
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


    .container {
    padding: 0 16px;
  }
  
  /* Clear floats */
  .container::after, .row::after {
    content: "";
    clear: both;
    display: table;
  }


    </style>
</head>
<body>
<%!String name, email,place; %>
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

Cookie ckPlace=new Cookie("place",place);
response.addCookie(ckPlace);

%>
    <header>
    <h1>Bagan: The Ancient City</h1>
    </header>

    <main>
   <div id="header2">
      
      <div class="column">
        
        <h3 id="header3">Luxury</h3>
        <center><img src="Bagan4.jpg" alt=""></center>
        <div class="conatiner">
        <center>
        <form action="bgluxury.jsp">
         <button class="button" name="bagan" value="Bagan">View Details</button></form>
       	<form action="viewplace.jsp"><button class="button">Back</button></form> </center>
      </div>
      
    </div>


      <div class="column">
   		
         <h3 id="header3">Normal</h3>
         <center><img src="Bagan2.jpg" alt=""></center>
         <div class="container">
         <center><form action="bgnormal.jsp">
         <button class="button" name="bagan" value="Bagan">View Details</form></button>
            <form action="viewplace.jsp"><button class="button">Back</button></form></center>
        </div>
        
      </div>
      <div class="column">
        
          <h3 id="header3">Budget</h3>
          <center><img src="Bagan3.jpg" alt=""></center>
          <div class="container">
          <center><form action="bgbudget.jsp">
          <button class="button" name="bagan" value="Bagan">View Details</form></button>
            <form action="viewplace.jsp"><button class="button">Back</button></form></center>
        </div>
        
      </div>
      
    </div>
    
    </main>

    <div>
    </form>
        <footer>
            <h2>Start your Journey with us!</h2><br>
        </footer>
    </div>
    <div class="footer1">
      <p><a href="#">Privacy Policy</a>&nbsp;&nbsp;&nbsp;<a href="#">Terms and Conditions</a>&nbsp;&nbsp;&nbsp;<a href="#">Contact us</a></p>
      <h3>&copy;Travel & Explore 2023</h3>
    </div>
    
</body>
</html>