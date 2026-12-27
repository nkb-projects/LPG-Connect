# LPG Connect

**Academic project · Java JSP · Apache Tomcat 11 · MySQL**

A small student project demonstrating account registration, login, and a sample LPG booking flow.

> **Academic demo only:** Not an official LPG or government service. No real orders, payments, Aadhaar checks, subsidies, or bank services. Use fictional information.

## Screenshots

| Home | Registration |
|---|---|
| ![Home page](screenshots/home.png) | ![Registration page](screenshots/registration.png) |

| Login | Demo booking |
|---|---|
| ![Login page](screenshots/login.png) | ![Demo booking form](screenshots/booking.png) |

<details>
<summary>More screenshots: successful actions</summary>

### Registration success

![Registration success message](screenshots/registration-success.png)

### Booking success

![Booking success message](screenshots/booking-success.png)

### Logout success

![Logout success message](screenshots/logout-success.png)

### Login success

![Login success message](screenshots/login-success.png)

### Sample dashboard details

![Sample dashboard details](screenshots/dashboard-sample-details.png)

### Logout confirmation

![Logout confirmation message](screenshots/logout-confirmation.png)

### Price chart

![Price chart](screenshots/price-chart.png)

### Safety guidelines

![Safety guidelines](screenshots/safety-guidelines.png)

</details>

## Features

- Register and log in with a mobile number.
- Save sample bookings to MySQL.
- Hash passwords with salted PBKDF2 and validate form data on the server.
- Responsive pages, fictional price examples, and safety information.

## Tech stack

Java 17+, JSP, Apache Tomcat 11, MySQL 8, MySQL Connector/J, HTML, CSS, and JavaScript.

<details>
<summary>Run locally on Windows</summary>

### Requirements

- JDK 17 or later
- Apache Tomcat 11.x
- MySQL Server 8.x
- MySQL Connector/J

### Setup

1. Create a folder named lpg-connect inside Tomcat's webapps folder and copy the project files into it.
2. Create WEB-INF\lib inside lpg-connect. Put the Connector/J JAR file there. Get it from the [official MySQL download page](https://dev.mysql.com/downloads/connector/j/).
3. Open schema.sql in MySQL Workbench and run it against your local MySQL server.
4. In PowerShell, set these variables using your local MySQL credentials:

   <pre><code>$env:LPG_DB_URL = "jdbc:mysql://localhost:3306/lpg_db"
$env:LPG_DB_USER = "your_mysql_user"
$env:LPG_DB_PASSWORD = "your_mysql_password"</code></pre>

5. In that same PowerShell window, go to your Tomcat folder and start it:

   <pre><code>Set-Location "C:\path\to\apache-tomcat-11.x"
.\bin\catalina.bat run</code></pre>

6. Open http://localhost:8080/lpg-connect/index.html.

The environment variables apply to Tomcat when it is started from that PowerShell window. Do not commit real database credentials.

</details>

## Limitations

This is a classroom demo, not production software. It is not deployed online and does not connect to a real LPG provider or payment service. Use fictional test data only.
