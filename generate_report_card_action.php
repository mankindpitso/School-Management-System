<?php
session_start();
include 'db_config.php';

if ($_SESSION['role'] != 'teacher' && $_SESSION['role'] != 'admin') {
    header("Location: dashboard.php");
    exit();
}

if ($_SERVER['REQUEST_METHOD'] == 'POST') {
    $student_id = $_POST['student_id'] ?? null;

    if (!$student_id) {
        echo "Error: No student selected.";
        exit();
    }

    // Fetch student details
    $stmt = $conn->prepare("SELECT name, email, class FROM students WHERE id = ?");
    $stmt->bind_param("i", $student_id);
    $stmt->execute();
    $student_result = $stmt->get_result();

    if ($student_result->num_rows === 0) {
        echo "Error: Student not found.";
        exit();
    }

    $student = $student_result->fetch_assoc();
    $student_name = $student['name'];
    $student_email = $student['email'];
    $student_class = $student['class'];

    // Fetch grades for the student
    $stmt = $conn->prepare("SELECT subject, grade FROM exams WHERE student_id = ?");
    $stmt->bind_param("i", $student_id);
    $stmt->execute();
    $grades_result = $stmt->get_result();

    if ($grades_result->num_rows === 0) {
        echo "No grades found for the selected student.";
        exit();
    }

    $grades = [];
    $total_grades = 0;
    $subject_count = 0;

    while ($row = $grades_result->fetch_assoc()) {
        $grades[] = $row;
        $total_grades += (float)$row['grade'];
        $subject_count++;
    }

    // Calculate overall grade and symbol
    $overall_grade = $total_grades / $subject_count;

    if ($overall_grade >= 90) {
        $symbol = 'A';
    } elseif ($overall_grade >= 75) {
        $symbol = 'B';
    } elseif ($overall_grade >= 50) {
        $symbol = 'C';
    } else {
        $symbol = 'F';
    }
} else {
    echo "Invalid request.";
    exit();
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
            margin: 0;
            padding: 10px;
            color: #000;
            background-color: #fff;
        }
        h1, h2, h3 {
            text-align: center;
            margin: 5px 0;
        }
        p {
            text-align: center;
            margin: 5px 0;
            font-size: 0.9rem;
        }
        table {
            width: 100%;
            border-collapse: collapse;
            margin: 10px 0;
            font-size: 0.9rem;
        }
        table th, table td {
            border: 1px solid #000;
            padding: 5px;
            text-align: center;
        }
        table th {
            width: 10%; /* Adjust column width */
        }
        table td {
            width: 10%; /* Adjust column width */
        }
        .buttons {
            text-align: center;
            margin-top: 10px;
        }
        .buttons button {
            padding: 8px 15px;
            margin: 5px;
            border: 1px solid #000;
            background-color: #fff;
            cursor: pointer;
            font-size: 0.9rem;
        }
        .buttons button:hover {
            background-color: #f0f0f0;
        }
    </style>
</head>
<body>
    <h1>Maluti School Management System</h1>
    <h2>Report Card</h2>
    <p><strong>Student Name:</strong> <?php echo $student_name; ?> <br>
       <strong>Email:</strong> <?php echo $student_email; ?> <br>
       <strong>Class:</strong> <?php echo $student_class; ?></p>

    <table>
        <thead>
            <tr>
                <th>Subject</th>
                <th>Grade</th>
            </tr>
        </thead>
        <tbody>
            <?php foreach ($grades as $grade): ?>
                <tr>
                    <td><?php echo $grade['subject']; ?></td>
                    <td><?php echo $grade['grade']; ?></td>
                </tr>
            <?php endforeach; ?>
        </tbody>
    </table>

    <h3>Overall Grade: <?php echo number_format($overall_grade, 2); ?></h3>
    <h3>Symbol: <?php echo $symbol; ?></h3>

    <div class="buttons">
        <button onclick="window.print()">Print Report Card</button>
        <button onclick="history.back()">Back</button>
    </div>
</body>
</html>
