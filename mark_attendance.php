<?php
session_start();
include 'db_config.php';

if ($_SESSION['role'] != 'teacher') {
    header("Location: dashboard.php");
    exit();
}

if ($_SERVER['REQUEST_METHOD'] == 'POST') {
    $dates = $_POST['dates'] ?? [];
    $statuses = $_POST['status'] ?? [];

    if (empty($dates)) {
        echo "At least one date is required.";
        exit();
    }

    foreach ($statuses as $student_id => $days) {
        foreach ($days as $date => $status) {
            if (!empty($status)) {
                $stmt = $conn->prepare("INSERT INTO attendance (student_id, date, status) VALUES (?, ?, ?)");
                $stmt->bind_param("iss", $student_id, $date, $status);
                if (!$stmt->execute()) {
                    echo "Error marking attendance for student ID $student_id on $date: " . $stmt->error;
                }
            }
        }
    }

    echo "Attendance marked successfully.";
    exit();
}

// Fetch all students
$result = $conn->query("SELECT id, name, class FROM students");
?>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Mark Attendance</title>
</head>
<body>
    <h1>Mark Attendance</h1>
    <form action="mark_attendance.php" method="POST">
        <label for="dates[]">Dates (up to 5 days):</label>
        <div>
            <?php for ($i = 1; $i <= 5; $i++): ?>
                <input type="date" name="dates[]" required>
            <?php endfor; ?>
        </div>
        <table border="1">
            <thead>
                <tr>
                    <th>ID</th>
                    <th>Name</th>
                    <th>Class</th>
                    <?php for ($i = 1; $i <= 5; $i++): ?>
                        <th>Status (Day <?php echo $i; ?>)</th>
                    <?php endfor; ?>
                </tr>
            </thead>
            <tbody>
                <?php while ($row = $result->fetch_assoc()): ?>
                    <tr>
                        <td><?php echo $row['id']; ?></td>
                        <td><?php echo $row['name']; ?></td>
                        <td><?php echo $row['class']; ?></td>
                        <?php for ($i = 1; $i <= 5; $i++): ?>
                            <td>
                                <select name="status[<?php echo $row['id']; ?>][<?php echo $i; ?>]" required>
                                    <option value="">--Select--</option>
                                    <option value="present">Present</option>
                                    <option value="absent">Absent</option>
                                    <option value="late">Late</option>
                                </select>
                            </td>
                        <?php endfor; ?>
                    </tr>
                <?php endwhile; ?>
            </tbody>
        </table>
        <button type="submit">Mark Attendance</button>
    </form>
</body>
</html>
