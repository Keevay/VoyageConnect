# ✈️ VoyageConnect

![Java](https://img.shields.io/badge/Java-17-ED8B00?style=for-the-badge&logo=java&logoColor=white)
![Spring](https://img.shields.io/badge/Spring-5-6DB33F?style=for-the-badge&logo=spring&logoColor=white)
![Hibernate](https://img.shields.io/badge/Hibernate-5-59666C?style=for-the-badge&logo=hibernate&logoColor=white)
![Bootstrap](https://img.shields.io/badge/Bootstrap-5-7952B3?style=for-the-badge&logo=bootstrap&logoColor=white)
![PayPal](https://img.shields.io/badge/PayPal-Sandbox-00457C?style=for-the-badge&logo=paypal&logoColor=white)

**VoyageConnect** is a comprehensive travel booking platform developed as a **JavaEE End-of-Module Exam Project**. It allows users to browse travel offers, build a personalized trip itinerary (Flight + Hotel + Tours), and securely book their journey using PayPal.

---

## 📸 Screenshots

|            Home Page            |            Admin Dashboard            |
|:-------------------------------:|:-------------------------------------:|
| ![Home Page](screenshots/2.png) | ![Admin Dashboard](screenshots/5.png) |
> *Other screenshots can be found on the /screenshots directory.*

---

## 🚀 Features

### 👤 User Features
* **Authentication:** Secure Login/Register with BCrypt password hashing.
* **Trip Planner:** A session-based shopping cart allowing users to combine multiple offers (Flights, Hotels, Tours) into a single itinerary.
* **Smart Search:** Filter offers by keyword or destination.
* **Booking System:** Integrated **PayPal Sandbox** for secure checkout.
* **History:** View past reservations and cancellation options.

### 🛡️ Admin Features
* **Secure Dashboard:** Role-based access control (Admin only).
* **CRUD Operations:** Create, Read, Update, and Delete travel offers.
* **Real-time Updates:** Changes are immediately reflected in the public storefront.

---

## 🛠️ Tech Stack

* **Backend:** Java 17, Spring MVC, Spring Context, Spring ORM.
* **Database:** MySQL 8, Hibernate 5 (JPA implementation).
* **Frontend:** JSP, JSTL, Bootstrap 5 (Custom "Sunset & Ocean" Theme).
* **Build Tool:** Maven.
* **Server:** Apache Tomcat 9.0.

---

## ⚙️ Installation & Setup

### 1. Prerequisites
* Java JDK 17+
* Apache Maven
* MySQL Server
* Apache Tomcat 9

### 2. Database Setup
1.  Create a MySQL database named `voyageconnect_db`.
2.  Import the `database.sql` script (located in `src/main/resources/sql/`) or let Hibernate `hbm2ddl.auto` create the schema.
3.  Update your database credentials in `src/main/resources/db.properties`:
    ```properties
    jdbc.driver=com.mysql.cj.jdbc.Driver
    jdbc.url=jdbc:mysql://localhost:3306/voyageconnect_db?useSSL=false&serverTimezone=UTC
    jdbc.username=YOUR_USERNAME
    jdbc.password=YOUR_PASSWORD
    ```

### 3. Build & Run
1.  Clone the repository:
    ```bash
    git clone [https://github.com/yourusername/voyageconnect.git](https://github.com/yourusername/voyageconnect.git)
    ```
2.  Build the project with Maven:
    ```bash
    mvn clean install
    ```
3.  Deploy the generated `.war` file to your Tomcat `webapps` folder or run via IDE (IntelliJ/Eclipse).

---

## 🧪 Testing Credentials

**Admin Account:**
* Email: `admin@voyageconnect.com`
* Password: `admin` (or whatever you set in your DB)

**User Account:**
* Email: `user@test.com`
* Password: `user123`

---

## 📝 Project Structure

```text
voyageconnect
├── src
│   ├── main
│   │   ├── java
│   │   │   └── com.voyageconnect
│   │   │       ├── config       # Spring App & Web Config
│   │   │       ├── controller   # Controllers (Auth, Offer, Planner)
│   │   │       ├── dao          # Data Access Objects (Hibernate)
│   │   │       ├── model        # Database Entities (User, Offer...)
│   │   │       └── service      # Business Logic Layer
│   │   │
│   │   ├── resources
│   │   │   ├── db.properties    # Database credentials
│   │   │   └── sql              # Init scripts
│   │   │
│   │   └── webapp
│   │       ├── resources        # CSS, JS, Images (Assets)
│   │       └── WEB-INF
│   │           └── views        # JSP Pages (Frontend)
│   └── test                     # JUnit Tests
└── pom.xml                      # Maven Dependencies
```

---

## 🎓 Academic Context
This project was realized as the final exam for the **Java Enterprise Edition (JEE)** module. It demonstrates mastery of:
* N-Tier Architecture.
* MVC Design Pattern.
* Dependency Injection (IoC).
* ORM & Transaction Management.

---

Made by **Amine Khazroun**