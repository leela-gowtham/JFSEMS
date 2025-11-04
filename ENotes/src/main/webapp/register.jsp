<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Register Page</title>
<%@ include file="all_content/allcss.jsp" %>
</head>
<body>

<%@ include file="all_content/navbar.jsp" %>

<div class="container-fluid div-color">
    <div class="row">
        <div class="col-md-6 offset-md-3"> <!-- fixed column offset for better alignment -->
            <div class="card mt-4">
                <div class="card-header text-center text-white bg-custom">
                    <i class="fa-solid fa-user-plus fa-3x" aria-hidden="true"></i>
                    <h4>Registration</h4>

                    <% 
                        String status = (String) request.getAttribute("status");
                        if (status != null) {
                            if (status.toLowerCase().contains("success")) {
                    %>
                        <div class="alert alert-success" role="alert">
                            <%= status %> 
                            <a href="login.jsp" class="alert-link">Click here to login</a>
                        </div>
                    <% 
                            } else {
                    %>
                        <div class="alert alert-danger" role="alert">
                            <%= status %>
                        </div>
                    <% 
                            }
                        }
                    %>
                </div>

                <div class="card-body">
                    <form action="save" method="post">
                        <div class="form-group">
                            <label>Name</label>
                            <input type="text" class="form-control" placeholder="Enter your name" name="fname" required>
                        </div>

                        <div class="form-group">
                            <label>Mobile Number</label>
                            <input type="number" class="form-control" placeholder="Enter your mobile number" name="unumber" required>
                        </div>

                        <div class="form-group">
                            <label>Email</label>
                            <input type="email" class="form-control" placeholder="Enter your email" name="uemail" required>
                        </div>

                        <div class="form-group">
                            <label>Password</label>
                            <input type="password" class="form-control" placeholder="Enter your password" name="upassword" required>
                        </div>

                        <button type="submit" class="btn btn-primary btn-block rounded-pill mt-3">Register</button>
                    </form>
                </div>
            </div>
        </div>
    </div>
</div>

<%@ include file="all_content/footer.jsp" %>

</body>
</html>
