<%@ include file="partials/header.jspf" %>

<div class="dashboard-heading">
    <div>
        <div class="eyebrow">PATIENT SPACE</div>
        <h1 class="h2 fw-bold mt-2">Hello, <c:out value="${sessionScope.userName}" />!</h1>
        <p class="text-secondary mb-0">Your appointments, all in one place.</p>
    </div>
    <a href="${ctx}/" class="btn btn-primary">
        Book a doctor <span aria-hidden="true">&#8594;</span>
    </a>
</div>

<c:if test="${param.message == 'booked'}">
    <div class="alert alert-success" role="alert">Appointment booked successfully.</div>
</c:if>
<c:if test="${param.message == 'slot-unavailable'}">
    <div class="alert alert-warning" role="alert">That slot is no longer available. Please choose another.</div>
</c:if>
<c:if test="${param.message == 'cancelled'}">
    <div class="alert alert-success" role="alert">Appointment cancelled.</div>
</c:if>
<c:if test="${param.message == 'cancel-failed'}">
    <div class="alert alert-warning" role="alert">This appointment could not be cancelled.</div>
</c:if>
<c:if test="${param.message == 'error'}">
    <div class="alert alert-danger" role="alert">Something went wrong. Please try again.</div>
</c:if>

<div class="row g-3 mb-4">
    <div class="col-md-4">
        <div class="metric-card">
            <span class="metric-icon" aria-hidden="true">&#9638;</span>
            <span class="metric-label">Total appointments</span>
            <strong>${appointments.size()}</strong>
        </div>
    </div>
    <div class="col-md-4">
        <div class="metric-card">
            <span class="metric-icon" aria-hidden="true">&#10003;</span>
            <span class="metric-label">Confirmed</span>
            <strong>
                <c:set var="confirmed" value="0" />
                <c:forEach var="a" items="${appointments}">
                    <c:if test="${a.status == 'CONFIRMED'}">
                        <c:set var="confirmed" value="${confirmed + 1}" />
                    </c:if>
                </c:forEach>
                <c:out value="${confirmed}" />
            </strong>
        </div>
    </div>
    <div class="col-md-4">
        <div class="metric-card">
            <span class="metric-icon" aria-hidden="true">&#10010;</span>
            <span class="metric-label">Doctors available</span>
            <strong>${doctors.size()}</strong>
        </div>
    </div>
</div>

<div class="panel-card">
    <div class="mb-3">
        <h2 class="h5 fw-bold mb-1">My appointments</h2>
        <p class="text-secondary small mb-0">Track the status of your visits.</p>
    </div>

    <c:choose>
        <c:when test="${empty appointments}">
            <div class="empty-state">
                <div class="empty-icon" aria-hidden="true">&#9638;</div>
                <h3 class="h5">No appointments yet</h3>
                <p class="text-secondary">Choose a doctor to make your first booking.</p>
                <a href="${ctx}/" class="btn btn-primary">Explore doctors</a>
            </div>
        </c:when>
        <c:otherwise>
            <div class="table-responsive">
                <table class="table align-middle">
                    <thead>
                        <tr><th>Doctor</th><th>Date &amp; time</th><th>Fee</th><th>Status</th><th>Action</th></tr>
                    </thead>
                    <tbody>
                        <c:forEach var="a" items="${appointments}">
                            <tr>
                                <td>
                                    <strong><c:out value="${a.doctorName}" /></strong>
                                    <span class="d-block small text-secondary"><c:out value="${a.specialization}" /></span>
                                    <span class="small text-secondary">Booking #<c:out value="${a.id}" /></span>
                                </td>
                                <td>
                                    <c:out value="${a.slotDate}" />
                                    <span class="d-block small text-secondary">
                                        <c:out value="${a.startTime}" /> &#8211; <c:out value="${a.endTime}" />
                                    </span>
                                </td>
                                <td>&#8377;<c:out value="${a.fee}" /></td>
                                <td><span class="status status-${a.status.toLowerCase()}"><c:out value="${a.status}" /></span></td>
                                <td>
                                    <c:if test="${a.status == 'CONFIRMED'}">
                                        <form method="post" action="${ctx}/patient/cancel"
                                              onsubmit="return confirm('Cancel this appointment?');">
                                            <input type="hidden" name="appointmentId" value="${a.id}">
                                            <button class="btn btn-sm btn-outline-danger" type="submit">Cancel</button>
                                        </form>
                                    </c:if>
                                    <c:if test="${a.status != 'CONFIRMED'}">
                                        <span class="text-secondary small">&#8212;</span>
                                    </c:if>
                                </td>
                            </tr>
                        </c:forEach>
                    </tbody>
                </table>
            </div>
        </c:otherwise>
    </c:choose>
</div>

<%@ include file="partials/footer.jspf" %>
