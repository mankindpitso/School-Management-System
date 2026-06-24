<?php
session_start();
include 'db_config.php';

if ($_SESSION['role'] != 'admin') {
    header("Location: dashboard.php");
    exit();
}

// Fetch all students
$students_result = $conn->query("SELECT id, name, class FROM students");
if (!$students_result) {
    die("Query failed: " . $conn->error);
}

$generated_report = null; // To store the generated report content
$student_id_for_report = null; // To store the Student ID for the generated report

// Handle form submission for generating a report for a specific student
if ($_SERVER['REQUEST_METHOD'] == 'POST' && isset($_POST['generate_report'])) {
    $student_id = $_POST['student_id'];

    // Fetch report details for the specified student from the exams table
    $stmt = $conn->prepare("SELECT subject, grade, 
        grade AS overall_grades, -- Use grade as overall if they are the same
        CASE 
            WHEN grade >= 90 THEN 'A'
            WHEN grade >= 80 THEN 'B'
            WHEN grade >= 70 THEN 'C'
            WHEN grade >= 60 THEN 'D'
            ELSE 'F'
        END AS symbol
        FROM exams WHERE student_id = ?");
    $stmt->bind_param("i", $student_id);
    $stmt->execute();
    $result = $stmt->get_result();

    if ($result->num_rows > 0) {
        $generated_report = "
        <div style='font-family: Arial, sans-serif; max-width: 800px; margin: auto; border: 1px solid #ddd; border-radius: 10px; padding: 20px; background-color: #f9f9f9;'>
            <header style='text-align: center; margin-bottom: 20px;'>
                <h1 style='color: #6a11cb; margin: 0;'>Maluti Private Primary School</h1>
                <p style='margin: 5px 0; color: #555;'>Student Report</p>
                <hr style='border: 1px solid #ddd;'>
            </header>
            <section>
                <h2 style='color: #333; font-size: 18px;'>Report Details</h2>
                <table style='width: 100%; border-collapse: collapse; margin-bottom: 20px;'>
                    <thead>
                        <tr>
                            <th style='padding: 10px; border: 1px solid #ddd; background-color: #6a11cb; color: white;'>Subject</th>
                            <th style='padding: 10px; border: 1px solid #ddd; background-color: #6a11cb; color: white;'>Grade</th>
                            <th style='padding: 10px; border: 1px solid #ddd; background-color: #6a11cb; color: white;'>Overall</th>
                            <th style='padding: 10px; border: 1px solid #ddd; background-color: #6a11cb; color: white;'>Symbol</th>
                        </tr>
                    </thead>
                    <tbody>";
        while ($row = $result->fetch_assoc()) {
            $generated_report .= "
                        <tr>
                            <td style='padding: 10px; border: 1px solid #ddd;'>{$row['subject']}</td>
                            <td style='padding: 10px; border: 1px solid #ddd;'>{$row['grade']}</td>
                            <td style='padding: 10px; border: 1px solid #ddd;'>{$row['overall_grades']}%</td>
                            <td style='padding: 10px; border: 1px solid #ddd;'>{$row['symbol']}</td>
                        </tr>";
        }
        $generated_report .= "
                    </tbody>
                </table>
            </section>
            <footer style='text-align: center; margin-top: 20px;'>
                <p style='font-size: 14px; color: #555;'>Thank you for choosing Maluti Private Primary School.</p>
                <p style='font-size: 14px; color: #555;'>Contact us: info@malutiprivateprimaryschool.mng | +266 222 222 222</p>
            </footer>
        </div>";
        $student_id_for_report = $student_id; // Store the Student ID for the generated report
    } else {
        $message = "No report found for Student ID $student_id.";
    }
}
?>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Generate Report</title>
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
        .container {
            max-width: 1200px;
            width: 90%;
            background: white;
            border-radius: 10px;
            padding: 20px;
            box-shadow: 0 10px 20px rgba(0, 0, 0, 0.2);
            margin-top: 20px;
        }
        h1 {
            text-align: center;
            color: #6a11cb;
        }
        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 20px;
        }
        table th, table td {
            border: 1px solid #ddd;
            padding: 10px;
            text-align: center;
        }
        table th {
            background-color: #6a11cb;
            color: white;
        }
        form {
            margin-top: 20px;
        }
        label {
            font-weight: bold;
        }
        input, select, button {
            padding: 10px;
            border: 1px solid #ddd;
            border-radius: 5px;
            font-size: 16px;
            margin-bottom: 10px;
        }
        button {
            background-color: #6a11cb;
            color: white;
            cursor: pointer;
            font-weight: bold;
            transition: all 0.3s ease;
        }
        button:hover {
            background-color: #2575fc;
        }
        .back-button {
            text-align: center;
            margin-top: 15px;
        }
        .back-button button {
            background-color: #ddd;
            color: #333;
            padding: 10px;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            font-size: 14px;
            transition: all 0.3s ease;
        }
        .back-button button:hover {
            background-color: #bbb;
        }
        .action-buttons {
            display: flex;
            gap: 10px;
            margin-top: 10px;
        }
    </style>
    <script>
        function printReport() {
            const printContent = document.getElementById('generated-report').innerHTML;
            const originalContent = document.body.innerHTML;

            document.body.innerHTML = printContent;
            window.print();
            document.body.innerHTML = originalContent;
            location.reload(); // Reload the page to restore the original content
        }
    </script>
</head>
<body>
    <div class="container">
        <h1>Generate Report</h1>
        <?php if (isset($message)): ?>
            <p style="color: green;"><?php echo $message; ?></p>
        <?php endif; ?>

        <!-- Display All Students -->
        <h2>Registered Students</h2>
        <table>
            <thead>
                <tr>
                    <th>Student ID</th>
                    <th>Name</th>
                    <th>Class</th>
                    <th>Action</th>
                </tr>
            </thead>
            <tbody>
                <?php if ($students_result->num_rows > 0): ?>
                    <?php while ($row = $students_result->fetch_assoc()): ?>
                        <tr>
                            <td><?php echo $row['id']; ?></td>
                            <td><?php echo $row['name']; ?></td>
                            <td><?php echo $row['class']; ?></td>
                            <td>
                                <form action="generate_report.php" method="POST">
                                    <input type="hidden" name="student_id" value="<?php echo $row['id']; ?>">
                                    <button type="submit" name="generate_report">Generate Report</button>
                                </form>
                            </td>
                        </tr>
                    <?php endwhile; ?>
                <?php else: ?>
                    <tr>
                        <td colspan="4">No students found.</td>
                    </tr>
                <?php endif; ?>
            </tbody>
        </table>

        <!-- Display Generated Report -->
        <?php if ($generated_report): ?>
            <h2>Generated Report</h2>
            <div id="generated-report"><?php echo $generated_report; ?></div>
            <div class="action-buttons">
                <button onclick="printReport()">Print</button>
            </div>
        <?php endif; ?>

        <div class="back-button">
            <button onclick="history.back()">Back</button>
        </div>
    </div>
</body>
</html>
