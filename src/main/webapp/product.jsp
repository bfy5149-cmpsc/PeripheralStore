
<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" language="java" %>

<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">

    <title>Product Management | PeripheralStore</title>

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

                <a class="text-white text-decoration-none"
                   href="${pageContext.request.contextPath}/index.jsp">
                    Home
                </a>

                <a class="text-white text-decoration-none"
                   href="${pageContext.request.contextPath}/shop">
                    Browse Products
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
                Product Management
            </h1>

            <p class="text-secondary">
                Manage your keyboards and mice.
            </p>

        </header>


        <div class="row g-4">

            <%-- Create Product --%>

            <div class="col-md-6">

                <div class="card border-0 shadow-sm h-100">

                    <div class="card-body p-4">

                        <h2 class="h5">Create Product</h2>

                        <p class="text-secondary">
                            Add a new product to the database.
                        </p>

                        <a href="${pageContext.request.contextPath}/product_create.jsp"
                           class="btn btn-success">
                            Create
                        </a>

                    </div>

                </div>

            </div>


            <%-- Read Products --%>

            <div class="col-md-6">

                <div class="card border-0 shadow-sm h-100">

                    <div class="card-body p-4">

                        <h2 class="h5">Read Products</h2>

                        <p class="text-secondary">
                            View all existing products.
                        </p>

                        <form action="${pageContext.request.contextPath}/products"
                              method="post">

                            <input type="hidden"
                                   name="action"
                                   value="read">

                            <button class="btn btn-primary"
                                    type="submit">
                                View Products
                            </button>

                        </form>

                    </div>

                </div>

            </div>


            <%-- Update Product --%>

            <div class="col-md-6">

                <div class="card border-0 shadow-sm h-100">

                    <div class="card-body p-4">

                        <h2 class="h5">Update Product</h2>

                        <p class="text-secondary">
                            Edit existing product information.
                        </p>

                        <a href="${pageContext.request.contextPath}/product_update.jsp"
                           class="btn btn-warning">
                            Update
                        </a>

                    </div>

                </div>

            </div>


            <%-- Delete Product --%>

            <div class="col-md-6">

                <div class="card border-0 shadow-sm h-100">

                    <div class="card-body p-4">

                        <h2 class="h5">Delete Product</h2>

                        <p class="text-secondary">
                            Remove an existing product.
                        </p>

                        <a href="${pageContext.request.contextPath}/product_delete.jsp"
                           class="btn btn-danger">
                            Delete
                        </a>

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
