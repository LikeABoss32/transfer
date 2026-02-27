<?php
ob_start();
require_once('check_login.php');
include('head.php');
include('header.php');
include('sidebar.php');
include('connect.php');

$successMessage = '';
$action = '';
$patientIdForRedirect = '';

if (isset($_POST['btn_submit'])) {
    $patient = mysqli_real_escape_string($conn, $_POST['patient']);
    $department = mysqli_real_escape_string($conn, $_POST['department']);
    $appointmentdate = mysqli_real_escape_string($conn, $_POST['appointmentdate']);
    $appointmenttime = mysqli_real_escape_string($conn, $_POST['appointmenttime']);
    $doctor = mysqli_real_escape_string($conn, $_POST['doctor']);
    $reason = mysqli_real_escape_string($conn, $_POST['reason']);

    if (isset($_GET['editid'])) {
        $editid = mysqli_real_escape_string($conn, $_GET['editid']);
        $sql = "UPDATE appointment SET 
                    patientid='$patient',
                    departmentid='$department',
                    appointmentdate='$appointmentdate',
                    appointmenttime='$appointmenttime',
                    doctorid='$doctor',
                    app_reason='$reason'
                WHERE appointmentid='$editid'";

        if (mysqli_query($conn, $sql)) {
            header("Location: view-appointments.php?success=1&action=update");
            exit;
        } else {
            $successMessage = "Error updating appointment: " . mysqli_error($conn);
        }
    } else {
        // Automatically set status to 'Pending'
        $sqlPatient = "UPDATE patient SET status='Active' WHERE patientid='$patient'";
        mysqli_query($conn, $sqlPatient);

        $sql = "INSERT INTO appointment 
                (patientid, departmentid, appointmentdate, appointmenttime, doctorid, status, app_reason)
                VALUES ('$patient', '$department', '$appointmentdate', '$appointmenttime', '$doctor', 'Pending', '$reason')";

        if (mysqli_query($conn, $sql)) {
            $patientIdForRedirect = $patient;
            header("Location: view-appointments.php?success=1&action=insert&patientid=" . urlencode($patientIdForRedirect));
            exit;
        } else {
            $successMessage = "Error inserting appointment: " . mysqli_error($conn);
        }
    }
}

// Fetch existing appointment data if editing
$rsedit = null;
if (isset($_GET['editid'])) {
    $editid = mysqli_real_escape_string($conn, $_GET['editid']);
    $sql = "SELECT * FROM appointment WHERE appointmentid='$editid'";
    $qsql = mysqli_query($conn, $sql);
    $rsedit = mysqli_fetch_array($qsql);
}
?>

<?php if (!empty($successMessage)) : ?>
<div class="alert alert-danger"><?php echo htmlspecialchars($successMessage); ?></div>
<?php endif; ?>

<div class="pcoded-content">
    <div class="pcoded-inner-content">
        <div class="main-body">
            <div class="page-wrapper">
                <div class="page-header">
                    <div class="row align-items-end">
                        <div class="col-lg-8">
                            <div class="page-header-title">
                                <div class="d-inline"><h4>Appointment</h4></div>
                            </div>
                        </div>
                        <div class="col-lg-4">
                            <div class="page-header-breadcrumb">
                                <ul class="breadcrumb-title">
                                    <li class="breadcrumb-item"><a href="dashboard.php"><i class="feather icon-home"></i></a></li>
                                    <li class="breadcrumb-item"><a>Appointment</a></li>
                                </ul>
                            </div>
                        </div>
                    </div>
                </div>

                <div class="page-body">
                    <div class="row">
                        <div class="col-sm-12">
                            <div class="card">
                                <div class="card-header"><h5>Add Appointment</h5></div>
                                <div class="card-block">
                                    <form id="main" method="post" action="">
                                        <!-- Patient & Department -->
                                        <div class="form-group row">
                                            <label class="col-sm-2 col-form-label">Patient</label>
                                            <div class="col-sm-4">
                                                <select name="patient" class="form-control" required>
                                                    <option value="">-- Select Patient --</option>
                                                    <?php
                                                    $sqlpatient = "SELECT * FROM patient WHERE status='Active'";
                                                    $qsqlpatient = mysqli_query($conn, $sqlpatient);
                                                    while ($rspatient = mysqli_fetch_array($qsqlpatient)) {
                                                        $selected = ($rsedit && $rsedit['patientid'] == $rspatient['patientid']) ? 'selected' : '';
                                                        echo "<option value='{$rspatient['patientid']}' $selected>{$rspatient['patientname']}</option>";
                                                    }
                                                    ?>
                                                </select>
                                            </div>

                                            <label class="col-sm-2 col-form-label">Department</label>
                                            <div class="col-sm-4">
                                                <select name="department" id="department" class="form-control" required>
                                                    <option value="">-- Select Department --</option>
                                                    <?php
                                                    $sqldept = "SELECT * FROM department WHERE status='Active'";
                                                    $qsqldept = mysqli_query($conn, $sqldept);
                                                    while ($rsdept = mysqli_fetch_array($qsqldept)) {
                                                        $selected = ($rsedit && $rsedit['departmentid'] == $rsdept['departmentid']) ? 'selected' : '';
                                                        echo "<option value='{$rsdept['departmentid']}' $selected>{$rsdept['departmentname']}</option>";
                                                    }
                                                    ?>
                                                </select>
                                            </div>
                                        </div>

                                        <!-- Date & Time -->
                                        <div class="form-group row">
                                            <label class="col-sm-2 col-form-label">Date</label>
                                            <div class="col-sm-4">
                                                <input type="date" name="appointmentdate" id="appointmentdate" class="form-control"
                                                    value="<?php echo htmlspecialchars($rsedit['appointmentdate'] ?? ''); ?>" required min="<?php echo date('Y-m-d'); ?>">
                                            </div>

                                            <label class="col-sm-2 col-form-label">Time</label>
                                            <div class="col-sm-4">
                                                <select name="appointmenttime" id="appointmenttime" class="form-control" required>
                                                    <option value="">-- Select Available Time --</option>
                                                </select>
                                            </div>
                                        </div>

                                        <!-- Doctor -->
                                        <div class="form-group row">
                                            <label class="col-sm-2 col-form-label">Doctor</label>
                                            <div class="col-sm-4">
                                                <select name="doctor" id="doctor" class="form-control" required>
                                                    <option value="">-- Select Doctor --</option>
                                                </select>
                                            </div>
                                        </div>

                                        <!-- Reason -->
                                        <div class="form-group row">
                                            <label class="col-sm-2 col-form-label">Reason</label>
                                            <div class="col-sm-10">
                                                <textarea name="reason" class="form-control" placeholder="Enter reason"><?php echo htmlspecialchars($rsedit['app_reason'] ?? ''); ?></textarea>
                                            </div>
                                        </div>

                                        <!-- Submit -->
                                        <div class="form-group row">
                                            <label class="col-sm-2"></label>
                                            <div class="col-sm-10">
                                                <button type="submit" name="btn_submit" class="btn btn-primary">Submit</button>
                                            </div>
                                        </div>
                                    </form>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>

            </div>
        </div>
    </div>
</div>

<!-- ✅ AJAX -->
<script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
<script>
$(document).ready(function(){

    // Load doctors by department
    $('#department').change(function(){
        var departmentid = $(this).val();
        if(departmentid != ''){
            $.ajax({
                url: 'get_doctors.php',
                method: 'POST',
                data: {departmentid: departmentid},
                success: function(response){
                    $('#doctor').html(response);
                    $('#appointmenttime').html('<option value="">-- Select Available Time --</option>');
                }
            });
        }
    });

    // Load available timings when doctor and date are selected
    $('#doctor, #appointmentdate').change(function(){
        var doctorid = $('#doctor').val();
        var appointmentdate = $('#appointmentdate').val();
        if(doctorid && appointmentdate){
            $.ajax({
                url: 'get_doctor_timings.php',
                method: 'POST',
                data: {doctorid: doctorid, appointmentdate: appointmentdate},
                success: function(response){
                    $('#appointmenttime').html(response);
                },
                error: function(xhr, status, error){
                    alert("AJAX Error: " + error);
                }
            });
        }
    });
});
</script>

<?php ob_end_flush(); ?>
<?php include('footer.php'); ?>
