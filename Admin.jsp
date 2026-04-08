<%@ page import="java.util.*" %>
<%@ page import="java.sql.*" %>

<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>AdminSite</title>
<style>

 body{font-size:20px;
		background-image:url('admin.jpg');
		background-size: 1400px 800px;
        background-repeat: no-repeat;
        
		}

.button {
      background-color: black;
      color: white;
      border:none;
      border-radius: 5px;
      padding: 10px 20px;
      cursor: pointer;
      text-decoration: none;
    }
    div{
    	margin-top:20%;
    	margin-left:30%;}
</style>
</head>
<body>

<div>
<a href="AdminRegister.jsp" class="button">Register Database</a>
<a href="AdminFeedback.jsp" class="button">Feedback Database</a>
</div>



</body>
</html>