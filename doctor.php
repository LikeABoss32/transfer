<?php
// Enable output buffering to prevent "headers already sent" errors
ob_start();
require_once('check_login.php');
include('head.php');
include('header.php');
include('sidebar.php');
include('connect.php');

$successMessage = '';
$action = '';

if (isset($_POST['btn_submit'])) {
    // Sanitize inputs
    $doctorname = $_POST['doctorname'] ?? '';
    $mobileno = $_POST['mobilenumber'] ?? '';
    $department = $_POST['department'] ?? '';
    $loginid = $_POST['loginid'] ?? '';
    $status = $_POST['status'] ?? '';
    $education = $_POST['education'] ?? '';
    $experience = $_POST['experience'] ?? '';
    $consultancy_charge = $_POST['consultancy_charge'] ?? '';

    // Define common salt function (same as admin & patient)
    if (!function_exists('createSalt')) {
        function createSalt()
        {
            return '2123293dsj2hu2nikhiljdsd';
        }
    }

    if (isset($_GET['editid'])) {
        $editid = $_GET['editid'];

        // Prepare update statement
        $stmt = $conn->prepare("UPDATE doctor SET doctorname=?, mobileno=?, departmentid=?, loginid=?, status=?, education=?, experience=?, consultancy_charge=? WHERE doctorid=?");
        $stmt->bind_param("ssissssdi", $doctorname, $mobileno, $department, $loginid, $status, $education, $experience, $consultancy_charge, $editid);

        if ($stmt->execute()) {
            $stmt->close();
            header("Location: view-doctor.php?success=1&action=update");
            exit;
        } else {
            $successMessage = "Error updating doctor: " . $stmt->error;
            $stmt->close();
        }
    } else {
        // Validate password and confirm password
        $password = $_POST['password'] ?? '';
        $cnfirmpassword = $_POST['cnfirmpassword'] ?? '';

        if ($password !== $cnfirmpassword) {
            $successMessage = "Password and Confirm Password do not match.";
        } else {
            // Hash password using same method as admin/patient (SHA256 + salt)
            $passw = hash('sha256', $password);
            $salt = createSalt();
            $finalPassword = hash('sha256', $salt . $passw);

            // Prepare insert statement
            $stmt = $conn->prepare("INSERT INTO doctor (doctorname, mobileno, departmentid, loginid, password, status, education, experience, consultancy_charge) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?)");
            $stmt->bind_param("ssisssssd", $doctorname, $mobileno, $department, $loginid, $finalPassword, $status, $education, $experience, $consultancy_charge);

            if ($stmt->execute()) {
                $stmt->close();
                header("Location: view-doctor.php?success=1&action=insert");
                exit;
            } else {
                $successMessage = "Error inserting doctor: " . $stmt->error;
                $stmt->close();
            }
        }
    }
}

// Fetch existing doctor data if editing
$rsedit = null;
if (isset($_GET['editid'])) {
    $editid = $_GET['editid'];
    $stmt = $conn->prepare("SELECT * FROM doctor WHERE doctorid = ?");
    $stmt->bind_param("i", $editid);
    $stmt->execute();
    $result = $stmt->get_result();
    $rsedit = $result->fetch_assoc();
    $stmt->close();
}
?>

<?php if (!empty($successMessage)) : ?>
    <div class="alert alert-danger"><?php echo htmlspecialchars($successMessage); ?></div>
<?php endif; ?>

<!-- Success popup after redirect -->
<?php if (isset($_GET['success']) && $_GET['success'] == 1): ?>
    <div class="popup popup--icon -success js_success-popup popup--visible">
        <div class="popup__background"></div>
        <div class="popup__content">
            <h3 class="popup__content__title">Success</h3>
            <p>
                <?php
                if (isset($_GET['action']) && $_GET['action'] === 'update') {
                    echo "Doctor Record Updated Successfully";
                } else {
                    echo "Doctor Record Inserted Successfully";
                }
                ?>
            </p>
            <p>
                <a href="view-doctor.php"><button class="button button--success">OK</button></a>
            </p>
        </div>
    </div>
<?php endif; ?>

<script src="https://cdn.ckeditor.com/4.12.1/standard/ckeditor.js"></script>

<div class="pcoded-content">
    <div class="pcoded-inner-content">
        <div class="main-body">
            <div class="page-wrapper">

                <div class="page-header">
                    <div class="row align-items-end">
                        <div class="col-lg-8">
                            <div class="page-header-title">
                                <div class="d-inline">
                                    <h4>Doctor</h4>
                                </div>
                            </div>
                        </div>
                        <div class="col-lg-4">
                            <div class="page-header-breadcrumb">
                                <ul class="breadcrumb-title">
                                    <li class="breadcrumb-item">
                                        <a href="dashboard.php"><i class="feather icon-home"></i></a>
                                    </li>
                                    <li class="breadcrumb-item"><a>Doctor</a></li>
                                    <li class="breadcrumb-item"><a href="add_user.php">Doctor</a></li>
                                </ul>
                            </div>
                        </div>
                    </div>
                </div>

                <div class="page-body">
                    <div class="row">
                        <div class="col-sm-12">

                            <div class="card">
                                <div class="card-header"></div>
                                <div class="card-block">
                                    <form id="main" method="post" action="" enctype="multipart/form-data">

                                        <div class="form-group row">
                                            <label class="col-sm-2 col-form-label">Doctor Name</label>
                                            <div class="col-sm-4">
                                                <input type="text" class="form-control" name="doctorname" id="doctorname" placeholder="Enter name...." required value="<?php echo htmlspecialchars($rsedit['doctorname'] ?? ''); ?>">
                                            </div>

                                            <label class="col-sm-2 col-form-label">Mobile No</label>
                                            <div class="col-sm-4">
                                                <input type="number" class="form-control" name="mobilenumber" id="mobilenumber" placeholder="Enter mobile number...." required value="<?php echo htmlspecialchars($rsedit['mobileno'] ?? ''); ?>">
                                            </div>
                                        </div>

                                        <div class="form-group row">
                                            <label class="col-sm-2 col-form-label">Department</label>
                                            <div class="col-sm-4">
                                                <select class="form-control" name="department" id="department" required>
                                                    <option value="">-- Select One --</option>
                                                    <?php
                                                    $sqldepartment = "SELECT * FROM department WHERE status='Active'";
                                                    $qsqldepartment = mysqli_query($conn, $sqldepartment);
                                                    while ($rsdepartment = mysqli_fetch_assoc($qsqldepartment)) {
                                                        $selected = (isset($rsedit['departmentid']) && $rsdepartment['departmentid'] == $rsedit['departmentid']) ? 'selected' : '';
                                                        echo "<option value='" . htmlspecialchars($rsdepartment['departmentid']) . "' $selected>" . htmlspecialchars($rsdepartment['departmentname']) . "</option>";
                                                    }
                                                    ?>
                                                </select>
                                            </div>

                                            <label class="col-sm-2 col-form-label">Login Id</label>
                                            <div class="col-sm-4">
                                                <input class="form-control" type="text" name="loginid" id="loginid" value="<?php echo htmlspecialchars($rsedit['loginid'] ?? ''); ?>" required />
                                            </div>
                                        </div>

                                        <?php if (!isset($_GET['editid'])): ?>
                                            <div class="form-group row">
                                                <label class="col-sm-2 col-form-label">Password</label>
                                                <div class="col-sm-4">
                                                    <input class="form-control" type="password" name="password" id="password" required />
                                                </div>

                                                <label class="col-sm-2 col-form-label">Confirm Password</label>
                                                <div class="col-sm-4">
                                                    <input class="form-control" type="password" name="cnfirmpassword" id="cnfirmpassword" required />
                                                    <span class="messages" id="confirm-pw" style="color: red;"></span>
                                                </div>
                                            </div>
                                        <?php endif; ?>

                                        <div class="form-group row">
                                            <label class="col-sm-2 col-form-label">Education</label>
                                            <div class="col-sm-4">
                                                <input class="form-control" type="text" name="education" id="education" value="<?php echo htmlspecialchars($rsedit['education'] ?? ''); ?>" />
                                            </div>

                                            <label class="col-sm-2 col-form-label">Experience</label>
                                            <div class="col-sm-4">
                                                <input class="form-control" type="text" name="experience" id="experience" value="<?php echo htmlspecialchars($rsedit['experience'] ?? ''); ?>" />
                                            </div>
                                        </div>

                                        <div class="form-group row">
                                            <label class="col-sm-2 col-form-label">Consultancy Charge</label>
                                            <div class="col-sm-4">
                                                <input class="form-control" type="text" name="consultancy_charge" id="consultancy_charge" value="<?php echo htmlspecialchars($rsedit['consultancy_charge'] ?? ''); ?>" />
                                            </div>

                                            <label class="col-sm-2 col-form-label">Status</label>
                                            <div class="col-sm-4">
                                                <select name="status" id="status" class="form-control" required>
                                                    <option value="">-- Select One --</option>
                                                    <option value="Active" <?php echo (isset($rsedit['status']) && $rsedit['status'] === 'Active') ? 'selected' : ''; ?>>Active</option>
                                                    <option value="Inactive" <?php echo (isset($rsedit['status']) && $rsedit['status'] === 'Inactive') ? 'selected' : ''; ?>>Inactive</option>
                                                </select>
                                            </div>
                                        </div>

                                        <div class="form-group row">
                                            <label class="col-sm-2"></label>
                                            <div class="col-sm-10">
                                                <button type="submit" name="btn_submit" class="btn btn-primary m-b-0">Submit</button>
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

<?php ob_end_flush(); ?>
<?php include('footer.php'); ?>

<script type="text/javascript">
    // Clear error message on keyup
    $('#main').on('keyup change', function () {
        $('#confirm-pw').html('');
    });

    // Check password match on change
    $('#cnfirmpassword, #password').on('change keyup', function () {
        if ($('#cnfirmpassword').val() !== $('#password').val()) {
            $('#confirm-pw').html('Password does not match');
        } else {
            $('#confirm-pw').html('');
        }
    });
</script>
