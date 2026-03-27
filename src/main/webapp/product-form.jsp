<%@ include file="header.jsp" %>

<c:choose>
    <c:when test="${not empty product}">
        <h2>Modifier le Produit</h2>
        <form action="${pageContext.request.contextPath}/update-product" method="post">
            <input type="hidden" name="id" value="${product.id}" />
    </c:when>
    <c:otherwise>
        <h2>Ajouter un Produit</h2>
        <form action="${pageContext.request.contextPath}/create-product" method="post">
    </c:otherwise>
</c:choose>

<c:if test="${param.error == 'sku_exists'}">
    <div class="alert alert-danger">Ce SKU existe d&eacute;j&agrave;.</div>
</c:if>

<div class="form-group">
    <label for="name">Nom du produit</label>
    <input type="text" class="form-control" id="name" name="name" value="${product.name}" required>
</div>

<div class="form-group">
    <label for="description">Description</label>
    <textarea class="form-control" id="description" name="description" rows="3">${product.description}</textarea>
</div>

<div class="form-group">
    <label for="price">Prix</label>
    <input type="number" step="0.01" class="form-control" id="price" name="price" value="${product.price}" required>
</div>

<div class="form-group">
    <label for="stockQuantity">Quantit&eacute; en stock</label>
    <input type="number" class="form-control" id="stockQuantity" name="stockQuantity" value="${product.stockQuantity}" required>
</div>

<div class="form-group">
    <label for="sku">SKU (Code produit unique)</label>
    <input type="text" class="form-control" id="sku" name="sku" value="${product.sku}" required>
</div>

<button type="submit" class="btn btn-primary">Enregistrer</button>
<a href="${pageContext.request.contextPath}/products" class="btn btn-secondary">Annuler</a>
</form>

<%@ include file="footer.jsp" %>