<?php
// ✅ Include DB connection first
include('connect.php');
if (!$conn) {
    die("<h3>Database connection failed: " . mysqli_connect_error() . "</h3>");
}

// ✅ Include dependencies
require_once('check_login.php');
include('head.php');
include('header.php');
include('sidebar.php');
?>

<?php
// ✅ Delete treatment record (admin only)
if (isset($_GET['id'])) {
    $sql = "UPDATE treatment_records SET status='Deleted' WHERE treatment_records_id='" . mysqli_real_escape_string($conn, $_GET['id']) . "'";
    $qsql = mysqli_query($conn, $sql);
    if (mysqli_affected_rows($conn) == 1) {
?>
        <div class="popup popup--icon -success js_success-popup popup--visible">
            <div class="popup__background"></div>
            <div class="popup__content">
                <h3 class="popup__content__title">Success</h3>
                <p>Treatment record deleted successfully.</p>
                <p><?php echo "<script>setTimeout(\"location.href = 'view-treatment-record.php';\",1500);</script>"; ?></p>
            </div>
        </div>
<?php
    }
}
?>

<?php
// ✅ Delete confirmation popup
if (isset($_GET['delid'])) { ?>
    <div class="popup popup--icon -question js_question-popup popup--visible">
        <div class="popup__background"></div>
        <div class="popup__content">
            <h3 class="popup__content__title">Sure</h3>
            <p>Are you sure you want to delete this record?</p>
            <p>
                <a href="view-treatment-record.php?id=<?php echo $_GET['delid']; ?>" class="button button--success">Yes</a>
                <a href="view-treatment-record.php" class="button button--error">No</a>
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
                                    <h4>View Treatment Records</h4>
                                </div>
                            </div>
                        </div>
                        <div class="col-lg-4">
                            <div class="page-header-breadcrumb">
                                <ul class="breadcrumb-title">
                                    <li class="breadcrumb-item"><a href="dashboard.php"><i class="feather icon-home"></i></a></li>
                                    <li class="breadcrumb-item"><a href="#">View Treatment Record</a></li>
                                </ul>
                            </div>
                        </div>
                    </div>
                </div>

                <div class="page-body">
                    <div class="card">
                        <div class="card-header"></div>
                        <div class="card-block">
                            <div class="table-responsive dt-responsive">
                                <table id="dom-jqry" class="table table-striped table-bordered nowrap">
                                    <thead>
                                        <tr>
                                            <th>Treatment Type</th>
                                            <th>Patient</th>
                                            <th>Doctor</th>
                                            <th>Description</th>
                                            <th>Date</th>
                                            <th>Time</th>
                                            <th>Status</th>
                                            <?php if (isset($_SESSION['adminid'])) { echo "<th>Action</th>"; } ?>
                                        </tr>
                                    </thead>
                                    <tbody>
                                        <?php
                                        // ✅ Main query with dynamic filters
                                        $sql = "SELECT tr.*, 
                                                       p.patientname, 
                                                       d.doctorname, 
                                                       t.treatmenttype
                                                FROM treatment_records tr
                                                JOIN patient p ON tr.patientid = p.patientid
                                                JOIN doctor d ON tr.doctorid = d.doctorid
                                                JOIN treatment t ON tr.treatmentid = t.treatmentid
                                                WHERE 1=1";

                                        // Filter: Patient View
                                        if (isset($_SESSION['patientid'])) {
                                            $sql .= " AND tr.patientid='" . mysqli_real_escape_string($conn, $_SESSION['patientid']) . "'";
                                        }

                                        // Filter: Doctor View
                                        if (isset($_SESSION['doctorid'])) {
                                            $sql .= " AND tr.doctorid='" . mysqli_real_escape_string($conn, $_SESSION['doctorid']) . "'";
                                        }

                                        // Optional: Hide deleted records
                                        $sql .= " AND tr.status != 'Deleted' ORDER BY tr.treatment_date DESC";

                                        $qsql = mysqli_query($conn, $sql);

                                        if (!$qsql) {
                                            echo "<tr><td colspan='7'>SQL Error: " . mysqli_error($conn) . "</td></tr>";
                                        } elseif (mysqli_num_rows($qsql) == 0) {
                                            echo "<tr><td colspan='7' style='text-align:center;color:red;'>No treatment records found.</td></tr>";
                                        } else {
                                            while ($rs = mysqli_fetch_assoc($qsql)) {
                                                echo "<tr>
                                                        <td>" . htmlspecialchars($rs['treatmenttype']) . "</td>
                                                        <td>" . htmlspecialchars($rs['patientname']) . "</td>
                                                        <td>" . htmlspecialchars($rs['doctorname']) . "</td>
                                                        <td>" . htmlspecialchars($rs['treatment_description']) . "</td>
                                                        <td>" . htmlspecialchars($rs['treatment_date']) . "</td>
                                                        <td>" . htmlspecialchars($rs['treatment_time']) . "</td>
                                                        <td>" . htmlspecialchars($rs['status']) . "</td>";
                                                if (isset($_SESSION['adminid'])) {
                                                    echo "<td>
                                                            <a href='add-treatment-record.php?editid={$rs['treatment_records_id']}' class='btn btn-primary'>Edit</a>
                                                            <a href='view-treatment-record.php?delid={$rs['treatment_records_id']}' class='btn btn-danger'>Delete</a>
                                                          </td>";
                                                }
                                                echo "</tr>";
                                            }
                                        }
                                        ?>
                                    </tbody>
                                    <tfoot>
                                        <tr>
                                            <th>Treatment Type</th>
                                            <th>Patient</th>
                                            <th>Doctor</th>
                                            <th>Description</th>
                                            <th>Date</th>
                                            <th>Time</th>
                                            <th>Status</th>
                                            <?php if (isset($_SESSION['adminid'])) { echo "<th>Action</th>"; } ?>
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

<?php include('footer.php'); ?>

<!-- ✅ Popup Messages -->
<?php if (!empty($_SESSION['success'])) { ?>
    <div class="popup popup--icon -success js_success-popup popup--visible">
        <div class="popup__background"></div>
        <div class="popup__content">
            <h3 class="popup__content__title">Success</h3>
            <p><?php echo $_SESSION['success']; ?></p>
            <p><?php echo "<script>setTimeout(\"location.href = 'view_user.php';\",1500);</script>"; ?></p>
        </div>
    </div>
    <?php unset($_SESSION["success"]);
} ?>

<?php if (!empty($_SESSION['error'])) { ?>
    <div class="popup popup--icon -error js_error-popup popup--visible">
        <div class="popup__background"></div>
        <div class="popup__content">
            <h3 class="popup__content__title">Error</h3>
            <p><?php echo $_SESSION['error']; ?></p>
            <p><?php echo "<script>setTimeout(\"location.href = 'view_user.php';\",1500);</script>"; ?></p>
        </div>
    </div>
    <?php unset($_SESSION["error"]);
} ?>

<script>
  var addButtonTrigger = function (el) {
    el.addEventListener('click', function () {
      var popupEl = document.querySelector('.' + el.dataset.for);
      popupEl.classList.toggle('popup--visible');
    });
  };
  Array.from(document.querySelectorAll('button[data-for]')).forEach(addButtonTrigger);
</script>
