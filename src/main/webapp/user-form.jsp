<%@ include file="header.jsp" %>

<c:choose>
    <c:when test="${not empty user}">
        <h2>Modifier l'Utilisateur</h2>
        <form action="${pageContext.request.contextPath}/update-user" method="post">
            <input type="hidden" name="id" value="${user.id}" />
    </c:when>
    <c:otherwise>
        <h2>Ajouter un Utilisateur</h2>
        <form action="${pageContext.request.contextPath}/create-user" method="post">
    </c:otherwise>
</c:choose>

<c:if test="${param.error == 'email_exists'}">
    <div class="alert alert-danger">Cet email est d&eacute;j&agrave; utilis&eacute;.</div>
</c:if>

<div class="form-group">
    <label for="firstName">Pr&eacute;nom</label>
    <input type="text" class="form-control" id="firstName" name="firstName" value="${user.firstName}" required>
</div>

<div class="form-group">
    <label for="lastName">Nom</label>
    <input type="text" class="form-control" id="lastName" name="lastName" value="${user.lastName}" required>
</div>

<div class="form-group">
    <label for="email">Email</label>
    <input type="email" class="form-control" id="email" name="email" value="${user.email}" required>
</div>

<div class="form-group">
    <label for="password">Mot de passe</label>
    <input type="password" class="form-control" id="password" name="password" ${empty user ? 'required' : ''}>
    <c:if test="${not empty user}">
        <small class="form-text text-muted">Laissez vide pour conserver le mot de passe actuel.</small>
    </c:if>
</div>

<button type="submit" class="btn btn-primary">Enregistrer</button>
<a href="${pageContext.request.contextPath}/users" class="btn btn-secondary">Annuler</a>
</form>

<%@ include file="footer.jsp" %>