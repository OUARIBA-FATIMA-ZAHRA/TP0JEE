<%@ include file="header.jsp" %>
<%@ page import="org.example.dao.ProductDAO" %>
<%@ page import="org.example.dao.UserDAO" %>
<%@ page import="org.example.model.Product" %>
<%@ page import="org.example.model.User" %>
<%@ page import="java.util.List" %>
<%@ page import="java.text.SimpleDateFormat" %>
<%@ page import="java.util.Date" %>

<%
    ProductDAO productDAO = new ProductDAO();
    UserDAO userDAO = new UserDAO();

    List<Product> allProducts = productDAO.findAll();
    List<User> allUsers = userDAO.findAll();

    long totalProducts = allProducts.size();
    long totalUsers = allUsers.size();

    int totalStock = 0;
    double totalInventoryValue = 0;
    for(Product p : allProducts) {
        if(p.getStockQuantity() != null) {
            totalStock += p.getStockQuantity();
            if(p.getPrice() != null) {
                totalInventoryValue += p.getPrice().doubleValue() * p.getStockQuantity();
            }
        }
    }

    List<Product> lowStockItems = productDAO.findLowStockProducts();
    SimpleDateFormat sdf = new SimpleDateFormat("dd/MM/yyyy HH:mm");
    String currentDate = sdf.format(new Date());
%>

<div class="row mb-4">
    <div class="col-12">
        <h2> Inventory Reports</h2>
        <p class="text-muted">Generated on: <%= currentDate %></p>
        <hr>
    </div>
</div>

<div class="row mb-4">
    <div class="col-md-3">
        <div class="card bg-primary text-white shadow-sm">
            <div class="card-body">
                <div class="d-flex justify-content-between align-items-center">
                    <div>
                        <h6 class="mb-0">Total Products</h6>
                        <h2 class="mb-0"><%= totalProducts %></h2>
                    </div>
                    <div class="fs-1"></div>
                </div>
            </div>
        </div>
    </div>
    <div class="col-md-3">
        <div class="card bg-success text-white shadow-sm">
            <div class="card-body">
                <div class="d-flex justify-content-between align-items-center">
                    <div>
                        <h6 class="mb-0">Total Users</h6>
                        <h2 class="mb-0"><%= totalUsers %></h2>
                    </div>
                    <div class="fs-1"></div>
                </div>
            </div>
        </div>
    </div>
    <div class="col-md-3">
        <div class="card bg-info text-white shadow-sm">
            <div class="card-body">
                <div class="d-flex justify-content-between align-items-center">
                    <div>
                        <h6 class="mb-0">Total Stock Units</h6>
                        <h2 class="mb-0"><%= totalStock %></h2>
                    </div>
                    <div class="fs-1"></div>
                </div>
            </div>
        </div>
    </div>
    <div class="col-md-3">
        <div class="card bg-warning text-dark shadow-sm">
            <div class="card-body">
                <div class="d-flex justify-content-between align-items-center">
                    <div>
                        <h6 class="mb-0">Inventory Value</h6>
                        <h2 class="mb-0">$<%= String.format("%.2f", totalInventoryValue) %></h2>
                    </div>
                    <div class="fs-1"></div>
                </div>
            </div>
        </div>
    </div>
</div>

<div class="row">
    <div class="col-md-6">
        <div class="card shadow-sm mb-4">
            <div class="card-header bg-danger text-white">
                <h5 class="mb-0"> Low Stock Alerts (<%= lowStockItems.size() %> items)</h5>
            </div>
            <div class="card-body">
                <% if(lowStockItems.isEmpty()) { %>
                    <div class="alert alert-success mb-0">
                        ✓ All products have sufficient stock levels.
                    </div>
                <% } else { %>
                    <div class="table-responsive">
                        <table class="table table-sm">
                            <thead>
                                <tr>
                                    <th>Product</th>
                                    <th>SKU</th>
                                    <th>Current Stock</th>
                                    <th>Min Stock</th>
                                    <th>Status</th>
                                </tr>
                            </thead>
                            <tbody>
                                <% for(Product p : lowStockItems) { %>
                                <tr class="table-warning">
                                    <td><%= p.getName() %></td>
                                    <td><%= p.getSku() %></td>
                                    <td><%= p.getStockQuantity() %></td>
                                    <td><%= p.getMinimumStock() != null ? p.getMinimumStock() : 5 %></td>
                                    <td>
                                        <span class="badge bg-warning"> Low Stock</span>
                                    </td>
                                </tr>
                                <% } %>
                            </tbody>
                        </table>
                    </div>
                <% } %>
            </div>
        </div>
    </div>

    <div class="col-md-6">
        <div class="card shadow-sm mb-4">
            <div class="card-header bg-primary text-white">
                <h5 class="mb-0"> Product List Summary</h5>
            </div>
            <div class="card-body">
                <div class="table-responsive">
                    <table class="table table-sm">
                        <thead>
                            <tr>
                                <th>Product</th>
                                <th>Category</th>
                                <th>Price</th>
                                <th>Stock</th>
                            </tr>
                        </thead>
                        <tbody>
                            <%
                                int count = 0;
                                for(Product p : allProducts) {
                                    if(count++ >= 5) break;
                            %>
                            <tr>
                                <td><%= p.getName() %></td>
                                <td><%= p.getCategoryName() != null ? p.getCategoryName() : "N/A" %></td>
                                <td>$<%= p.getPrice() %></td>
                                <td><%= p.getStockQuantity() %></td>
                            </tr>
                            <% } %>
                            <% if(allProducts.isEmpty()) { %>
                            <tr>
                                <td colspan="4" class="text-center">No products found</td>
                            </tr>
                            <% } %>
                        </tbody>
                    </table>
                    <% if(allProducts.size() > 5) { %>
                    <div class="text-center mt-2">
                        <a href="${pageContext.request.contextPath}/products" class="btn btn-sm btn-outline-primary">
                            View all <%= allProducts.size() %> products →
                        </a>
                    </div>
                    <% } %>
                </div>
            </div>
        </div>
    </div>
</div>

<div class="row">
    <div class="col-md-12">
        <div class="card shadow-sm">
            <div class="card-header bg-secondary text-white">
                <h5 class="mb-0"> Recent Users</h5>
            </div>
            <div class="card-body">
                <div class="table-responsive">
                    <table class="table table-sm">
                        <thead>
                            <tr>
                                <th>Name</th>
                                <th>Email</th>
                                <th>Registered Date</th>
                            </tr>
                        </thead>
                        <tbody>
                            <%
                                int userCount = 0;
                                for(User u : allUsers) {
                                    if(userCount++ >= 5) break;
                            %>
                            <tr>
                                <td><%= u.getFirstName() %> <%= u.getLastName() %></td>
                                <td><%= u.getEmail() %></td>
                                <td><%= u.getCreatedAt() %></td>
                            </tr>
                            <% } %>
                            <% if(allUsers.isEmpty()) { %>
                            <tr>
                                <td colspan="3" class="text-center">No users found</td>
                            </tr>
                            <% } %>
                        </tbody>
                    </table>
                    <% if(allUsers.size() > 5) { %>
                    <div class="text-center mt-2">
                        <a href="${pageContext.request.contextPath}/users" class="btn btn-sm btn-outline-primary">
                            View all <%= allUsers.size() %> users →
                        </a>
                    </div>
                    <% } %>
                </div>
            </div>
        </div>
    </div>
</div>

<%@ include file="footer.jsp" %>