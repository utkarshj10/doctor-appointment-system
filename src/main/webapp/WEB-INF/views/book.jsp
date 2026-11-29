<%@ include file="partials/header.jspf" %>

<div class="mb-4">
    <a class="text-decoration-none" href="${ctx}/patient">&#8592; Back to dashboard</a>
</div>

<div class="row g-4">
    <div class="col-lg-5">
        <div class="doctor-card">
            <div class="doctor-avatar" aria-hidden="true"><c:out value="${doctor.initials}" /></div>
            <span class="specialty-pill"><c:out value="${doctor.specialization}" /></span>
            <h2 class="h4 mt-3"><c:out value="${doctor.fullName}" /></h2>
            <p class="text-secondary"><c:out value="${doctor.qualification}" /></p>
            <p><c:out value="${doctor.bio}" /></p>
            <div class="border-top pt-3">
                Consultation fee
                <strong class="float-end">&#8377;<c:out value="${doctor.consultationFee}" /></strong>
            </div>
        </div>
    </div>

    <div class="col-lg-7">
        <div class="panel-card">
            <div class="eyebrow">BOOK A VISIT</div>
            <h1 class="h3 fw-bold mt-2">Choose an available slot</h1>
            <p class="text-secondary">Only future, unbooked slots are shown. Choose a date to keep the list short.</p>

            <c:choose>
                <c:when test="${empty slots}">
                    <div class="empty-state">
                        <div class="empty-icon" aria-hidden="true">&#9719;</div>
                        <h2 class="h5">No slots available</h2>
                        <p class="text-secondary">Please check another doctor or return later.</p>
                        <a class="btn btn-outline-primary" href="${ctx}/patient">Back to doctors</a>
                    </div>
                </c:when>
                <c:otherwise>
                    <form method="post" action="${ctx}/patient/book">
                        <div class="mb-3">
                            <label class="form-label fw-semibold" for="slotDate">Appointment date</label>
                            <select class="form-select" id="slotDate" aria-describedby="slotDateHelp"></select>
                            <div class="form-text" id="slotDateHelp">Select a date to view its available times.</div>
                        </div>
                        <div class="list-group slot-list mb-4" id="slotList">
                            <c:forEach var="slot" items="${slots}">
                                <label class="list-group-item d-flex align-items-center gap-3"
                                       data-slot-date="<c:out value='${slot.date}' />">
                                    <input class="form-check-input" type="radio" name="slotId"
                                           value="${slot.id}" required>
                                    <span class="flex-grow-1">
                                        <strong><c:out value="${slot.date}" /></strong>
                                        <span class="d-block text-secondary small">
                                            <c:out value="${slot.start}" /> &#8211; <c:out value="${slot.end}" />
                                        </span>
                                    </span>
                                    <span class="badge text-bg-success-subtle">Available</span>
                                </label>
                            </c:forEach>
                        </div>
                        <button class="btn btn-primary btn-lg w-100" type="submit">Confirm appointment</button>
                    </form>
                    <script>
                        (function () {
                            const dateSelect = document.getElementById('slotDate');
                            const slotLabels = Array.from(document.querySelectorAll('[data-slot-date]'));
                            const dates = [...new Set(slotLabels.map(label => label.dataset.slotDate))];

                            dates.forEach((date, index) => {
                                const option = document.createElement('option');
                                option.value = date;
                                const parsedDate = new Date(date + 'T12:00:00');
                                option.textContent = parsedDate.toLocaleDateString(undefined, {
                                    weekday: 'long', year: 'numeric', month: 'short', day: 'numeric'
                                });
                                dateSelect.appendChild(option);
                            });

                            function showSelectedDate() {
                                slotLabels.forEach(label => {
                                    const visible = label.dataset.slotDate.trim() === dateSelect.value;
                                    // Set display explicitly: the site's .list-group-item CSS uses
                                    // display:flex, which can override the browser's [hidden] rule.
                                    label.style.setProperty('display', visible ? 'flex' : 'none', 'important');
                                    label.hidden = !visible;
                                    const radio = label.querySelector('input[type="radio"]');
                                    if (!visible) radio.checked = false;
                                });
                            }

                            dateSelect.addEventListener('change', showSelectedDate);
                            if (dates.length) {
                                dateSelect.value = dates[0];
                                showSelectedDate();
                            }
                        })();
                    </script>
                </c:otherwise>
            </c:choose>
        </div>
    </div>
</div>

<%@ include file="partials/footer.jspf" %>
