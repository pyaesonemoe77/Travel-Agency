<%@ page import="java.sql.*" %>
<%@ page import="java.util.*" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.text.SimpleDateFormat" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>DateDemo</title>
    
</head>
 
<body>
<%! String date; %>
    <% 
    String name=request.getParameter("name");
    String nrc=request.getParameter("nrc");
    String email=request.getParameter("email");
    
    Class.forName("com.mysql.jdbc.Driver");
    Connection connect=DriverManager.getConnection("jdbc:mysql://localhost/project1","root","root");
    Statement statement =connect.createStatement();
    ResultSet customerDate = statement.executeQuery("select * from register where name='"+name+"' and nrc='"+nrc+"' and email='"+email+"';");
    if(customerDate.next()){
    	date=customerDate.getString("date");
    }
    
    java.util.Date currentDate = new java.util.Date();
    SimpleDateFormat sdf = new SimpleDateFormat("dd/MM/yyyy");
    String currentdate=sdf.format(currentDate);
    if (currentdate.equals(date)){
    	response.sendRedirect("CancelRegister.jsp?msg=tocash");
    }else{
    	  String sql = "DELETE FROM register WHERE name = ?";
          PreparedStatement pst = connect.prepareStatement(sql);
          pst.setString(1, name);
     
          int rowsDeleted = pst.executeUpdate();
          
          if (rowsDeleted > 0) {
        	  response.sendRedirect("CancelRegister.jsp?msg=cancelSuccessfully");
              
          } else {
        	  response.sendRedirect("CancelRegister.jsp?msg=cannotCancel");
              
          }
    }
    
    %>
    
</body>
</html>