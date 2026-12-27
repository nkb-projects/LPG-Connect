# LPG Connect

**Academic project · Java JSP · Apache Tomcat 11 · MySQL**

A small student project demonstrating account registration, login, and a sample LPG booking flow.

> **Academic demo only:** Not an official LPG or government service. No real orders, payments, Aadhaar checks, subsidies, or bank services. Use fictional information.

## Screenshots

| Home | Registration |
|---|---|
| ![Home page](home.png) | ![Registration page](registration.png) |

| Login | Demo booking |
|---|---|
| ![Login page](login.png) | ![Demo booking form](booking.png) |

| Registration Success | Login success |
|---|---|
| ![Registration success page](registration-success.png) | ![Login success page](login-success.png) |

| Sample dashboard details | Booking success |
|---|---|
| ![Sample dashboard details](dashboard-sample-details.png) | ![Booking success message](booking-success.png) |

| Price chart | Safety guidelines |
|---|---|
| ![Price chart](price-chart.png) | ![Safety guidelines](safety-guidelines.png) |

| Logout confirmation | Logout success |
|---|---|
| ![Logout confirmation message](logout-confirmation.png) | ![Logout success message](logout-success.png) |


## Features

- Register and log in with a mobile number.
- Save sample bookings to MySQL.
- Hash passwords with salted PBKDF2 and validate form data on the server.
- Responsive pages, fictional price examples, and safety information.

## Tech stack

Java 17+, JSP, Apache Tomcat 11, MySQL 8, MySQL Connector/J, HTML, CSS, and JavaScript.

Run locally on Windows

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


## Limitations

This is a classroom demo, not production software. It is not deployed online and does not connect to a real LPG provider or payment service. Use fictional test data only.
