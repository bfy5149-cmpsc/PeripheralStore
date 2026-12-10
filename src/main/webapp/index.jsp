
<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">

    <title>PeripheralStore | Home</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
          rel="stylesheet">
</head>

<body class="bg-body-tertiary d-flex flex-column min-vh-100">

    <%-- Navigation Bar --%>

    <nav class="navbar navbar-dark bg-dark shadow-sm">

        <div class="container py-2">

            <a class="navbar-brand fw-bold"
               href="${pageContext.request.contextPath}/index.jsp">
                PeripheralStore
            </a>

            <div class="d-flex align-items-center gap-3">

                <span class="text-white">
                    <c:out value="${sessionScope.user}"/>
                </span>

                <span class="badge bg-secondary">
                    <c:out value="${sessionScope.role}"/>
                </span>

                <form action="${pageContext.request.contextPath}/logout"
                      method="post"
                      class="m-0">

                    <button class="btn btn-outline-light btn-sm"
                            type="submit">
                        Logout
                    </button>

                </form>

            </div>

        </div>

    </nav>


    <%-- Main Content --%>

    <main class="container py-5 flex-grow-1">

        <header class="mb-5">

            <p class="text-primary fw-bold small text-uppercase">
                Computer Peripherals
            </p>

            <h1 class="display-5 fw-bold">
                Welcome, <c:out value="${sessionScope.user}"/>!
            </h1>

            <p class="text-secondary fs-5">
                Explore keyboards, mice and computer peripherals.
            </p>

        </header>


        <%-- Account Role Information --%>

        <c:choose>

            <c:when test="${sessionScope.role == 'ADMIN'}">

                <div class="alert alert-primary mb-4">
                    You are signed in as an administrator.
                    You have full access to product management.
                </div>

            </c:when>

            <c:otherwise>

                <div class="alert alert-info mb-4">
                    You are signed in as a customer.
                    You can browse available products.
                </div>

            </c:otherwise>

        </c:choose>


        <div class="row g-4">

            <%-- Product Browsing --%>

            <div class="col-md-6">

                <div class="card border-0 shadow-sm h-100">

                    <div class="card-body p-4">

                        <h2 class="h5 fw-bold">
                            Browse Products
                        </h2>

                        <p class="text-secondary">
                            Explore available keyboards, mice
                            and other computer peripherals.
                        </p>

                        <a class="btn btn-primary"
                           href="${pageContext.request.contextPath}/shop">
                            Browse Products
                        </a>

                    </div>

                </div>

            </div>


            <%-- Admin-only Features --%>

            <c:if test="${sessionScope.role == 'ADMIN'}">

                <%-- Product Management --%>

                <div class="col-md-6">

                    <div class="card border-0 shadow-sm h-100">

                        <div class="card-body p-4">

                            <h2 class="h5 fw-bold">
                                Manage Products
                            </h2>

                            <p class="text-secondary">
                                Create, read, update and delete
                                product records.
                            </p>

                            <a class="btn btn-primary"
                               href="${pageContext.request.contextPath}/products">
                                Manage Products
                            </a>

                        </div>

                    </div>

                </div>


                <%-- Customer Management --%>

                <div class="col-md-6">

                    <div class="card border-0 shadow-sm h-100">

                        <div class="card-body p-4">

                            <h2 class="h5 fw-bold">
                                Manage Customers
                            </h2>

                            <p class="text-secondary">
                                View and manage customer records.
                            </p>

                            <a class="btn btn-primary"
                               href="${pageContext.request.contextPath}/customers">
                                Manage Customers
                            </a>

                        </div>

                    </div>

                </div>

            </c:if>

        </div>

    </main>


    <%-- Footer --%>

    <footer class="border-top bg-white py-3 text-center text-secondary small">
        PeripheralStore &middot; Java Web Application
    </footer>

</body>

</html>
