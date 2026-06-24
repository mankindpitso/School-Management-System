<?php
session_start();
include 'db_config.php';

if ($_SESSION['role'] != 'teacher') {
    header("Location: index.php");
    exit();
}
?>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Teacher Dashboard</title>
</head>
<body>
    <h1>Teacher Dashboard</h1>
    <ul>
        <li><a href="mark_attendance.php">Mark Attendance</a></li>
        <li><a href="view_students.php">View Students</a></li>
        <li><a href="view_assigned_classes.php">View Assigned Classes</a></li>
        <li><a href="grade_students.php">Grade Students</a></li>
    </ul>
    <p><a href="logout.php">Logout</a></p>
    <p><button onclick="history.back()">Back</button></p>
</body>
</html>
