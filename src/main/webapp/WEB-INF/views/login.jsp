<%@ include file="partials/header.jspf" %>

<div class="auth-wrap">
    <div class="auth-card">
        <div class="eyebrow">WELCOME BACK</div>
        <h1 class="h2 fw-bold mt-2">Sign in to CarePoint</h1>
        <p class="text-secondary mb-4">Access your appointments and dashboard.</p>

        <c:if test="${param.registered == '1'}">
            <div class="alert alert-success" role="alert">
                Account created. You can now sign in.
            </div>
        </c:if>
        <c:if test="${not empty error}">
            <div class="alert alert-danger" role="alert"><c:out value="${error}" /></div>
        </c:if>

        <form method="post" action="${ctx}/login">
            <div class="mb-3">
                <label class="form-label" for="email">Email address</label>
                <input class="form-control form-control-lg" id="email" name="email"
                       type="email" required autocomplete="username">
            </div>
            <div class="mb-4">
                <label class="form-label" for="password">Password</label>
                <input class="form-control form-control-lg" id="password" name="password"
                       type="password" required autocomplete="current-password">
            </div>
            <button class="btn btn-primary btn-lg w-100" type="submit">Sign in</button>
        </form>

        <p class="text-secondary text-center mt-4 mb-0">
            New to CarePoint? <a href="${ctx}/register">Create a patient account</a>
        </p>

        <div class="demo-note mt-4">
            <strong>Demo administrator</strong><br>
            <span>admin@carepoint.local / Admin@123</span>
        </div>
    </div>
</div>

<%@ include file="partials/footer.jspf" %>
