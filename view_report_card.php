<?php
session_start();
include 'db_config.php';

if ($_SESSION['role'] != 'teacher' && $_SESSION['role'] != 'admin') {
    header("Location: dashboard.php");
    exit();
}

// Fetch student ID from the request
$student_id = $_GET['student_id'] ?? null;

if (!$student_id) {
    // Redirect back to the Generate Report Card page if no student ID is provided
    header("Location: generate_report_card.php?error=missing_student_id");
    exit();
}

// Fetch student details
$student_result = $conn->query("SELECT name, email, class FROM students WHERE id = $student_id");
$student = $student_result->fetch_assoc();

if (!$student) {
    echo "Error: No student found with ID $student_id.";
    exit();
}

// Fetch grades from the exams table
$grades_result = $conn->query("SELECT subject, grade FROM exams WHERE student_id = $student_id");
$grades = [];
while ($row = $grades_result->fetch_assoc()) {
    $grades[$row['subject']] = $row['grade'];
}
?>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Report Card</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            margin: 20px;
        }
        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 20px;
        }
        table, th, td {
            border: 1px solid black;
        }
        th, td {
            padding: 10px;
            text-align: left;
        }
        h1, h2 {
            text-align: center;
        }
    </style>
</head>
<body>
    <h1>Maluti School Management System</h1>
    <h2>Report Card</h2>

    <p><strong>Student Name:</strong> <?php echo $student['name']; ?></p>
    <p><strong>Email:</strong> <?php echo $student['email']; ?></p>
    <p><strong>Class:</strong> <?php echo $student['class']; ?></p>

    <table>
        <thead>
            <tr>
                <th>Subject</th>
                <th>Grade</th>
            </tr>
        </thead>
        <tbody>
            <?php foreach ($grades as $subject => $grade): ?>
                <tr>
                    <td><?php echo $subject; ?></td>
                    <td><?php echo $grade; ?></td>
                </tr>
            <?php endforeach; ?>
        </tbody>
    </table>

    <p><strong>Overall Grade:</strong> <?php echo $grades['Overall'] ?? 'N/A'; ?></p>
    <p><strong>Symbol:</strong> <?php echo $grades['Symbol'] ?? 'N/A'; ?></p>

    <button onclick="window.print()">Print Report Card</button>
</body>
</html>
