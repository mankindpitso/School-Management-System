<?php
session_start();
include 'db_config.php';

if (!isset($_SESSION['role'])) {
    header("Location: index.php");
    exit();
}

$role = $_SESSION['role'];
$user_id = $_SESSION['id'];
?>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Dashboard</title>
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;600&display=swap" rel="stylesheet">
    <style>
        body {
            font-family: 'Poppins', Arial, sans-serif;
            margin: 0;
            padding: 0;
            background: linear-gradient(to right, #6a11cb, #2575fc);
            color: #333;
            display: flex;
            flex-direction: column;
            align-items: center;
            min-height: 100vh;
        }
        header {
            background-color: #6a11cb;
            color: white;
            width: 100%;
            padding: 20px;
            text-align: center;
            box-shadow: 0 4px 8px rgba(0, 0, 0, 0.2);
        }
        header h1 {
            margin: 0;
            font-size: 2.5rem;
        }
        header p {
            margin: 5px 0 0;
            font-size: 1.2rem;
        }
        .container {
            max-width: 1200px;
            width: 90%;
            margin: 20px auto;
            background: white;
            border-radius: 10px;
            box-shadow: 0 10px 20px rgba(0, 0, 0, 0.2);
            padding: 20px;
            animation: fadeIn 1s ease-in-out;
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
        h2 {
            color: #6a11cb;
            text-align: center;
            margin-bottom: 20px;
        }
        ul {
            list-style: none;
            padding: 0;
            display: flex;
            flex-wrap: wrap;
            justify-content: center;
            gap: 20px;
        }
        ul li {
            background-color: #f4f4f9;
            border: 1px solid #ddd;
            border-radius: 8px;
            padding: 15px 20px;
            width: 200px;
            text-align: center;
            box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);
            transition: all 0.3s ease;
        }
        ul li:hover {
            transform: scale(1.05);
            box-shadow: 0 6px 12px rgba(0, 0, 0, 0.2);
        }
        ul li a {
            text-decoration: none;
            color: #6a11cb;
            font-weight: bold;
            font-size: 1rem;
        }
        ul li a:hover {
            text-decoration: underline;
        }
        .logout {
            text-align: center;
            margin-top: 20px;
        }
        .logout a {
            display: inline-block;
            background-color: #6a11cb;
            color: white;
            padding: 10px 20px;
            border-radius: 5px;
            text-decoration: none;
            font-weight: bold;
            transition: all 0.3s ease;
        }
        .logout a:hover {
            background-color: #2575fc;
            transform: scale(1.05);
        }
        footer {
            margin-top: auto;
            text-align: center;
            padding: 10px;
            background-color: #6a11cb;
            color: white;
            width: 100%;
        }
    </style>
</head>
<body>
    <header>
        <h1>Welcome to the Dashboard</h1>
        <p>Logged in as: <?php echo ucfirst($role); ?></p>
    </header>

    <div class="container">
        <?php if ($role == 'admin'): ?>
            <h2>Admin Actions</h2>
            <ul>
                <li><a href="manage_students.php">Manage Students</a></li>
                <li><a href="manage_parents.php">Manage Parents</a></li>
                <li><a href="manage_teachers.php">Manage Teachers</a></li>
                <li><a href="assign_classes.php">Assign Classes</a></li>
                <li><a href="fee_management.php">Fee Management</a></li>
                <li><a href="notification_system.php">Notification System</a></li>
                <li><a href="notifications.php">View Notifications</a></li>
                <li><a href="reports.php">Reports & Analytics</a></li>
                <li><a href="create_schedule.php">Create Schedule</a></li>
                <li><a href="generate_report.php">Generate Student Report</a></li>

            </ul>
        <?php elseif ($role == 'teacher'): ?>
            <h2>Teacher Actions</h2>
            <ul>
                <li><a href="mark_attendance.php">Mark Attendance</a></li>
                <li><a href="view_students.php">View Students</a></li>
                <li><a href="view_assigned_classes.php">View Assigned Classes</a></li>
                <li><a href="grade_students.php">Grade Students</a></li>
                <li><a href="notifications.php">View Notifications</a></li>
            </ul>
        <?php elseif ($role == 'student'): ?>
            <h2>Student Actions</h2>
            <ul>
                <li><a href="view_attendance.php">View Attendance</a></li>
                <li><a href="notifications.php">View Notifications</a></li>
                <li><a href="view_schedule.php">View Schedule</a></li>
                <li><a href="view_grades.php">View Grades</a></li>
                <li><a href="view_fee_documents.php">View Fee Documents</a></li>
            </ul>
        <?php elseif ($role == 'parent'): ?>
            <h2>Parent Actions</h2>
            <ul>
                <li><a href="view_child_attendance.php">View Child's Attendance</a></li>
                <li><a href="notifications.php">View Notifications</a></li>
                <li><a href="view_child_schedule.php">View Child's Schedule</a></li>
                <li><a href="view_child_grades.php">View Child's Grades</a></li>
                <li><a href="view_fee_documents.php">View Child's Docs</a></li>
            </ul>
        <?php endif; ?>
    </div>

    <div class="logout">
        <a href="logout.php">Logout</a>
    </div>
</body>
</html>