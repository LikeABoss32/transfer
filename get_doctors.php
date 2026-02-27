<?php
include('connect.php');

if (isset($_POST['departmentid'])) {
    $departmentid = mysqli_real_escape_string($conn, $_POST['departmentid']);

    $sqldoc = "SELECT * FROM doctor WHERE status='Active' AND departmentid='$departmentid'";
    $qsqldoc = mysqli_query($conn, $sqldoc);

    if (mysqli_num_rows($qsqldoc) > 0) {
        echo '<option value="">-- Select Doctor --</option>';
        while ($rsdoc = mysqli_fetch_array($qsqldoc)) {
            echo "<option value='{$rsdoc['doctorid']}'>{$rsdoc['doctorname']}</option>";
        }
    } else {
        echo '<option value="">No doctors available in this department</option>';
    }
}
?>
