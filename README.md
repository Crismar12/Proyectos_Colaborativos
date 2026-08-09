# 🚀 Project Integration

A modern and robust platform for **collaborative project management**, designed with **Spring Boot** and a scalable web architecture. It allows users to create, organize, and collaborate on projects using multiple technologies.

---

<img width="1682" height="662" alt="pro_colab" src="https://github.com/user-attachments/assets/80c33f5e-8dc0-4fb4-accc-53a329bcded1" />

<img width="727" height="756" alt="pro_colab2" src="https://github.com/user-attachments/assets/6e83d608-8ce4-44f9-9dfc-5671260529a3" />



## ✨ Main Features

- 🔐 **Secure Authentication System** - Login and registration with BCrypt encryption
- 👤 **Profile Management** - User and role control
- 📋 **Project Creation** - Easily create and manage your projects
- 🏷️ **Customizable Technologies** - Tag your projects with the technologies used
- 👥 **Team Collaboration** - Group members for your projects
- 🔍 **Advanced Search** - Find projects by keywords
- 📱 **Responsive Interface** - Design adapts to all devices
- 🗄️ **Robust Database** - Well-structured relational schema with PostgreSQL

---

## 🛠️ Technologies Used

### Backend
- **Java 21** - Language Main Programming Framework
- **Spring Boot 3.5.6** - Modern web framework
- **Spring Security** - Authentication and authorization
- **Spring Data JPA** - ORM for database access
- **Hibernate** - Object-relational mapping
- **Lombok** - Boilerplate reduction

### Frontend
- **Thymeleaf** - Template engine
- **HTML5 / CSS3** - Layout and styling
- **JavaScript** - Client-side interactivity

### Database
- **PostgreSQL** - Main database
- **H2 Database** - In-memory database for development and testing

### Tools
- **Maven** - Dependency manager and build tool
- **Spring Boot DevTools** - Hot reload during development

---

## 📋 Prerequisites

Before starting, make sure you have the following installed:

- **Java 21 JDK or higher (Download https://www.oracle.com/java/technologies/downloads/#java21)
- Maven 3.8.1 or higher (Download https://maven.apache.org/download.cgi)
- PostgreSQL 12 or higher (Download https://www.postgresql.org/download/) - *Optional for initial development*
- Git (Download https://git-scm.com/)

### Verify Installation

```bash
# Verify Java
java -version

# Verify Maven
mvn -version
```

---

## 🚀 Installation and Configuration

### 1. Clone the Repository

```bash
git clone https://github.com/yourusername/integration-projects.git
cd integration-projects
```

### 2. Configure Environment Variables (Optional)

To use PostgreSQL instead of H2, create a `.env` file in the project root:

```env
DB_HOST=localhost
DB_PORT=5432
DB_NAME=integrationprojects
DB_USER=postgres
DB_PASSWORD=your_password
```

Then uncomment the PostgreSQL lines in `src/main/resources/application.properties`.

### 3. Compile the Project

```bash
mvn clean install
```

### 4. Run the Application

```bash
.\mvnw spring-boot:run
```

The application will be available at: **http://localhost:8080**

---

## 📖 Using the Application

### 1. Registration and Login

1. Go to `http://localhost:8080/login`
2. Click "Create an account" to register
3. Fill out the form with your name, email, and password
4. Log in with your credentials

### 2. Create a Project

1. From the main menu, select "Create Project"
2. Fill in the details:

- Project title

- Description

- Status (In development, Completed, etc.)

- Estimated duration

- Cover image

- Select the technologies used

### 3. Manage Projects

- **View my projects**: Access "My Projects" to see all your projects
- **View details**: Click on a project to see complete information
- **Search projects**: Use the search bar to find specific projects
- **Add members**: Invite other users to collaborate on your projects

---

## 🏗️ Project Structure

```
integration-projects/
├── src/
│ ├── main/
│ │ ├── java/com/marcoswebproyectos/spring/integracionproyectos/
│ │ │ ├── config/ # Application configuration
│ │ │ ├── controller/ # Controllers MVC and REST API
│ │ │ ├── model/ # JPA Entities
│ │ │ ├── repository/ # Data Access Interfaces
│ │ │ ├── security/ # Security Configuration
│ │ │ ├── service/ # Business Logic
│ │ │ └── IntegracionproyectosApplication.java
│ │ └── resources/
│ │ ├── application.properties # Main Configuration
│ │ ├── application.yml # Alternative Configuration
│ │ ├── static/ # CSS, JS, images
│ │ └── templates/ # Thymeleaf views
│ └── test/ # Unit and integration tests
├── pom.xml # Maven configuration
├── schema.sql # Database script
└── README.md # This file
```

---

## 🔐 Authentication System

The application implements an authentication system
