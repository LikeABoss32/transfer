<!-- Author Name: Nikhil Bhalerao +919423979339. 
PHP, Laravel and Codeignitor Developer
-->
<?php require_once('check_login.php'); ?>
<?php include('head.php'); ?>
<?php include('header.php'); ?>
<?php include('sidebar.php'); ?>
<?php include('connect.php'); ?>

<div class="pcoded-content">
  <div class="pcoded-inner-content">
    <div class="main-body">
      <div class="page-wrapper">

        <div class="page-header">
          <div class="row align-items-end">
            <div class="col-lg-8">
              <div class="page-header-title">
                <div class="d-inline">
                  <h4>Patient Report</h4>
                </div>
              </div>
            </div>
            <div class="col-lg-4">
              <div class="page-header-breadcrumb">
                <ul class="breadcrumb-title">
                  <li class="breadcrumb-item">
                    <a href="dashboard.php"> <i class="feather icon-home"></i> </a>
                  </li>
                  <li class="breadcrumb-item"><a>Patient Report</a></li>
                  <li class="breadcrumb-item"><a href="#">Report</a></li>
                </ul>
              </div>
            </div>
          </div>
        </div>

        <div class="page-body">
          <div class="card">
            <div class="card-header">
              <h5>Patient Details</h5>
            </div>
            <div class="card-block">
              <div class="row">
                <div class="col-lg-12">

                  <!-- Tabs -->
                  <ul class="nav nav-tabs md-tabs tabs-left b-none" role="tablist">
                    <li class="nav-item">
                      <a class="nav-link active" data-toggle="tab" href="#profile" role="tab">Patient Profile</a>
                      <div class="slide"></div>
                    </li>
                    <li class="nav-item">
                      <a class="nav-link" data-toggle="tab" href="#appointment" role="tab">Appointment Record</a>
                      <div class="slide"></div>
                    </li>
                    <li class="nav-item">
                      <a class="nav-link" data-toggle="tab" href="#treatment" role="tab">Treatment Record</a>
                      <div class="slide"></div>
                    </li>
                    <li class="nav-item">
                      <a class="nav-link" data-toggle="tab" href="#prescription" role="tab">Prescription Record</a>
                      <div class="slide"></div>
                    </li>
                    <li class="nav-item">
                      <a class="nav-link" data-toggle="tab" href="#billing" role="tab">Billing Report</a>
                      <div class="slide"></div>
                    </li>
                    <li class="nav-item">
                      <a class="nav-link" data-toggle="tab" href="#payment" role="tab">Payment Report</a>
                      <div class="slide"></div>
                    </li>
                  </ul>

                  <div class="tab-content tabs-left-content card-block">
                    <!-- ✅ PATIENT PROFILE TAB -->
                    <div class="tab-pane active" id="profile" role="tabpanel">
                      <?php
                      $sqlpatient = "SELECT * FROM patient WHERE patientid='{$_GET['patientid']}'";
                      $qsqlpatient = mysqli_query($conn, $sqlpatient);
                      $rspatient = mysqli_fetch_array($qsqlpatient);
                      ?>
                      <div class="table-responsive dt-responsive">
                        <table class="table table-striped table-bordered nowrap">
                          <tbody>
                            <tr>
                              <th>Patient Name</th>
                              <td><?php echo $rspatient['patientname']; ?></td>
                              <th>Patient ID</th>
                              <td><?php echo $rspatient['patientid']; ?></td>
                            </tr>
                            <tr>
                              <th>Address</th>
                              <td><?php echo $rspatient['address']; ?></td>
                              <th>Gender</th>
                              <td><?php echo $rspatient['gender']; ?></td>
                            </tr>
                            <tr>
                              <th>Contact Number</th>
                              <td><?php echo $rspatient['mobileno']; ?></td>
                              <th>Date Of Birth</th>
                              <td><?php echo $rspatient['dob']; ?></td>
                            </tr>
                          </tbody>
                        </table>
                      </div>
                    </div>

                    <!-- ✅ APPOINTMENT TAB -->
                    <div class="tab-pane" id="appointment" role="tabpanel">
                      <?php
                      $sqlappointment1 = "SELECT * FROM appointment WHERE patientid='{$_GET['patientid']}' ORDER BY appointmentid DESC LIMIT 1";
                      $qsqlappointment1 = mysqli_query($conn, $sqlappointment1);
                      if (mysqli_num_rows($qsqlappointment1) == 0) {
                        echo "<p class='text-center text-muted'>N/A — No appointments found.</p>";
                      } else {
                        $rsappointment = mysqli_fetch_array($qsqlappointment1);
                        $sqldepartment = "SELECT * FROM department WHERE departmentid='{$rsappointment['departmentid']}'";
                        $rsdepartment = mysqli_fetch_array(mysqli_query($conn, $sqldepartment));

                        $sqldoctor = "SELECT * FROM doctor WHERE doctorid='{$rsappointment['doctorid']}'";
                        $rsdoctor = mysqli_fetch_array(mysqli_query($conn, $sqldoctor));
                      ?>
                        <div class="table-responsive dt-responsive">
                          <table class="table table-striped table-bordered nowrap">
                            <tr><th>Department</th><td><?php echo $rsdepartment['departmentname']; ?></td></tr>
                            <tr><th>Doctor</th><td><?php echo $rsdoctor['doctorname']; ?></td></tr>
                            <tr><th>Appointment Date</th><td><?php echo date('d-M-Y', strtotime($rsappointment['appointmentdate'])); ?></td></tr>
                            <tr><th>Appointment Time</th><td><?php echo date('h:i A', strtotime($rsappointment['appointmenttime'])); ?></td></tr>
                          </table>
                        </div>
                      <?php } ?>
                    </div>

                    <!-- ✅ TREATMENT TAB -->
                    <div class="tab-pane" id="treatment" role="tabpanel">
                      <div class="table-responsive dt-responsive">
                        <table class="table table-striped table-bordered nowrap">
                          <tr>
                            <th>Treatment Type</th>
                            <th>Date & Time</th>
                            <th>Doctor</th>
                            <th>Description</th>
                            <th>Cost</th>
                          </tr>
                          <?php
                          $sql = "SELECT * FROM treatment_records 
                                  LEFT JOIN treatment ON treatment_records.treatmentid=treatment.treatmentid 
                                  WHERE treatment_records.patientid='{$_GET['patientid']}'";
                          $qsql = mysqli_query($conn, $sql);

                          if (mysqli_num_rows($qsql) == 0) {
                            echo "<tr><td colspan='5' class='text-center text-muted'>N/A — No treatment records found.</td></tr>";
                          } else {
                            while ($rs = mysqli_fetch_array($qsql)) {
                              $rsdoc = mysqli_fetch_array(mysqli_query($conn, "SELECT * FROM doctor WHERE doctorid='{$rs['doctorid']}'"));
                              echo "<tr>
                                      <td>{$rs['treatmenttype']}</td>
                                      <td>" . date('d-M-Y', strtotime($rs['treatment_date'])) . " " . date('h:i A', strtotime($rs['treatment_time'])) . "</td>
                                      <td>{$rsdoc['doctorname']}</td>
                                      <td>{$rs['treatment_description']}</td>
                                      <td>{$rs['treatment_cost']}</td>
                                    </tr>";
                            }
                          }
                          ?>
                        </table>
                      </div>
                    </div>

                    <!-- ✅ PRESCRIPTION TAB -->
                    <div class="tab-pane" id="prescription" role="tabpanel">
                      <div class="table-responsive dt-responsive">
                        <table class="table table-striped table-bordered nowrap">
                          <tr>
                            <th>Doctor</th>
                            <th>Patient</th>
                            <th>Date</th>
                            <th>View</th>
                          </tr>
                          <?php
                          $sql = "SELECT * FROM prescription WHERE patientid='{$_GET['patientid']}'";
                          $qsql = mysqli_query($conn, $sql);

                          if (mysqli_num_rows($qsql) == 0) {
                            echo "<tr><td colspan='4' class='text-center text-muted'>N/A — No prescriptions available.</td></tr>";
                          } else {
                            while ($rs = mysqli_fetch_array($qsql)) {
                              $rsdoctor = mysqli_fetch_array(mysqli_query($conn, "SELECT * FROM doctor WHERE doctorid='{$rs['doctorid']}'"));
                              $rspatient = mysqli_fetch_array(mysqli_query($conn, "SELECT * FROM patient WHERE patientid='{$rs['patientid']}'"));

                              echo "<tr>
                                      <td>{$rsdoctor['doctorname']}</td>
                                      <td>{$rspatient['patientname']}</td>
                                      <td>{$rs['prescriptiondate']}</td>
                                      <td><a href='prescriptionrecord.php?prescriptionid={$rs['prescriptionid']}&patientid={$rs['patientid']}'>View</a></td>
                                    </tr>";
                            }
                          }
                          ?>
                        </table>
                      </div>
                    </div>

                    <!-- ✅ BILLING TAB -->
                    <div class="tab-pane" id="billing" role="tabpanel">
                      <?php
                      $sqlbill = "SELECT * FROM billing WHERE appointmentid IN (SELECT appointmentid FROM appointment WHERE patientid='{$_GET['patientid']}')";
                      $qsqlbill = mysqli_query($conn, $sqlbill);

                      if (mysqli_num_rows($qsqlbill) == 0) {
                        echo "<p class='text-center text-muted'>N/A — No billing records found.</p>";
                      } else {
                        $rsbilling = mysqli_fetch_array($qsqlbill);
                      ?>
                        <div class="table-responsive dt-responsive">
                          <table class="table table-striped table-bordered nowrap">
                            <tr><th>Bill No</th><td><?php echo $rsbilling['billingid']; ?></td></tr>
                            <tr><th>Billing Date</th><td><?php echo $rsbilling['billingdate']; ?></td></tr>
                            <tr><th>Billing Time</th><td><?php echo $rsbilling['billingtime']; ?></td></tr>
                          </table>
                        </div>
                      <?php } ?>
                    </div>

                    <!-- ✅ PAYMENT TAB -->
                    <div class="tab-pane" id="payment" role="tabpanel">
                      <?php
                      $sqlpayment = "SELECT * FROM payment WHERE appointmentid IN (SELECT appointmentid FROM appointment WHERE patientid='{$_GET['patientid']}')";
                      $qsqlpayment = mysqli_query($conn, $sqlpayment);

                      if (mysqli_num_rows($qsqlpayment) == 0) {
                        echo "<p class='text-center text-muted'>N/A — No payment records found.</p>";
                      } else {
                      ?>
                        <div class="table-responsive dt-responsive">
                          <table class="table table-striped table-bordered nowrap">
                            <tr><th>Paid Date</th><th>Paid Time</th><th>Amount</th></tr>
                            <?php while ($rs = mysqli_fetch_array($qsqlpayment)) {
                              echo "<tr>
                                      <td>{$rs['paiddate']}</td>
                                      <td>{$rs['paidtime']}</td>
                                      <td>{$rs['paidamount']}</td>
                                    </tr>";
                            } ?>
                          </table>
                        </div>
                      <?php } ?>
                    </div>

                  </div>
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

<script>
var addButtonTrigger = function(el) {
  el.addEventListener('click', function() {
    var popupEl = document.querySelector('.' + el.dataset.for);
    popupEl.classList.toggle('popup--visible');
  });
};
Array.from(document.querySelectorAll('button[data-for]')).forEach(addButtonTrigger);
</script>
