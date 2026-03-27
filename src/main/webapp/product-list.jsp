<%@ include file="header.jsp" %>

<h2>Liste des Produits</h2>
<hr>

<div class="row mb-3">
    <div class="col-md-6">
        <a href="${pageContext.request.contextPath}/product-form" class="btn btn-success">Ajouter un Produit</a>
    </div>
    <div class="col-md-6">
        <form action="${pageContext.request.contextPath}/products" method="get" class="form-inline float-right">
            <input type="text" class="form-control mr-2" name="keyword" placeholder="Rechercher..." value="${keyword}">
            <button type="submit" class="btn btn-primary">Rechercher</button>
        </form>
    </div>
</div>

<table class="table table-bordered table-striped">
    <thead class="thead-dark">
        <tr>
            <th>ID</th>
            <th>Nom</th>
            <th>Description</th>
            <th>Prix</th>
            <th>Stock</th>
            <th>SKU</th>
            <th>Actions</th>
        </tr>
    </thead>
    <tbody>
        <c:forEach var="product" items="${products}">
            <tr>
                <td>${product.id}</td>
                <td>${product.name}</td>
                <td>${product.description}</td>
                <td>${product.price} €</td>
                <td>${product.stockQuantity}</td>
                <td>${product.sku}</td>
                <td>
                    <a href="${pageContext.request.contextPath}/product-form?action=edit&id=${product.id}" class="btn btn-primary btn-sm">Modifier</a>
                    <a href="${pageContext.request.contextPath}/delete-product?id=${product.id}" class="btn btn-danger btn-sm" onclick="return confirm('Êtes-vous sûr de vouloir supprimer ce produit?')">Supprimer</a>
                </td>
            </tr>
        </c:forEach>
        <c:if test="${empty products}">
            <tr>
                <td colspan="7" class="text-center">Aucun produit trouv&eacute;</td>
            </tr>
        </c:if>
    </tbody>
</table>

<%@ include file="footer.jsp" %>