<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Login Page</title>
<%@ include file="all_content/allcss.jsp" %>
</head>
<body>

<%@ include file="all_content/navbar.jsp" %>

<div class="container-fluid div-color">
    <div class="row">
        <div class="col-md-6 offset-md-3">
            <div class="card mt-4">
                <div class="card-header text-center text-white bg-custom">
                    <i class="fa-solid fa-user-tie fa-3x" aria-hidden="true"></i>
                    <h4>Login</h4>

                    <% 
                        String status = (String) request.getAttribute("status");
                        if (status != null) { 
                    %>
                        <div class="alert alert-danger" role="alert">
                            <%= status %>
                        </div>
                    <% 
                        } 
                    %>
                </div>

                <div class="card-body">
                    <form action="login" method="post">
                        <div class="form-group">
                            <label>Email</label>
                            <input type="email" class="form-control" placeholder="Enter your email" name="uemail" required>
                        </div>

                        <div class="form-group">
                            <label>Password</label>
                            <input type="password" class="form-control" placeholder="Enter your password" name="upassword" required>
                        </div>

                        <button type="submit" class="btn btn-primary btn-block rounded-pill mt-3">Log In</button>
                    </form>

                    <div class="text-center mt-3">
                        <p>Don’t have an account? <a href="register.jsp">Register here</a></p>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>

<%@ include file="all_content/footer.jsp" %>

</body>
</html>
