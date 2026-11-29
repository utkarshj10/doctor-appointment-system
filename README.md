# Doctor Appointment Booking System

A beginner-friendly Java web application built with Java 21, Jakarta Servlets/JSP, JDBC, MySQL, Tomcat 10.1, HTML, CSS and Bootstrap 5.

## Features
- Patient registration and login; separate administrator login
- Doctor list and specialization filter
- Admin-managed appointment slots
- Booking with duplicate-slot protection in a database transaction
- Patient appointment list and cancellation
- Admin doctor and slot management
- Admin appointment status updates and basic statistics
- Passwords stored as salted PBKDF2 hashes

## Requirements
- JDK 21
- Apache Tomcat 10.1
- MySQL Server 8.x
- Eclipse IDE for Enterprise Java and Web Developers (Maven support)
- Internet access on first Maven build to download dependencies

## Setup
1. Create a MySQL database by running `database/schema.sql` in MySQL Workbench.
2. Configure the `DB_USER` and `DB_PASSWORD` environment variables with your local MySQL credentials. Optionally configure `DB_URL` if your database uses a different connection URL.
3. In Eclipse, choose **File → Import → Maven → Existing Maven Projects**, select this project folder, and finish.
4. Wait for Maven dependencies to download. Set the project JRE to JDK 21.
5. Add your Tomcat 10.1 server in the **Servers** view. Right-click the project → **Run As → Run on Server**.
6. Open `http://localhost:8080/doctor-appointment-system/`.

## Demo administrator
The SQL script creates an administrator with a known demo password:
- Email: `admin@carepoint.local`
- Password: `Admin@123`

Change this password before any real deployment. This is a classroom/demo application and is not designed for handling real patient medical data.

## First-time data
The SQL script inserts six sample doctors and appointment slots for dates starting a few days after import. If you import the script later, you can add future slots from the admin dashboard. The application only allows booking future slots.

## Troubleshooting
- **Access denied for user**: check MySQL username/password in `DB.java`.
- **Unknown database**: run `database/schema.sql`.
- **404**: check the deployed context path and confirm Tomcat is running.
- **JSTL/tag errors**: confirm Maven dependencies have downloaded and the project is deployed as a WAR on Tomcat 10.1.
- **Java package errors involving javax.servlet**: this project uses `jakarta.servlet` for Tomcat 10.1; do not add an old `javax.servlet-api` dependency.

## Project structure
- `model`: data objects
- `dao`: SQL/database operations
- `util`: database and password utilities
- `servlet`: request handlers
- `src/main/webapp/WEB-INF/views`: JSP views, not directly accessible by URL
- `src/main/webapp/assets`: CSS
