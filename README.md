# Web Applications Using Servlets and JSP

A comprehensive Java web application demonstrating user input handling and database integration using Servlets, JSP, and JDBC.

## Project Overview

This project consists of three main components:
- **Part A**: User Login System using Servlets and HTML Forms
- **Part B**: Employee Management System with JDBC Integration
- **Part C**: Student Attendance Portal using JSP and Servlets

## Technology Stack

- **Backend**: Java Servlets, JSP
- **Database**: MySQL
- **Build Tool**: Maven
- **Server**: Apache Tomcat / Any Servlet Container
- **Java Version**: Java 8 or higher

## Project Structure

```
my-project/
├── src/
│   ├── servlets/
│   │   ├── LoginServlet.java
│   │   ├── EmployeeServlet.java
│   │   └── AttendanceServlet.java
│   └── db/
│       └── database.sql
├── webapp/
│   ├── WEB-INF/
│   │   └── web.xml
│   ├── login.html
│   ├── success.html
│   ├── error.html
│   └── attendance.jsp
├── lib/
│   └── servlet-api.jar
├── pom.xml
└── README.md
```

## Features

### Part A: User Login System
- HTML form-based login interface
- Server-side validation using Servlets
- Success and error page redirection
- Hardcoded credentials for demonstration

### Part B: Employee Management
- Display all employee records from database
- Search functionality to fetch employee by ID
- JDBC integration for database operations
- Professional table display with styling

### Part C: Student Attendance Portal
- JSP-based attendance form
- Mark student attendance (Present/Absent)
- Save attendance records to database
- View all attendance records
- Date-based attendance tracking
- Input validation with JavaScript

## Prerequisites

1. **Java Development Kit (JDK)** - Version 8 or higher
2. **Apache Tomcat** - Version 9.0 or higher
3. **MySQL Server** - Version 5.7 or higher
4. **Maven** - Version 3.6 or higher (optional)
5. **MySQL JDBC Driver** - Included in dependencies

## Database Setup

### 1. Install MySQL
Ensure MySQL is installed and running on your system.

### 2. Create Database
```sql
mysql -u root -p < src/db/database.sql
```

Or manually execute:
```sql
CREATE DATABASE IF NOT EXISTS student_db;
USE student_db;
```

### 3. Database Configuration
Update database credentials in the servlet files if needed:
```java
private static final String DB_URL = "jdbc:mysql://localhost:3306/student_db";
private static final String DB_USER = "root";
private static final String DB_PASSWORD = "password";
```

### 4. Tables Created
- `users` - For login authentication
- `employees` - For employee management
- `attendance` - For student attendance records
- `students` - For student master data

## Installation & Setup

### Method 1: Using Maven

1. **Clone or download the project**

2. **Navigate to project directory**
```bash
cd my-project
```

3. **Build the project**
```bash
mvn clean package
```

4. **Deploy to Tomcat**
```bash
cp target/my-project.war $TOMCAT_HOME/webapps/
```

### Method 2: Manual Deployment

1. **Compile Java files**
```bash
javac -cp "lib/*" -d target/classes src/servlets/*.java
```

2. **Create WAR structure**
```bash
mkdir -p target/my-project/WEB-INF/classes
cp -r target/classes/* target/my-project/WEB-INF/classes/
cp -r webapp/* target/my-project/
cp lib/* target/my-project/WEB-INF/lib/
```

3. **Create WAR file**
```bash
cd target/my-project
jar -cvf ../my-project.war .
cd ../..
```

4. **Deploy to Tomcat**
```bash
cp target/my-project.war $TOMCAT_HOME/webapps/
```

## Running the Application

### 1. Start Tomcat Server
```bash
$TOMCAT_HOME/bin/startup.sh  # Linux/Mac
$TOMCAT_HOME\bin\startup.bat  # Windows
```

### 2. Access the Application
Open your browser and navigate to:

#### Part A: Login System
```
http://localhost:8080/my-project/login.html
```
**Test Credentials:**
- Username: `admin` / Password: `admin123`
- Username: `john` / Password: `john123`

#### Part B: Employee Management
```
http://localhost:8080/my-project/EmployeeServlet
```
**Features:**
- View all employees
- Search by Employee ID (e.g., EMP001, EMP002)

#### Part C: Attendance Portal
```
http://localhost:8080/my-project/attendance.jsp
```
**Features:**
- Mark attendance (Present/Absent)
- View all attendance records
- Auto-filled current date

## API Endpoints

### LoginServlet
- **URL**: `/LoginServlet`
- **Method**: POST
- **Parameters**: 
  - `username` (String)
  - `password` (String)

### EmployeeServlet
- **URL**: `/EmployeeServlet`
- **Method**: GET
- **Parameters**: 
  - `empId` (String, optional) - For searching specific employee

### AttendanceServlet
- **URL**: `/AttendanceServlet`
- **Methods**: GET, POST
- **GET Parameters**:
  - `action=viewAll` - View all attendance records
- **POST Parameters**:
  - `studentId` (String)
  - `studentName` (String)
  - `status` (String: "Present" or "Absent")
  - `date` (Date: YYYY-MM-DD)

## Sample Data

### Users (Login)
| Username | Password | Name |
|----------|----------|------|
| admin | admin123 | Administrator |
| john | john123 | John Doe |
| jane | jane123 | Jane Smith |

### Employees
| Emp ID | Name | Department | Position | Salary |
|--------|------|------------|----------|--------|
| EMP001 | John Anderson | IT | Software Engineer | $75,000 |
| EMP002 | Sarah Johnson | HR | HR Manager | $65,000 |
| EMP003 | Michael Brown | IT | Senior Developer | $85,000 |

### Students
| Student ID | Name | Course | Status |
|------------|------|--------|--------|
| STU001 | Alice Johnson | Computer Science | Active |
| STU002 | Bob Williams | Computer Science | Active |
| STU003 | Charlie Brown | Information Technology | Active |

## Troubleshooting

### Common Issues

#### 1. ClassNotFoundException: com.mysql.cj.jdbc.Driver
**Solution**: Add MySQL JDBC driver to lib folder or pom.xml
```xml
<dependency>
    <groupId>mysql</groupId>
    <artifactId>mysql-connector-java</artifactId>
    <version>8.0.33</version>
</dependency>
```

#### 2. Cannot resolve javax.servlet imports
**Solution**: Ensure servlet-api.jar is in the lib folder and classpath is configured

#### 3. Database connection refused
**Solution**: 
- Check MySQL is running: `sudo service mysql status`
- Verify database credentials
- Ensure database `student_db` exists

#### 4. 404 Error - Servlet not found
**Solution**: 
- Verify servlet annotations: `@WebServlet("/ServletName")`
- Check web.xml configuration
- Ensure proper deployment of WAR file

#### 5. Page displays blank or JSP not rendering
**Solution**:
- Check Tomcat logs: `$TOMCAT_HOME/logs/catalina.out`
- Ensure JSP files are in webapp directory
- Verify JSP syntax

## Testing

### Manual Testing Steps

1. **Test Login System**
   - Navigate to login.html
   - Enter valid credentials
   - Verify redirect to success.html
   - Try invalid credentials
   - Verify redirect to error.html

2. **Test Employee Management**
   - Navigate to EmployeeServlet
   - Verify all employees are displayed
   - Enter employee ID in search box
   - Verify specific employee details shown

3. **Test Attendance Portal**
   - Navigate to attendance.jsp
   - Fill in student details
   - Select Present/Absent
   - Submit form
   - Verify confirmation page
   - Click "View All Records"
   - Verify attendance list displayed

## Security Considerations

⚠️ **Important**: This is a demonstration project. For production use:

1. **Password Security**
   - Hash passwords using BCrypt or similar
   - Never store plain text passwords

2. **SQL Injection Prevention**
   - Use PreparedStatement (already implemented)
   - Validate and sanitize all inputs

3. **Session Management**
   - Implement proper session handling
   - Add logout functionality
   - Set session timeouts

4. **Database Credentials**
   - Store credentials in configuration files
   - Use environment variables
   - Never commit credentials to version control

5. **Input Validation**
   - Validate on both client and server side
   - Implement CSRF protection
   - Add XSS prevention

## Future Enhancements

- [ ] Add user registration functionality
- [ ] Implement password reset feature
- [ ] Add role-based access control
- [ ] Create admin dashboard
- [ ] Add pagination for large datasets
- [ ] Implement export functionality (CSV, PDF)
- [ ] Add email notifications
- [ ] Create mobile-responsive design
- [ ] Add unit tests
- [ ] Implement REST API

## Contributing

Feel free to fork this project and submit pull requests for improvements.

## License

This project is open source and available for educational purposes.

## Author

Developed as a demonstration of Servlet and JSP technologies for web application development.

## Support

For issues or questions:
- Check the Troubleshooting section
- Review Tomcat logs
- Verify database connectivity
- Ensure all dependencies are installed

## Acknowledgments

- Java Servlet API Documentation
- Apache Tomcat Documentation
- MySQL Documentation

---

**Last Updated**: January 2025
**Version**: 1.0.0
