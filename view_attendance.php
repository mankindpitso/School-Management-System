<?php
session_start();
include 'db_config.php';

if ($_SESSION['role'] != 'student') {
    header("Location: dashboard.php");
    exit();
}

$user_id = $_SESSION['id'];

// Fetch attendance records
$attendance_result = $conn->query("SELECT date, status FROM attendance WHERE student_id = $user_id");
?>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>View Attendance</title>
</head>
<body>
    <h1>Your Attendance Records</h1>
    <?php if ($attendance_result->num_rows > 0): ?>
        <table border="1">
            <thead>
                <tr>
                    <th>Date</th>
                    <th>Status</th>
                </tr>
            </thead>
            <tbody>
                <?php while ($attendance = $attendance_result->fetch_assoc()): ?>
                    <tr>
                        <td><?php echo $attendance['date']; ?></td>
                        <td><?php echo ucfirst($attendance['status']); ?></td>
                    </tr>
                <?php endwhile; ?>
            </tbody>
        </table>
    <?php else: ?>
        <p>No attendance records found.</p>
    <?php endif; ?>
    <p><button onclick="history.back()">Back</button></p>
    <p><a href="logout.php">Logout</a></p>
</body>
</html>
