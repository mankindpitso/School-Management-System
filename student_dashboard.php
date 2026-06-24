<?php
session_start();
include 'db_config.php';

if ($_SESSION['role'] != 'student') {
    header("Location: index.php");
    exit();
}
?>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Student Dashboard</title>
</head>
<body>
    <h1>Student Dashboard</h1>
    <ul>
        <li><a href="view_attendance.php">View Attendance</a></li>
    </ul>
    <p><a href="logout.php">Logout</a></p>
    <p><button onclick="history.back()">Back</button></p>
</body>
</html>
