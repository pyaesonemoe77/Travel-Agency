<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<title>ViewPlace</title>
    <style>
        * {
                 box-sizing: border-box;
        }
        body{
            background-image: url('bg.jpg');
            background-size: 1300px 900px;
            background-repeat: no-repeat;
        }
        .column {
            float: left;
             width: 33.33%;
             padding: 60px;
             height: 250px; 
             
    
            }
            footer{
            font-weight: bold;
            font-style: italic;
            text-align: center;
            margin-top: 35%;
            background-color: antiquewhite;
        
        }

.row:after {
            content: "";
             display: table;
             clear: both;
}
.mm{
        font-family: 'Gill Sans', 'Gill Sans MT', Calibri, 'Trebuchet MS', sans-serif;
        font-style: italic;
        font-weight: 400;
        margin-left: 20px;
}
.eng{
    margin-left: 50px;
    font-weight: bolder;
    font-family: cursive;
}
img{
    border: 1px solid gray;
    border-radius: 10px;
    text-shadow:2px 3px white;
}
}
#b1{
    text-align:center ;
}
#b1{
    background-color: white;
    border-color: black;
    border-radius: 10px;
    text-align: center;
    padding-left: 10px;
    padding-right: 10px;
    padding-top: 5px;
    padding-bottom: 5px;
    margin-left: 20px;
    
}
#b2{
    background-color: white;
    border-color: black;
    border-radius: 10px;
    text-align: center;
    padding: 5px;
    margin-left: 20px;
}
#b3{
    background-color: white;
    border-color: black;
    border-radius: 10px;
    text-align: center;
    padding-left: 15px;
    padding-right: 15px;
    padding-top: 5px;
    padding-bottom: 5px;
    margin-left: 20px;
}
#b4{
    background-color: white;
    border-color: black;
    border-radius: 10px;
    text-align: center;
    padding-left: 15px;
    padding-right: 15px;
    padding-top: 5px;
    padding-bottom: 5px;
    margin-left: 20px;
}
#b5{
    background-color: white;
    border-color: black;
    border-radius: 10px;
    text-align: center;
    padding-left: 10px;
    padding-right: 10px;
    padding-top: 5px;
    padding-bottom: 5px;
    margin-left: 20px;
}
#b6{
    background-color: white;
    border-color: black;
    border-radius: 10px;
    text-align: center;
    padding: 5px;
    margin-left: 20px;
   
}

.button {
      background-color: lightblue;
      color: white;
      border: none;
      border-radius: 5px;
      padding: 10px 20px;
      cursor: pointer;
      text-decoration: none;
      margin-left:80%;
    }

    .button:hover {
      background-color: #2980b9;
    }
    </style>
    </head>
    <body>
    <%! String name, email; %>
    <%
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
    %>
       
        <h1 class="eng">Choose your destination...</h1>
        
        <a class="button" href="CancelRegister.jsp">Cancel Register</a>
        <div class="row">
        <div class="column">
       
            <table id="bagan">
                <tr>
                <td colspan="2"><img src="b5.jpg" width="250px" height="250px"></td>
                </tr>
                <tr>
                <form action="bagan.jsp" method="post">
                <td><input type="text" name="bagan" id="b1" value="Bagan"></td>
                <td><input type="submit" value="Booking" id="b2"></td>
                 </form>
                </tr>
            </table>
            <br><br>
            <table id="Ngapli">
                <tr>
                <td colspan="2"><img src="ngapli.jpg" width="250px" height="250px"background-color="lightblue"></td>
                </tr>
                <tr>
                <form action="ngapli.jsp" method="post">
                <td><input type="text" name="ngapli" id="b5" value="Ngapli"></td>
                <td><input type="submit" value="Booking" id="b2"></td>
          	    </form>
                </tr>
            </table>
            
        </div>
        <div class="column">
            <table id="Hpan">
                <tr>
                <td colspan="2"><img src="hh.jpg"width="250px" height="250px"></td>
                </tr>
                <tr>
                <form action="hpaan.jsp" method="post">
                <td><input type="text" name="hpaan" id="b1" value="Hpa-an"></td>
                <td><input type="submit" value="Booking" id="b2"></td>
                 </form>
                </tr>
            </table>
            <br><br>
            <table id="PyinOoLwin">
                <tr>
                <td colspan="2"><img src="pol12.jpg" width="250px" height="250px"></td>
                </tr>
                <tr>c
                <form action="pyinoolwin.jsp" method="post">
                <td><input type="text" name="pyinoolwin" id="b4" value="PyinOoLwin"></td>
                <td><input type="submit" value="Booking" id="b2"></td>
                </form>
                </tr>
            </table>
        </div>
        <div class="column">
            <table id="Mandalay">
                <tr>
                <td colspan="2"><img src="mandalay4.jpg"width="250px" height="250px"></td>
                </tr>
                <tr>
                <form action="mandalay.jsp" method="post">
                <td><input type="text" name="mandalay" id="b3" value="Mandalay"></td>
                <td><input type="submit" value="Booking" id="b2"></td>
                </form>
                </tr>
            </table>
            <br><br>
            <table id="Taunggyi">
                <tr>
                <td colspan="2"><img src="taung.jpg" width="250px" height="250px"></td>
                </tr>
                <tr>
                <form action="taunggyi.jsp">
                 <td><input type="text" name="taunggyi" id="b6" value="Taunggyi"></td>
                <td><input type="submit" value="Booking" id="b2"></td>
                </form>
               </tr>
            </table>
        </div>
        </div>
        <footer>Copy&copy;HMMPYProjectTeam2023</footer>
        

    

</body>
</html>