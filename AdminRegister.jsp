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
String name,nrc,email,phone,address,places,pack,qty,date, price;
%>
<%
Class.forName("com.mysql.jdbc.Driver");
Connection connect=DriverManager.getConnection("jdbc:mysql://localhost/project1","root","root");
Statement statement =connect.createStatement();
ResultSet result = statement.executeQuery("select * from register;");
//ResultSet rs=statement.executeQuery();
%>
<table border="1">
<tr>
<th>Name</th>
<th>NRC</th>
<th>Email</th>
<th>Phone</th>
<th>Address</th>
<th>Places</th>
<th>Package</th>
<th>Qty</th>
<th>Date</th>
<th>Price</th>
</tr>
<%
while(result.next()){
	name=result.getString("name");
	nrc=result.getString("nrc");
	email=result.getString("email");
	phone=result.getString("phone");
	address=result.getString("address");
	places=result.getString("places");
	pack=result.getString("pack");
	qty=result.getString("qty");
	date=result.getString("date");
	price=result.getString("price");
	
	%>
	<tr>
	<td><%=name %></td>
	<td><%=nrc %></td>
	<td><%=email %></td>
	<td><%=phone %></td>
	<td><%=address %></td>
	<td><%=places %></td>
	<td><%=pack %></td>
	<td><%=qty %></td>
	<td><%=date %></td>
	<td><%=price %></td>
	
	</tr>
<%}%>
</table>



</body>
</html>