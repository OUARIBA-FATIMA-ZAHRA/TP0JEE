<%@ include file="header.jsp" %>

<div class="row">
    <div class="col-md-8 mx-auto">
        <div class="card shadow-sm border-danger">
            <div class="card-header bg-danger text-white">
                <h4 class="mb-0"> System Error</h4>
            </div>
            <div class="card-body text-center py-5">
                <div class="mb-4">
                    <svg xmlns="http://www.w3.org/2000/svg" width="64" height="64" fill="currentColor" class="bi bi-exclamation-triangle-fill text-warning" viewBox="0 0 16 16">
                        <path d="M8.982 1.566a1.13 1.13 0 0 0-1.96 0L.165 13.233c-.457.778.091 1.767.98 1.767h13.713c.889 0 1.438-.99.98-1.767L8.982 1.566zM8 5c.535 0 .954.462.9.995l-.35 3.507a.552.552 0 0 1-1.1 0L7.1 5.995A.905.905 0 0 1 8 5zm.002 6a1 1 0 1 1 0 2 1 1 0 0 1 0-2z"/>
                    </svg>
                </div>
                <h3>Something went wrong!</h3>
                <p class="text-muted">An unexpected error occurred while processing your request.</p>
                <hr>
                <p class="small text-muted">Please try again later or contact support if the problem persists.</p>
                <div class="mt-4">
                    <a href="${pageContext.request.contextPath}/" class="btn btn-primary"> Return to Dashboard</a>
                </div>
            </div>
        </div>
    </div>
</div>

<%@ include file="footer.jsp" %>