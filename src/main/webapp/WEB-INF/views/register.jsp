<%@ include file="partials/header.jspf" %>

<div class="auth-wrap">
    <div class="auth-card">
        <div class="eyebrow">GET STARTED</div>
        <h1 class="h2 fw-bold mt-2">Create your account</h1>
        <p class="text-secondary mb-4">Manage your appointments in one place.</p>

        <c:if test="${not empty error}">
            <div class="alert alert-danger" role="alert"><c:out value="${error}" /></div>
        </c:if>

        <form method="post" action="${ctx}/register">
            <div class="mb-3">
                <label class="form-label" for="fullName">Full name</label>
                <input class="form-control" id="fullName" name="fullName"
                       maxlength="100" autocomplete="name" required>
            </div>
            <div class="mb-3">
                <label class="form-label" for="email">Email address</label>
                <input class="form-control" id="email" name="email" type="email"
                       maxlength="150" autocomplete="email" required>
            </div>
            <div class="mb-3">
                <label class="form-label" for="password">Password</label>
                <input class="form-control" id="password" name="password" type="password"
                       minlength="8" autocomplete="new-password" required>
                <div class="form-text">Use at least 8 characters.</div>
            </div>
            <div class="mb-4">
                <label class="form-label" for="confirmPassword">Confirm password</label>
                <input class="form-control" id="confirmPassword" name="confirmPassword"
                       type="password" minlength="8" autocomplete="new-password" required>
            </div>
            <button class="btn btn-primary btn-lg w-100" type="submit">Create account</button>
        </form>

        <p class="text-secondary text-center mt-4 mb-0">
            Already registered? <a href="${ctx}/login">Sign in</a>
        </p>
    </div>
</div>

<%@ include file="partials/footer.jspf" %>
