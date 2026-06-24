<?php
session_start();
include 'db_config.php';

if ($_SESSION['role'] != 'admin') {
    header("Location: dashboard.php");
    exit();
}

if ($_SERVER['REQUEST_METHOD'] == 'POST') {
    $message = $_POST['message'] ?? '';
    $type = $_POST['type'] ?? 'email'; // Default to 'email'
    $role = $_POST['role'] ?? ''; // Selected role
    $recipients = $_POST['recipients'] ?? []; // Array of user IDs

    if (empty($message) || empty($recipients)) {
        echo "Message and recipients are required.";
        exit();
    }

    $notifications_sent = 0;
    $notifications_failed = 0;

    foreach ($recipients as $user_id) {
        // Store the notification in the database
        $stmt = $conn->prepare("INSERT INTO notifications (user_id, message, type) VALUES (?, ?, ?)");
        $stmt->bind_param("iss", $user_id, $message, $type);

        if ($stmt->execute()) {
            $notifications_sent++;
        } else {
            $notifications_failed++;
        }
    }

    echo "Notifications sent successfully: $notifications_sent<br>";
    echo "Failed to send notifications: $notifications_failed<br>";
}
?>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Notification System</title>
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
            display: flex;
            flex-direction: column;
            gap: 15px;
        }
        label {
            font-weight: bold;
        }
        textarea, select, button {
            padding: 10px;
            border: 1px solid #ddd;
            border-radius: 5px;
            font-size: 16px;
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
        .dual-list {
            display: flex;
            justify-content: space-between;
            gap: 10px;
        }
        .list-box {
            flex: 1;
            border: 1px solid #ddd;
            border-radius: 5px;
            padding: 10px;
            height: 200px;
            overflow-y: auto;
        }
        .list-box select {
            width: 100%;
            height: 100%;
            border: none;
            outline: none;
        }
        .list-box button {
            margin-top: 10px;
            width: 100%;
        }
    </style>
    <script>
        function filterRecipients() {
            const type = document.getElementById('type').value;
            const role = document.getElementById('role').value;

            // Fetch filtered recipients via AJAX
            const xhr = new XMLHttpRequest();
            xhr.open('GET', `filter_recipients.php?type=${type}&role=${role}`, true);
            xhr.onload = function () {
                if (xhr.status === 200) {
                    document.getElementById('available-users').innerHTML = xhr.responseText;
                }
            };
            xhr.send();
        }

        function moveSelected(from, to) {
            const selectedOptions = Array.from(from.selectedOptions);
            selectedOptions.forEach(option => {
                to.appendChild(option);
            });
        }
    </script>
</head>
<body>
    <div class="container">
        <h1>Send Notifications</h1>
        <form action="notification_system.php" method="POST">
            <label for="message">Message:</label>
            <textarea id="message" name="message" rows="5" required></textarea>

            <label for="type">Notification Type:</label>
            <select id="type" name="type" onchange="filterRecipients()" required>
                <option value="email">Email</option>
                <option value="sms">SMS</option>
            </select>

            <label for="role">Recipient Role:</label>
            <select id="role" name="role" onchange="filterRecipients()" required>
                <option value="">--Select Role--</option>
                <option value="student">Student</option>
                <option value="parent">Parent</option>
                <option value="teacher">Teacher</option>
                <option value="admin">Admin</option>
            </select>

            <div class="dual-list">
                <div class="list-box">
                    <label>Available Users:</label>
                    <select id="available-users" multiple></select>
                    <button type="button" onclick="moveSelected(document.getElementById('available-users'), document.getElementById('selected-users'))">Add &gt;&gt;</button>
                </div>
                <div class="list-box">
                    <label>Selected Users:</label>
                    <select id="selected-users" name="recipients[]" multiple required></select>
                    <button type="button" onclick="moveSelected(document.getElementById('selected-users'), document.getElementById('available-users'))">&lt;&lt; Remove</button>
                </div>
            </div>

            <button type="submit">Send Notifications</button>
        </form>
    </div>
</body>
</html>
