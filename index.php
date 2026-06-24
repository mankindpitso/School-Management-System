<?php
error_reporting(E_ALL);
ini_set('display_errors', 1);
session_start();
if (isset($_SESSION['role'])) {
    header("Location: dashboard.php");
    exit();
}
?>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Welcome to Maluti Private Primary School</title>
    <link href="https://fonts.googleapis.com/css2?family=Roboto:wght@400;700&display=swap" rel="stylesheet">
    <style>
        body {
            font-family: 'Roboto', Arial, sans-serif;
            margin: 0;
            padding: 0;
            background-color: #f4f4f9;
            color: #333;
        }
        header {
            background: url('images/111.jpg') no-repeat center center;
            background-size: cover;
            background-attachment: fixed;
            color: white;
            padding: 80px 20px;
            text-align: center;
            position: relative;
        }
        header::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background: rgba(0, 0, 0, 0.5); /* Add a dark overlay for better text visibility */
            z-index: 1;
        }
        header h1, header p {
            position: relative;
            z-index: 2;
        }
        header h1 {
            font-size: 3rem;
            margin: 0;
            text-shadow: 2px 2px 4px rgba(0, 0, 0, 0.7);
        }
        header p {
            font-size: 1.2rem;
            margin-top: 10px;
            text-shadow: 1px 1px 3px rgba(0, 0, 0, 0.7);
        }
        nav {
            text-align: center;
            margin: 20px 0;
        }
        nav a {
            text-decoration: none;
            color: #4CAF50;
            margin: 0 15px;
            font-weight: bold;
        }
        nav a:hover {
            text-decoration: underline;
        }
        .container {
            max-width: 1200px;
            margin: 0 auto;
            padding: 20px;
            background: url('images/1.jpg') no-repeat center center;
            background-size: cover;
            color: white;
        }
        .container h2, .container p {
            text-shadow: 1px 1px 3px rgba(0, 0, 0, 0.7);
        }
        .about {
            text-align: center;
            margin: 40px 0;
        }
        .about h2 {
            color: #4CAF50;
        }
        .features {
            display: flex;
            flex-wrap: wrap;
            justify-content: space-around;
            margin-top: 30px;
        }
        .feature {
            background-color: navy;
            border: 1px solid #ddd;
            border-radius: 8px;
            padding: 20px;
            margin: 10px;
            width: 300px;
            text-align: center;
            box-shadow: 0 2px 5px rgba(0, 0, 0, 0.1);
        }
        .feature h3 {
            color: #4CAF50;
        }
        .role-buttons {
            text-align: center;
            margin-top: 30px;
        }
        .role-buttons a {
            display: inline-block;
            background-color: #4CAF50;
            color: white;
            padding: 10px 20px;
            margin: 10px;
            border-radius: 5px;
            text-decoration: none;
            font-weight: bold;
        }
        .role-buttons a:hover {
            background-color: #45a049;
        }
        footer {
            text-align: center;
            padding: 20px;
            background-color: #4CAF50;
            color: white;
        }
        footer a {
            color: white;
            text-decoration: none;
            font-weight: bold;
        }
        footer a:hover {
            text-decoration: underline;
        }
    </style>
</head>
<body>
    <header>
        <h1>Welcome to Maluti Private Primary School</h1>
        <p>Digitizing education in the heart of Lesotho's mountains.</p>
    </header>

    <nav>
        <a href="login.php">Login</a>
        <a href="register.php">Register</a>
        <a href="#features">Features</a>
        <a href="#about">About Us</a>
        <a href="#contact">Contact Us</a>
    </nav>

    <div class="container">
        <section class="about" id="about">
            <h2>About Maluti Private Primary School</h2>
            <p>Located in the heart of the mountains of Lesotho, Maluti Private Primary School is committed to providing quality education. With recent access to electricity and internet, we are embracing technology to digitize our daily operations and enhance the learning experience for students, teachers, and parents.</p>
        </section>

        <section id="features">
            <h2>Our Features</h2>
            <div class="features">
                <div class="feature">
                    <h3>Student Management</h3>
                    <p>Manage student records, attendance, and performance reports efficiently.</p>
                </div>
                <div class="feature">
                    <h3>Teacher Management</h3>
                    <p>Assign classes, manage schedules, and track teacher performance.</p>
                </div>
                <div class="feature">
                    <h3>Attendance Tracking</h3>
                    <p>Track attendance for students and generate attendance reports.</p>
                </div>
                <div class="feature">
                    <h3>Fee Management</h3>
                    <p>Track student fee payments, generate invoices, and receipts.</p>
                </div>
                <div class="feature">
                    <h3>Examination Results</h3>
                    <p>Generate and view detailed student performance reports.</p>
                </div>
                <div class="feature">
                    <h3>Notifications</h3>
                    <p>Send notifications to parents, teachers, and students via email or SMS.</p>
                </div>
            </div>
        </section>

        <section class="role-buttons">
            <h2>Login As:</h2>
            <a href="login.php?role=admin">Admin</a>
            <a href="login.php?role=teacher">Teacher</a>
            <a href="login.php?role=student">Student</a>
            <a href="login.php?role=parent">Parent</a>
        </section>

        <section id="contact">
            <h2>Contact Us</h2>
            <p>Email: info@malutiprivateprimaryschool.mng</p>
            <p>Phone: +266 222 222 222</p>
            <p>Address: Maluti Private Primary School, Lesotho</p>
        </section>
    </div>

    <footer>
        <p>&copy; <?php echo date("Y"); ?> Maluti Private Primary School. All rights reserved.</p>
    </footer>
</body>
</html>
