<?php
include 'db_config.php';

$type = $_GET['type'] ?? 'email';
$role = $_GET['role'] ?? '';

if (empty($role)) {
    echo "<option value=''>--Select Recipients--</option>";
    exit();
}

// Fetch recipients based on the selected type and role
$stmt = $conn->prepare("SELECT id, username FROM users WHERE role = ? AND id IN (SELECT user_id FROM notifications WHERE type = ?)");
$stmt->bind_param("ss", $role, $type);
$stmt->execute();
$result = $stmt->get_result();

if ($result->num_rows > 0) {
    while ($row = $result->fetch_assoc()) {
        echo "<option value='" . $row['id'] . "'>" . ucfirst($row['username']) . "</option>";
    }
} else {
    echo "<option value=''>No recipients found</option>";
}
$stmt->close();
?>
