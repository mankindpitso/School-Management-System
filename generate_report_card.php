<?php
session_start();
include 'db_config.php';

if ($_SESSION['role'] != 'admin') {
    header("Location: dashboard.php");
    exit();
}

$generated_report = null; // To store the generated report content
$message = null; // To store any messages

// Handle form submission for generating reports
if ($_SERVER['REQUEST_METHOD'] == 'POST' && isset($_POST['generate_report'])) {
    $student_id = $_POST['student_id'];

    // Fetch report details for the specified student
    $stmt = $conn->prepare("SELECT subject, grade, overall, symbol FROM report_cards WHERE student_id = ?");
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
                            <td style='padding: 10px; border: 1px solid #ddd;'>{$row['overall']}%</td>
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
            max-width: 800px;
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
        form {
            margin-top: 20px;
        }
        label {
            font-weight: bold;
        }
        input, button {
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

        <!-- Generate Report -->
        <h2>Generate Student Report</h2>
        <form action="generate_report_card.php" method="POST">
            <label for="student_id">Student ID:</label>
            <input type="number" id="student_id" name="student_id" required>
            <button type="submit" name="generate_report">Generate</button>
        </form>

        <!-- Display Generated Report -->
        <?php if (isset($generated_report)): ?>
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