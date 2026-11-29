<%@ include file="partials/header.jspf" %>

<!-- Hero section -->
<section class="hero rounded-4 p-4 p-lg-5 mb-5">
    <div class="row align-items-center g-4">
        <div class="col-lg-7">
            <span class="eyebrow">HEALTHCARE, MADE SIMPLER</span>
            <h1 class="display-5 fw-bold mt-3 mb-3">
                Your health deserves <span class="text-primary">time and care.</span>
            </h1>
            <p class="lead text-secondary mb-4">
                Find a doctor, choose a convenient appointment slot, and keep your visits organized in one place.
            </p>
            <div class="d-flex flex-wrap gap-2">
                <c:choose>
                    <c:when test="${sessionScope.role == 'PATIENT'}">
                        <a class="btn btn-primary btn-lg" href="${ctx}/patient">My appointments</a>
                    </c:when>
                    <c:when test="${sessionScope.role == 'ADMIN'}">
                        <a class="btn btn-primary btn-lg" href="${ctx}/admin">Admin dashboard</a>
                    </c:when>
                    <c:otherwise>
                        <a class="btn btn-primary btn-lg" href="${ctx}/register">Book an appointment</a>
                    </c:otherwise>
                </c:choose>
                <a class="btn btn-outline-primary btn-lg" href="#doctors">Explore doctors</a>
            </div>
            <div class="hero-trust mt-4">
                <span>&#10003; Easy booking</span>
                <span>&#10003; Clear schedules</span>
                <span>&#10003; Patient-first care</span>
            </div>
        </div>

        <div class="col-lg-5">
            <div class="hero-card">
                <div class="hero-icon" aria-hidden="true">&#10010;</div>
                <div class="small text-secondary mb-1">CAREPOINT CLINIC</div>
                <h2 class="h3 fw-bold">A healthier you starts here.</h2>
                <p class="text-secondary mb-0">
                    Book routine consultations with our sample team of specialists.
                </p>
                <div class="hero-stat">
                    <div><strong>6</strong><span>Specialists</span></div>
                    <div><strong>Easy</strong><span>Online booking</span></div>
                </div>
            </div>
        </div>
    </div>
</section>

<!-- Doctor listing -->
<section id="doctors">
    <div class="d-flex flex-wrap justify-content-between align-items-end gap-3 mb-4">
        <div>
            <div class="eyebrow">OUR MEDICAL TEAM</div>
            <h2 class="section-title mt-2 mb-1">Meet our doctors</h2>
            <p class="text-secondary mb-0">Choose a specialist for your consultation.</p>
        </div>
        <c:choose>
            <c:when test="${sessionScope.role == 'PATIENT'}">
                <a href="${ctx}/patient" class="btn btn-outline-primary">Patient dashboard</a>
            </c:when>
            <c:when test="${sessionScope.role == 'ADMIN'}">
                <a href="${ctx}/admin" class="btn btn-outline-primary">Admin dashboard</a>
            </c:when>
            <c:otherwise>
                <a href="${ctx}/login" class="btn btn-outline-primary">Patient login</a>
            </c:otherwise>
        </c:choose>
    </div>

    <c:if test="${not empty error}">
        <div class="alert alert-warning" role="alert"><c:out value="${error}" /></div>
    </c:if>

    <div class="row g-3">
        <c:forEach var="d" items="${doctors}">
            <div class="col-md-6 col-xl-4">
                <div class="doctor-card h-100">
                    <div class="doctor-avatar" aria-hidden="true"><c:out value="${d.initials}" /></div>
                    <span class="specialty-pill"><c:out value="${d.specialization}" /></span>
                    <h3 class="h5 mt-3 mb-1"><c:out value="${d.fullName}" /></h3>
                    <div class="text-secondary small mb-2"><c:out value="${d.qualification}" /></div>
                    <p class="text-secondary small flex-grow-1"><c:out value="${d.bio}" /></p>
                    <div class="d-flex justify-content-between align-items-center pt-3 border-top">
                        <strong>&#8377;<c:out value="${d.consultationFee}" /></strong>
                        <c:choose>
                            <c:when test="${sessionScope.role == 'PATIENT'}">
                                <a class="btn btn-primary btn-sm"
                                   href="${ctx}/patient/book?doctorId=${d.id}">
                                    Book visit <span aria-hidden="true">&#8594;</span>
                                </a>
                            </c:when>
                            <c:when test="${sessionScope.role == 'ADMIN'}">
                                <a class="btn btn-outline-primary btn-sm" href="${ctx}/admin">
                                    Admin dashboard <span aria-hidden="true">&#8594;</span>
                                </a>
                            </c:when>
                            <c:otherwise>
                                <a class="btn btn-primary btn-sm" href="${ctx}/login">
                                    Book visit <span aria-hidden="true">&#8594;</span>
                                </a>
                            </c:otherwise>
                        </c:choose>
                    </div>
                </div>
            </div>
        </c:forEach>
    </div>
</section>

<%@ include file="partials/footer.jspf" %>
