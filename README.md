# Airport Management System

A Java-based web application for managing airport flight bookings and admin flight operations.

## Overview

This project is a JSP/Servlet web application designed to handle passenger login, registration, flight booking, booking history, and admin flight management.

## Key Features

- User login and registration
- Flight search and booking
- Booking history for users
- Admin dashboard with flight management and booking review
- Logout support for both users and administrators

## Pages Included

- `login.jsp` - User login page
- `register.jsp` - User registration page
- `dashboard.jsp` - User dashboard after login
- `book.jsp` - Flight booking page
- `history.jsp` - User booking history page
- `adminlogin.jsp` - Admin login page
- `admin_dashboard.jsp` - Admin dashboard
- `add_flight.jsp` - Add a new flight record
- `view_bookings.jsp` - View user bookings

## Application Architecture

- JSP pages provide the user interface
- Servlets handle form submissions and session management
- Database connection logic is located in `WEB-INF/classes/com/db/DBConnection.class`
- Compiled servlet classes are stored in `WEB-INF/classes/com/db/`

## Deployment Instructions

1. Install Apache Tomcat (version 9 or 10 recommended).
2. Copy this project folder into Tomcat's `webapps` directory.
3. Start Tomcat and open the application in your browser:
   - `http://localhost:8080/Airportmanagementsystem/login.jsp`
4. Use the login page or admin login page to access the system.

## Notes

- This project appears to be deployed as a web application bundle with compiled servlet classes under `WEB-INF/classes`.
- If you want to continue development, consider adding the source `.java` files and a proper Maven or Gradle build setup.

## GitHub Push Instructions

1. Initialize the repository locally (already done if you run the next commands):
   ```bash
   git init
   git add .
   git commit -m "Initial commit: add Airport Management System project"
   ```
2. Create a GitHub repository and copy its remote URL.
3. Add the remote and push:
   ```bash
   git remote add origin <YOUR_GITHUB_REPO_URL>
   git branch -M main
   git push -u origin main
   ```

## Recommended Improvements

- Add Java source files under `src/`
- Add a database schema or SQL initialization script
- Convert this project to Maven or Gradle for easier dependency management
- Add validation and security checks for form input
