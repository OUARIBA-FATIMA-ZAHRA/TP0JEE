package org.example.controller;

import org.example.dao.ProductDAO;
import org.example.model.Product;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.math.BigDecimal;

@WebServlet("/create-product")
public class ProductCreateServlet extends HttpServlet {
    private ProductDAO productDAO;

    @Override
    public void init() {
        productDAO = new ProductDAO();
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String name = request.getParameter("name");
        String description = request.getParameter("description");
        BigDecimal price = new BigDecimal(request.getParameter("price"));
        Integer stockQuantity = Integer.parseInt(request.getParameter("stockQuantity"));
        String sku = request.getParameter("sku");
        String categoryName = request.getParameter("categoryName");

        if (categoryName == null || categoryName.isEmpty()) {
            categoryName = "General";
        }

        if (productDAO.findBySku(sku).isPresent()) {
            response.sendRedirect("product-form?error=sku_exists");
            return;
        }

        // Utiliser le constructeur avec 5 paramètres (sans categoryName)
        Product newProduct = new Product(name, description, price, stockQuantity, sku);
        newProduct.setCategoryName(categoryName);
        newProduct.setMinimumStock(5);

        productDAO.save(newProduct);

        response.sendRedirect("products");
    }
}