<?php
session_start();
include 'db_config.php';

if ($_SESSION['role'] != 'parent') {
    header("Location: dashboard.php");
    exit();
}

$parent_id = $_SESSION['id'];

// Fetch child(ren) associated with the parent
$children_result = $conn->query("
    SELECT s.id AS student_id, s.name AS student_name 
    FROM parent_student ps
    JOIN students s ON ps.student_id = s.id
    WHERE ps.parent_id = $parent_id
");
?>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>View Child's Attendance</title>
</head>
<body>
    <h1>Your Child's Attendance Records</h1>

    <?php if ($children_result->num_rows > 0): ?>
        <?php while ($child = $children_result->fetch_assoc()): ?>
            <h2>Attendance for <?php echo $child['student_name']; ?></h2>
            <?php
            $attendance_result = $conn->query("
                SELECT date, status 
                FROM attendance 
                WHERE student_id = " . $child['student_id']
            );
            ?>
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
                <p>No attendance records found for <?php echo $child['student_name']; ?>.</p>
            <?php endif; ?>
        <?php endwhile; ?>
    <?php else: ?>
        <p>No child(ren) associated with your account.</p>
    <?php endif; ?>

    <p><button onclick="history.back()">Back</button></p>
    <p><a href="logout.php">Logout</a></p>
</body>
</html>
