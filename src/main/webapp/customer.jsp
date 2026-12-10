
<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">

    <title>Customer Management | PeripheralStore</title>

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

            <div class="d-flex flex-wrap align-items-center gap-3">

                <a class="text-white text-decoration-none"
                   href="${pageContext.request.contextPath}/index.jsp">
                    Home
                </a>

                <a class="text-white text-decoration-none"
                   href="${pageContext.request.contextPath}/shop">
                    Browse Products
                </a>

                <a class="text-white text-decoration-none"
                   href="${pageContext.request.contextPath}/products">
                    Product Management
                </a>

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

        <header class="mb-4">

            <p class="text-primary fw-bold small text-uppercase">
                Store Management
            </p>

            <h1 class="fw-bold">
                Customer Management
            </h1>

            <p class="text-secondary">
                View existing customer records or add a new customer.
            </p>

        </header>


        <%-- Customer List --%>

        <div class="card border-0 shadow-sm mb-4">

            <div class="card-body p-4">

                <h2 class="h5 fw-bold mb-3">
                    Customer List
                </h2>

                <div class="table-responsive">

                    <table class="table table-striped table-hover align-middle mb-0">

                        <thead class="table-dark">

                            <tr>
                                <th scope="col">ID</th>
                                <th scope="col">First Name</th>
                                <th scope="col">Last Name</th>
                            </tr>

                        </thead>

                        <tbody>

                            <%-- Display Customer Records --%>

                            <c:forEach var="cust" items="${customers}">

                                <tr>

                                    <td>
                                        <c:out value="${cust.ID}"/>
                                    </td>

                                    <td>
                                        <c:out value="${cust.firstName}"/>
                                    </td>

                                    <td>
                                        <c:out value="${cust.lastName}"/>
                                    </td>

                                </tr>

                            </c:forEach>


                            <%-- Empty Customer List --%>

                            <c:if test="${empty customers}">

                                <tr>

                                    <td colspan="3"
                                        class="text-center text-secondary py-4">
                                        No records to display.
                                    </td>

                                </tr>

                            </c:if>

                        </tbody>

                    </table>

                </div>

            </div>

        </div>


        <%-- Add New Customer --%>

        <div class="card border-0 shadow-sm">

            <div class="card-body p-4">

                <h2 class="h5 fw-bold mb-3">
                    Add New Customer
                </h2>

                <p class="text-secondary">
                    Enter the customer's information to create a new record.
                </p>

                <form action="${pageContext.request.contextPath}/customers"
                      method="post"
                      class="row g-3">


                    <%-- First Name --%>

                    <div class="col-md-6">

                        <label class="form-label" for="firstName">
                            First Name
                        </label>

                        <input class="form-control"
                               id="firstName"
                               name="firstName"
                               type="text"
                               maxlength="20"
                               required>

                    </div>


                    <%-- Last Name --%>

                    <div class="col-md-6">

                        <label class="form-label" for="lastName">
                            Last Name
                        </label>

                        <input class="form-control"
                               id="lastName"
                               name="lastName"
                               type="text"
                               maxlength="20"
                               required>

                    </div>


                    <%-- Buttons --%>

                    <div class="col-12">

                        <button class="btn btn-success"
                                type="submit">
                            Save Customer
                        </button>

                        <a class="btn btn-secondary"
                           href="${pageContext.request.contextPath}/index.jsp">
                            Back to Home
                        </a>

                    </div>

                </form>

            </div>

        </div>

    </main>


    <%-- Footer --%>

    <footer class="border-top bg-white py-3 text-center text-secondary small">
        PeripheralStore &middot; Java Web Application
    </footer>

</body>

</html>
