<%@ page import="java.util.*" %>
<%@ page import="java.sql.*" %>

<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>AdminSite</title>
</head>
<body>
<%!
String name,email,phone,feedback;
%>
<%
Class.forName("com.mysql.jdbc.Driver");
Connection connect=DriverManager.getConnection("jdbc:mysql://localhost/feedbackdb","root","root");
Statement statement =connect.createStatement();
ResultSet result = statement.executeQuery("select * from feedback;");
%>
<table border="1">
<tr>
<th>Name</th>
<th>Email</th>
<th>Phone</th>
<th>Feedback</th>
</tr>
<%
while(result.next()){
	name=result.getString("name");
	email=result.getString("email");
	phone=result.getString("phone");
	feedback=result.getString("feedback");
	%>
	<tr>
	<td><%=name %></td>
	<td><%=email %></td>
	<td><%=phone %></td>
	<td><%=feedback %></td>
	</tr>
<%}%>
</table>




</body>
</html>