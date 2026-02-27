<?php
$host = "127.0.0.1";   
$user = "root";       
$pass = "123";         
$db   = "clinic_db";   
$port = 3306;          

$conn = mysqli_connect($host, $user, $pass, $db, $port);

if (!$conn) {
    die("Connection failed: " . mysqli_connect_error());
} else {
    echo "";
}
?>
