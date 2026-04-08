 <%@ page import="java.sql.*" %>
<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>FeedbackDatabase</title>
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

    .button:hover {
      background-colo
</style>
<body>
<%! String name,email,phone,feedback; %>
<%  name=request.getParameter("name"); 
	email=request.getParameter("email");
	phone=request.getParameter("phone");
	feedback=request.getParameter("feedback");
%>
<% 
Class.forName("com.mysql.jdbc.Driver");
Connection conn=DriverManager.getConnection("jdbc:mysql://localhost/feedbackdb","root","root");
System.out.println("Connection Successful!!");

PreparedStatement pst;
pst=conn.prepareStatement("insert into feedback(name,email,phone,feedback) values(?,?,?,?)");
pst.setString(1,name);
pst.setString(2,email);
pst.setString(3,phone);
pst.setString(4,feedback);
pst.executeUpdate();
%>

<% 
response.sendRedirect("RegisterDatabase.jsp?msg=tocash");
%>
<h3>Thank you for your feedback!!</h3>

</body>
</html>