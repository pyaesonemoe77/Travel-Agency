<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Insert title here</title>
<link rel='stylesheet' type='text/css'  href='NewFile.css'>
</head>
<body>
<%!
String name,nrc, email, phone, address, place, pack, qty, date; 
int prices;
%>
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
		if(c.getName().equals("place")){
			place=c.getValue();
		}
		if(c.getName().equals("pack")){
			pack=c.getValue();
		}
	}
}

nrc=request.getParameter("nrc");
phone=request.getParameter("phone");
address=request.getParameter("address");
qty=request.getParameter("qty");
date=request.getParameter("date");

int qtyInt=Integer.parseInt(qty);
if(pack.equals("Luxury")){
	prices=qtyInt*300000;
}
if(pack.equals("Normal")){
	prices=qtyInt*160000;
}
if(pack.equals("Budget")){
	prices=qtyInt*85000;
}
String price=Integer.toString(prices);
%>



<form action='RegisterDatabase.jsp'>
<div class='ticket'><div class='ticket-header'><h2>Here is your ticket</h2></div>
<div class='ticket-image'><img src='luggage.png' alt='Bus Image'></div>
<div class='ticket-details'> <span class='ticket-label'>Name:</span> <span class='ticket-value'><%=name %></span></div>
<div class='ticket-details'> <span class='ticket-label'>NRC:</span><span class='ticket-value'><%=nrc %></span></div>
<div class='ticket-details'><span class='ticket-label'>Email:</span><span class='ticket-value'><%=email %></span></div>
<div class='ticket-details'><span class='ticket-label'>Phone:</span><span class='ticket-value'><%=phone %></span> </div>
<div class='ticket-details'> <span class='ticket-label'>Address:</span><span class='ticket-value'><%=address %></span></div>
<div class='ticket-details'><span class='ticket-label'>Place:</span> <span class='ticket-value'><%=place %></span> </div>
<div class='ticket-details'><span class='ticket-label'>Package:</span> <span class='ticket-value'><%=pack %></span> </div>
<div class='ticket-details'><span class='ticket-label'>Date:</span> <span class='ticket-value'><%=date %></span> </div>
<div class='ticket-details'><span class='ticket-label'>Quantity:</span><span class='ticket-value'><%=qty %></span></div>
<div class='ticket-details'><span class='ticket-label'>Price:</span><span class='ticket-value'><%=price %></span></div>
<button class='button'>Done</button></div>
</form>

<%
Cookie ckName=new Cookie("name",name);
response.addCookie(ckName);

Cookie ckNRC=new Cookie("nrc",nrc);
response.addCookie(ckNRC);

Cookie ckEmail=new Cookie("email",email);
response.addCookie(ckEmail);

Cookie ckPhone=new Cookie("phone",phone);
response.addCookie(ckPhone);

Cookie ckAdd=new Cookie("address",address);
response.addCookie(ckAdd);

Cookie ckPlace=new Cookie("place",place);
response.addCookie(ckPlace);

Cookie ckPack=new Cookie("pack",pack);
response.addCookie(ckPack);

Cookie ckDate=new Cookie("date",date);
response.addCookie(ckDate);

Cookie ckQty=new Cookie("qty",qty);
response.addCookie(ckQty);

Cookie ckPrice=new Cookie("price",price);
response.addCookie(ckPrice);
%>
</body>
</html>