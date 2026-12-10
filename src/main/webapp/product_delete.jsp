
<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" language="java" %>

<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">

    <title>Delete Product | PeripheralStore</title>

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

            <h1 class="fw-bold">Delete Product</h1>

            <p class="text-secondary">
                Remove a product from the catalog using its product ID.
            </p>

        </header>


        <div class="card border-0 shadow-sm">

            <div class="card-body p-4">


                <%-- Warning Message --%>

                <div class="alert alert-warning">

                    Deleted products cannot be recovered.
                    Please check the Product ID before continuing.

                </div>


                <%-- Delete Form --%>

                <form action="${pageContext.request.contextPath}/products"
                      method="post">

                    <input type="hidden" name="action" value="delete">


                    <%-- Product ID --%>

                    <div class="mb-3">

                        <label class="form-label" for="id">
                            Product ID
                        </label>

                        <input class="form-control"
                               id="id"
                               name="id"
                               type="number"
                               min="1"
                               step="1"
                               required>

                    </div>


                    <%-- Buttons --%>

                    <button class="btn btn-danger"
                            type="submit"
                            onclick="return confirm('Are you sure you want to delete this product?');">

                        Delete Product

                    </button>

                    <a class="btn btn-secondary"
                       href="${pageContext.request.contextPath}/products">
                        Back
                    </a>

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
