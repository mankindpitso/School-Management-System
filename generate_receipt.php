<?php
session_start();
include 'db_config.php';

if ($_SERVER['REQUEST_METHOD'] == 'POST') {
    $student_id = $_POST['student_id'] ?? null;

    if (!$student_id) {
        echo "Error: No student ID provided.";
        exit();
    }

    // Fetch student fee details
    $stmt = $conn->prepare("SELECT s.name, s.class, f.amount, f.status, f.due_date 
                            FROM students s 
                            JOIN fees f ON s.id = f.student_id 
                            WHERE s.id = ?");
    $stmt->bind_param("i", $student_id);
    $stmt->execute();
    $result = $stmt->get_result();

    if ($result->num_rows === 0) {
        echo "Error: No fee details found for the provided student ID.";
        exit();
    }

    $fee_details = $result->fetch_assoc();
    $student_name = $fee_details['name'];
    $student_class = $fee_details['class'];
    $amount = $fee_details['amount'];
    $status = $fee_details['status'];
    $due_date = $fee_details['due_date'];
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
    <title>Receipt</title>
</head>
<body>
    <h1>Receipt</h1>
    <p><strong>Student Name:</strong> <?php echo $student_name; ?></p>
    <p><strong>Class:</strong> <?php echo $student_class; ?></p>
    <p><strong>Amount Paid:</strong> <?php echo $amount; ?></p>
    <p><strong>Status:</strong> <?php echo ucfirst($status); ?></p>
    <p><strong>Payment Date:</strong> <?php echo date("Y-m-d"); ?></p>
    <button onclick="window.print()">Print Receipt</button>
    <button onclick="history.back()">Back</button>
</body>
</html>
