<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>CancelForm</title>
</head>

<style>

body {
            font-family: 'Arial', sans-serif;
            background-image: url("s1.jpg");
            background-size: cover;
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
            margin: 0;
        }

        .login-container {
            background: #fff;
            border-radius: 20px;
            box-shadow: 0px 0px 10px rgba(0, 0, 0, 0.1);
            padding: 20px;
            width: 300px;
            text-align: center;
        }

        .login-container h2 {
            color: #333;
          
        }

        .login-form {
            display: flex;
            flex-direction: column;
        }

        .login-form input {
            padding: 10px;
            margin: 5px 0;
            border: 1px solid #ccc;
            border-radius: 5px;
            outline: none;
        }

        .login-form button {
            background-color: #007BFF;
            color: #fff;
            padding: 10px;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            margin-top: 10px;
        }

        .login-form button:hover {
            background-color: #0056b3;
        }

        .login-link {
            margin-top: 10px;
            color: #007BFF;
            text-decoration: none;
            font-weight: bold;
        }

        .login-link:hover {
            text-decoration: underline;
        }
	.done{text-align:right;}
</style>

<body>

<div class="login-container">
<h2>Please fill the form to cancel your registration.</h2>
<% String msg=request.getParameter("msg");
if("tocash".equals(msg)){
%><p style="color:red">You can't cancel your registration because it is due date!</p><%} 

else if("cancelSuccessfully".equals(msg)){
%><p style="color:green">Your registration has been successfully canceled!</p><%

}else if("cannotCancel".equals(msg)){
	%><p style="color:red">We haven't your registration yet!</p><% 
}%>

	
        <form class="login-form" action="Cancel.jsp" method="post">
           <table><tr><td> Name:</td><td><input type="text" placeholder="Enter your name" name="name" required></td></tr>
            <tr><td>NRC:</td><td><input type="text" placeholder="Enter your NRC" name="nrc" required></td></tr>
            <tr><td>Email:</td><td><input type="email" placeholder="Enter your email" name="email" required></td></tr>
            <tr><td colspan="2" class="done"><button type="submit">Done</button></td></tr>
            </table>
            </form>
    </div>

</body>
</html>