<?php
session_start();
include 'db_config.php';

if ($_SESSION['role'] != 'teacher') {
    header("Location: dashboard.php");
    exit();
}

// Fetch all students grouped by class
$result = $conn->query("SELECT id, name, email, contact, class FROM students ORDER BY class");
$students_by_class = [];
while ($row = $result->fetch_assoc()) {
    $students_by_class[$row['class']][] = $row;
}
?>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>View Students</title>
</head>
<body>
    <h1>View Students</h1>
    <?php foreach ($students_by_class as $class => $students): ?>
        <h2>Class: <?php echo $class; ?> (Total Students: <?php echo count($students); ?>)</h2>
        <table border="1">
            <thead>
                <tr>
                    <th>ID</th>
                    <th>Name</th>
                    <th>Email</th>
                    <th>Contact</th>
                </tr>
            </thead>
            <tbody>
                <?php foreach ($students as $student): ?>
                    <tr>
                        <td><?php echo $student['id']; ?></td>
                        <td><?php echo $student['name']; ?></td>
                        <td><?php echo $student['email']; ?></td>
                        <td><?php echo $student['contact']; ?></td>
                    </tr>
                <?php endforeach; ?>
            </tbody>
        </table>
    <?php endforeach; ?>
</body>
</html>
