package com.example;
import java.util.Optional;
import entity.*;
import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
@WebServlet("/products")
public class ProductServlet extends HttpServlet {

    private final ProductsDAO dao = new ProductsDAO();

    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.getRequestDispatcher("/product.jsp").forward(req,resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException{

        String action = req.getParameter("action");

        if (action == null){
            resp.sendError(400, "Missing action");
            return;
        }

        switch (action){
            case "create":
                createProduct(req, resp);
                break;

            case "read":
                readProduct(req, resp);
                break;

            case "update":
                updateProduct(req, resp);
                break;

            case "delete":
                deleteProduct(req, resp);
                break;

            default:
                resp.sendError(400, "Invalid action");
        }
    }

    private void readProduct(HttpServletRequest req, HttpServletResponse resp)throws ServletException, IOException{

        req.setAttribute("products", dao.getAll());
        req.getRequestDispatcher("/product_read.jsp").forward(req, resp);
    }

    private void updateProduct(HttpServletRequest req, HttpServletResponse resp) throws ServletException,IOException{

        int id;
        double price;

        String name = req.getParameter("name");
        String desc = req.getParameter("description");
        String color = req.getParameter("color");
        String size = req.getParameter("size");

        try {
            id = Integer.parseInt(req.getParameter("id"));
            price = Double.parseDouble(req.getParameter("price"));
        }catch (RuntimeException e){
            resp.sendError(400, "Invalid ID or price");
            return;
        }
        if (id <= 0
                || name == null
                || name.isBlank()
                || name.length() > 100
                || desc == null
                || desc.length() > 500
                || color == null
                || color.length() > 50
                || size == null
                || size.isBlank()
                || size.length() > 30
                || !Double.isFinite(price)
                || price < 0
                || price > 99999999) {

            resp.sendError(400, "Invalid product");
            return;
        }

        if (dao.get(id).isEmpty()) {
            resp.sendError(404, "Product not found");
            return;
        }

        dao.update(new Products(id, name, desc, color, size, price));

        resp.sendRedirect(req.getContextPath() + "/products");
    }

    private void deleteProduct(HttpServletRequest req, HttpServletResponse resp)
            throws IOException {

        int id;

        try {
            id = Integer.parseInt(req.getParameter("id"));
        } catch (RuntimeException e) {
            resp.sendError(400, "Invalid product ID");
            return;
        }

        Optional<Products> product = dao.get(id);

        if (product.isEmpty()) {
            resp.sendError(404, "Product not found");
            return;
        }

        dao.delete(product.get());

        resp.sendRedirect(req.getContextPath() + "/products");
    }


    private void createProduct(HttpServletRequest req, HttpServletResponse resp)
            throws IOException {

        String name = req.getParameter("name");
        String desc = req.getParameter("description");
        String color = req.getParameter("color");

        double price;
        String size = req.getParameter("size");

        try {
            price = Double.parseDouble(req.getParameter("price"));
        } catch (RuntimeException e) {
            resp.sendError(400, "Invalid size or price");
            return;
        }

        if (name == null
                || name.isBlank()
                || name.length() > 100
                || desc == null
                || desc.length() > 500
                || color == null
                || color.length() > 50
                || !Double.isFinite(price)
                || size == null
                || size.isBlank()
                || size.length() > 30
                || price < 0
                || price > 99999999) {

            resp.sendError(400, "Invalid product");
            return;
        }

        dao.insert(new Products(0, name, desc, color, size, price));

        resp.sendRedirect(req.getContextPath() + "/products");
    }

}
