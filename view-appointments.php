<?php
ob_start();
require_once('check_login.php');
include('head.php');
include('header.php');
include('sidebar.php');
include('connect.php');
?>

<div class="pcoded-content">
    <div class="pcoded-inner-content">
        <div class="main-body">
            <div class="page-wrapper">

                <!-- Page Header -->
                <div class="page-header">
                    <div class="row align-items-end">
                        <div class="col-lg-8">
                            <div class="page-header-title">
                                <div class="d-inline">
                                    <h4>My Appointments</h4>
                                </div>
                            </div>
                        </div>
                        <div class="col-lg-4">
                            <div class="page-header-breadcrumb">
                                <ul class="breadcrumb-title">
                                    <li class="breadcrumb-item">
                                        <a href="dashboard.php"><i class="feather icon-home"></i></a>
                                    </li>
                                    <li class="breadcrumb-item"><a>Appointments</a></li>
                                </ul>
                            </div>
                        </div>
                    </div>
                </div>

                <!-- Page Body -->
                <div class="page-body">
                    <div class="card">
                        <div class="card-header"><h5>Appointment Details</h5></div>
                        <div class="card-block">
                            <div class="dt-responsive table-responsive">
                                <table id="table-style-hover" class="table table-striped table-bordered nowrap">
                                    <thead>
                                        <tr>
                                            <th>Appointment ID</th>
                                            <th>Doctor Name</th>
                                            <th>Department</th>
                                            <th>Date</th>
                                            <th>Time</th>
                                            <th>Reason</th>
                                            <th>Status</th>
                                        </tr>
                                    </thead>
                                    <tbody>
                                        <?php
                                        // Fetch only the logged-in patient's appointments
                                        $where = "";
                                        if (isset($_SESSION['patientid'])) {
                                            $patientid = mysqli_real_escape_string($conn, $_SESSION['patientid']);
                                            $where = "WHERE appointment.patientid='$patientid' AND appointment.delete_status='0'";
                                        } else {
                                            $where = "WHERE appointment.delete_status='0'";
                                        }

                                        $sql = "SELECT appointment.*, 
                                                       patient.patientname, 
                                                       doctor.doctorname, 
                                                       department.departmentname 
                                                FROM appointment
                                                INNER JOIN patient ON appointment.patientid = patient.patientid
                                                INNER JOIN doctor ON appointment.doctorid = doctor.doctorid
                                                INNER JOIN department ON appointment.departmentid = department.departmentid
                                                $where
                                                ORDER BY appointment.appointmentid DESC";
                                        
                                        $qsql = mysqli_query($conn, $sql);
                                        if (!$qsql || mysqli_num_rows($qsql) == 0) {
                                            echo "<tr><td colspan='7' style='text-align:center; color:gray;'>No appointments found.</td></tr>";
                                        } else {
                                            while ($row = mysqli_fetch_array($qsql)) {
                                                echo "<tr>
                                                    <td>{$row['appointmentid']}</td>
                                                    <td>{$row['doctorname']}</td>
                                                    <td>{$row['departmentname']}</td>
                                                    <td>" . date('d-M-Y', strtotime($row['appointmentdate'])) . "</td>
                                                    <td>" . date('h:i A', strtotime($row['appointmenttime'])) . "</td>
                                                    <td>" . htmlspecialchars($row['app_reason']) . "</td>
                                                    <td>{$row['status']}</td>
                                                </tr>";
                                            }
                                        }
                                        ?>
                                    </tbody>
                                </table>
                            </div>
                        </div>
                    </div>
                </div>

            </div>
        </div>
    </div>
</div>

<?php ob_end_flush(); ?>
<?php include('footer.php'); ?>
