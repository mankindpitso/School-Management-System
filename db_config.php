<?php
$servername = "localhost";
$username = "root";
$password = "";
$dbname = "maluti_pp_school"; // Correct database name

// Create connection
$conn = new mysqli($servername, $username, $password, $dbname);

// Check connection
if ($conn->connect_error) {
    die("Database connection failed: " . $conn->connect_error);
}
?>