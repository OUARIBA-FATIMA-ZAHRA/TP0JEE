<%@ include file="header.jsp" %>

<h2>Liste des Utilisateurs</h2>
<hr>

<div class="mb-3">
    <a href="${pageContext.request.contextPath}/user-form" class="btn btn-success">Ajouter un Utilisateur</a>
</div>

<table class="table table-bordered table-striped">
    <thead class="thead-dark">
        <tr>
            <th>ID</th>
            <th>Pr&eacute;nom</th>
            <th>Nom</th>
            <th>Email</th>
            <th>Date de cr&eacute;ation</th>
            <th>Actions</th>
        </tr>
    </thead>
    <tbody>
        <c:forEach var="user" items="${users}">
            <tr>
                <td>${user.id}</td>
                <td>${user.firstName}</td>
                <td>${user.lastName}</td>
                <td>${user.email}</td>
                <td>${user.createdAt}</td>
                <td>
                    <a href="${pageContext.request.contextPath}/user-form?action=edit&id=${user.id}" class="btn btn-primary btn-sm">Modifier</a>
                    <a href="${pageContext.request.contextPath}/delete-user?id=${user.id}" class="btn btn-danger btn-sm" onclick="return confirm('Êtes-vous sûr de vouloir supprimer cet utilisateur?')">Supprimer</a>
                </td>
            </tr>
        </c:forEach>
        <c:if test="${empty users}">
            <tr>
                <td colspan="6" class="text-center">Aucun utilisateur trouv&eacute;</td>
            </tr>
        </c:if>
    </tbody>
</table>

<%@ include file="footer.jsp" %>