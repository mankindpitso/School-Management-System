<?php
session_start();
include 'db_config.php';
include 'navigation.php';

if ($_SESSION['role'] != 'admin') {
    header("Location: dashboard.php");
    exit();
}

// Handle actions
$action = $_POST['action'] ?? '';
$student_id = $_POST['student_id'] ?? '';

if ($_SERVER['REQUEST_METHOD'] == 'POST') {
    if ($action == 'add') {
        // Redirect to add_user.php for adding a new student
        header("Location: add_user.php?role=student");
        exit();
    } elseif ($action == 'update' && !empty($student_id)) {
        // Fetch student details for updating
        $stmt = $conn->prepare("SELECT * FROM students WHERE id = ?");
        $stmt->bind_param("i", $student_id);
        $stmt->execute();
        $result = $stmt->get_result();
        $student = $result->fetch_assoc();
        if (!$student) {
            echo "No student found with ID: $student_id";
        }
    } elseif ($action == 'delete' && !empty($student_id)) {
        // Delete the student from both the students table and users table
        $stmt = $conn->prepare("DELETE FROM users WHERE id = ?");
        $stmt->bind_param("i", $student_id);
        if ($stmt->execute()) {
            echo "Student with ID $student_id deleted successfully.";
        } else {
            echo "Error deleting student: " . $stmt->error;
        }
        $stmt->close();
    } elseif ($action == 'save_update' && !empty($student_id)) {
        // Update student details in both the students table and users table
        $name = $_POST['name'];
        $email = $_POST['email'];
        $contact = $_POST['contact'];
        $class = $_POST['class'];

        // Update in students table
        $stmt = $conn->prepare("UPDATE students SET name = ?, email = ?, contact = ?, class = ? WHERE id = ?");
        $stmt->bind_param("ssssi", $name, $email, $contact, $class, $student_id);
        if ($stmt->execute()) {
            // Update in users table
            $stmt = $conn->prepare("UPDATE users SET username = ?, email = ? WHERE id = ?");
            $stmt->bind_param("ssi", $name, $email, $student_id);
            if ($stmt->execute()) {
                echo "Student with ID $student_id updated successfully.";
            } else {
                echo "Error updating user in users table: " . $stmt->error;
            }
        } else {
            echo "Error updating student: " . $stmt->error;
        }
        $stmt->close();
    }
}

// Fetch all students for display
$result = $conn->query("SELECT s.* FROM students s");
?>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Manage Students</title>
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
        h1, h2 {
            text-align: center;
            color: #6a11cb;
        }
        form {
            display: flex;
            flex-direction: column;
            gap: 15px;
            margin-bottom: 20px;
        }
        label {
            font-weight: bold;
        }
        input, select, button {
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
        <h1>Manage Students</h1>

        <!-- Action Form -->
        <form action="manage_students.php" method="POST">
            <label for="action">Select Action:</label>
            <select id="action" name="action" required>
                <option value="">--Select Action--</option>
                <option value="add">Add Student</option>
                <option value="update">Update Student</option>
                <option value="delete">Delete Student</option>
            </select>
            <label for="student_id">Student ID (for Update/Delete):</label>
            <input type="number" id="student_id" name="student_id">
            <button type="submit">Perform Action</button>
        </form>

        <!-- Add Student Form -->
        <?php if ($action == 'add'): ?>
            <h2>Add Student</h2>
            <form action="add_user.php" method="POST">
                <input type="hidden" name="role" value="student">
                <label for="username">Student Name:</label>
                <input type="text" id="username" name="username" required>
                <label for="email">Email:</label>
                <input type="email" id="email" name="email" required>
                <label for="contact">Contact:</label>
                <input type="text" id="contact" name="contact" required>
                <label for="class">Class:</label>
                <input type="text" id="class" name="class" required>
                <button type="submit">Add Student</button>
            </form>
        <?php endif; ?>

        <!-- Update Student Form -->
        <?php if ($action == 'update' && !empty($student) && $student): ?>
            <h2>Update Student</h2>
            <form action="manage_students.php" method="POST">
                <input type="hidden" name="action" value="save_update">
                <input type="hidden" name="student_id" value="<?php echo $student['id']; ?>">
                <label for="name">Student Name:</label>
                <input type="text" id="name" name="name" value="<?php echo $student['name']; ?>" required>
                <label for="email">Email:</label>
                <input type="email" id="email" name="email" value="<?php echo $student['email']; ?>" required>
                <label for="contact">Contact:</label>
                <input type="text" id="contact" name="contact" value="<?php echo $student['contact']; ?>" required>
                <label for="class">Class:</label>
                <input type="text" id="class" name="class" value="<?php echo $student['class']; ?>" required>
                <button type="submit">Update Student</button>
            </form>
        <?php endif; ?>

        <!-- Students Table -->
        <h2>Registered Students</h2>
        <table>
            <thead>
                <tr>
                    <th>ID</th>
                    <th>Name</th>
                    <th>Email</th>
                    <th>Contact</th>
                    <th>Class</th>
                </tr>
            </thead>
            <tbody>
                <?php while ($row = $result->fetch_assoc()): ?>
                    <tr>
                        <td><?php echo $row['id']; ?></td>
                        <td><?php echo $row['name']; ?></td>
                        <td><?php echo $row['email']; ?></td>
                        <td><?php echo $row['contact']; ?></td>
                        <td><?php echo $row['class']; ?></td>
                    </tr>
                <?php endwhile; ?>
            </tbody>
        </table>

        <p class="back-button"><button onclick="history.back()">Back</button></p>
        <p><a href="logout.php">Logout</a></p>
    </div>
</body>
</html>
