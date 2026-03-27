<%@ include file="header.jsp" %>

<div class="d-flex justify-content-between align-items-center mb-4">
    <h2>Product Inventory</h2>
    <div>
        <a href="${pageContext.request.contextPath}/product-form" class="btn btn-success">
             Add Product
        </a>
    </div>
</div>

<div class="card shadow-sm mb-4">
    <div class="card-body">
        <form action="${pageContext.request.contextPath}/products" method="get" class="row g-3">
            <div class="col-md-10">
                <input type="text" class="form-control" name="keyword"
                       placeholder="Search by name, description or category..."
                       value="${keyword}">
            </div>
            <div class="col-md-2">
                <button type="submit" class="btn btn-primary w-100"> Search</button>
            </div>
        </form>
    </div>
</div>

<div class="card shadow-sm">
    <div class="card-body">
        <div class="table-responsive">
            <table class="table table-hover">
                <thead class="table-dark">
                    <tr>
                        <th>ID</th>
                        <th>Item Name</th>
                        <th>Category</th>
                        <th>Price</th>
                        <th>Stock</th>
                        <th>Status</th>
                        <th>Actions</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach var="item" items="${products}">
                        <tr class="${item.isLowStock() ? 'table-warning' : ''}">
                            <td>${item.itemId}</td>
                            <td>
                                <strong>${item.itemName}</strong><br>
                                <small class="text-muted">${item.itemCode}</small>
                            </td>
                            <td><span class="badge bg-info">${item.categoryName}</span></td>
                            <td>$${item.sellingPrice}</td>
                            <td>
                                ${item.stockLevel}
                                <c:if test="${item.isLowStock()}">
                                    <span class="badge bg-warning text-dark">Low Stock!</span>
                                </c:if>
                            </td>
                            <td>
                                <c:choose>
                                    <c:when test="${item.stockLevel > 0}">
                                        <span class="badge bg-success">In Stock</span>
                                    </c:when>
                                    <c:otherwise>
                                        <span class="badge bg-danger">Out of Stock</span>
                                    </c:otherwise>
                                </c:choose>
                            </td>
                            <td>
                                <a href="${pageContext.request.contextPath}/product-form?action=edit&id=${item.itemId}"
                                   class="btn btn-sm btn-warning"></a>
                                <a href="${pageContext.request.contextPath}/delete-product?id=${item.itemId}"
                                   class="btn btn-sm btn-danger"
                                   onclick="return confirmDelete('Delete ${item.itemName}?')"></a>
                            </td>
                        </tr>
                    </c:forEach>
                    <c:if test="${empty products}">
                        <tr>
                            <td colspan="7" class="text-center text-muted py-4">
                                No products found
                            </td>
                        </tr>
                    </c:if>
                </tbody>
            </table>
        </div>
    </div>
</div>

<%@ include file="footer.jsp" %>