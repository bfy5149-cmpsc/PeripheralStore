
<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">

    <title>PeripheralStore | Login</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
          rel="stylesheet">
</head>

<body class="bg-body-tertiary d-flex flex-column min-vh-100">

    <%-- Navigation Bar --%>

    <nav class="navbar navbar-dark bg-dark shadow-sm">

        <div class="container py-2">

            <span class="navbar-brand fw-bold">
                PeripheralStore
            </span>

            <span class="text-white-50">
                Computer Peripherals
            </span>

        </div>

    </nav>


    <%-- Main Content --%>

    <main class="container py-5 flex-grow-1">

        <div class="row justify-content-center">

            <div class="col-md-8 col-lg-6">

                <div class="card border-0 shadow-sm">

                    <div class="card-body p-4 p-md-5">

                        <h1 class="h3 fw-bold mb-2">
                            Welcome to PeripheralStore
                        </h1>

                        <p class="text-secondary mb-4">
                            Sign in to access the store.
                        </p>


                        <%-- Login Error Message --%>

                        <c:if test="${param.error == '1'}">

                            <div class="alert alert-danger">
                                Invalid username or password.
                                Please try again.
                            </div>

                        </c:if>


                        <%-- Login Form --%>

                        <form action="${pageContext.request.contextPath}/login"
                              method="post">

                            <div class="mb-3">

                                <label for="username"
                                       class="form-label">
                                    Username
                                </label>

                                <input type="text"
                                       class="form-control"
                                       id="username"
                                       name="username"
                                       placeholder="Enter username"
                                       required>

                            </div>


                            <div class="mb-4">

                                <label for="password"
                                       class="form-label">
                                    Password
                                </label>

                                <input type="password"
                                       class="form-control"
                                       id="password"
                                       name="password"
                                       placeholder="Enter password"
                                       required>

                            </div>


                            <button type="submit"
                                    class="btn btn-primary w-100">
                                Sign In
                            </button>

                        </form>


                        <%-- Account Role Information --%>

                        <hr class="my-4">

                        <h2 class="h5 fw-bold">
                            Available Account Types
                        </h2>

                        <p class="text-secondary small">
                            This application supports two login roles
                            with different access permissions.
                        </p>


                        <%-- Administrator Account --%>

                        <%-- Demo Accounts --%>

                        <hr class="my-4">

                        <h2 class="h5 fw-bold mb-3">Demo Accounts</h2>

                        <div class="border rounded p-3 mb-3">

                            <h3 class="h6 fw-bold">Administrator</h3>

                            <p class="mb-1">Username: <code>admin</code></p>
                            <p class="mb-0">Password: <code>admin123</code></p>

                        </div>

                        <div class="border rounded p-3">

                            <h3 class="h6 fw-bold">Customer</h3>

                            <p class="mb-1">Username: <code>customer</code></p>
                            <p class="mb-0">Password: <code>customer123</code></p>

                        </div>

                    </div>

                </div>

            </div>

        </div>

    </main>


    <%-- Footer --%>

    <footer class="border-top bg-white py-3 text-center text-secondary small">
        PeripheralStore &middot; Java Web Application
    </footer>

</body>

</html>
