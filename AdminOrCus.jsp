<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Login</title>
</head>
<body>
<% 
		String name=request.getParameter("name");
		String email=request.getParameter("email");
		
		
		if(name.equals("Admin")&& email.equals("admin@gmail.com")){
			
			response.sendRedirect("Admin.jsp");
		}else{
			
			Cookie ckName=new Cookie("name",name);
			response.addCookie(ckName);
			
			Cookie ckEmail=new Cookie("email",email);
			response.addCookie(ckEmail);
			
			response.sendRedirect("viewplace.jsp");
		}
		%>
</body>
</html>