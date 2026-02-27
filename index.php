<!DOCTYPE html>
<html lang="en">
<?php require_once('check_login.php'); ?>
<?php include('head.php'); ?>
<?php include('header.php'); ?>
<?php include('sidebar.php'); ?>
<?php include('connect.php'); ?>

<?php 
// Fetch admin details
$sql = "SELECT * FROM admin WHERE id = '" . $_SESSION["id"] . "'";
$result = $conn->query($sql);
$row1 = mysqli_fetch_array($result);
?>   

<div class="pcoded-content">
<div class="pcoded-inner-content">
<div class="main-body">
<div class="page-wrapper full-calender">
<div class="page-body">
<div class="row">
<?php
$sql_manage = "SELECT * FROM manage_website"; 
$result_manage = $conn->query($sql_manage);
$row_manage = mysqli_fetch_array($result_manage);
?>

<?php if($_SESSION['user'] == 'admin'){ ?>

<!-- ===================== ADMIN DASHBOARD CARDS ===================== -->
<div class="col-xl-3 col-md-6">
<div class="card bg-c-green update-card">
<div class="card-block">
<div class="row align-items-end">
<div class="col-8">
<h4 class="text-white">
<?php
$sql = "SELECT * FROM patient WHERE status='Active' AND delete_status='0'";
$qsql = mysqli_query($conn, $sql);
echo mysqli_num_rows($qsql);
?>
</h4>
<h6 class="text-white m-b-0">Total Patient</h6>
</div>
<div class="col-4 text-right"><canvas id="update-chart-2" height="50"></canvas></div>
</div>
</div>
</div>
</div>

<div class="col-xl-3 col-md-6">
<div class="card bg-c-pink update-card">
<div class="card-block">
<div class="row align-items-end">
<div class="col-8">
<h4 class="text-white">
<?php
$sql = "SELECT * FROM doctor WHERE status='Active' AND delete_status='0'";
$qsql = mysqli_query($conn, $sql);
echo mysqli_num_rows($qsql);
?>
</h4>
<h6 class="text-white m-b-0">Total Doctor</h6>
</div>
<div class="col-4 text-right"><canvas id="update-chart-3" height="50"></canvas></div>
</div>
</div>
</div>
</div>

<div class="col-xl-3 col-md-6">
<div class="card bg-c-lite-green update-card">
<div class="card-block">
<div class="row align-items-end">
<div class="col-8">
<h4 class="text-white">
<?php
$sql = "SELECT * FROM admin WHERE delete_status='0'";
$qsql = mysqli_query($conn, $sql);
echo mysqli_num_rows($qsql);
?>
</h4>
<h6 class="text-white m-b-0">Performing Admin</h6>
</div>
<div class="col-4 text-right"><canvas id="update-chart-4" height="50"></canvas></div>
</div>
</div>
</div>
</div>

<div class="col-xl-3 col-md-6">
<div class="card bg-c-yellow update-card">
<div class="card-block">
<div class="row align-items-end">
<div class="col-8">
<h4 class="text-white">RS. 
<?php 
$sql = "SELECT SUM(bill_amount) AS total FROM billing_records";
$qsql = mysqli_query($conn, $sql);
$row = mysqli_fetch_assoc($qsql);
echo $row['total'] ?? 0;
?>
</h4>
<h6 class="text-white m-b-0">Hospital Earning</h6>
</div>
<div class="col-4 text-right"><canvas id="update-chart-1" height="50"></canvas></div>
</div>
</div>
</div>
</div>

<?php } else if($_SESSION['user'] == 'doctor'){ ?>

<!-- ===================== DOCTOR DASHBOARD ===================== -->
<div class="row col-sm-12"><h3>Welcome Dr. <?php echo $_SESSION['fname']; ?></h3><br><br></div>

<div class="col-xl-3 col-md-6">
<div class="card bg-c-green update-card">
<div class="card-block">
<div class="row align-items-end">
<div class="col-8">
<h4 class="text-white">
<?php
$sql = "SELECT * FROM appointment WHERE doctorid='".$_SESSION['id']."' 
        AND appointmentdate='".date("Y-m-d")."' AND delete_status='0'";
$qsql = mysqli_query($conn, $sql);
echo mysqli_num_rows($qsql);
?>
</h4>
<h6 class="text-white m-b-0">New Appointment</h6>
</div>
<div class="col-4 text-right"><canvas id="update-chart-2" height="50"></canvas></div>
</div>
</div>
</div>
</div>

<div class="col-xl-3 col-md-6">
<div class="card bg-c-pink update-card">
<div class="card-block">
<div class="row align-items-end">
<div class="col-8">
<h4 class="text-white">
<?php
$sql = "SELECT * FROM patient WHERE status='Active' AND delete_status='0'";
$qsql = mysqli_query($conn, $sql);
echo mysqli_num_rows($qsql);
?>
</h4>
<h6 class="text-white m-b-0">Number of Patients</h6>
</div>
<div class="col-4 text-right"><canvas id="update-chart-3" height="50"></canvas></div>
</div>
</div>
</div>
</div>

<div class="col-xl-3 col-md-6">
<div class="card bg-c-lite-green update-card">
<div class="card-block">
<div class="row align-items-end">
<div class="col-8">
<h4 class="text-white">
<?php
$sql = "SELECT * FROM appointment WHERE status='Active' AND doctorid='".$_SESSION['id']."' 
        AND appointmentdate='".date("Y-m-d")."' AND delete_status='0'";
$qsql = mysqli_query($conn, $sql);
echo mysqli_num_rows($qsql);
?>
</h4>
<h6 class="text-white m-b-0">Today's Appointment</h6>
</div>
<div class="col-4 text-right"><canvas id="update-chart-4" height="50"></canvas></div>
</div>
</div>
</div>
</div>

<div class="col-xl-3 col-md-6">
<div class="card bg-c-yellow update-card">
<div class="card-block">
<div class="row align-items-end">
<div class="col-8">
<h4 class="text-white">RS. 
<?php 
$sql = "SELECT SUM(bill_amount) AS total FROM billing_records WHERE bill_type='Consultancy Charge'";
$qsql = mysqli_query($conn, $sql);
$row = mysqli_fetch_assoc($qsql);
echo $row['total'] ?? 0;
?>
</h4>
<h6 class="text-white m-b-0">Total Earning</h6>
</div>
<div class="col-4 text-right"><canvas id="update-chart-1" height="50"></canvas></div>
</div>
</div>
</div>
</div>

<?php } else if($_SESSION['user'] == 'patient'){ 
$sqlpatient = "SELECT * FROM patient WHERE patientid='".$_SESSION['patientid']."'";
$qsqlpatient = mysqli_query($conn, $sqlpatient);
$rspatient = mysqli_fetch_array($qsqlpatient);

$sqlpatientappointment = "SELECT * FROM appointment WHERE patientid='".$_SESSION['patientid']."'";
$qsqlpatientappointment = mysqli_query($conn, $sqlpatientappointment);
$rspatientappointment = mysqli_fetch_array($qsqlpatientappointment);
?>

<!-- ===================== PATIENT DASHBOARD ===================== -->
<div class="row col-lg-12"><h3><b>Dashboard</b></h3></div>
<div class="row col-lg-12">Welcome to Care And Cure Hospital<br><br></div>

<div class="card row col-lg-12">
<div class="card-block">
<div class="row">
<div class="col-lg-12">
<div class="sub-title"><h2>Welcome!</h2></div>
<ul class="nav nav-tabs md-tabs" role="tablist">
<li class="nav-item"><a class="nav-link active" data-toggle="tab" href="#home3" role="tab">Registration History</a></li>
<li class="nav-item"><a class="nav-link" data-toggle="tab" href="#profile3" role="tab">Appointment</a></li>
</ul>

<div class="tab-content card-block">
<div class="tab-pane active" id="home3" role="tabpanel">
<h3>You are with us from <?php echo $rspatient['admissiondate'] ?? 'N/A'; ?> <?php echo $rspatient['admissiontime'] ?? ''; ?></h3>
</div>
<div class="tab-pane" id="profile3" role="tabpanel">
<?php if(mysqli_num_rows($qsqlpatientappointment) == 0){ ?>
<h3>Appointment records not found.</h3>
<?php } else { ?>
<h3>Last Appointment taken on - <?php echo $rspatientappointment['appointmentdate'] ?? ''; ?> <?php echo $rspatientappointment['appointmenttime'] ?? ''; ?></h3>
<?php } ?>
</div>
</div>
</div>
</div>
</div>
</div>

<?php } ?>

</div>

<!-- ===================== ADMIN TABLE ===================== -->
<?php if($_SESSION['user'] == 'admin'){ ?>
<div class="row">
<div class="col-md-6">
<div class="card">
<div class="card-header"><h5>Appointment</h5></div>
<div class="card-block"><div class="ct-chart1 ct-perfect-fourth"></div></div>
</div>
</div>

<div class="col-md-6">
<div class="card">
<div class="card-header"><h5>Patient</h5></div>
<div class="card-block"><div class="ct-chart1-patient ct-perfect-fourth"></div></div>
</div>
</div>
</div>

<div class="card">
<div class="card-header"><h2>Appointments</h2></div>
<div class="card-block">
<div class="table-responsive dt-responsive">
<table id="dom-jqry" class="table table-striped table-bordered nowrap">
<thead>
<tr>
<th>Patient Detail</th>
<th>Appointment Date & Time</th>
<th>Department</th>
<th>Doctor</th>
<th>Reason</th>
<th>Status</th>
</tr>
</thead>
<tbody>
<?php
$sql ="SELECT * FROM appointment WHERE status !='' AND delete_status='0'";
$qsql = mysqli_query($conn,$sql);
if(mysqli_num_rows($qsql) > 0){
while($rs = mysqli_fetch_array($qsql)){
    $sqlpat = "SELECT * FROM patient WHERE patientid='".$rs['patientid']."' AND delete_status='0'";
    $qsqlpat = mysqli_query($conn,$sqlpat);
    $rspat = mysqli_fetch_array($qsqlpat);

    $sqldept = "SELECT * FROM department WHERE departmentid='".$rs['departmentid']."' AND delete_status='0'";
    $qsqldept = mysqli_query($conn,$sqldept);
    $rsdept = mysqli_fetch_array($qsqldept);

    $sqldoc = "SELECT * FROM doctor WHERE doctorid='".$rs['doctorid']."' AND delete_status='0'";
    $qsqldoc = mysqli_query($conn,$sqldoc);
    $rsdoc = mysqli_fetch_array($qsqldoc);

    echo "<tr>
    <td>".($rspat['patientname'] ?? 'N/A')."<br>".($rspat['mobileno'] ?? 'N/A')."</td>
    <td>".date("d-M-Y",strtotime($rs['appointmentdate']))." ".date("H:i A",strtotime($rs['appointmenttime']))."</td>
    <td>".($rsdept['departmentname'] ?? 'N/A')."</td>
    <td>".($rsdoc['doctorname'] ?? 'N/A')."</td>
    <td>".($rs['app_reason'] ?? 'N/A')."</td>
    <td>".($rs['status'] ?? 'N/A')."</td>
    </tr>";
}
}
?>
</tbody>
</table>
</div>
</div>
</div>
<?php } ?>
</div>
</div>
</div>
</div>
</div>

<?php include('footer.php'); ?>

<link rel="stylesheet" href="files/bower_components/chartist/css/chartist.css" type="text/css" media="all">
<script src="files/bower_components/chartist/js/chartist.js"></script>
<script src="files/assets/pages/chart/chartlist/js/chartist-plugin-threshold.js"></script>

<script type="text/javascript">
var appointment = [];
<?php for ($i = 1; $i <= 12; $i++) { 
$sql ="SELECT * FROM appointment WHERE status !='' AND delete_status='0' AND MONTH(appointmentdate)='".$i."'";
$qsql = mysqli_query($conn,$sql);
$count = mysqli_num_rows($qsql);
?>
appointment.push(<?php echo $count; ?>);
<?php } ?>

new Chartist.Line('.ct-chart1', {
labels: ['Jan','Feb','Mar','Apr','May','Jun','Jul','Aug','Sep','Oct','Nov','Dec'],
series: [appointment]
}, {
showArea: false,
axisY: { onlyInteger: true },
plugins: [Chartist.plugins.ctThreshold({ threshold: 4 })]
});

var patient = [];
<?php for ($i = 1; $i <= 12; $i++) { 
$sql ="SELECT * FROM patient WHERE status !='' AND delete_status='0' AND MONTH(admissiondate)='".$i."'";
$qsql = mysqli_query($conn,$sql);
$count = mysqli_num_rows($qsql);
?>
patient.push(<?php echo $count; ?>);
<?php } ?>

new Chartist.Line('.ct-chart1-patient', {
labels: ['Jan','Feb','Mar','Apr','May','Jun','Jul','Aug','Sep','Oct','Nov','Dec'],
series: [patient]
}, {
showArea: false,
axisY: { onlyInteger: true },
plugins: [Chartist.plugins.ctThreshold({ threshold: 4 })]
});
</script>