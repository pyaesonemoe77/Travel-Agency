<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Register</title>

  <style>
    body {
      font-family: Arial, sans-serif;
      background-color: #E8DAEF  ;
      margin: 0;
      padding: 0;
      display: block;
      justify-content: center;
      align-items: center;
      min-height: 100vh;
    }
    .header{text-align: center;
    		clear: left;
    		font-weight: bold;
    		font-size: 30px;
    		margin-top: 30px;}

    .container {
      background-color: white;
      border-radius: 10px;
      padding: 20px;
      box-shadow: 0 2px 4px rgba(0, 0, 0, 0.1);
      width: 400px;
      height: 450px;
      margin-left: 32%;
      margin-top: 40px;
    }
    .footer{
      background-color: white;
      border-radius: 10px;
      padding: 20px;
      box-shadow: 0 2px 4px rgba(0, 0, 0, 0.1);
      width: 400px;
      margin-top: 10px;
      margin-left: 32%;
  }
    td{width: 200px;}

    a.register{font-size: 13px;
			    padding: 7px;}

    .register{ text-decoration: none;
    			background-color: #7F8C8D;
     			color: white;
      			border: none;
     			border-radius: 5px;
    			padding: 10px 20px;
     			cursor: pointer;
     			display: block;
     			margin: 0 auto;
     				}

    .reset{		background-color: #7F8C8D;
     			color: white;
      			border: none;
     			border-radius: 5px;
    			padding: 10px 20px;
     			cursor: pointer;
     			font-size: 13px;
			    padding: 7px;
			    display: block;
     			margin: 0 auto;
			    			}
		.footer{
			display: flex;
			justify-content: space-button;
		}
	

    
    td{border: 1px solid #ccc;
      padding: 12px;
    }
    .form-group{
    						
    						}
   
    input[type="text"], input[type="email"], input[type="tel"], {
      width: 100%;
      padding: 10px;
      border: 1px solid #ccc;
      border-radius: 5px;
      transition: border-color 0.3s ease-in-out;
    }

    input[type="text"]:focus, input[type="email"]:focus, input[type="tel"]:focus {
      border-color: #3498db;
    }

    table{border-color: snow;}

  
  </style>
</head>

<body>
<%!String name, email, place, pack; %>
<%

pack=request.getParameter("pack");
Cookie[] ck=request.getCookies();
if(ck!=null){
	for(Cookie c:ck){
		if(c.getName().equals("name")){
			 name=c.getValue();
			}
		if(c.getName().equals("email")){
			 email=c.getValue();
			}
		if(c.getName().equals("place")){
			place=c.getValue();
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
 <form action="ShowTicket.jsp" method="post">
	
        <div class="header">Registration Form For Your Trip</div>
        <div class="container">
       
        	<div class="form-group">
	<table >
		<tr>
			<td>Name</td>
			<td><%=name %></td>
		</tr>
		<tr>
			<td>NRC</td>
			<td><input type="text" name="nrc" required></td>
		</tr>
		<tr>
			<td>Email</td>
			<td><%=email %></td>
		</tr>
		<tr>
			<td>Phone</td>
			<td><input type="tel" name="phone" required></td>
		</tr>
		<tr>
			<td>Address</td>
			<td><textarea name="address" required></textarea></td>
		</tr>
		<tr>
			<td>Place</td>
			<td><%=place %></td>
		</tr>
		<tr>
			<td>Package</td>
			<td>
			<%=pack %>
			</td>
		</tr>
		<tr>
			<td>Quantity</td>
			<td><select name="qty">
				<option>1</option>
				<option>2</option>
				<option>3</option>
				<option>4</option>
				<option>5</option>
				<option>6</option>
				<option>7</option>
				<option>8</option>
				<option>9</option>
				<option>10</option>
				<option>11</option>
				<option>12</option>
				<option>13</option>
				<option>14</option>
				<option>15</option>
				<option>16</option>
				<option>17</option>
				<option>18</option>
				<option>19</option>
				<option>20</option>
				<option>21</option>
				<option>22</option>
				<option>23</option>
				<option>24</option>
				<option>25</option>
				<option>26</option>
				<option>27</option>
				<option>28</option>
				<option>29</option>
				<option>30</option>
			</select></td>
		</tr>
		
		<tr>
			<td>Date</td>
			<td><select name="date">
			<option>18/09/2023</option>
			<option>20/09/2023</option>
			<option>25/09/2023</option>
			<option>30/09/2023</option>
		
			</select></td>
		</tr>
	</table>

</div>
</div>
		<div class="footer">
		
		<input type="submit" value="Register" class="register">
		<input type="reset" name="reset" value="reset" class="reset">
		</div>
		</form>
	

</body>
</html>
    