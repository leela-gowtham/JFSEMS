<%@page import="java.sql.Connection"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>	
<style type="text/css">
.back-img{
background: url("imgs/bgimg2.jpg");
width :100%;
height:90vh;
background-repeat: no-repeat;
background-size:cover; 
}

</style><%@include file ="all_content/allcss.jsp" %>
</head>

<meta charset="UTF-8">
<title>notes+</title>

<body>
<%@include file ="all_content/navbar.jsp" %>
<div class="text-center">
<div class="container-fluid back-img">
<h1 class="text-white"><i class="fa-solid fa-book-tanakh"></i>Save your Notes</h1>
<a href="login.jsp" class="btn btn-light"><i class="fa-solid fa-user"></i>Login</a>
<a href="register.jsp" class="btn btn-light"><i class="fa-solid fa-user-plus"></i>Register</a>
</div>
</div>
<%@ include file ="all_content/footer.jsp" %>>
</body>
</html>