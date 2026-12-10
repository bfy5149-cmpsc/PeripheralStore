
<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" language="java" %>

<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">

    <title>Update Product | PeripheralStore</title>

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

            <h1 class="fw-bold">Update Product</h1>

            <p class="text-secondary">
                Enter the product ID and its updated information.
            </p>

        </header>


        <div class="card border-0 shadow-sm">

            <div class="card-body p-4">

                <form action="${pageContext.request.contextPath}/products"
                      method="post"
                      class="row g-3">

                    <input type="hidden" name="action" value="update">


                    <%-- Product ID --%>

                    <div class="col-12">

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


                    <%-- Name --%>

                    <div class="col-md-6">

                        <label class="form-label" for="name">
                            New Name
                        </label>

                        <input class="form-control"
                               id="name"
                               name="name"
                               type="text"
                               maxlength="100"
                               required>

                    </div>


                    <%-- Description --%>

                    <div class="col-md-6">

                        <label class="form-label" for="description">
                            New Description
                        </label>

                        <textarea class="form-control"
                                  id="description"
                                  name="description"
                                  maxlength="500"></textarea>

                    </div>


                    <%-- Color --%>

                    <div class="col-md-6">

                        <label class="form-label" for="color">
                            New Color
                        </label>

                        <input class="form-control"
                               id="color"
                               name="color"
                               type="text"
                               maxlength="50"
                               required>

                    </div>


                    <%-- Size --%>

                    <div class="col-md-6">

                        <label class="form-label" for="size">
                            New Size
                        </label>

                        <input class="form-control"
                               id="size"
                               name="size"
                               type="text"
                               maxlength="30"
                               required>

                    </div>


                    <%-- Price --%>

                    <div class="col-md-6">

                        <label class="form-label" for="price">
                            New Price
                        </label>

                        <input class="form-control"
                               id="price"
                               name="price"
                               type="number"
                               min="0"
                               max="99999999"
                               step="0.01"
                               required>

                    </div>


                    <%-- Buttons --%>

                    <div class="col-12">

                        <button class="btn btn-warning" type="submit">
                            Update Product
                        </button>

                        <a class="btn btn-secondary"
                           href="${pageContext.request.contextPath}/products">
                            Back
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
