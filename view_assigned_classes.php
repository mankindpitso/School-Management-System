<?php
session_start();
include 'db_config.php';

if ($_SESSION['role'] != 'teacher') {
    header("Location: dashboard.php");
    exit();
}

// Fetch assigned classes for the logged-in teacher
$teacher_id = $_SESSION['id'];
$result = $conn->query("
    SELECT c.week, c.day_of_week, c.start_time, c.end_time, c.class_name, c.subject
    FROM assigned_classes c
    WHERE c.teacher_id = $teacher_id
    ORDER BY c.week, FIELD(c.day_of_week, 'Monday', 'Tuesday', 'Wednesday', 'Thursday', 'Friday'), c.start_time
");
?>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>View Assigned Classes</title>
</head>
<body>
    <h1>View Assigned Classes</h1>
    <table border="1">
        <thead>
            <tr>
                <th>Week</th>
                <th>Day</th>
                <th>Start Time</th>
                <th>End Time</th>
                <th>Class</th>
                <th>Subject</th>
            </tr>
        </thead>
        <tbody>
            <?php while ($row = $result->fetch_assoc()): ?>
                <tr>
                    <td><?php echo $row['week']; ?></td>
                    <td><?php echo $row['day_of_week']; ?></td>
                    <td><?php echo $row['start_time']; ?></td>
                    <td><?php echo $row['end_time']; ?></td>
                    <td><?php echo $row['class_name']; ?></td>
                    <td><?php echo $row['subject']; ?></td>
                </tr>
            <?php endwhile; ?>
        </tbody>
    </table>
</body>
</html>
