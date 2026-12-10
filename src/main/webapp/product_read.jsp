
<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">

    <title>Product List | PeripheralStore</title>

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

            <div class="d-flex align-items-center flex-wrap gap-3">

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
                      method="post" class="m-0">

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

            <h1 class="fw-bold">Product List</h1>

            <p class="text-secondary">
                View all product records currently stored in the database.
            </p>

        </header>


        <div class="card border-0 shadow-sm">

            <div class="card-body p-4">

                <div class="table-responsive">

                    <table class="table table-striped table-hover align-middle">

                        <thead class="table-dark">

                            <tr>
                                <th>ID</th>
                                <th>Name</th>
                                <th>Description</th>
                                <th>Color</th>
                                <th>Size</th>
                                <th>Price</th>
                            </tr>

                        </thead>

                        <tbody>

                            <%-- Product Records --%>

                            <c:forEach var="prod" items="${products}">

                                <tr>

                                    <td>
                                        <c:out value="${prod.ID}"/>
                                    </td>

                                    <td>
                                        <c:out value="${prod.name}"/>
                                    </td>

                                    <td>
                                        <c:out value="${prod.description}"/>
                                    </td>

                                    <td>
                                        <c:out value="${prod.color}"/>
                                    </td>

                                    <td>
                                        <c:out value="${prod.size}"/>
                                    </td>

                                    <td>
                                        $<c:out value="${prod.price}"/>
                                    </td>

                                </tr>

                            </c:forEach>


                            <%-- Empty Product List --%>

                            <c:if test="${empty products}">

                                <tr>

                                    <td colspan="6"
                                        class="text-center text-secondary py-4">
                                        No records to display.
                                    </td>

                                </tr>

                            </c:if>

                        </tbody>

                    </table>

                </div>


                <%-- Refresh Button --%>

                <form action="${pageContext.request.contextPath}/products"
                      method="post"
                      class="d-inline">

                    <input type="hidden" name="action" value="read">

                    <button class="btn btn-primary" type="submit">
                        Refresh Products
                    </button>

                </form>


                <%-- Back Button --%>

                <a class="btn btn-secondary"
                   href="${pageContext.request.contextPath}/products">
                    Back
                </a>

            </div>

        </div>

    </main>


    <%-- Footer --%>

    <footer class="border-top bg-white py-3 text-center text-secondary small">
        PeripheralStore &middot; Java Web Application
    </footer>

</body>

</html>
