<?php
session_start();
include 'db_config.php';

if ($_SESSION['role'] != 'admin') {
    header("Location: dashboard.php");
    exit();
}

// Fetch all fee records
$fees_result = $conn->query("SELECT * FROM fees");
if (!$fees_result) {
    die("Query failed: " . $conn->error);
}

$generated_document = null; // To store the generated document content
$student_id_for_document = null; // To store the Student ID for the generated document

// Handle form submission for updating all fee records
if ($_SERVER['REQUEST_METHOD'] == 'POST' && isset($_POST['update_all_fees'])) {
    foreach ($_POST['fees'] as $student_id => $fee_data) {
        $amount_due = $fee_data['amount_due'];
        $amount_paid = $fee_data['amount_paid'];
        $status = $fee_data['status'];
        $due_date = $fee_data['due_date'];

        $stmt = $conn->prepare("UPDATE fees SET amount_due = ?, amount_paid = ?, status = ?, due_date = ? WHERE student_id = ?");
        $stmt->bind_param("ddssi", $amount_due, $amount_paid, $status, $due_date, $student_id);

        if (!$stmt->execute()) {
            $message = "Failed to update fee record for Student ID $student_id: " . $stmt->error;
            break;
        }
    }

    if (!isset($message)) {
        $message = "All fee records updated successfully.";
    }
}

// Handle form submission for generating invoices or receipts for a specific student
if ($_SERVER['REQUEST_METHOD'] == 'POST' && isset($_POST['generate_document'])) {
    $student_id = $_POST['student_id'];
    $document_type = ucfirst($_POST['document_type']); // Capitalize the first letter (Invoice or Receipt)

    // Fetch fee details for the specified student
    $stmt = $conn->prepare("SELECT * FROM fees WHERE student_id = ?");
    $stmt->bind_param("i", $student_id);
    $stmt->execute();
    $result = $stmt->get_result();

    if ($result->num_rows > 0) {
        $fee = $result->fetch_assoc();
        $generated_document = "
        <div style='font-family: Arial, sans-serif; max-width: 600px; margin: auto; border: 1px solid #ddd; border-radius: 10px; padding: 20px; background-color: #f9f9f9;'>
            <header style='text-align: center; margin-bottom: 20px;'>
                <h1 style='color: #6a11cb; margin: 0;'>Maluti Private Primary School</h1>
                <p style='margin: 5px 0; color: #555;'>$document_type</p>
                <hr style='border: 1px solid #ddd;'>
            </header>
            <section>
                <h2 style='color: #333; font-size: 18px;'>Student Details</h2>
                <table style='width: 100%; border-collapse: collapse; margin-bottom: 20px;'>
                    <tr>
                        <td style='padding: 10px; border: 1px solid #ddd;'>Student ID:</td>
                        <td style='padding: 10px; border: 1px solid #ddd;'>$student_id</td>
                    </tr>
                    <tr>
                        <td style='padding: 10px; border: 1px solid #ddd;'>Amount Due:</td>
                        <td style='padding: 10px; border: 1px solid #ddd;'>R " . number_format($fee['amount_due'], 2) . "</td>
                    </tr>
                    <tr>
                        <td style='padding: 10px; border: 1px solid #ddd;'>Amount Paid:</td>
                        <td style='padding: 10px; border: 1px solid #ddd;'>R " . number_format($fee['amount_paid'], 2) . "</td>
                    </tr>
                    <tr>
                        <td style='padding: 10px; border: 1px solid #ddd;'>Status:</td>
                        <td style='padding: 10px; border: 1px solid #ddd;'>" . ucfirst($fee['status']) . "</td>
                    </tr>
                    <tr>
                        <td style='padding: 10px; border: 1px solid #ddd;'>Due Date:</td>
                        <td style='padding: 10px; border: 1px solid #ddd;'>" . $fee['due_date'] . "</td>
                    </tr>
                </table>
            </section>
            <footer style='text-align: center; margin-top: 20px;'>
                <p style='font-size: 14px; color: #555;'>Thank you for choosing Maluti Private Primary School.</p>
                <p style='font-size: 14px; color: #555;'>Contact us: info@malutiprivateprimaryschool.mng | +266 222 222 222</p>
            </footer>
        </div>";
        $student_id_for_document = $student_id; // Store the Student ID for sending
    } else {
        $message = "No fee record found for Student ID $student_id.";
    }
}

// Handle form submission for sending the generated document
if ($_SERVER['REQUEST_METHOD'] == 'POST' && isset($_POST['send_document'])) {
    $student_id = $_POST['student_id'];
    $document_type = $_POST['document_type'];
    $content = $_POST['content'];

    // Insert the document into the fee_documents table
    $stmt = $conn->prepare("INSERT INTO fee_documents (student_id, type, content) VALUES (?, ?, ?)");
    $stmt->bind_param("iss", $student_id, $document_type, $content);

    if ($stmt->execute()) {
        $message = ucfirst($document_type) . " sent successfully for Student ID $student_id.";
        $generated_document = null; // Clear the generated document after sending
        $student_id_for_document = null;
    } else {
        $message = "Failed to send " . $document_type . ": " . $stmt->error;
    }
}
?>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Fee Management</title>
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
        input, select, button, textarea {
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
        function printDocument() {
            const printContent = document.getElementById('generated-document').innerHTML;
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
        <h1>Fee Management</h1>
        <?php if (isset($message)): ?>
            <p style="color: green;"><?php echo $message; ?></p>
        <?php endif; ?>

        <!-- Display Fee Records -->
        <h2>Fee Records</h2>
        <form action="fee_management.php" method="POST">
            <table>
                <thead>
                    <tr>
                        <th>Student ID</th>
                        <th>Amount Due</th>
                        <th>Amount Paid</th>
                        <th>Status</th>
                        <th>Due Date</th>
                    </tr>
                </thead>
                <tbody>
                    <?php if ($fees_result->num_rows > 0): ?>
                        <?php while ($row = $fees_result->fetch_assoc()): ?>
                            <tr>
                                <td><?php echo $row['student_id']; ?></td>
                                <td>
                                    <input type="number" name="fees[<?php echo $row['student_id']; ?>][amount_due]" value="<?php echo $row['amount_due']; ?>" step="0.01" required>
                                </td>
                                <td>
                                    <input type="number" name="fees[<?php echo $row['student_id']; ?>][amount_paid]" value="<?php echo $row['amount_paid']; ?>" step="0.01" required>
                                </td>
                                <td>
                                    <select name="fees[<?php echo $row['student_id']; ?>][status]" required>
                                        <option value="paid" <?php echo $row['status'] == 'paid' ? 'selected' : ''; ?>>Paid</option>
                                        <option value="unpaid" <?php echo $row['status'] == 'unpaid' ? 'selected' : ''; ?>>Unpaid</option>
                                    </select>
                                </td>
                                <td>
                                    <input type="date" name="fees[<?php echo $row['student_id']; ?>][due_date]" value="<?php echo $row['due_date']; ?>" required>
                                </td>
                            </tr>
                        <?php endwhile; ?>
                    <?php else: ?>
                        <tr>
                            <td colspan="5">No fee records found.</td>
                        </tr>
                    <?php endif; ?>
                </tbody>
            </table>
            <button type="submit" name="update_all_fees">Update All</button>
        </form>

        <!-- Generate Invoice or Receipt -->
        <h2>Generate Invoice or Receipt</h2>
        <form action="fee_management.php" method="POST">
            <label for="student_id">Student ID:</label>
            <input type="number" id="student_id" name="student_id" required>
            <label for="document_type">Document Type:</label>
            <select id="document_type" name="document_type" required>
                <option value="invoice">Invoice</option>
                <option value="receipt">Receipt</option>
            </select>
            <button type="submit" name="generate_document">Generate</button>
        </form>

        <!-- Display Generated Document -->
        <?php if ($generated_document): ?>
            <h2>Generated Document</h2>
            <div id="generated-document"><?php echo $generated_document; ?></div>
            <div class="action-buttons">
                <form action="fee_management.php" method="POST">
                    <input type="hidden" name="student_id" value="<?php echo $student_id_for_document; ?>">
                    <input type="hidden" name="document_type" value="<?php echo $_POST['document_type']; ?>">
                    <input type="hidden" name="content" value="<?php echo htmlspecialchars($generated_document); ?>">
                    <button type="submit" name="send_document">Send</button>
                </form>
                <button onclick="printDocument()">Print</button>
            </div>
        <?php endif; ?>

        <div class="back-button">
            <button onclick="history.back()">Back</button>
        </div>
    </div>
</body>
</html>