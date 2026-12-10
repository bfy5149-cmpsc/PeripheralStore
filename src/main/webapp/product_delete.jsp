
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

<body class="bg-body-tertiary">

    <main class="container py-5">

        <h1 class="fw-bold mb-4">Delete Product</h1>

        <div class="card border-0 shadow-sm">

            <div class="card-body p-4">

                <div class="alert alert-warning">
                    Deleted products cannot be recovered.
                    Please check the Product ID before continuing.
                </div>

                <form action="${pageContext.request.contextPath}/products"
                      method="post">

                    <input type="hidden" name="action" value="delete">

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

</body>

</html>
