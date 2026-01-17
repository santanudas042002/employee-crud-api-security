
# Employee CRUD API with Spring Boot Security

A secure RESTful Employee Management API built using **Spring Boot**, **Spring Security (Role-Based Access Control)**, and **Spring Data JPA**.  
This project provides full **CRUD functionality** for employee records with authentication, authorization, validation, centralized exception handling, and MySQL persistence.

---

## 🚀 Features

- RESTful API for Employee management (Create, Read, Update, Delete)
- Authentication and authorization using Spring Security
- Role-Based Access Control (RBAC)
- Secure password storage using BCrypt hashing
- Bean Validation for request validation
- Centralized exception handling with meaningful HTTP responses
- MySQL database integration using Spring Data JPA (Hibernate)
- Clean layered architecture (Controller, Service, Repository)

---

## 🛠️ Tech Stack

| Category | Technologies |
|--------|-------------|
| Language | Java |
| Framework | Spring Boot |
| Security | Spring Security, BCrypt |
| API | RESTful Web Services |
| ORM | Spring Data JPA, Hibernate |
| Database | MySQL |
| Build Tool | Maven |
| API Testing | Postman |
| Template Engine | Thymeleaf |
| Version Control | Git, GitHub |

---

## 📁 Project Structure

```

├───SQL
│       setup.sql
│
├───src
│   ├───main
│   │   ├───java
│   │   │   └───com
│   │   │       └───santanu
│   │   │           └───kumar
│   │   │               └───cruddemo
│   │   │                   │   CruddemoApplication.java
│   │   │                   │
│   │   │                   ├───dao
│   │   │                   │       EmployeeRepository.java
│   │   │                   │
│   │   │                   ├───entity
│   │   │                   │       Employee.java
│   │   │                   │
│   │   │                   ├───rest
│   │   │                   │       EmployeeRestController.java
│   │   │                   │
│   │   │                   ├───security
│   │   │                   │       DemoSecurityConfig.java
│   │   │                   │
│   │   │                   └───service
│   │   │                           EmployeeService.java
│   │   │                           EmployeeServiceImpl.java
│   │   │
│   │   └───resources
│   │       │   application.properties
│   │       │
│   │       ├───static
│   │       └───templates
│   └───test
│                               CruddemoApplicationTests.java

````

---

## ⚙️ Setup & Installation

### 1️⃣ Clone the Repository

```bash
git clone https://github.com/santanudas042002/employee-crud-api-security.git
cd employee-crud-api-security
````

---

### 2️⃣ Create MySQL Database

```sql
CREATE DATABASE employee_db;
```

Update `application.properties`:

```properties
spring.datasource.url=jdbc:mysql://localhost:3306/employee_db
spring.datasource.username=YOUR_DB_USERNAME
spring.datasource.password=YOUR_DB_PASSWORD

spring.jpa.hibernate.ddl-auto=update
spring.jpa.show-sql=true
```

---

### 3️⃣ Build & Run the Application

```bash
mvn clean install
mvn spring-boot:run
```

Application runs at:

```
http://localhost:8080
```

---

## 🔐 Security & Authentication

* Spring Security used for authentication and authorization
* Role-Based Access Control (RBAC)
* Roles:

  * `ROLE_USER`
  * `ROLE_ADMIN`
* Passwords are encrypted using BCrypt
* Unauthorized access is restricted at endpoint level

---

## 📌 API Endpoints

> Base path may vary depending on your controller configuration

### 🔑 Authentication

| Method | Endpoint      | Description       |
| ------ | ------------- | ----------------- |
| POST   | `/auth/login` | Authenticate user |

---

### 👤 Employee Endpoints (Secured)

| Method | Endpoint          | Access       |
| ------ | ----------------- | ------------ |
| GET    | `/employees`      | USER / ADMIN |
| GET    | `/employees/{id}` | USER / ADMIN |
| POST   | `/employees`      | ADMIN        |
| PUT    | `/employees/{id}` | ADMIN        |
| DELETE | `/employees/{id}` | ADMIN        |

---

## 🧪 Sample API Requests

### 🔐 Login Request

```http
POST /auth/login
Content-Type: application/json
```

```json
{
  "username": "admin",
  "password": "admin123"
}
```

---

### ➕ Create Employee (ADMIN only)

```http
POST /employees
Authorization: Bearer <TOKEN>
```

```json
{
  "firstName": "John",
  "lastName": "Doe",
  "email": "john.doe@example.com"
}
```

---

## 🛡️ Error Handling

The API provides consistent error responses for:

* Validation failures
* Authentication & authorization errors
* Resource not found
* Bad requests

Uses centralized exception handling via `@ControllerAdvice`.

---

## 🧰 Testing

* Tested using **Postman**
* Authorization token added in headers:

```
Authorization: Bearer <ACCESS_TOKEN>
```

---

## 📄 Future Enhancements

* JWT-based authentication
* Swagger / OpenAPI documentation
* Pagination & sorting
* Docker support
* Unit & integration tests

---

## 👨‍💻 Author

**Santanu Kumar Das**
GitHub: [https://github.com/santanudas042002](https://github.com/santanudas042002)

---

⭐ If you found this project useful, consider giving it a star!

```

---

If you want next:
- ✅ **Swagger/OpenAPI documentation**
- ✅ **Postman collection export**
- ✅ **JWT version of this project**
- ✅ **README badges (build, Java version, etc.)**

Just tell me 🚀
``` 
