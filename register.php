<?php
error_reporting(E_ALL);
ini_set('display_errors', 1);

include 'db_config.php';
session_start();

// Admin authentication check
if (!isset($_SESSION['admin_authenticated'])) {
    if ($_SERVER['REQUEST_METHOD'] == 'POST') {
        $username = $_POST['admin_username'] ?? '';
        $password = $_POST['admin_password'] ?? '';

        // Validate admin credentials
        $stmt = $conn->prepare("SELECT username, actual_password FROM users WHERE username = ? AND role = 'admin'");
        $stmt->bind_param("s", $username);
        $stmt->execute();
        $stmt->store_result();

        if ($stmt->num_rows > 0) {
            $stmt->bind_result($db_username, $db_actual_password);
            $stmt->fetch();

            if ($password === $db_actual_password) { // Compare plain text passwords
                $_SESSION['admin_authenticated'] = true;
                $_SESSION['admin_name'] = $db_username;
                header("Location: register.php");
                exit();
            } else {
                $error_message = "Invalid admin credentials.";
            }
        } else {
            $error_message = "Invalid admin credentials.";
        }
        $stmt->close();
    }
    ?>
    <!DOCTYPE html>
    <html lang="en">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Admin Authentication</title>
        <style>
            body {
                font-family: 'Poppins', Arial, sans-serif;
                margin: 0;
                padding: 0;
                background: linear-gradient(to right, #6a11cb, #2575fc);
                color: #fff;
                display: flex;
                justify-content: center;
                align-items: center;
                height: 100vh;
            }
            .container {
                background: #fff;
                color: #333;
                padding: 30px;
                border-radius: 10px;
                box-shadow: 0 10px 20px rgba(0, 0, 0, 0.2);
                text-align: center;
                width: 400px;
            }
            h1 {
                color: #6a11cb;
                margin-bottom: 20px;
            }
            form {
                display: flex;
                flex-direction: column;
                gap: 15px;
            }
            input {
                padding: 10px;
                border: 1px solid #ddd;
                border-radius: 5px;
                font-size: 16px;
            }
            button {
                background-color: #6a11cb;
                color: white;
                padding: 10px;
                border: none;
                border-radius: 5px;
                cursor: pointer;
                font-size: 16px;
                font-weight: bold;
                transition: all 0.3s ease;
            }
            button:hover {
                background-color: #2575fc;
            }
            .error {
                color: red;
                margin-bottom: 15px;
            }
        </style>
    </head>
    <body>
        <div class="container">
            <h1>Admin Authentication</h1>
            <?php if (isset($error_message)): ?>
                <p class="error"><?php echo $error_message; ?></p>
            <?php endif; ?>
            <form action="register.php" method="POST">
                <input type="text" id="admin_username" name="admin_username" placeholder="Admin Username" required>
                <input type="password" id="admin_password" name="admin_password" placeholder="Admin Password" required>
                <button type="submit">Authenticate</button>
            </form>
        </div>
    </body>
    </html>
    <?php
    exit();
}

// Handle registration
if ($_SERVER['REQUEST_METHOD'] == 'POST') {
    try {
        $role = $_POST['role'] ?? '';
        $username = $_POST['username'] ?? '';
        $contact = $_POST['contact'] ?? '';
        $name = $_POST['name'] ?? '';
        $registered_by = $_SESSION['admin_name'] ?? 'System';

        if (empty($role) || empty($username) || empty($contact) || empty($name)) {
            throw new Exception("Role, name, username, or contact is missing.");
        }

        $email_domain = [
            'student' => '@malutiprivateprimaryschool.com',
            'parent' => '@malutiprivateprimaryschool.hae',
            'teacher' => '@malutiprivateprimaryschool.tc',
            'admin' => '@malutiprivateprimaryschool.ad'
        ];

        if (!array_key_exists($role, $email_domain)) {
            throw new Exception("Invalid role selected.");
        }

        $email = $username . $email_domain[$role];
        $password_plain = ucfirst($role) . ucfirst($username) . '@123';
        $password_hashed = password_hash($password_plain, PASSWORD_BCRYPT);

        // Insert into users table
        $stmt = $conn->prepare("INSERT INTO users (username, email, password, actual_password, role, registered_by) VALUES (?, ?, ?, ?, ?, ?)");
        $stmt->bind_param("ssssss", $username, $email, $password_hashed, $password_plain, $role, $registered_by);
        if ($stmt->execute()) {
            $user_id = $conn->insert_id; // Get the auto-incremented ID from the users table
            echo "Successfully registered in users table with ID: $user_id.<br>";

            // Insert into role-specific table
            if ($role == 'student') {
                $class = $_POST['class'] ?? '';
                $stmt = $conn->prepare("INSERT INTO students (id, name, email, contact, class) VALUES (?, ?, ?, ?, ?)");
                $stmt->bind_param("issss", $user_id, $name, $email, $contact, $class);
                $stmt->execute();
            } elseif ($role == 'teacher') {
                $subject = $_POST['subject'] ?? '';
                $stmt = $conn->prepare("INSERT INTO teachers (id, name, email, contact, subject) VALUES (?, ?, ?, ?, ?)");
                $stmt->bind_param("issss", $user_id, $name, $email, $contact, $subject);
                $stmt->execute();
            } elseif ($role == 'parent') {
                $student_ids = $_POST['student_ids'] ?? [];
                if (!is_array($student_ids) || empty($student_ids)) {
                    throw new Exception("Parent must be linked to at least one student.");
                }

                // Insert into parent_student junction table
                $stmt = $conn->prepare("INSERT INTO parent_student (parent_id, student_id) VALUES (?, ?)");
                foreach ($student_ids as $student_id) {
                    $stmt->bind_param("ii", $user_id, $student_id);
                    $stmt->execute();
                }
            } elseif ($role == 'admin') {
                $stmt = $conn->prepare("INSERT INTO admins (id, name, email, contact, username, password) VALUES (?, ?, ?, ?, ?, ?)");
                $stmt->bind_param("isssss", $user_id, $name, $email, $contact, $username, $password_hashed);
                $stmt->execute();
            }

            echo "Successfully registered in $role table.<br>";
        } else {
            throw new Exception("Error inserting into users table: " . $stmt->error);
        }
    } catch (Exception $e) {
        echo "Error: " . $e->getMessage();
    }
}
?>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Register</title>
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;600&display=swap" rel="stylesheet">
    <style>
        body {
            font-family: 'Poppins', Arial, sans-serif;
            margin: 0;
            padding: 0;
            background: linear-gradient(to right, #6a11cb, #2575fc);
            color: #333;
            display: flex;
            justify-content: center;
            align-items: center;
            min-height: 100vh;
        }
        .container {
            background: #fff;
            color: #333;
            padding: 30px;
            border-radius: 15px;
            box-shadow: 0 10px 20px rgba(0, 0, 0, 0.2);
            width: 500px;
            animation: fadeIn 1s ease-in-out;
        }
        @keyframes fadeIn {
            from {
                opacity: 0;
                transform: translateY(-20px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }
        h1 {
            color: #6a11cb;
            margin-bottom: 20px;
            text-align: center;
        }
        form {
            display: flex;
            flex-direction: column;
            gap: 15px;
        }
        .form-group {
            display: flex;
            justify-content: space-between;
            align-items: center;
        }
        .form-group label {
            font-weight: bold;
            color: #333;
            flex: 1;
        }
        .form-group input, .form-group select {
            flex: 2;
            padding: 10px;
            border: 1px solid #ddd;
            border-radius: 8px;
            font-size: 16px;
            width: 100%;
            box-sizing: border-box;
        }
        .form-group input:focus, .form-group select:focus {
            border-color: #6a11cb;
            box-shadow: 0 0 5px rgba(106, 17, 203, 0.5);
            outline: none;
        }
        button {
            background-color: #6a11cb;
            color: white;
            padding: 12px;
            border: none;
            border-radius: 8px;
            cursor: pointer;
            font-size: 16px;
            font-weight: bold;
            transition: all 0.3s ease;
        }
        button:hover {
            background-color: #2575fc;
            transform: scale(1.05);
        }
        .hidden {
            display: none;
        }
        .logout {
            text-align: center;
            margin-top: 20px;
        }
        .logout a {
            display: inline-block;
            background-color: #6a11cb;
            color: white;
            padding: 10px 20px;
            border-radius: 5px;
            text-decoration: none;
            font-weight: bold;
            transition: all 0.3s ease;
        }
        .logout a:hover {
            background-color: #2575fc;
        }
    </style>
    <script>
        function toggleFields(role) {
            document.getElementById('student-fields').classList.toggle('hidden', role !== 'student');
            document.getElementById('teacher-fields').classList.toggle('hidden', role !== 'teacher');
            document.getElementById('parent-fields').classList.toggle('hidden', role !== 'parent');
            document.getElementById('common-fields').classList.toggle('hidden', !role);
            document.getElementById('register-button').classList.toggle('hidden', !role);
        }
    </script>
</head>
<body>
    <div class="container">
        <h1>Register a New User</h1>
        <form action="register.php" method="POST">
            <div class="form-group">
                <label for="role">Role:</label>
                <select id="role" name="role" required onchange="toggleFields(this.value)">
                    <option value="">Select Role</option>
                    <option value="student">Student</option>
                    <option value="parent">Parent</option>
                    <option value="teacher">Teacher</option>
                    <option value="admin">Admin</option>
                </select>
            </div>

            <div id="common-fields" class="hidden">
                <div class="form-group">
                    <label for="name">Name:</label>
                    <input type="text" id="name" name="name" placeholder="Enter full name" required>
                </div>
                <div class="form-group">
                    <label for="username">Username:</label>
                    <input type="text" id="username" name="username" placeholder="Enter username" required>
                </div>
                <div class="form-group">
                    <label for="contact">Contact:</label>
                    <input type="text" id="contact" name="contact" placeholder="Enter contact number" required>
                </div>
            </div>

            <div id="student-fields" class="hidden">
                <div class="form-group">
                    <label for="class">Class (for students):</label>
                    <input type="text" id="class" name="class" placeholder="Enter class">
                </div>
            </div>

            <div id="teacher-fields" class="hidden">
                <div class="form-group">
                    <label for="subject">Subject (for teachers):</label>
                    <input type="text" id="subject" name="subject" placeholder="Enter subject">
                </div>
            </div>

            <div id="parent-fields" class="hidden">
                <div class="form-group">
                    <label for="student_ids">Select Students:</label>
                    <select id="student_ids" name="student_ids[]" multiple>
                        <?php
                        $result = $conn->query("SELECT id, name FROM students");
                        while ($row = $result->fetch_assoc()) {
                            echo "<option value='" . $row['id'] . "'>" . $row['name'] . " (ID: " . $row['id'] . ")</option>";
                        }
                        ?>
                    </select>
                </div>
            </div>

            <button id="register-button" type="submit" class="hidden">Register</button>
        </form>
        <div class="logout">
            <a href="logout.php">Logout</a>
        </div>
    </div>
</body>
</html>