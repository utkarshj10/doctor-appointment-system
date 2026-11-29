<%@ include file="partials/header.jspf" %>

<div class="dashboard-heading">
    <div>
        <div class="eyebrow">ADMINISTRATION</div>
        <h1 class="h2 fw-bold mt-2">Admin dashboard</h1>
        <p class="text-secondary mb-0">Manage doctors, slots, and appointment bookings.</p>
    </div>
    <span class="admin-tag">Administrator</span>
</div>

<c:if test="${not empty param.message}">
    <div class="alert alert-${param.message == 'error' ? 'danger' : 'success'}" role="alert">
        <c:choose>
            <c:when test="${param.message == 'doctor-added'}">Doctor added successfully.</c:when>
            <c:when test="${param.message == 'doctor-updated'}">Doctor status updated.</c:when>
            <c:when test="${param.message == 'slot-added'}">Appointment slot added.</c:when>
            <c:when test="${param.message == 'status-updated'}">Appointment status updated.</c:when>
            <c:when test="${param.message == 'error'}">Action could not be completed. Check the input and try again.</c:when>
            <c:otherwise>Action completed.</c:otherwise>
        </c:choose>
    </div>
</c:if>

<!-- Dashboard summary cards -->
<div class="row g-3 mb-4">
    <div class="col-md-4">
        <div class="metric-card">
            <span class="metric-icon" aria-hidden="true">&#10010;</span>
            <span class="metric-label">Active doctors</span>
            <strong><c:out value="${doctorCount}" /></strong>
        </div>
    </div>
    <div class="col-md-4">
        <div class="metric-card">
            <span class="metric-icon" aria-hidden="true">&#9638;</span>
            <span class="metric-label">Appointments</span>
            <strong><c:out value="${appointmentCount}" /></strong>
        </div>
    </div>
    <div class="col-md-4">
        <div class="metric-card">
            <span class="metric-icon" aria-hidden="true">&#9719;</span>
            <span class="metric-label">Confirmed bookings</span>
            <strong><c:out value="${pendingCount}" /></strong>
        </div>
    </div>
</div>

<!-- Add doctor and appointment slot forms -->
<div class="row g-4 mb-4">
    <div class="col-lg-6">
        <div class="panel-card h-100">
            <h2 class="h5 fw-bold mb-3">Add a doctor</h2>
            <form method="post" action="${ctx}/admin/doctors/add">
                <div class="mb-3">
                    <label class="form-label" for="doctorName">Full name</label>
                    <input class="form-control" id="doctorName" name="fullName" maxlength="100" required>
                </div>
                <div class="row g-3">
                    <div class="col-md-6">
                        <label class="form-label" for="specialization">Specialization</label>
                        <input class="form-control" id="specialization" name="specialization" maxlength="100" required>
                    </div>
                    <div class="col-md-6">
                        <label class="form-label" for="qualification">Qualification</label>
                        <input class="form-control" id="qualification" name="qualification" maxlength="150" required>
                    </div>
                </div>
                <div class="row g-3 mt-0">
                    <div class="col-md-5">
                        <label class="form-label" for="fee">Fee (&#8377;)</label>
                        <input class="form-control" id="fee" type="number" name="fee" min="0" step="0.01" required>
                    </div>
                    <div class="col-md-7">
                        <label class="form-label" for="bio">Short description</label>
                        <input class="form-control" id="bio" name="bio" maxlength="500">
                    </div>
                </div>
                <button class="btn btn-primary mt-3" type="submit">Add doctor</button>
            </form>
        </div>
    </div>

    <div class="col-lg-6">
        <div class="panel-card h-100">
            <h2 class="h5 fw-bold mb-3">Add an appointment slot</h2>
            <form method="post" action="${ctx}/admin/slots/add">
                <div class="mb-3">
                    <label class="form-label" for="slotDoctor">Doctor</label>
                    <select class="form-select" id="slotDoctor" name="doctorId" required>
                        <c:forEach var="d" items="${doctors}">
                            <c:if test="${d.active}">
                                <option value="${d.id}">
                                    <c:out value="${d.fullName}" /> &#8212; <c:out value="${d.specialization}" />
                                </option>
                            </c:if>
                        </c:forEach>
                    </select>
                </div>
                <div class="mb-3">
                    <label class="form-label" for="slotDate">Date</label>
                    <input class="form-control" id="slotDate" type="date" name="slotDate"
                           min="<%= java.time.LocalDate.now().plusDays(1) %>" required>
                </div>
                <div class="row g-3">
                    <div class="col-6">
                        <label class="form-label" for="startTime">Start time</label>
                        <input class="form-control" id="startTime" type="time" name="startTime" required>
                    </div>
                    <div class="col-6">
                        <label class="form-label" for="endTime">End time</label>
                        <input class="form-control" id="endTime" type="time" name="endTime" required>
                    </div>
                </div>
                <button class="btn btn-primary mt-3" type="submit">Add slot</button>
                <p class="form-text mt-2 mb-0">
                    Slots must be in the future. Duplicate doctor/date/start times are not allowed.
                </p>
            </form>
        </div>
    </div>
</div>

<!-- Doctor management table -->
<div class="panel-card mb-4">
    <h2 class="h5 fw-bold mb-3">Doctor management</h2>
    <div class="table-responsive">
        <table class="table align-middle">
            <thead>
                <tr><th>Doctor</th><th>Specialization</th><th>Fee</th><th>Availability</th><th>Action</th></tr>
            </thead>
            <tbody>
                <c:forEach var="d" items="${doctors}">
                    <tr>
                        <td>
                            <strong><c:out value="${d.fullName}" /></strong>
                            <span class="d-block text-secondary small"><c:out value="${d.qualification}" /></span>
                        </td>
                        <td><c:out value="${d.specialization}" /></td>
                        <td>&#8377;<c:out value="${d.consultationFee}" /></td>
                        <td>
                            <span class="status ${d.active ? 'status-confirmed' : 'status-cancelled'}">
                                <c:out value="${d.active ? 'Active' : 'Inactive'}" />
                            </span>
                        </td>
                        <td>
                            <form method="post" action="${ctx}/admin/doctors/toggle">
                                <input type="hidden" name="doctorId" value="${d.id}">
                                <input type="hidden" name="active" value="${!d.active}">
                                <button class="btn btn-sm btn-outline-secondary" type="submit">
                                    <c:out value="${d.active ? 'Deactivate' : 'Reactivate'}" />
                                </button>
                            </form>
                        </td>
                    </tr>
                </c:forEach>
            </tbody>
        </table>
    </div>
    <p class="form-text mb-0">Deactivated records remain in the database to preserve appointment history.</p>
</div>

<!-- Appointment status management -->
<div class="panel-card">
    <h2 class="h5 fw-bold mb-3">All appointments</h2>
    <c:choose>
        <c:when test="${empty appointments}">
            <p class="text-secondary mb-0">No appointments have been booked yet.</p>
        </c:when>
        <c:otherwise>
            <div class="table-responsive">
                <table class="table align-middle">
                    <thead>
                        <tr>
                            <th>Booking</th><th>Patient</th><th>Doctor</th>
                            <th>Date &amp; time</th><th>Status</th><th>Update status</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach var="a" items="${appointments}">
                            <tr>
                                <td>#<c:out value="${a.id}" /></td>
                                <td>
                                    <strong><c:out value="${a.patientName}" /></strong>
                                    <span class="d-block small text-secondary"><c:out value="${a.patientEmail}" /></span>
                                </td>
                                <td><c:out value="${a.doctorName}" /></td>
                                <td>
                                    <c:out value="${a.slotDate}" />
                                    <span class="d-block small text-secondary"><c:out value="${a.startTime}" /></span>
                                </td>
                                <td><span class="status status-${a.status.toLowerCase()}"><c:out value="${a.status}" /></span></td>
                                <td>
                                    <form class="d-flex gap-2" method="post" action="${ctx}/admin/appointments/status">
                                        <input type="hidden" name="appointmentId" value="${a.id}">
                                        <select class="form-select form-select-sm" name="status" aria-label="Appointment status">
                                            <option value="CONFIRMED" ${a.status == 'CONFIRMED' ? 'selected' : ''}>Confirmed</option>
                                            <option value="CANCELLED" ${a.status == 'CANCELLED' ? 'selected' : ''}>Cancelled</option>
                                            <option value="COMPLETED" ${a.status == 'COMPLETED' ? 'selected' : ''}>Completed</option>
                                        </select>
                                        <button class="btn btn-sm btn-primary" type="submit">Save</button>
                                    </form>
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
