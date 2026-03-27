<%@ include file="header.jsp" %>

<div class="card shadow-sm">
    <div class="card-header bg-primary text-white">
        <h4 class="mb-0">
            <c:choose>
                <c:when test="${not empty userData}"> Edit User</c:when>
                <c:otherwise> Create New User</c:otherwise>
            </c:choose>
        </h4>
    </div>
    <div class="card-body">
        <c:if test="${param.error == 'email_taken'}">
            <div class="alert alert-danger alert-dismissible fade show" role="alert">
                 Email address is already registered!
                <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
            </div>
        </c:if>

        <c:choose>
            <c:when test="${not empty userData}">
                <form action="${pageContext.request.contextPath}/update-user" method="post">
                    <input type="hidden" name="id" value="${userData.userId}" />
            </c:when>
            <c:otherwise>
                <form action="${pageContext.request.contextPath}/create-user" method="post">
            </c:otherwise>
        </c:choose>

        <div class="row">
            <div class="col-md-6 mb-3">
                <label for="firstname" class="form-label">First Name *</label>
                <input type="text" class="form-control" id="firstname" name="firstname"
                       value="${userData.firstname}" required>
            </div>
            <div class="col-md-6 mb-3">
                <label for="lastname" class="form-label">Last Name *</label>
                <input type="text" class="form-control" id="lastname" name="lastname"
                       value="${userData.lastname}" required>
            </div>
        </div>

        <div class="mb-3">
            <label for="emailAddress" class="form-label">Email Address *</label>
            <input type="email" class="form-control" id="emailAddress" name="emailAddress"
                   value="${userData.emailAddress}" required>
        </div>

        <div class="mb-3">
            <label for="encryptedPassword" class="form-label">Password
                <c:if test="${empty userData}">*</c:if>
            </label>
            <input type="password" class="form-control" id="encryptedPassword"
                   name="encryptedPassword" ${empty userData ? 'required' : ''}>
            <c:if test="${not empty userData}">
                <div class="form-text">Leave blank to keep current password</div>
            </c:if>
        </div>

        <hr>
        <div class="d-flex gap-2">
            <button type="submit" class="btn btn-primary"> Save Changes</button>
            <a href="${pageContext.request.contextPath}/users" class="btn btn-secondary"> Cancel</a>
        </div>
        </form>
    </div>
</div>

<%@ include file="footer.jsp" %>