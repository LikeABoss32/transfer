<?php
include('connect.php');

if (!isset($_POST['doctorid']) || !isset($_POST['appointmentdate'])) {
    echo '<option value="">Invalid Request</option>';
    exit;
}

$doctorid = mysqli_real_escape_string($conn, $_POST['doctorid']);
$appointmentdate = mysqli_real_escape_string($conn, $_POST['appointmentdate']);

if (empty($doctorid) || empty($appointmentdate)) {
    echo '<option value="">Please select doctor and date</option>';
    exit;
}

$day = date('l', strtotime($appointmentdate)); // Monday, Tuesday...

// Fetch doctor’s timing for that day
$sql = "SELECT * FROM doctor_timings 
        WHERE doctorid='$doctorid' 
        AND available_day='$day' 
        AND status='Active' 
        AND delete_status='0'";
$qsql = mysqli_query($conn, $sql);

if (!$qsql) {
    echo '<option value="">SQL Error: ' . mysqli_error($conn) . '</option>';
    exit;
}

if (mysqli_num_rows($qsql) == 0) {
    echo "<option value=''>Doctor not available on $day</option>";
    exit;
}

$rs = mysqli_fetch_assoc($qsql);

// Build 30-minute slots
$start = strtotime($rs['start_time']);
$end = strtotime($rs['end_time']);
$interval = 30 * 60;

// Get booked times
$booked = [];
$sqlbooked = "SELECT appointmenttime FROM appointment 
              WHERE doctorid='$doctorid' 
              AND appointmentdate='$appointmentdate' 
              AND delete_status='0'";
$qbooked = mysqli_query($conn, $sqlbooked);
while ($rb = mysqli_fetch_assoc($qbooked)) {
    $booked[] = $rb['appointmenttime'];
}

// Generate dropdown
echo '<option value="">-- Select Available Time --</option>';
for ($t = $start; $t < $end; $t += $interval) {
    $slot = date('H:i:s', $t);
    $label = date('h:i A', $t);
    if (in_array($slot, $booked)) {
        echo "<option value='$slot' disabled>$label (Booked)</option>";
    } else {
        echo "<option value='$slot'>$label</option>";
    }
}
?>
