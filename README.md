# ✈️ Airport Management System

A clean and polished JSP/Servlet web application for airport flight booking, passenger management, and admin flight control.

[![GitHub Repo](https://img.shields.io/badge/github-Airport_management_system-blue?logo=github)](https://github.com/Piyush-ouch/Airport_management_system.git)
[![Java](https://img.shields.io/badge/Java-Servlets-green)](https://www.oracle.com/java/)

---

## 🚀 What This Project Does

This application allows passengers to register, log in, search flights, book seats, and view booking history. Administrators can log in separately, add flights, and review booking records.

## 🌟 Core Features

- ✅ User registration and login
- ✅ Flight booking flow with seat selection
- ✅ Booking history for passengers
- ✅ Admin dashboard for managing flights and viewing bookings
- ✅ Session-based authentication with login/logout support
- ✅ Responsive JSP pages styled with simple CSS

## 📁 Included Pages

| Page | Purpose |
|---|---|
| `login.jsp` | Passenger login page |
| `register.jsp` | New user registration |
| `dashboard.jsp` | Passenger user dashboard |
| `book.jsp` | Flight booking interface |
| `history.jsp` | Passenger booking history |
| `adminlogin.jsp` | Admin login page |
| `admin_dashboard.jsp` | Admin control panel |
| `add_flight.jsp` | Admin flight creation form |
| `view_bookings.jsp` | Admin booking overview |

## 🧩 Architecture Overview

- JSP for the user-facing front end
- Java Servlets for request handling and session control
- Compiled servlet classes located in `WEB-INF/classes/com/db/`
- Database connection managed by `DBConnection.class`

## 🛠️ Run Locally with Tomcat

1. Install Apache Tomcat 9 or 10.
2. Copy the project folder into Tomcat's `webapps` directory.
3. Start Tomcat.
4. Open the app in your browser:
   - `http://localhost:8080/Airportmanagementsystem/login.jsp`

## 📌 Notes for Developers

- The current deployment contains compiled servlet classes under `WEB-INF/classes`.
- For long-term development, add source Java files in a `src/` directory.
- A Maven or Gradle build setup would make dependency and deployment management easier.
- Consider adding a SQL schema file to define the database structure clearly.

## 💡 Improvements to Add

- Java source code under `src/`
- Database schema / initialization script
- Maven or Gradle project structure
- Input validation and security hardening
- User-friendly UI enhancements

## 📌 GitHub Repository

Your repository is available at:

https://github.com/Piyush-ouch/Airport_management_system.git

---

## ✅ Git Status

This repository is already initialized and connected to GitHub. To update the repository after changes, run:

```bash
git add .
git commit -m "Update README and polish project description"
git push
```
