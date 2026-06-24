<?php
if (!isset($_SESSION['role'])) {
    header("Location: index.php");
    exit();
}

echo "<nav>";
echo "<ul>";
echo "<li><a href='dashboard.php'>Dashboard</a></li>";

if ($_SESSION['role'] == 'admin') {
    echo "<li><a href='manage_students.php'>Manage Students</a></li>";
    echo "<li><a href='manage_teachers.php'>Manage Teachers</a></li>";
    echo "<li><a href='fee_management.php'>Fee Management</a></li>";
    echo "<li><a href='notifications.php'>Notifications</a></li>";
    echo "<li><a href='reports.php'>Reports & Analytics</a></li>";
} elseif ($_SESSION['role'] == 'teacher') {
    echo "<li><a href='mark_attendance.php'>Mark Attendance</a></li>";
    echo "<li><a href='enter_grades.php'>Enter Grades</a></li>";
    echo "<li><a href='view_classes.php'>View Assigned Classes</a></li>";
} elseif ($_SESSION['role'] == 'student' || $_SESSION['role'] == 'parent') {
    echo "<li><a href='view_attendance.php'>View Attendance</a></li>";
    echo "<li><a href='view_grades.php'>View Grades</a></li>";
    echo "<li><a href='notifications.php'>Notifications</a></li>";
}

echo "<li><a href='logout.php'>Logout</a></li>";
echo "</ul>";
echo "</nav>";
?>
