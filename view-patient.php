<?php
// Author Name: Nikhil Bhalerao +919423979339. 
// PHP, Laravel and Codeigniter Developer

require_once('check_login.php');
include('head.php');
include('header.php');
include('sidebar.php');
include('connect.php');

// 🔹 Handle delete request
if (isset($_GET['id'])) {
    $sql = "UPDATE patient SET delete_status='1' WHERE patientid='{$_GET['id']}'";
    $qsql = mysqli_query($conn, $sql);
    if (mysqli_affected_rows($conn) == 1) {
        echo "<script>alert('Patient record deleted successfully!'); window.location='view-patient.php';</script>";
        exit;
    }
}
?>

<!-- 🔹 Delete Confirmation Popup -->
<?php
if (isset($_GET['delid'])) { ?>
<div class="popup popup--icon -question js_question-popup popup--visible">
  <div class="popup__background"></div>
  <div class="popup__content">
    <h3 class="popup__content__title">Sure</h3>
    <p>Are you sure you want to delete this record?</p>
    <p>
      <a href="view-patient.php?id=<?php echo $_GET['delid']; ?>" class="button button--success">Yes</a>
      <a href="view-patient.php" class="button button--error">No</a>
    </p>
  </div>
</div>
<?php } ?>

<div class="pcoded-content">
<div class="pcoded-inner-content">
<div class="main-body">
<div class="page-wrapper">

<!-- 🔹 Page Header -->
<div class="page-header">
<div class="row align-items-end">
<div class="col-lg-8">
<div class="page-header-title">
  <div class="d-inline"><h4>Patients</h4></div>
</div>
</div>
<div class="col-lg-4">
  <div class="page-header-breadcrumb">
    <ul class="breadcrumb-title">
      <li class="breadcrumb-item"><a href="dashboard.php"><i class="feather icon-home"></i></a></li>
      <li class="breadcrumb-item"><a>Patients</a></li>
      <li class="breadcrumb-item"><a href="view-patient.php">View Patients</a></li>
    </ul>
  </div>
</div>
</div>
</div>

<!-- 🔹 Page Body -->
<div class="page-body">
<div class="card">
<div class="card-header">
  <h5>Patient List</h5>
</div>
<div class="card-block">
<div class="table-responsive dt-responsive">
<table id="dom-jqry" class="table table-striped table-bordered nowrap">
<thead>
<tr>
    <th>Patient Name</th>
    <th>Admission Details</th>
    <th>Address</th>    
    <th>Profile</th>
    <th>Action</th>
</tr>
</thead>
<tbody>
<?php
// 🔹 Filter patients for doctors
if (isset($_SESSION['doctorid'])) {
    $doctorid = mysqli_real_escape_string($conn, $_SESSION['doctorid']);
    $sql = "
        SELECT DISTINCT patient.* 
        FROM patient
        INNER JOIN appointment ON patient.patientid = appointment.patientid
        WHERE appointment.doctorid = '$doctorid'
        AND patient.delete_status = '0'";
} else {
    // Admin can see all patients
    $sql = "SELECT * FROM patient WHERE delete_status='0'";
}

$qsql = mysqli_query($conn, $sql);

if (mysqli_num_rows($qsql) == 0) {
    echo "<tr><td colspan='5' style='text-align:center; color:gray;'>No patients found.</td></tr>";
} else {
    while ($rs = mysqli_fetch_array($qsql)) {
        echo "<tr>
            <td>
                {$rs['patientname']}<br>
                <strong>Login ID:</strong> {$rs['loginid']}
            </td>
            <td>
                <strong>Date:</strong> {$rs['admissiondate']}<br>
                <strong>Time:</strong> {$rs['admissiontime']}
            </td>
            <td>
                {$rs['address']}<br>
                {$rs['city']} - {$rs['pincode']}<br>
                <strong>Mobile:</strong> {$rs['mobileno']}
            </td>
            <td>
                <strong>Blood Group:</strong> {$rs['bloodgroup']}<br>
                <strong>Gender:</strong> {$rs['gender']}<br>
                <strong>DOB:</strong> {$rs['dob']}
            </td>
            <td align='center'>
                Status - {$rs['status']} <br>";
        
        // 🔹 Admin actions only
        if (isset($_SESSION['adminid'])) {
            echo "
                <a href='patient.php?editid={$rs['patientid']}' class='btn btn-primary btn-sm'>Edit</a>
                <a href='view-patient.php?delid={$rs['patientid']}' class='btn btn-danger btn-sm'>Delete</a><hr>
                <a href='patientreport.php?patientid={$rs['patientid']}' class='btn btn-success btn-sm'>View Report</a>";
        }

        // 🔹 Doctor can view reports only
        if (isset($_SESSION['doctorid'])) {
            echo "<a href='patientreport.php?patientid={$rs['patientid']}' class='btn btn-success btn-sm'>View Report</a>";
        }

        echo "</td></tr>";
    }
}
?>
</tbody>
<tfoot>
<tr>
    <th>Patient Name</th>
    <th>Admission Details</th>
    <th>Address</th>    
    <th>Profile</th>
    <th>Action</th>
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
</div>
</div>

<?php include('footer.php'); ?>

<!-- ✅ Popup success/error handling -->
<?php if (!empty($_SESSION['success'])) { ?>
<div class="popup popup--icon -success js_success-popup popup--visible">
  <div class="popup__background"></div>
  <div class="popup__content">
    <h3 class="popup__content__title">Success</h3>
    <p><?php echo $_SESSION['success']; ?></p>
    <p><?php echo "<script>setTimeout(\"location.href = 'view-patient.php';\",1500);</script>"; ?></p>
  </div>
</div>
<?php unset($_SESSION["success"]); } ?>

<?php if (!empty($_SESSION['error'])) { ?>
<div class="popup popup--icon -error js_error-popup popup--visible">
  <div class="popup__background"></div>
  <div class="popup__content">
    <h3 class="popup__content__title">Error</h3>
    <p><?php echo $_SESSION['error']; ?></p>
    <p><?php echo "<script>setTimeout(\"location.href = 'view-patient.php';\",1500);</script>"; ?></p>
  </div>
</div>
<?php unset($_SESSION["error"]); } ?>

<script>
var addButtonTrigger = function addButtonTrigger(el) {
  el.addEventListener('click', function () {
    var popupEl = document.querySelector('.' + el.dataset.for);
    popupEl.classList.toggle('popup--visible');
  });
};
Array.from(document.querySelectorAll('button[data-for]')).forEach(addButtonTrigger);
</script>
