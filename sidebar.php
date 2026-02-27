<?php
include('connect.php');

// Safely get session variables, assuming session is already started
$user = $_SESSION['user'] ?? null;
$sessionId = $_SESSION['id'] ?? null;

$adminData = null;
if ($sessionId !== null) {
    // Use prepared statements to avoid SQL injection
    $stmt = $conn->prepare("SELECT * FROM admin WHERE id = ?");
    $stmt->bind_param("i", $sessionId);
    $stmt->execute();
    $result = $stmt->get_result();
    $adminData = $result->fetch_assoc();
    $stmt->close();
}
?>

<div class="pcoded-main-container">
    <div class="pcoded-wrapper">
        <nav class="pcoded-navbar">
            <div class="pcoded-inner-navbar main-menu">
                <div class="pcoded-navigatio-lavel">Navigation</div>
                <ul class="pcoded-item pcoded-left-item">
                    <li>
                        <a href="index.php">
                            <span class="pcoded-micon"><i class="feather icon-home"></i></span>
                            <span class="pcoded-mtext">Dashboard</span>
                        </a>
                    </li>

                    <?php if (in_array($user, ['admin', 'doctor', 'patient'], true)) : ?>
                        <li class="pcoded-hasmenu">
                            <a href="javascript:void(0)">
                                <span class="pcoded-micon"><i class="feather icon-edit"></i></span>
                                <span class="pcoded-mtext">Appointment</span>
                            </a>
                            <ul class="pcoded-submenu">
                                <?php if (in_array($user, ['admin', 'patient'], true)) : ?>
                                    <li>
                                        <a href="appointment.php">
                                            <span class="pcoded-mtext">New Appointment</span>
                                        </a>
                                    </li>
                                <?php endif; ?>
                                <?php if (in_array($user, ['admin', 'doctor'], true)) : ?>
                                    <li>
                                        <a href="view-pending-appointment.php">
                                            <span class="pcoded-mtext">View Pending Appointments</span>
                                        </a>
                                    </li>
                                    <li>
                                        <a href="view-appointments-approved.php">
                                            <span class="pcoded-mtext">View Approved Appointments</span>
                                        </a>
                                    </li>
                                <?php endif; ?>
                                <?php if ($user === 'patient') : ?>
                                    <li>
                                        <a href="view-appointments.php">
                                            <span class="pcoded-mtext">View Appointments</span>
                                        </a>
                                    </li>
                                <?php endif; ?>
                            </ul>
                        </li>
                    <?php endif; ?>

                    <?php if ($user === 'admin') : ?>
                        <li class="pcoded-hasmenu">
                            <a href="javascript:void(0)">
                                <span class="pcoded-micon"><i class="feather icon-user"></i></span>
                                <span class="pcoded-mtext">Doctors</span>
                            </a>
                            <ul class="pcoded-submenu">
                                <li>
                                    <a href="doctor.php">
                                        <span class="pcoded-mtext">New Doctor</span>
                                    </a>
                                </li>
                                <li>
                                    <a href="view-doctor.php">
                                        <span class="pcoded-mtext">View Doctor</span>
                                    </a>
                                </li>
                                
                            </ul>
                        </li>
                        <li> 
                        <li>
                            <a href="https://healthcaredashboard12.streamlit.app/" target="_blank">
                             <span class="pcoded-micon"><i class="feather icon-activity"></i></span>
                            <span class="pcoded-mtext">Disease Analysis Dashboard</span>
                            </a>
                        </li>

                    <?php endif; ?>

                    <?php if ($user === 'doctor') : ?>
                        <li class="pcoded-hasmenu">
                            <a href="javascript:void(0)">
                                <span class="pcoded-micon"><i class="feather icon-user"></i></span>
                                <span class="pcoded-mtext">Doctors</span>
                            </a>
                            <ul class="pcoded-submenu">
                               
                                <li>
                                    <a href="view-visiting-hour.php">
                                        <span class="pcoded-mtext">View Visiting Hour</span>
                                    </a>
                                </li>
                            </ul>
                        </li>
                    <?php endif; ?>

                    <?php if ($user === 'patient') : ?>
                        <li class="pcoded-hasmenu">
                            <a href="javascript:void(0)">
                                <span class="pcoded-micon"><i class="feather icon-menu"></i></span>
                                <span class="pcoded-mtext">Prescription</span>
                            </a>
                            <ul class="pcoded-submenu">
                                <li>
                                    <a href="view-prescription.php">
                                        <span class="pcoded-mtext">View Prescription Record</span>
                                    </a>
                                </li>
                            </ul>
                        </li>

                        <li class="pcoded-hasmenu">
                            <a href="javascript:void(0)">
                                <span class="pcoded-micon"><i class="feather icon-user"></i></span>
                                <span class="pcoded-mtext">Treatment</span>
                            </a>
                            <ul class="pcoded-submenu">
                                <li>
                                    <a href="view-treatment-record.php">
                                        <span class="pcoded-mtext">View Treatment Record</span>
                                    </a>
                                </li>
                            </ul>
                        </li>
                    <?php endif; ?>

                    <?php if (in_array($user, ['admin', 'doctor'], true)) : ?>
                        <li class="pcoded-hasmenu">
                            <a href="javascript:void(0)">
                                <span class="pcoded-micon"><i class="feather icon-user"></i></span>
                                <span class="pcoded-mtext">Patients</span>
                            </a>
                            <ul class="pcoded-submenu">
                                <?php if ($user === 'admin') : ?>
                                    <li>
                                        <a href="patient.php">
                                            <span class="pcoded-mtext">Add Patient</span>
                                        </a>
                                    </li>
                                <?php endif; ?>
                                <li>
                                    <a href="view-patient.php">
                                        <span class="pcoded-mtext">View Patients Records</span>
                                    </a>
                                </li>
                            </ul>
                        </li>
                    <?php endif; ?>

                    <?php if ($user === 'doctor') : ?>
                        <li>
                            <a href="income-report.php">
                                <span class="pcoded-micon"><i class="feather icon-file"></i></span>
                                <span class="pcoded-mtext">Income Report</span>
                            </a>
                        </li>
                    <?php endif; ?>

                    <?php if ($user === 'admin') : ?>
                        <li class="pcoded-hasmenu">
                            <a href="javascript:void(0)">
                                <span class="pcoded-micon"><i class="feather icon-menu"></i></span>
                                <span class="pcoded-mtext">Service</span>
                            </a>
                            <ul class="pcoded-submenu">
                                <li>
                                    <a href="department.php">
                                        <span class="pcoded-mtext">Add Department</span>
                                    </a>
                                </li>
                                <li>
                                    <a href="view-department.php">
                                        <span class="pcoded-mtext">View Department</span>
                                    </a>
                                </li>
                                <li>
                                    <a href="treatment.php">
                                        <span class="pcoded-mtext">Add Treatment type</span>
                                    </a>
                                </li>
                                <li>
                                    <a href="view-treatment.php">
                                        <span class="pcoded-mtext">View Treatment types</span>
                                    </a>
                                </li>
                                <li>
                                    <a href="medicine.php">
                                        <span class="pcoded-mtext">Add Medicine</span>
                                    </a>
                                </li>
                                <li>
                                    <a href="view-medicine.php">
                                        <span class="pcoded-mtext">View Medicine</span>
                                    </a>
                                </li>
                            </ul>
                        </li>
                    <?php endif; ?>

                    <?php if ($user === 'doctor') : ?>
                        <li class="pcoded-hasmenu">
                            <a href="javascript:void(0)">
                                <span class="pcoded-micon"><i class="feather icon-menu"></i></span>
                                <span class="pcoded-mtext">Service</span>
                            </a>
                            <ul class="pcoded-submenu">
                                <li>
                                    <a href="view-treatment-record.php">
                                        <span class="pcoded-mtext">View Treatment Records</span>
                                    </a>
                                </li>
                                <li>
                                    <a href="view-treatment.php">
                                        <span class="pcoded-mtext">View Treatment</span>
                                    </a>
                                </li>
                            </ul>
                        </li>
                    <?php endif; ?>

                    <li>
                        <a href="logout.php">
                            <i class="feather icon-log-out"></i> Logout
                        </a>
                    </li>
                </ul>
            </div>
        </nav>
