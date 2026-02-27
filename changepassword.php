<?php 
require_once('check_login.php');
include('head.php');
include('header.php');
include('sidebar.php');
include('connect.php');

// Handle password change
if(isset($_POST["btn_password"])) {

    $old_password = $_POST['old_password'];
    $new_password = $_POST['new_password'];
    $confirm_password = $_POST['confirm_password'];

    // Fetch current password from DB based on user type
    if($_SESSION["user"]=='admin'){
        $stmt = $conn->prepare("SELECT password FROM admin WHERE id=?");
        $stmt->bind_param("i", $_SESSION['id']);
    } elseif($_SESSION["user"]=='doctor'){
        $stmt = $conn->prepare("SELECT password FROM doctor WHERE doctorid=?");
        $stmt->bind_param("i", $_SESSION['id']);
    } elseif($_SESSION["user"]=='patient'){
        $stmt = $conn->prepare("SELECT password FROM patient WHERE patientid=?");
        $stmt->bind_param("i", $_SESSION['id']);
    }

    $stmt->execute();
    $result = $stmt->get_result();
    $row = $result->fetch_assoc();
    $db_pass = $row['password'];

    // Verify old password
    if(!password_verify($old_password, $db_pass)){
        $_SESSION['error'] = 'Old Password not matched';
    } elseif($new_password !== $confirm_password) {
        $_SESSION['error'] = 'New Password and Confirm Password do not match';
    } else {
        // Hash the new password
        $new_hash = password_hash($new_password, PASSWORD_DEFAULT);

        // Update password in DB
        if($_SESSION["user"]=='admin'){
            $update = $conn->prepare("UPDATE admin SET password=? WHERE id=?");
            $update->bind_param("si", $new_hash, $_SESSION['id']);
        } elseif($_SESSION["user"]=='doctor'){
            $update = $conn->prepare("UPDATE doctor SET password=? WHERE doctorid=?");
            $update->bind_param("si", $new_hash, $_SESSION['id']);
        } elseif($_SESSION["user"]=='patient'){
            $update = $conn->prepare("UPDATE patient SET password=? WHERE patientid=?");
            $update->bind_param("si", $new_hash, $_SESSION['id']);
        }
        $update->execute();

        $_SESSION['success'] = 'Password changed successfully';
    }
}
?>

<div class="pcoded-content">
<div class="pcoded-inner-content">
<div class="main-body">
<div class="page-wrapper">
<div class="page-header">
<div class="row align-items-end">
<div class="col-lg-8">
<div class="page-header-title">
<h4>Change Password</h4>
</div>
</div>
<div class="col-lg-4">
<div class="page-header-breadcrumb">
<ul class="breadcrumb-title">
<li class="breadcrumb-item"><a href="dashboard.php"><i class="feather icon-home"></i></a></li>
<li class="breadcrumb-item"><a href="changepassword.php">Change Password</a></li>
</ul>
</div>
</div>
</div>
</div>

<div class="page-body">
<div class="row">
<div class="col-sm-12">
<div class="card">
<div class="card-block">
<form method="POST">
<div class="form-group row">
<label class="col-sm-2 col-form-label">Old Password</label>
<div class="col-sm-10">
<input type="password" class="form-control" name="old_password" placeholder="Old Password" required="">
</div>
</div>
<div class="form-group row">
<label class="col-sm-2 col-form-label">New Password</label>
<div class="col-sm-10">
<input type="password" class="form-control" name="new_password" placeholder="New Password" required="">
</div>
</div>
<div class="form-group row">
<label class="col-sm-2 col-form-label">Confirm Password</label>
<div class="col-sm-10">
<input type="password" class="form-control" name="confirm_password" placeholder="Confirm Password" required="">
</div>
</div>
<div class="form-group row">
<div class="col-sm-2"></div>
<div class="col-sm-10">
<button type="submit" name="btn_password" class="btn btn-primary m-b-0">Submit</button>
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

<?php include('footer.php');?>

<link rel="stylesheet" href="popup_style.css">
<?php if(!empty($_SESSION['success'])) {  ?>
<div class="popup popup--icon -success js_success-popup popup--visible">
  <div class="popup__background"></div>
  <div class="popup__content">
    <h3 class="popup__content__title">Success</h3>
    <p><?php echo $_SESSION['success']; ?></p>
    <p><button class="button button--success" data-for="js_success-popup">Close</button></p>
  </div>
</div>
<?php unset($_SESSION["success"]); } ?>

<?php if(!empty($_SESSION['error'])) {  ?>
<div class="popup popup--icon -error js_error-popup popup--visible">
  <div class="popup__background"></div>
  <div class="popup__content">
    <h3 class="popup__content__title">Error</h3>
    <p><?php echo $_SESSION['error']; ?></p>
    <p><button class="button button--error" data-for="js_error-popup">Close</button></p>
  </div>
</div>
<?php unset($_SESSION["error"]); } ?>

<script>
var addButtonTrigger = function(el) {
  el.addEventListener('click', function () {
    var popupEl = document.querySelector('.' + el.dataset.for);
    popupEl.classList.toggle('popup--visible');
  });
};

Array.from(document.querySelectorAll('button[data-for]')).forEach(addButtonTrigger);
</script>
