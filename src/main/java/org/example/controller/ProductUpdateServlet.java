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
import java.util.Optional;

@WebServlet("/update-product")
public class ProductUpdateServlet extends HttpServlet {
    private ProductDAO productDAO;

    @Override
    public void init() {
        productDAO = new ProductDAO();
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        Long id = Long.parseLong(request.getParameter("id"));
        String name = request.getParameter("name");
        String description = request.getParameter("description");
        BigDecimal price = new BigDecimal(request.getParameter("price"));
        Integer stockQuantity = Integer.parseInt(request.getParameter("stockQuantity"));
        String sku = request.getParameter("sku");
        String categoryName = request.getParameter("categoryName");

        Optional<Product> optionalProduct = productDAO.findById(id);
        if (optionalProduct.isPresent()) {
            Product product = optionalProduct.get();
            product.setName(name);
            product.setDescription(description);
            product.setPrice(price);
            product.setStockQuantity(stockQuantity);
            product.setSku(sku);
            if (categoryName != null && !categoryName.isEmpty()) {
                product.setCategoryName(categoryName);
            }

            productDAO.update(product);
        }

        response.sendRedirect("products");
    }
}