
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

<body class="bg-body-tertiary">

    <main class="container py-5">

        <h1 class="fw-bold mb-4">Product List</h1>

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

                            <c:forEach var="prod" items="${products}">

                                <tr>
                                    <td><c:out value="${prod.ID}"/></td>
                                    <td><c:out value="${prod.name}"/></td>
                                    <td><c:out value="${prod.description}"/></td>
                                    <td><c:out value="${prod.color}"/></td>
                                    <td><c:out value="${prod.size}"/></td>
                                    <td>$<c:out value="${prod.price}"/></td>
                                </tr>

                            </c:forEach>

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

                <form action="${pageContext.request.contextPath}/products"
                      method="post"
                      class="d-inline">

                    <input type="hidden" name="action" value="read">

                    <button class="btn btn-primary" type="submit">
                        Refresh Products
                    </button>

                </form>

                <a class="btn btn-secondary"
                   href="${pageContext.request.contextPath}/products">
                    Back
                </a>

            </div>

        </div>

    </main>

</body>

</html>
