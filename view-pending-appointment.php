
<?php 
require_once('check_login.php');
include('head.php');
include('header.php');
include('sidebar.php');
include('connect.php');

// ================= DELETE APPOINTMENT =================
if (isset($_GET['delid'])) {
    $sql = "UPDATE appointment SET delete_status='1' WHERE appointmentid=?";
    $stmt = $conn->prepare($sql);
    $stmt->bind_param("i", $_GET['delid']);
    $stmt->execute();
    if ($stmt->affected_rows === 1) {
        ?>
        <div class="popup popup--icon -success js_success-popup popup--visible">
            <div class="popup__background"></div>
            <div class="popup__content">
                <h3 class="popup__content__title">Success</h3>
                <p>Appointment record deleted successfully.</p>
                <p><?php echo "<script>setTimeout(\"location.href = 'view-pending-appointment.php';\",1500);</script>"; ?></p>
            </div>
        </div>
        <?php
    }
    $stmt->close();
}

// ================= APPROVE APPOINTMENT =================
if (isset($_GET['approveid'])) {
    $patientid = $_GET['patientid'];
    $approveid = $_GET['approveid'];

    // Activate patient
    $sql = "UPDATE patient SET status='Active' WHERE patientid=?";
    $stmt = $conn->prepare($sql);
    $stmt->bind_param("i", $patientid);
    $stmt->execute();
    $stmt->close();

    // Approve appointment
    $sql = "UPDATE appointment SET status='Approved' WHERE appointmentid=?";
    $stmt = $conn->prepare($sql);
    $stmt->bind_param("i", $approveid);
    $stmt->execute();

    if ($stmt->affected_rows === 1) {
        ?>
        <div class="popup popup--icon -success js_success-popup popup--visible">
            <div class="popup__background"></div>
            <div class="popup__content">
                <h3 class="popup__content__title">Success</h3>
                <p>Appointment record approved successfully.</p>
                <p><?php echo "<script>setTimeout(\"location.href = 'view-pending-appointment.php';\",1500);</script>"; ?></p>
            </div>
        </div>
        <?php
    }
    $stmt->close();
}
?>

<!-- Delete confirmation popup -->
<?php if (isset($_GET['id'])) { ?>
<div class="popup popup--icon -question js_question-popup popup--visible">
  <div class="popup__background"></div>
  <div class="popup__content">
    <h3 class="popup__content__title">Sure</h3>
    <p>Are you sure to delete this record?</p>
    <p>
      <a href="view-pending-appointment.php?delid=<?php echo $_GET['id']; ?>" class="button button--success">Yes</a>
      <a href="view-pending-appointment.php" class="button button--error">No</a>
    </p>
  </div>
</div>
<?php } ?>

<div class="pcoded-content">
<div class="pcoded-inner-content">
<div class="main-body">
<div class="page-wrapper">

<div class="page-header">
<div class="row align-items-end">
<div class="col-lg-8">
<div class="page-header-title">
<div class="d-inline">
<h4>Pending Appointments</h4>
</div>
</div>
</div>
<div class="col-lg-4">
<div class="page-header-breadcrumb">
<ul class="breadcrumb-title">
<li class="breadcrumb-item">
<a href="dashboard.php"> <i class="feather icon-home"></i> </a>
</li>
<li class="breadcrumb-item"><a>Pending Appointments</a></li>
</ul>
</div>
</div>
</div>
</div>

<div class="page-body">
<div class="card">
<div class="card-block">
<div class="table-responsive dt-responsive">
<table id="dom-jqry" class="table table-striped table-bordered nowrap">
<thead>
<tr>
    <th>Patient Details</th>
    <th>Appointment Date & Time</th>
    <th>Department</th>
    <th>Doctor</th>
    <th>Appointment Reason</th>
    <th>Status</th>
    <th width="15%">Action</th>
</tr>
</thead>
<tbody>
<?php
// ================= FETCH APPOINTMENTS =================

// Base query: show pending or inactive, not deleted
$sql = "SELECT * FROM appointment WHERE (status='Pending' OR status='Inactive') AND delete_status='0'";

// Restrict for logged-in doctor
if (isset($_SESSION['doctorid'])) {
    $doctorid = mysqli_real_escape_string($conn, $_SESSION['doctorid']);
    $sql .= " AND doctorid='$doctorid'";
}

// Restrict for logged-in patient
if (isset($_SESSION['patientid'])) {
    $patientid = mysqli_real_escape_string($conn, $_SESSION['patientid']);
    $sql .= " AND patientid='$patientid'";
}

$qsql = mysqli_query($conn, $sql);

while ($rs = mysqli_fetch_array($qsql)) {

    // --- Patient Info ---
    $sqlpat = "SELECT * FROM patient WHERE patientid='" . $rs['patientid'] . "'";
    $qsqlpat = mysqli_query($conn, $sqlpat);
    $rspat = mysqli_fetch_array($qsqlpat);

    // --- Department Info ---
    $sqldept = "SELECT * FROM department WHERE departmentid='" . $rs['departmentid'] . "'";
    $qsqldept = mysqli_query($conn, $sqldept);
    $rsdept = mysqli_fetch_array($qsqldept);

    // --- Doctor Info ---
    $sqldoc = "SELECT * FROM doctor WHERE doctorid='" . $rs['doctorid'] . "'";
    $qsqldoc = mysqli_query($conn, $sqldoc);
    $rsdoc = mysqli_fetch_array($qsqldoc);

    $patientName = $rspat['patientname'] ?? 'Unknown';
    $patientMobile = $rspat['mobileno'] ?? 'N/A';
    $deptName = $rsdept['departmentname'] ?? 'Unknown Department';
    $doctorName = $rsdoc['doctorname'] ?? 'Unknown Doctor';
    $reason = $rs['app_reason'] ?? 'Not Specified';
    $status = $rs['status'] ?? 'Pending';

    echo "<tr>
        <td>$patientName<br><small>$patientMobile</small></td>
        <td>" . date("d-M-Y", strtotime($rs['appointmentdate'])) . " <br> " . date("h:i A", strtotime($rs['appointmenttime'])) . "</td>
        <td>$deptName</td>
        <td>$doctorName</td>
        <td>$reason</td>
        <td>$status</td>
        <td>";

    // ==== Actions ====
    if ($rs['status'] != "Approved") {
        if (!isset($_SESSION['patientid'])) {
            echo "<a href='view-pending-appointment.php?approveid=$rs[appointmentid]&patientid=$rs[patientid]' class='btn btn-xs btn-primary'>Approve</a> ";
        }
        echo "<a href='view-pending-appointment.php?id=$rs[appointmentid]' class='btn btn-xs btn-danger'>Delete</a>";
    } else {
        echo "<a href='patientreport.php?patientid=$rs[patientid]&appointmentid=$rs[appointmentid]' class='btn btn-xs btn-info'>View Report</a>";
    }

    echo "</td></tr>";
}
?>
</tbody>
<tfoot>
<tr>
    <th>Patient Details</th>
    <th>Appointment Date & Time</th>
    <th>Department</th>
    <th>Doctor</th>
    <th>Appointment Reason</th>
    <th>Status</th>
    <th width="15%">Action</th>
</tr>
</tfoot>
</table>
</div>
</div>
</div>
</div>
</div>
</div>
</div>

<?php include('footer.php'); ?>

<script>
var addButtonTrigger = function addButtonTrigger(el) {
  el.addEventListener('click', function () {
    var popupEl = document.querySelector('.' + el.dataset.for);
    popupEl.classList.toggle('popup--visible');
  });
};
Array.from(document.querySelectorAll('button[data-for]')).forEach(addButtonTrigger);
</script>
