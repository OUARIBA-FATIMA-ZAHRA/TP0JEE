<%@ include file="header.jsp" %>

<div class="jumbotron">
    <h1 class="display-4">Bienvenue dans l'application de Gestion d'Inventaire</h1>
    <p class="lead">Cette application d&eacute;montre l'int&eacute;gration de JSP, Servlet, Hibernate avec Jakarta EE et un DAO g&eacute;n&eacute;rique.</p>
    <hr class="my-4">
    <p>Utilisez les liens ci-dessous pour naviguer dans l'application :</p>

    <div class="row">
        <div class="col-md-6">
            <div class="card mb-4">
                <div class="card-header bg-primary text-white">Gestion des Utilisateurs</div>
                <div class="card-body">
                    <p>G&eacute;rez les utilisateurs de l'application</p>
                    <a class="btn btn-primary" href="${pageContext.request.contextPath}/users">Voir les Utilisateurs</a>
                    <a class="btn btn-success" href="${pageContext.request.contextPath}/user-form">Ajouter un Utilisateur</a>
                </div>
            </div>
        </div>
        <div class="col-md-6">
            <div class="card mb-4">
                <div class="card-header bg-success text-white">Gestion des Produits</div>
                <div class="card-body">
                    <p>G&eacute;rez l'inventaire des produits</p>
                    <a class="btn btn-primary" href="${pageContext.request.contextPath}/products">Voir les Produits</a>
                    <a class="btn btn-success" href="${pageContext.request.contextPath}/product-form">Ajouter un Produit</a>
                </div>
            </div>
        </div>
    </div>
</div>

<%@ include file="footer.jsp" %>