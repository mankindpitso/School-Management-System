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
$parent_id = $_POST['parent_id'] ?? '';

if ($_SERVER['REQUEST_METHOD'] == 'POST') {
    if ($action == 'add') {
        // Redirect to add_user.php for adding a new parent
        header("Location: add_user.php?role=parent");
        exit();
    } elseif ($action == 'update' && !empty($parent_id)) {
        // Fetch parent details for updating
        $stmt = $conn->prepare("SELECT * FROM parents WHERE id = ?");
        $stmt->bind_param("i", $parent_id);
        $stmt->execute();
        $result = $stmt->get_result();
        $parent = $result->fetch_assoc();

        // Fetch associated students
        $stmt = $conn->prepare("SELECT student_id FROM parent_student WHERE parent_id = ?");
        $stmt->bind_param("i", $parent_id);
        $stmt->execute();
        $result = $stmt->get_result();
        $associated_students = [];
        while ($row = $result->fetch_assoc()) {
            $associated_students[] = $row['student_id'];
        }
    } elseif ($action == 'delete' && !empty($parent_id)) {
        // Delete the parent from both the parents table and users table
        $stmt = $conn->prepare("DELETE FROM users WHERE id = ?");
        $stmt->bind_param("i", $parent_id);
        if ($stmt->execute()) {
            echo "Parent with ID $parent_id deleted successfully.";
        } else {
            echo "Error deleting parent: " . $stmt->error;
        }
        $stmt->close();
    } elseif ($action == 'save_update' && !empty($parent_id)) {
        // Update parent details in both the parents table and users table
        $name = $_POST['name'];
        $email = $_POST['email'];
        $contact = $_POST['contact'];
        $student_ids = $_POST['student_ids'] ?? [];

        // Update in parents table
        $stmt = $conn->prepare("UPDATE parents SET name = ?, email = ?, contact = ? WHERE id = ?");
        $stmt->bind_param("sssi", $name, $email, $contact, $parent_id);
        if ($stmt->execute()) {
            // Update in users table
            $stmt = $conn->prepare("UPDATE users SET username = ?, email = ? WHERE id = ?");
            $stmt->bind_param("ssi", $name, $email, $parent_id);
            if ($stmt->execute()) {
                // Update parent-student relationships
                $stmt = $conn->prepare("DELETE FROM parent_student WHERE parent_id = ?");
                $stmt->bind_param("i", $parent_id);
                $stmt->execute();

                $stmt = $conn->prepare("INSERT INTO parent_student (parent_id, student_id) VALUES (?, ?)");
                foreach ($student_ids as $student_id) {
                    $stmt->bind_param("ii", $parent_id, $student_id);
                    $stmt->execute();
                }

                echo "Parent with ID $parent_id updated successfully.";
            } else {
                echo "Error updating user in users table: " . $stmt->error;
            }
        } else {
            echo "Error updating parent: " . $stmt->error;
        }
        $stmt->close();
    }
}

// Fetch all parents for display
$result = $conn->query("SELECT * FROM parents");
?>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Manage Parents</title>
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
    <h1>Manage Parents</h1>

    <!-- Action Form -->
    <form action="manage_parents.php" method="POST">
        <label for="action">Select Action:</label>
        <select id="action" name="action" required>
            <option value="">--Select Action--</option>
            <option value="add">Add Parent</option>
            <option value="update">Update Parent</option>
            <option value="delete">Delete Parent</option>
        </select>
        <label for="parent_id">Parent ID (for Update/Delete):</label>
        <input type="number" id="parent_id" name="parent_id">
        <button type="submit">Perform Action</button>
    </form>

    <!-- Add Parent Form -->
    <?php if ($action == 'add'): ?>
        <h2>Add Parent</h2>
        <form action="add_user.php" method="POST">
            <input type="hidden" name="role" value="parent">
            <label for="username">Parent Name:</label>
            <input type="text" id="username" name="username" required>
            <label for="email">Email:</label>
            <input type="email" id="email" name="email" required>
            <label for="contact">Contact:</label>
            <input type="text" id="contact" name="contact" required>
            <label for="student_ids">Select Students:</label>
            <select id="student_ids" name="student_ids[]" multiple>
                <?php
                $students = $conn->query("SELECT id, name FROM students");
                while ($row = $students->fetch_assoc()) {
                    echo "<option value='" . $row['id'] . "'>" . $row['name'] . " (ID: " . $row['id'] . ")</option>";
                }
                ?>
            </select>
            <button type="submit">Add Parent</button>
        </form>
    <?php endif; ?>

    <!-- Update Parent Form -->
    <?php if ($action == 'update' && !empty($parent) && $parent): ?>
        <h2>Update Parent</h2>
        <form action="manage_parents.php" method="POST">
            <input type="hidden" name="action" value="save_update">
            <input type="hidden" name="parent_id" value="<?php echo $parent['id']; ?>">
            <label for="name">Parent Name:</label>
            <input type="text" id="name" name="name" value="<?php echo $parent['name']; ?>" required>
            <label for="email">Email:</label>
            <input type="email" id="email" name="email" value="<?php echo $parent['email']; ?>" required>
            <label for="contact">Contact:</label>
            <input type="text" id="contact" name="contact" value="<?php echo $parent['contact']; ?>" required>
            <label for="student_ids">Select Students:</label>
            <select id="student_ids" name="student_ids[]" multiple>
                <?php
                $students = $conn->query("SELECT id, name FROM students");
                while ($row = $students->fetch_assoc()) {
                    $selected = in_array($row['id'], $associated_students) ? 'selected' : '';
                    echo "<option value='" . $row['id'] . "' $selected>" . $row['name'] . " (ID: " . $row['id'] . ")</option>";
                }
                ?>
            </select>
            <button type="submit">Update Parent</button>
        </form>
    <?php endif; ?>

    <!-- Parents Table -->
    <h2>Registered Parents</h2>
    <table border="1">
        <thead>
                <th>Email</th>
                <th>Contact</th>
                <th>Students</th>
            </tr>
        </thead>
        <tbody>
            <?php while ($row = $result->fetch_assoc()): ?>
                <tr>
                    <td><?php echo $row['id']; ?></td>
                    <td><?php echo $row['name']; ?></td>
                    <td><?php echo $row['email']; ?></td>
                    <td><?php echo $row['contact']; ?></td>
                    <td><?php echo $row['students'] ?? 'None'; ?></td>
                </tr>
            <?php endwhile; ?>
        </tbody>
    </table>
</body>
</html>
