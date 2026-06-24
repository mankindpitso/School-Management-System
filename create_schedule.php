<?php
session_start();
include 'db_config.php';

if ($_SESSION['role'] != 'admin') {
    header("Location: dashboard.php");
    exit();
}

// Fetch all unique classes
$classes_result = $conn->query("SELECT DISTINCT class FROM students");

// Handle form submission
if ($_SERVER['REQUEST_METHOD'] == 'POST') {
    $class = $_POST['class'];

    if (isset($_POST['reset_schedule'])) {
        // Reset schedule for the selected class
        $stmt = $conn->prepare("DELETE s FROM schedules s JOIN students st ON s.student_id = st.id WHERE st.class = ?");
        $stmt->bind_param("s", $class);
        if ($stmt->execute()) {
            $message = "Schedules reset successfully for class $class.";
        } else {
            $message = "Failed to reset schedules for class $class: " . $stmt->error;
        }
    } elseif (isset($_POST['generate_schedule'])) {
        // Define the weekly schedule with subjects interchanged
        $weekly_schedule = [
            'Monday' => [
                ['subject' => 'English', 'start_time' => '09:00:00', 'end_time' => '11:00:00'],
                ['subject' => 'Sesotho', 'start_time' => '11:15:00', 'end_time' => '13:00:00'],
                ['subject' => 'Lunch', 'start_time' => '13:00:00', 'end_time' => '14:00:00'],
                ['subject' => 'Science', 'start_time' => '14:00:00', 'end_time' => '16:00:00'],
            ],
            'Tuesday' => [
                ['subject' => 'Mathematics', 'start_time' => '09:00:00', 'end_time' => '11:00:00'],
                ['subject' => 'English', 'start_time' => '11:15:00', 'end_time' => '13:00:00'],
                ['subject' => 'Lunch', 'start_time' => '13:00:00', 'end_time' => '14:00:00'],
                ['subject' => 'Sesotho', 'start_time' => '14:00:00', 'end_time' => '16:00:00'],
            ],
            'Wednesday' => [
                ['subject' => 'Science', 'start_time' => '09:00:00', 'end_time' => '11:00:00'],
                ['subject' => 'Mathematics', 'start_time' => '11:15:00', 'end_time' => '13:00:00'],
                ['subject' => 'Lunch', 'start_time' => '13:00:00', 'end_time' => '14:00:00'],
                ['subject' => 'English', 'start_time' => '14:00:00', 'end_time' => '16:00:00'],
            ],
            'Thursday' => [
                ['subject' => 'Sesotho', 'start_time' => '09:00:00', 'end_time' => '11:00:00'],
                ['subject' => 'Science', 'start_time' => '11:15:00', 'end_time' => '13:00:00'],
                ['subject' => 'Lunch', 'start_time' => '13:00:00', 'end_time' => '14:00:00'],
                ['subject' => 'Mathematics', 'start_time' => '14:00:00', 'end_time' => '16:00:00'],
            ],
            'Friday' => [
                ['subject' => 'Mathematics', 'start_time' => '10:00:00', 'end_time' => '13:00:00'],
            ],
        ];

        // Fetch all students in the selected class
        $students_result = $conn->prepare("SELECT id FROM students WHERE class = ?");
        $students_result->bind_param("s", $class);
        $students_result->execute();
        $students = $students_result->get_result();

        // Generate the schedule for each student
        $success_count = 0;
        $failure_count = 0;

        while ($student = $students->fetch_assoc()) {
            $student_id = $student['id'];

            foreach ($weekly_schedule as $day => $subjects) {
                $date = date('Y-m-d', strtotime("next $day")); // Get the next occurrence of the day

                foreach ($subjects as $subject) {
                    $stmt = $conn->prepare("INSERT INTO schedules (student_id, subject, class, date, start_time, end_time) VALUES (?, ?, ?, ?, ?, ?)");
                    $stmt->bind_param("isssss", $student_id, $subject['subject'], $class, $date, $subject['start_time'], $subject['end_time']);

                    if ($stmt->execute()) {
                        $success_count++;
                    } else {
                        $failure_count++;
                    }
                }
            }
        }

        $message = "Schedules generated successfully for $success_count entries. Failed to generate $failure_count entries.";
    }
}
?>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Create Schedule</title>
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
        select, button {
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
        .back-button {
            margin-top: 15px;
            text-align: center;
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
    </style>
</head>
<body>
    <div class="container">
        <h1>Create Weekly Schedule</h1>
        <?php if (isset($message)): ?>
            <p style="color: green;"><?php echo $message; ?></p>
        <?php endif; ?>
        <form action="create_schedule.php" method="POST">
            <label for="class">Select Class:</label>
            <select id="class" name="class" required>
                <option value="">--Select Class--</option>
                <?php while ($row = $classes_result->fetch_assoc()): ?>
                    <option value="<?php echo $row['class']; ?>"><?php echo $row['class']; ?></option>
                <?php endwhile; ?>
            </select>
            <button type="submit" name="generate_schedule">Generate Schedule</button>
            <button type="submit" name="reset_schedule">Reset Schedule</button>
        </form>
        <div class="back-button">
            <button onclick="history.back()">Back</button>
        </div>
    </div>
</body>
</html>
