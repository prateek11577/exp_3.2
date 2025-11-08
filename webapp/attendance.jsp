<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.time.LocalDate" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Student Attendance Portal</title>
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            min-height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
            padding: 20px;
        }

        .container {
            background: white;
            max-width: 600px;
            width: 100%;
            padding: 40px;
            border-radius: 15px;
            box-shadow: 0 10px 40px rgba(0, 0, 0, 0.2);
            animation: fadeIn 0.5s ease-in;
        }

        @keyframes fadeIn {
            from {
                opacity: 0;
                transform: translateY(-20px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        h1 {
            color: #667eea;
            text-align: center;
            margin-bottom: 10px;
            font-size: 2em;
        }

        .subtitle {
            text-align: center;
            color: #666;
            margin-bottom: 30px;
            font-size: 0.9em;
        }

        .form-group {
            margin-bottom: 25px;
        }

        label {
            display: block;
            margin-bottom: 8px;
            color: #333;
            font-weight: 600;
            font-size: 0.95em;
        }

        input[type="text"],
        input[type="date"],
        select {
            width: 100%;
            padding: 12px 15px;
            border: 2px solid #e0e0e0;
            border-radius: 8px;
            font-size: 1em;
            transition: all 0.3s ease;
            font-family: inherit;
        }

        input[type="text"]:focus,
        input[type="date"]:focus,
        select:focus {
            outline: none;
            border-color: #667eea;
            box-shadow: 0 0 0 3px rgba(102, 126, 234, 0.1);
        }

        select {
            cursor: pointer;
            appearance: none;
            background-image: url("data:image/svg+xml;charset=UTF-8,%3csvg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 24 24' fill='none' stroke='currentColor' stroke-width='2' stroke-linecap='round' stroke-linejoin='round'%3e%3cpolyline points='6 9 12 15 18 9'%3e%3c/polyline%3e%3c/svg%3e");
            background-repeat: no-repeat;
            background-position: right 10px center;
            background-size: 20px;
            padding-right: 40px;
        }

        .button-group {
            display: flex;
            gap: 15px;
            margin-top: 30px;
        }

        button {
            flex: 1;
            padding: 14px 20px;
            border: none;
            border-radius: 8px;
            font-size: 1em;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s ease;
            text-transform: uppercase;
            letter-spacing: 0.5px;
        }

        .btn-submit {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
        }

        .btn-submit:hover {
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(102, 126, 234, 0.4);
        }

        .btn-reset {
            background: #f5f5f5;
            color: #666;
        }

        .btn-reset:hover {
            background: #e0e0e0;
        }

        .info-box {
            background: #e8f4f8;
            border-left: 4px solid #667eea;
            padding: 15px;
            margin-bottom: 25px;
            border-radius: 5px;
        }

        .info-box p {
            margin: 5px 0;
            color: #555;
            font-size: 0.9em;
        }

        .info-box strong {
            color: #667eea;
        }

        .link-section {
            text-align: center;
            margin-top: 25px;
            padding-top: 25px;
            border-top: 1px solid #e0e0e0;
        }

        .link-section a {
            color: #667eea;
            text-decoration: none;
            font-weight: 600;
            display: inline-block;
            margin: 5px 10px;
            transition: all 0.3s ease;
        }

        .link-section a:hover {
            color: #764ba2;
            transform: translateX(5px);
        }

        .required {
            color: #dc3545;
        }

        @media (max-width: 600px) {
            .container {
                padding: 25px;
            }

            h1 {
                font-size: 1.5em;
            }

            .button-group {
                flex-direction: column;
            }
        }
    </style>
</head>
<body>
    <div class="container">
        <h1>📚 Student Attendance Portal</h1>
        <p class="subtitle">Mark your attendance for today</p>

        <div class="info-box">
            <p><strong>📅 Current Date:</strong> <%= LocalDate.now() %></p>
            <p><strong>⏰ System:</strong> Online Attendance Management</p>
        </div>

        <form action="AttendanceServlet" method="post" onsubmit="return validateForm()">
            <div class="form-group">
                <label for="studentId">Student ID <span class="required">*</span></label>
                <input type="text" id="studentId" name="studentId" placeholder="Enter your student ID (e.g., STU001)" required>
            </div>

            <div class="form-group">
                <label for="studentName">Student Name <span class="required">*</span></label>
                <input type="text" id="studentName" name="studentName" placeholder="Enter your full name" required>
            </div>

            <div class="form-group">
                <label for="status">Attendance Status <span class="required">*</span></label>
                <select id="status" name="status" required>
                    <option value="" disabled selected>Select attendance status</option>
                    <option value="Present">✅ Present</option>
                    <option value="Absent">❌ Absent</option>
                </select>
            </div>

            <div class="form-group">
                <label for="date">Date <span class="required">*</span></label>
                <input type="date" id="date" name="date" value="<%= LocalDate.now() %>" required>
            </div>

            <div class="button-group">
                <button type="submit" class="btn-submit">✔ Submit Attendance</button>
                <button type="reset" class="btn-reset">⟳ Reset Form</button>
            </div>
        </form>

        <div class="link-section">
            <a href="AttendanceServlet?action=viewAll">📋 View All Records →</a>
            <br>
            <a href="login.html">🏠 Back to Home</a>
        </div>
    </div>

    <script>
        function validateForm() {
            var studentId = document.getElementById('studentId').value.trim();
            var studentName = document.getElementById('studentName').value.trim();
            var status = document.getElementById('status').value;
            var date = document.getElementById('date').value;

            if (studentId === '' || studentName === '' || status === '' || date === '') {
                alert('⚠️ Please fill in all required fields!');
                return false;
            }

            if (studentId.length < 3) {
                alert('⚠️ Student ID must be at least 3 characters long!');
                return false;
            }

            if (studentName.length < 2) {
                alert('⚠️ Please enter a valid student name!');
                return false;
            }

            return confirm('🔖 Confirm submission?\n\nStudent ID: ' + studentId + '\nName: ' + studentName + '\nStatus: ' + status + '\nDate: ' + date);
        }

        // Auto-focus on first input field
        window.onload = function() {
            document.getElementById('studentId').focus();
        };
    </script>
</body>
</html>
