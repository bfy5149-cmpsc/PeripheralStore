
<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">

    <title>PeripheralStore | Products</title>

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

            <a class="btn btn-outline-light btn-sm"
               href="${pageContext.request.contextPath}/index.jsp">
                Back to Home
            </a>

        </div>

    </nav>


    <%-- Main Content --%>

    <main class="container py-5 flex-grow-1">

        <header class="mb-5">

            <p class="text-primary fw-bold small text-uppercase">
                Product Catalog
            </p>

            <h1 class="display-5 fw-bold">
                Browse Products
            </h1>

            <p class="text-secondary">
                Explore our available computer peripherals.
            </p>

        </header>


        <%-- Product List --%>

        <div class="row g-4">

            <c:forEach var="prod" items="${products}">

                <div class="col-md-6 col-lg-4">

                    <div class="card border-0 shadow-sm h-100">

                        <div class="card-body p-4">

                            <h2 class="h5 fw-bold">
                                <c:out value="${prod.name}"/>
                            </h2>

                            <p class="text-secondary">
                                <c:out value="${prod.description}"/>
                            </p>

                            <hr>

                            <p class="mb-2">
                                <strong>Color:</strong>
                                <c:out value="${prod.color}"/>
                            </p>

                            <p class="mb-2">
                                <strong>Size:</strong>
                                <c:out value="${prod.size}"/>
                            </p>

                            <p class="h4 text-primary fw-bold mt-4">
                                $<c:out value="${prod.price}"/>
                            </p>

                        </div>

                    </div>

                </div>

            </c:forEach>


            <%-- Empty Product List --%>

            <c:if test="${empty products}">

                <div class="col-12">

                    <div class="alert alert-info">
                        No products are currently available.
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
