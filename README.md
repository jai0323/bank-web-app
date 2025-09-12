Banking Web Application W
Technologies: Java, Hibernate, JSP, Servlets, MySQL
Date: Jan 2024

Project Overview:
This is a full-featured web platform simulating core banking operations:
- Account management (creation, update, deletion)
- Funds transfer between accounts
- Account statement generation
- Teller-side digital currency reconciliation tool (reduces verification time by ~90%)

Backend uses Hibernate-integrated MySQL for simplified data access.
Frontend uses JSP/Servlets with validation for secure customer self-service.

Features:
- Customer login and authentication
- Account balance viewing and management
- Funds transfer
- Transaction history and statements
- Teller-side digital currency reconciliation

Tech Stack:
- Backend: Java, Hibernate, Servlets
- Frontend: JSP, HTML, Bootstrap
- Database: MySQL (Database name: banking)

Setup Instructions:
1. Clone the repository:
   git clone <your-repo-url>
   cd <project-folder>

2. Database Setup:
   - Create MySQL database:
     CREATE DATABASE banking;
   - Import the provided SQL file from the repository.

3. Configure Hibernate:
   - Update hibernate.cfg.xml with your MySQL username, password, and database URL.

4. Build & Run:
   - Deploy the project on a Servlet container (e.g., Apache Tomcat)
   - Access the app via: http://localhost:8080/<your-app-name>



