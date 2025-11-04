<%@page import="com.model.UserDetails"%>

<nav class="navbar navbar-expand-lg navbar-dark bg-custom navbar-custom">
    <a class="navbar-brand" href="#">Notes+</a>
    <button class="navbar-toggler" type="button" data-toggle="collapse"
        data-target="#navbarSupportedContent"
        aria-controls="navbarSupportedContent" aria-expanded="false"
        aria-label="Toggle navigation">
        <span class="navbar-toggler-icon"></span>
    </button>

    <div class="collapse navbar-collapse" id="navbarSupportedContent">
        <ul class="navbar-nav mr-auto">
            <li class="nav-item active">
                <a class="nav-link" href="index.jsp">
                    <i class="fa-solid fa-house-user"></i> Home
                    <span class="sr-only">(current)</span>
                </a>
            </li>
            <li class="nav-item">
                <a class="nav-link" href="#"><i class="fa-solid fa-book"></i> Add Notes</a>
            </li>
            <li class="nav-item">
                <a class="nav-link" href="#"><i class="fa-solid fa-book-open-reader"></i> Show Notes</a>
            </li>
        </ul>

        <%
           
            String email = (String) session.getAttribute("email");
            UserDetails user = (UserDetails) session.getAttribute("user");

            if (email != null) {
        %>
                <a href="#" class="btn btn-light my-2 my-sm-0 mr-2">
                    <i class="fa-solid fa-user"></i> <%=  %>
                </a>
                <a href="logout.jsp" class="btn btn-light my-2 my-sm-0">
                    <i class="fa-solid fa-right-from-bracket"></i> Logout
                </a>
        <%
            } else {
        %>
                <a href="login.jsp" class="btn btn-light my-2 my-sm-0 mr-2">
                    <i class="fa-solid fa-user"></i> Login
                </a>
                <a href="register.jsp" class="btn btn-light my-2 my-sm-0">
                    <i class="fa-solid fa-user-plus"></i> Register
                </a>
        <%
            }
        %>
    </div>
</nav>
