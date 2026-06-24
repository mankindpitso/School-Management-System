<?php
session_start();
include 'db_config.php';

if ($_SESSION['role'] != 'parent') {
    header("Location: dashboard.php");
    exit();
}

$parent_id = $_SESSION['id'];

//
