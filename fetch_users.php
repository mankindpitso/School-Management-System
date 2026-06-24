<?php
include 'db_config.php';

$role = $_GET['role'] ?? '';
$type = $_GET['type'] ?? '';

if ($role && $type) {
    // Prepare the query to fetch users based on the role
    $stmt = $conn->prepare("SELECT id, username, email, contact FROM users WHERE role = ?");
    $stmt->bind_param("s", $role);
    $stmt->execute();
    $result = $stmt->get_result();

    if ($result->num_rows > 0) {
        echo '<label for="available_users">Available Users:</label>';
        echo '<select id="available_users" size="10" multiple>';
        while ($user = $result->fetch_assoc()) {
            if ($type == 'email') {
                // Display email for email notifications
                echo '<option value="' . $user['id'] . '">' . $user['username'] . ' (' . $user['email'] . ')</option>';
            } elseif ($type == 'sms') {
                // Display contact for SMS notifications
                echo '<option value="' . $user['id'] . '">' . $user['username'] . ' (' . $user['contact'] . ')</option>';
            }
        }
        echo '</select>';
    } else {
        echo '<p>No users found for the selected role.</p>';
    }
} else {
    echo '<p>Invalid request. Please select a role and notification type.</p>';
}
?>
