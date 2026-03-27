<%@ include file="header.jsp" %>

<div class="row">
    <div class="col-12">
        <div class="card shadow-sm">
            <div class="card-body text-center py-5">
                <h1 class="display-4">Welcome to Stock Manager</h1>
                <p class="lead">Complete inventory and customer management solution</p>
                <hr class="my-4">
                <p>Use the navigation menu to access system features</p>
                <div class="mt-4">
                    <a href="${pageContext.request.contextPath}/products" class="btn btn-primary btn-lg mx-2">
                         View Products
                    </a>
                    <a href="${pageContext.request.contextPath}/users" class="btn btn-success btn-lg mx-2">
                         Manage Users
                    </a>
                </div>
            </div>
        </div>
    </div>
</div>

<%@ include file="footer.jsp" %>