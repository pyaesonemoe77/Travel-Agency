 <%@ page import="java.sql.*" %>
<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Insert title here</title>
</head>
<style>
.button {
      background-color: #3498db;
      color: white;
      border: none;
      border-radius: 5px;
      padding: 10px 20px;
      cursor: pointer;
      text-decoration: none;
    }

     body {
      font-family: Arial, sans-serif;
      background-color:#83EEC5 ;
      margin: 0;
      padding: 0;
      display: flex;
      justify-content: center;
      align-items: center;
      min-height: 100vh;
    }

    .container {
      background-color: white;
      border-radius: 10px;
      padding: 20px;
      box-shadow: 0 2px 4px rgba(0, 0, 0, 0.1);
      width: 400px;
    }

    .form-group {
      margin-bottom: 15px;
    }

    label {
      display: block;
      font-weight: bold;
      margin-bottom: 5px;
    }

    input[type="text"], input[type="email"], input[type="tel"] {
      width: 95%;
      padding: 10px;
      border: 1px solid #ccc;
      border-radius: 5px;
      transition: border-color 0.3s ease-in-out;
    }

    input[type="text"]:focus, input[type="email"]:focus, input[type="tel"]:focus {
      border-color: #3498db;
    }

    .button {
      background-color: #3498db;
      color: white;
      border: none;
      border-radius: 5px;
      padding: 10px 20px;
      cursor: pointer;
      text-decoration: none;
    }

    .button:hover {
      background-color: #2980b9;
    }
</style>
<body>
<%! String name,nrc,email,phone,address,places,pack,qty,date, price; %>

<% 

Cookie [] ck=request.getCookies();
if(ck!=null){
	for(Cookie c:ck){
		if(c.getName().equals("name")){
			 name=c.getValue();
		}
		if(c.getName().equals("nrc")){
			 nrc=c.getValue();
		}
		if(c.getName().equals("email")){
			 email=c.getValue();
		}
		if(c.getName().equals("phone")){
			 phone=c.getValue();
		}
		if(c.getName().equals("address")){
			 address=c.getValue();
		}
		if(c.getName().equals("place")){
			 places=c.getValue();
		}
		if(c.getName().equals("pack")){
			 pack=c.getValue();
		}
		if(c.getName().equals("qty")){
			 qty=c.getValue();
		}
		if(c.getName().equals("date")){
			 date=c.getValue();
		}
		if(c.getName().equals("price")){
			 price=c.getValue();
		}
		
	}
}

Class.forName("com.mysql.jdbc.Driver");
Connection conn=DriverManager.getConnection("jdbc:mysql://localhost/project1","root","root");
System.out.println("Connection Successful!!");

PreparedStatement pst;
pst=conn.prepareStatement("insert into register(name,nrc,email,phone,address,places,pack,qty,price,date) values(?,?,?,?,?,?,?,?,?,?)");
pst.setString(1,name);
pst.setString(2,nrc);
pst.setString(3,email);
pst.setString(4,phone);
pst.setString(5,address);
pst.setString(6,places);
pst.setString(7,pack);
pst.setString(8,qty);
pst.setString(9,price);
pst.setString(10,date);
pst.executeUpdate();
%>



<form action="feedbackDatabase.jsp" method="post">
<h3><center>Thank you for your registration!!</center></h3>
<div class="container">
    
    
<%
 String msg=request.getParameter("msg");
if("tocash".equals(msg)){
%><h3 style="color:orange">Thank you for your feedback!</h3><%} %>
    
   <h2>Feedback</h2>
      <div class="form-group">
        <label for="name">Name:</label>
        <input type="text" id="name" name="name" value="<%=name%>"required>
      </div>
      <div class="form-group">
        <label for="email">Email:</label>
        <input type="email" id="email" name="email" value="<%=email%>" required>
      </div>
      <div class="form-group">
        <label for="phone">Phone Number:</label>
        <input type="tel" id="phone"  name="phone" value="<%=phone%>" required>
      </div>
      <div class="form-group">
        <label for="feedback">Feedback:</label>
        <textarea rows="" cols="" name="feedback"></textarea>
      </div>
      
     
	<input type="submit" value="Done" class="button">
	<a href="viewplace.jsp" class="button">Home</a>
	
	 </div>
</form>
</body>
</html>