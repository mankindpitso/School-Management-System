<?php
session_start();
include 'db_config.php';

if ($_SESSION['role'] != 'teacher') {
    header("Location: dashboard.php");
    exit();
}

// Fetch the teacher's assigned class directly from the teachers table
$teacher_id = $_SESSION['id'];
$class_result = $conn->query("SELECT class FROM teachers WHERE id = $teacher_id LIMIT 1");
$assigned_class = $class_result->fetch_assoc()['class'] ?? null;

if (!$assigned_class) {
    echo "Error: No assigned class found for teacher ID $teacher_id.";
    exit();
}

// Fetch students in the assigned class from the students table
$students_result = $conn->query("SELECT id, name FROM students WHERE class = '$assigned_class'");

// Check if students are fetched correctly
if ($students_result->num_rows === 0) {
    echo "No students found in the assigned class: $assigned_class.";
    exit();
}

// Fetch existing grades from the exams table
$grades_result = $conn->query("SELECT student_id, subject, grade, overall_grade, symbol FROM exams WHERE student_id IN (SELECT id FROM students WHERE class = '$assigned_class')");
$grades = [];
while ($row = $grades_result->fetch_assoc()) {
    $grades[$row['student_id']][$row['subject']] = $row['grade'];
    $grades[$row['student_id']]['Overall'] = $row['overall_grade'];
    $grades[$row['student_id']]['Symbol'] = $row['symbol'];
}

// Handle form submission for grading
if ($_SERVER['REQUEST_METHOD'] == 'POST' && isset($_POST['submit_grades'])) {
    $grades = $_POST['grades'] ?? [];

    foreach ($grades as $student_id => $subjects) {
        $total = 0;
        $subject_count = 0;

        foreach ($subjects as $subject => $grade) {
            if (!empty($grade)) {
                if ($subject === 'Overall' || $subject === 'Symbol') {
                    continue; // Skip Overall and Symbol during subject grade insertion
                }

                $stmt = $conn->prepare("INSERT INTO exams (student_id, subject, grade) VALUES (?, ?, ?) ON DUPLICATE KEY UPDATE grade = VALUES(grade)");
                $stmt->bind_param("iss", $student_id, $subject, $grade);
                $stmt->execute();

                $total += $grade;
                $subject_count++;
            }
        }

        // Calculate overall grade and symbol
        if ($subject_count > 0) {
            $overall_grade = $total / $subject_count;

            if ($overall_grade >= 90) {
                $symbol = 'A';
            } elseif ($overall_grade >= 80) {
                $symbol = 'B';
            } elseif ($overall_grade >= 70) {
                $symbol = 'C';
            } elseif ($overall_grade >= 60) {
                $symbol = 'D';
            } else {
                $symbol = 'F';
            }

            // Update the overall grade and symbol in the database
            $stmt = $conn->prepare("UPDATE exams SET overall_grade = ?, symbol = ? WHERE student_id = ?");
            $stmt->bind_param("dsi", $overall_grade, $symbol, $student_id);
            $stmt->execute();
        }
    }

    echo "Grades submitted successfully.";
    exit();
}
?>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Grade Students</title>
    <script>
        function generateOverallAndSymbol() {
            const rows = document.querySelectorAll("tbody tr");
            rows.forEach(row => {
                const grades = Array.from(row.querySelectorAll("input[type='number']"))
                    .map(input => parseFloat(input.value) || 0);
                const total = grades.reduce((sum, grade) => sum + grade, 0);
                const count = grades.length;
                const overall = count > 0 ? (total / count).toFixed(2) : 0;

                let symbol = "F";
                if (overall >= 90) symbol = "A";
                else if (overall >= 80) symbol = "B";
                else if (overall >= 70) symbol = "C";
                else if (overall >= 60) symbol = "D";

                row.querySelector(".overall").value = overall;
                row.querySelector(".symbol").value = symbol;
            });
        }
    </script>
</head>
<body>
    <h1>Grade Students</h1>
    <h2>Class: <?php echo $assigned_class; ?></h2>
    <form action="grade_students.php" method="POST">
        <table border="1">
            <thead>
                <tr>
                    <th>Student ID</th>
                    <th>Student Name</th>
                    <th>English</th>
                    <th>Sesotho</th>
                    <th>Mathematics</th>
                    <th>Science</th>
                    <th>Overall</th>
                    <th>Symbol</th>
                </tr>
            </thead>
            <tbody>
                <?php while ($student = $students_result->fetch_assoc()): ?>
                    <tr>
                        <td><?php echo $student['id']; ?></td>
                        <td><?php echo $student['name']; ?></td>
                        <td>
                            <input type="number" name="grades[<?php echo $student['id']; ?>][English]" min="0" max="100" value="<?php echo $grades[$student['id']]['English'] ?? ''; ?>" required>
                        </td>
                        <td>
                            <input type="number" name="grades[<?php echo $student['id']; ?>][Sesotho]" min="0" max="100" value="<?php echo $grades[$student['id']]['Sesotho'] ?? ''; ?>" required>
                        </td>
                        <td>
                            <input type="number" name="grades[<?php echo $student['id']; ?>][Mathematics]" min="0" max="100" value="<?php echo $grades[$student['id']]['Mathematics'] ?? ''; ?>" required>
                        </td>
                        <td>
                            <input type="number" name="grades[<?php echo $student['id']; ?>][Science]" min="0" max="100" value="<?php echo $grades[$student['id']]['Science'] ?? ''; ?>" required>
                        </td>
                        <td>
                            <input type="text" class="overall" name="grades[<?php echo $student['id']; ?>][Overall]" value="<?php echo $grades[$student['id']]['Overall'] ?? ''; ?>" readonly>
                        </td>
                        <td>
                            <input type="text" class="symbol" name="grades[<?php echo $student['id']; ?>][Symbol]" value="<?php echo $grades[$student['id']]['Symbol'] ?? ''; ?>" readonly>
                        </td>
                    </tr>
                <?php endwhile; ?>
            </tbody>
        </table>
        <button type="button" onclick="generateOverallAndSymbol()">Generate Overall & Symbol</button>
        <button type="submit" name="submit_grades">Submit Grades</button>
    </form>
</body>
</html>
