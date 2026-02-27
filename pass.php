<?php
$otp = 'Admin@123'; 
$otp1 = hash('sha256', $otp);
$salt = '2123293dsj2hu2nikhiljdsd';
$hashed = hash('sha256', $salt . $otp1);
echo $hashed;
?>
