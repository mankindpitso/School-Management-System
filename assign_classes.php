<?php
session_start();
include 'db_config.php';

if ($_SESSION['role'] != 'admin') {
    header("Location: dashboard.php");
    exit();
}

// Fetch all teachers
$teachers_result = $conn->query("SELECT id, name FROM teachers");

// Fetch all classes
$classes = ['Class 5', 'Class 6', 'Class 7'];

// Subjects
$subjects = ['English', 'Sesotho', 'Mathematics', 'Science'];

// Days of the week
$days_of_week = ['Monday', 'Tuesday', 'Wednesday', 'Thursday', 'Friday'];
?>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Assign Classes</title>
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
    </style>
</head>
<body>
    <div class="container">
        <h1>Assign Classes</h1>
        <form action="assign_classes.php" method="POST">
            <label for="week">Week:</label>
            <input type="number" id="week" name="week" min="1" required>
            <table>
                <thead>
                    <tr>
                        <th>Teacher ID</th>
                        <th>Teacher Name</th>
                        <th>Class</th>
                        <th>Subject</th>
                        <th>Day</th>
                        <th>Start Time</th>
                        <th>End Time</th>
                    </tr>
                </thead>
                <tbody>
                    <?php while ($teacher = $teachers_result->fetch_assoc()): ?>
                        <?php foreach ($classes as $class): ?>
                            <?php foreach ($subjects as $subject): ?>
                                <?php foreach ($days_of_week as $day): ?>
                                    <tr>
                                        <td><?php echo $teacher['id']; ?></td>
                                        <td><?php echo $teacher['name']; ?></td>
                                        <td><?php echo $class; ?></td>
                                        <td><?php echo $subject; ?></td>
                                        <td><?php echo $day; ?></td>
                                        <td><input type="time" name="start_time" ></td>
                                        <td><input type="time" name="end_time" ></td>
                                    </tr>
                                <?php endforeach; ?>
                            <?php endforeach; ?>
                        <?php endforeach; ?>
                    <?php endwhile; ?>
                </tbody>
            </table>
            <button type="submit">Assign Classes</button>
        </form>
        <p class="back-button"><button onclick="history.back()">Back</button></p>
    </div>
</body>
</html>