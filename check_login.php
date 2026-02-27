<?php
// Start the session
session_start();

// Check if user is logged in
if (!isset($_SESSION['email']) || !isset($_SESSION['password'])) {
    // Not logged in — redirect to login
    header("Location: login.php");
    exit; // <--- very important to stop further execution
}
?>