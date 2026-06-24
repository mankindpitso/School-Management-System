<?php
session_start();
include 'db_config.php';
include 'navigation.php';

if ($_SESSION['role'] != 'admin') {
    header("Location: dashboard.php");
    exit();
}

$report_generated = false; // Flag to check if a report is generated

// Generate reports
if ($_SERVER['REQUEST_METHOD'] == 'POST' && isset($_POST['generate_report'])) {
    $report_type = $_POST['report_type'];
    $class = $_POST['class'];

    // Map dropdown values to database values
    $class_mapping = [
        'Class 5' => '5',
        'Class 6' => '6',
        'Class 7' => '7',
        'all' => 'all'
    ];

    $class_filter = $class_mapping[$class] ?? 'all';

    // Build the query based on the selected report type and class
    if ($report_type == 'performance') {
        $query = "SELECT students.name AS Student, exams.subject AS Subject, exams.grade AS Grade 
                  FROM students 
                  JOIN exams ON students.id = exams.student_id";
    } elseif ($report_type == 'attendance') {
        $query = "SELECT students.name AS Student, attendance.date AS Date, attendance.status AS Status 
                  FROM students 
                  JOIN attendance ON students.id = attendance.student_id";
    } elseif ($report_type == 'finance') {
        $query = "SELECT students.name AS Student, fees.amount AS Amount, fees.status AS Status, fees.due_date AS Due_Date 
                  FROM students 
                  JOIN fees ON students.id = fees.student_id";
    } else {
        echo "Invalid report type.";
        exit();
    }

    // Filter by class if a specific class is selected
    if ($class_filter != 'all') {
        $query .= " WHERE students.class = '$class_filter'";
    }

    $result = $conn->query($query);
    if ($result->num_rows > 0) {
        $report_generated = true; // Set flag to true
        echo "<h2>Report: " . ucfirst($report_type) . " for " . ($class == 'all' ? "All Classes" : "Class $class") . "</h2>";
        echo "<div id='report-content'>"; // Add a wrapper for the report content
        echo "<table border='1'>";
        echo "<tr>";
        foreach ($result->fetch_fields() as $field) {
            echo "<th>" . ucfirst($field->name) . "</th>";
        }
        echo "</tr>";
        $result->data_seek(0); // Reset result pointer
        while ($row = $result->fetch_assoc()) {
            echo "<tr>";
            foreach ($row as $value) {
                echo "<td>$value</td>";
            }
            echo "</tr>";
        }
        echo "</table>";
        echo "</div>";
    } else {
        echo "<p>No data found for the selected report and class.</p>";
    }
}
?>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Reports</title>
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;600&display=swap" rel="stylesheet">
    <style>
        body {
            font-family: 'Poppins', Arial, sans-serif;
            margin: 0;
            padding: 0;
            background: linear-gradient(to right, #f0f4f8, #d9e8fc); /* Light gradient for readability */
            color: #333; /* Dark text for contrast */
            display: flex;
            flex-direction: column;
            align-items: center;
            min-height: 100vh;
        }
        .container {
            max-width: 800px;
            width: 90%;
            background: white;
            border-radius: 10px;
            padding: 20px;
            box-shadow: 0 10px 20px rgba(0, 0, 0, 0.1);
            margin-top: 20px;
        }
        h1 {
            text-align: center;
            color: #0056b3; /* Consistent blue for headers */
        }
        form {
            display: flex;
            flex-direction: column;
            gap: 15px;
        }
        label {
            font-weight: bold;
            color: #0056b3; /* Consistent blue for labels */
        }
        select, button {
            padding: 10px;
            border: 1px solid #ddd;
            border-radius: 5px;
            font-size: 16px;
        }
        button {
            background-color: #0056b3; /* Consistent blue for buttons */
            color: white;
            cursor: pointer;
            font-weight: bold;
            transition: all 0.3s ease;
        }
        button:hover {
            background-color: #003d80; /* Darker blue for hover effect */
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
            background-color: #0056b3; /* Consistent blue for table headers */
            color: white;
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
        .print-button {
            text-align: center;
            margin-top: 15px;
        }
        .print-button button {
            background-color: #28a745;
            color: white;
            padding: 10px;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            font-size: 14px;
            transition: all 0.3s ease;
        }
        .print-button button:hover {
            background-color: #218838;
        }
    </style>
    <script>
        function printReport() {
            const reportContent = document.getElementById('report-content').innerHTML;
            const originalContent = document.body.innerHTML;

            document.body.innerHTML = reportContent;
            window.print();
            document.body.innerHTML = originalContent;
        }
    </script>
</head>
<body>
    <div class="container">
        <h1>Generate Reports</h1>
        <form action="reports.php" method="POST">
            <label for="report_type">Report Type:</label>
            <select id="report_type" name="report_type" required>
                <option value="performance">Student Performance</option>
                <option value="attendance">Attendance</option>
                <option value="finance">School Finances</option>
            </select>
            <label for="class">Select Class:</label>
            <select id="class" name="class" required>
                <option value="all">All Classes</option>
                <option value="Class 5">Class 5</option>
                <option value="Class 6">Class 6</option>
                <option value="Class 7">Class 7</option> 
                </select>
            <button type="submit" name="generate_report">Generate Report</button>
        </form>
        <?php if ($report_generated): ?>
            <div class="print-button">
                <button onclick="printReport()">Print Report</button>
            </div>
        <?php endif; ?>
        <div class="back-button">
            <button onclick="window.location.href='dashboard.php'">Back to Dashboard</button>
        </div>
    </div>
</body>
</html>