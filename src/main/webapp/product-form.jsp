<%@ include file="header.jsp" %>

<div class="card shadow-sm">
    <div class="card-header bg-primary text-white">
        <h4 class="mb-0">
            <c:choose>
                <c:when test="${not empty product}"> Edit Product</c:when>
                <c:otherwise> Add New Product</c:otherwise>
            </c:choose>
        </h4>
    </div>
    <div class="card-body">
        <c:if test="${param.error == 'sku_exists'}">
            <div class="alert alert-danger alert-dismissible fade show" role="alert">
                 Product code already exists!
                <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
            </div>
        </c:if>

        <c:choose>
            <c:when test="${not empty product}">
                <form action="${pageContext.request.contextPath}/update-product" method="post">
                    <input type="hidden" name="id" value="${product.itemId}" />
            </c:when>
            <c:otherwise>
                <form action="${pageContext.request.contextPath}/create-product" method="post">
            </c:otherwise>
        </c:choose>

        <div class="row">
            <div class="col-md-8 mb-3">
                <label for="itemName" class="form-label">Product Name *</label>
                <input type="text" class="form-control" id="itemName" name="itemName"
                       value="${product.itemName}" required>
            </div>
            <div class="col-md-4 mb-3">
                <label for="itemCode" class="form-label">Product Code *</label>
                <input type="text" class="form-control" id="itemCode" name="itemCode"
                       value="${product.itemCode}" required>
            </div>
        </div>

        <div class="mb-3">
            <label for="itemDescription" class="form-label">Description</label>
            <textarea class="form-control" id="itemDescription" name="itemDescription" rows="3">${product.itemDescription}</textarea>
        </div>

        <div class="row">
            <div class="col-md-4 mb-3">
                <label for="sellingPrice" class="form-label">Unit Price ($) *</label>
                <input type="number" step="0.01" class="form-control" id="sellingPrice"
                       name="sellingPrice" value="${product.sellingPrice}" required>
            </div>
            <div class="col-md-4 mb-3">
                <label for="stockLevel" class="form-label">Initial Stock *</label>
                <input type="number" class="form-control" id="stockLevel" name="stockLevel"
                       value="${product.stockLevel}" required>
            </div>
            <div class="col-md-4 mb-3">
                <label for="categoryName" class="form-label">Category *</label>
                <select class="form-select" id="categoryName" name="categoryName" required>
                    <option value="">Select category</option>
                    <option value="Electronics" ${product.categoryName == 'Electronics' ? 'selected' : ''}>Electronics</option>
                    <option value="Clothing" ${product.categoryName == 'Clothing' ? 'selected' : ''}>Clothing</option>
                    <option value="Books" ${product.categoryName == 'Books' ? 'selected' : ''}>Books</option>
                    <option value="Food" ${product.categoryName == 'Food' ? 'selected' : ''}>Food</option>
                    <option value="Other" ${product.categoryName == 'Other' ? 'selected' : ''}>Other</option>
                </select>
            </div>
        </div>

        <div class="row">
            <div class="col-md-6 mb-3">
                <label for="minimumStock" class="form-label">Minimum Stock Alert</label>
                <input type="number" class="form-control" id="minimumStock" name="minimumStock"
                       value="${product.minimumStock != null ? product.minimumStock : 5}">
            </div>
            <div class="col-md-6 mb-3">
                <label for="expiryDate" class="form-label">Expiry Date (if applicable)</label>
                <input type="date" class="form-control" id="expiryDate" name="expiryDate"
                       value="${product.expiryDate}">
            </div>
        </div>

        <hr>
        <div class="d-flex gap-2">
            <button type="submit" class="btn btn-primary"> Save Product</button>
            <a href="${pageContext.request.contextPath}/products" class="btn btn-secondary"> Cancel</a>
        </div>
        </form>
    </div>
</div>

<%@ include file="footer.jsp" %>