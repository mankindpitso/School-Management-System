<?php
session_start();
include 'db_config.php';

if ($_SESSION['role'] != 'admin') {
    header("Location: index.php");
    exit();
}
?>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Admin Dashboard</title>
</head>
<body>
    <h1>Admin Dashboard</h1>
    <ul>
        <li><a href="manage_students.php">Manage Students</a></li>
        <li><a href="manage_teachers.php">Manage Teachers</a></li>
        <li><a href="assign_classes.php">Assign Classes</a></li>
        <li><a href="fee_management.php">Fee Management</a></li>
        <li><a href="notification_system.php">Notification System</a></li>
    </ul>
    <p><a href="logout.php">Logout</a></p>
    <p><button onclick="history.back()">Back</button></p>
</body>
</html>
