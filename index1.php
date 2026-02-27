<?php 
include('connect1.php');
?>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta http-equiv="X-UA-Compatible" content="IE=edge">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title> </title>

    <!-- font awesome cdn link  -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.4/css/all.min.css">

    <!-- custom css file link  -->
    <link rel="stylesheet" href="css/style.css">
    <style>
        /* ✅ Password Strength Meter Styles */
        .strength-meter {
          position: relative;
          display: block;
          width: 100%;
          height: 8px;
          background: #ddd;
          border-radius: 5px;
          margin-top: 8px;
          overflow: hidden;
        }

        .strength-meter::before {
          content: "";
          position: absolute;
          left: 0;
          top: 0;
          height: 100%;
          width: 0%;
          background-color: transparent;
          transition: width 0.4s ease, background-color 0.4s ease;
        }

        .strength-meter.weak::before {
          width: 33%;
          background-color: #e74c3c;
        }

        .strength-meter.medium::before {
          width: 66%;
          background-color: #f1c40f;
        }

        .strength-meter.strong::before {
          width: 100%;
          background-color: #2ecc71;
        }

        .strength-text {
          font-size: 1.3rem;
          font-weight: 500;
          margin-top: 6px;
          text-align: left;
          color: #444;
        }
    </style>

</head>
<body>
    
<!-- header section starts  -->

<header class="header">

    <a href="#" class="logo"> <i class="fas fa-heartbeat"></i> <strong>MEDIX</strong>FLOW </a>

    <nav class="navbar">
        <a href="#home">home</a>
        <a href="#about">about</a>
        <a href="#services">services</a>
        <a href="#doctors">doctors</a>
        <a href="#register">register</a>
        <a href="#review">review</a>
        <a href="#blogs">blogs</a>
    </nav>

    <div id="menu-btn" class="fas fa-bars"></div>


</header>

<!-- header section ends -->

<!-- home section starts  -->

<section class="home" id="home">

    <div class="image">
        <img src="image/home-img.svg" alt="">
    </div>

    <div class="content">
        <h3>we take care of your healthy life</h3>
        <p> A person who has good physical health is likely to have bodily functions and processes working at their peak.</p>
        <a href="#register" class="btn"> Register <span class="fas fa-chevron-right"></span> </a>
    </div>

</section>

<!-- home section ends -->

<!-- icons section starts  -->

<section class="icons-container">

    <div class="icons">
        <i class="fas fa-user-md"></i>
        <h3>150+</h3>
        <p>doctors at work</p>
    </div>

    <div class="icons">
        <i class="fas fa-users"></i>
        <h3>1030+</h3>
        <p>satisfied patients</p>
    </div>

    <div class="icons">
        <i class="fas fa-procedures"></i>
        <h3>490+</h3>
        <p>bed facility</p>
    </div>

    <div class="icons">
        <i class="fas fa-hospital"></i>
        <h3>70+</h3>
        <p>available hospitals</p>
    </div>

</section>

<!-- icons section ends -->

<!-- about section starts  -->

<section class="about" id="about">

    <h1 class="heading"> <span>about</span> us </h1>

    <div class="row">

        <div class="image">
            <img src="image/about-img.svg" alt="">
        </div>

        <div class="content">
            <h3>MEDIX FLOW</h3>
            <p>
                The system leverages data analytics and visualization techniques to support decision-making and provide insights into patient health trends, disease patterns, and treatment effectiveness. Patients can access their prescriptions, reports, and appointment details conveniently, while doctors can manage patient information and monitor progress in real-time. Administrators maintain overall system control, ensuring seamless coordination across departments.It enables efficient interaction between patients, doctors, and administrators while ensuring data privacy and restricted role-based access.
            <p></p>
            <a href="https://en.wikipedia.org/wiki/Max_Healthcare#Education_and_research" class="btn"> learn more <span class="fas fa-chevron-right"></span> </a>
        </div>

    </div>

</section>

<!-- about section ends -->

<!-- services section starts  -->

<section class="services" id="services">

    <h1 class="heading"> our <span>services</span> </h1>

    <div class="box-container">

        <div class="box">
            <i class="fas fa-notes-medical"></i>
            <h3>PATIENT REPORTS </h3>
            <p> PATIENT RECORDS ARE BEING STORED AND  ACCESSIBLE BY THE PATIENT 24/7 HR.</p>
            <a href="#" class="btn"> learn more <span class="fas fa-chevron-right"></span> </a>
        </div> 

        <div class="box">
            <i class="fas fa-ambulance"></i>
            <h3>QUICK RESPONSE</h3>
             <P>   WE PROVIDE THE QUICK AND ACCURATE RESPONSE
            </p>
            <a href="#" class="btn"> learn more <span class="t"></span> </a>
        </div>

        <div class="box">
            <i class="fas fa-user-md"></i>
            <h3>EXPERT DOCTORS</h3>
            <p> Doctors that are specialized and experience with year's of experience</p>
            <a href="#" class="btn"> learn more <span class="fas fa-chevron-right"></span> </a>
        </div>

        <div class="box">
            <i class="fas fa-pills"></i>
            <h3>medicines MEDICINES</h3>
            <p>LARGE INVENTORY OF MEDICINES </p>
            <a href="#" class="btn"> learn more <span class="fas fa-chevron-right"></span> </a>
        </div>

        <div class="box">
            <i class="fas fa-procedures"></i>
            <h3>TREND ANALYSIS</h3>
            <p> ANALYSIS OF DISEASES PATTERN USING DATABSE </p>
            <a href="https://www.maxhealthcare.in/about-us#:~:text=Our%20Story,Uttarakhand%20Maharashtra%20and%20Uttar%20Pradesh." class="btn"> learn more <span class="fas fa-chevron-right"></span> </a>
        </div>

        <div class="box">
            <i class="fas fa-heartbeat"></i>
            <h3>TOTAL CARE</h3>
            <p> ACHIEVING THE BEST QUALITY MEDICAL TREATMNET IN THE WORLD REQUIRES A STRATEGIC APPROACH</p>
            <a href="#" class="btn"> learn more <span class="fas fa-chevron-right"></span> </a>
        </div>

    </div>

</section>

<!-- services section ends -->



<!-- doctors section starts  -->

<section class="doctors" id="doctors">

    <h1 class="heading"> our <span>doctors</span> </h1>

    <div class="box-container">

        <div class="box">
            <img src="image/doc-1.jpg" alt="">
            <h3>Dr. RENU Mehta</h3>
            <span>expertise MD Cardiology</span>
            <p> </p>
            <span> VISITING HOUR :(8:30-12:30)</Span>
            <div class="share">
            <a href="#" class="fab fa-facebook-f"></a>
                <a href="#" class="fab fa-twitter"></a>
                <a href="#" class="fab fa-instagram"></a>
                <a href="#" class="fab fa-linkedin"></a>
                
            </div>
        </div>

        <div class="box">
            <img src="image/doc-2.jpg" alt="">
            <h3>Dr. Sneha Kapoor</h3>
            
            <span>expertise MD Cardiology</span>
            <p> </p>
            <span> VISITING HOUR :(18:30-20:30)</Span>
            <div class="share">
            <a href="#" class="fab fa-facebook-f"></a>
                <a href="#" class="fab fa-twitter"></a>
                <a href="#" class="fab fa-instagram"></a>
                <a href="#" class="fab fa-linkedin"></a>
            </div>
        </div>

        <div class="box">
            <img src="image/doc-3.jpg" alt="">
            <h3>Dr. RIYA YADAV</h3>
            <span>expertise in MBBS, MD Critical Care</span>
            <p> </p>
            <span> VISITING HOUR :24/7 hr</Span>
            <div class="share">
            <a href="#" class="fab fa-facebook-f"></a>
                <a href="#" class="fab fa-twitter"></a>
                <a href="#" class="fab fa-instagram"></a>
                <a href="#" class="fab fa-linkedin"></a>
            </div>
        </div>

        <div class="box">
            <img src="image/doc-4.jpg" alt="">
            <h3>Dr. Priya Sharma</h3>
            <span>expertise in Critical Care</span>
            <p> </p>
            <span> VISITING HOUR :Available on call</Span>
            <div class="share">
            <a href="#" class="fab fa-facebook-f"></a>
                <a href="#" class="fab fa-twitter"></a>
                <a href="#" class="fab fa-instagram"></a>
                <a href="#" class="fab fa-linkedin"></a>
            </div>
        </div>

        <div class="box">
            <img src="image/doc-5.jpg" alt="">
            <h3>Dr. Neeraj Sinha</h3>
            <span>expertise in Cardiology </span>
            <p> </p>
            <span> VISITING HOUR :(6:30-8:30)</Span>
            <div class="share">
            <a href="#" class="fab fa-facebook-f"></a>
                <a href="#" class="fab fa-twitter"></a>
                <a href="#" class="fab fa-instagram"></a>
                <a href="#" class="fab fa-linkedin"></a>
            </div>
        </div>

        <div class="box">
            <img src="image/doc-6.jpg" alt="">
            <h3>Dr. Neeraj Sinha</h3>
            <span>expertise in critical care</span>
            <p> </p>
            <span> VISITING HOUR :(10:30-13:00)</Span>
            <div class="share">
            <a href="#" class="fab fa-facebook-f"></a>
                <a href="#" class="fab fa-twitter"></a>
                <a href="#" class="fab fa-instagram"></a>
                <a href="#" class="fab fa-linkedin"></a>
            
            </div>
        </div>
        <div class="box">
            <img src="image/doc-7.jpg" alt="">
            <h3>Riya</h3>
            <span>intern doctor</span>
            <div class="share">
                
                <a href="#" class="fab fa-twitter"></a>
                <a href="#" class="fab fa-instagram"></a>
                <a href="#" class="fab fa-linkedin"></a>
            </div>
        </div>
        <div class="box">
            <img src="image/doc-8.jpg" alt="">
            <h3>Lakshay</h3>
            <span>expert doctor</span>
            <p> </p>
            <span> VISITING HOUR :(6:30-8:30)</Span>
            <div class="share">
            <a href="#" class="fab fa-facebook-f"></a>
                <a href="#" class="fab fa-twitter"></a>
                <a href="#" class="fab fa-instagram"></a>
                <a href="#" class="fab fa-linkedin"></a>
            </div>
        </div>
        <div class="box">
            <img src="image/doc-9.jpg" alt="">
            <h3>John </h3>
            <span>intern doctor</span>
            <div class="share">
            <a href="#" class="fab fa-facebook-f"></a>
                <a href="#" class="fab fa-twitter"></a>
                <a href="#" class="fab fa-instagram"></a>
                <a href="#" class="fab fa-linkedin"></a>
            </div>
        </div>

    </div>

</section>

<!-- doctors section ends -->

<!-- appointmenting section starts   -->

<!-- ✳️ Registration Section Starts -->
<section class="appointment" id="register">
    <h1 class="heading"> <span>register</span> new user </h1>
    <div class="row">
        <div class="image">
            <img src="image/appointment-img.svg" alt="">
        </div>

       <form action="" method="POST" onsubmit="return validateForm()">
    <h3>Create Account</h3>
    <input type="text" id="fullname" name=
    'fullname' placeholder="Full Name" class="box" required>
    <input type="email" name="email" placeholder="Email Address" class="box" required>
    <input type="text" id="phone" name="phone" placeholder="Phone Number" class="box" required maxlength="10">
    <input type="password" id="password" name="password" placeholder="Password" class="box" required>
            <div class="strength-meter" id="strengthMeter"></div>
            <p id="strengthText" class="strength-text"></p>
    <select name="gender" class="box" required>
        <option value="">Select Gender</option>
        <option value="Male">Male</option>
        <option value="Female">Female</option>
        <option value="Other">Other</option>
    </select>

    <!-- ✅ Button Container -->
    <div style="display: flex; gap: 10px; justify-content: center;">
        <input type="submit" name="register" value="Register Now" class="btn">
        <!-- Login Button Redirect -->
        <button type="button" class="btn" onclick="window.location.href='login.php'">
            Login <span class="fas fa-sign-in-alt"></span>
        </button>
    </div>

    <?php
if (isset($_POST['register'])) {

    $fullname = $_POST['fullname'];
    $email = $_POST['email'];
    $phone = $_POST['phone'];
    $password = password_hash($_POST['password'], PASSWORD_DEFAULT);
    $gender = $_POST['gender'];

    echo "<div style='text-align:center;margin-top:15px;'>";

    // Check for duplicate email or phone
    $check = $conn->query("SELECT email, phone FROM users WHERE email='$email' OR phone='$phone' LIMIT 1");

    if ($check->num_rows > 0) {
        $row = $check->fetch_assoc();

        // Email already exists
        if ($row['email'] == $email) {
            echo "<p style='color:red;font-weight:bold;'> This email is already registered!</p>";
        }

        // Phone already exists
        if ($row['phone'] == $phone) {
            echo "<p style='color:red;font-weight:bold;'> This phone number is already registered!</p>";
        }

    } else {

        // Insert new user
        $sql = "INSERT INTO users (fullname, email, phone, password, gender)
                VALUES ('$fullname', '$email', '$phone', '$password', '$gender')";

        if ($conn->query($sql)) {
            echo "<p style='color:green;font-weight:bold;'>✔ Registration successful! You can now log in.</p>";
        } else {
            echo "<p style='color:red;font-weight:bold;'>Error: " . $conn->error . "</p>";
        }
    }

    echo "</div>";
}

?>

</form>

    </div>
</section>
<script>
function passwordStrength(password) {
    let strength = 0;

    // Criteria
    if (password.length >= 8) strength++;
    if (password.match(/[A-Z]/)) strength++;
    if (password.match(/[0-9]/)) strength++;
    if (password.match(/[^a-zA-Z0-9]/)) strength++;

    return strength;
}

const passwordInput = document.getElementById('password');
const strengthMeter = document.getElementById('strengthMeter');
const strengthText = document.getElementById('strengthText');

passwordInput.addEventListener('input', function() {
    const val = passwordInput.value;
    const strength = passwordStrength(val);

    // Reset styles
    strengthMeter.style.width = '0%';
    strengthText.textContent = '';
    strengthMeter.className = 'strength-meter'; // reset classes

    if (val.length === 0) return;

    if (strength <= 1) {
        strengthMeter.style.width = '33%';
        strengthMeter.classList.add('weak');
        strengthText.textContent = 'Weak';
    } else if (strength === 2 || strength === 3) {
        strengthMeter.style.width = '66%';
        strengthMeter.classList.add('medium');
        strengthText.textContent = 'Medium';
    } else {
        strengthMeter.style.width = '100%';
        strengthMeter.classList.add('strong');
        strengthText.textContent = 'Strong';
    }
});

function validateForm() {
    const password = passwordInput.value;
    const strength = passwordStrength(password);
    if (strength < 2) {
        alert("Please choose a stronger password (at least 8 characters, with uppercase, numbers, and a symbol).");
        return false;
    }
    return true;
}
</script>

<script>
function validateForm() {
    var name = document.getElementById("fullname").value.trim();
    var phone = document.getElementById("phone").value.trim();

    // ✅ Name: alphabets and spaces only
    var nameRegex = /^[A-Za-z ]+$/;
    if (!nameRegex.test(name)) {
        alert(" Name must contain only alphabets and spaces!");
        return false;
    }

    // ✅ Phone: exactly 10 digits only
    var phoneRegex = /^\d{10}$/;
    if (!phoneRegex.test(phone)) {
        alert(" Please enter a valid 10-digit phone number!");
        return false;
    }

    return true;
}
</script>

<!-- Registration Section Ends -->

<!-- review section ends -->

<!-- blogs section starts  -->

<section class="blogs" id="blogs">

    <h1 class="heading"> our <span>blogs</span> </h1>

    <div class="box-container">

        <div class="box">
            <div class="image">
                <img src="image/blog-1.jpg" alt="Doctor consulting a patient">
            </div>
            <div class="content">
                <div class="icon">
                    <a href="#"> <i class="fas fa-calendar"></i> 12 February, 2025 </a>
                    <a href="#"> <i class="fas fa-user-md"></i> Dr. Sneha Kapoor </a>
                </div>
                <h3>Heart Health: How to Keep Your Heart Strong</h3>
                <p>Learn daily habits and diet tips recommended by our cardiology experts to maintain a healthy heart and prevent cardiovascular diseases.</p>
                <a href="#" class="btn"> learn more <span class="fas fa-chevron-right"></span> </a>
            </div>
        </div>

        <div class="box">
            <div class="image">
                <img src="image/blog-2.jpg" alt="Medical technology innovation">
            </div>
            <div class="content">
                <div class="icon">
                    <a href="#"> <i class="fas fa-calendar"></i> 25 January, 2025 </a>
                    <a href="#"> <i class="fas fa-user-nurse"></i> Nurse Priya Sharma </a>
                </div>
                <h3>The Future of AI in Healthcare</h3>
                <p>From early disease detection to precision surgery, discover how artificial intelligence is revolutionizing modern medical practice worldwide.</p>
                <a href="#" class="btn"> learn more <span class="fas fa-chevron-right"></span> </a>
            </div>
        </div>

        <div class="box">
            <div class="image">
                <img src="image/blog-3.jpg" alt="Neurology awareness">
            </div>
            <div class="content">
                <div class="icon">
                    <a href="#"> <i class="fas fa-calendar"></i> 10 December, 2024 </a>
                    <a href="#"> <i class="fas fa-user"></i> Dr. Neeraj Sinha </a>
                </div>
                <h3>Understanding Migraine Triggers</h3>
                <p>Neurologist Dr. Neeraj discusses the most common migraine triggers and simple lifestyle adjustments to reduce frequency and pain intensity.</p>
                <a href="#" class="btn"> learn more <span class="fas fa-chevron-right"></span> </a>
            </div>
        </div>

        <div class="box">
            <div class="image">
                <img src="image/blog-4.jpg" alt="Cancer awareness month">
            </div>
            <div class="content">
                <div class="icon">
                    <a href="#"> <i class="fas fa-calendar"></i> 04 November, 2024 </a>
                    <a href="#"> <i class="fas fa-user"></i> Dr. Reema Joshi </a>
                </div>
                <h3>Top 5 Cancer Prevention Tips</h3>
                <p>Learn how balanced nutrition, exercise, and early screenings can help in reducing the risk of cancer and improving overall well-being.</p>
                <a href="#" class="btn"> learn more <span class="fas fa-chevron-right"></span> </a>
            </div>
        </div>

        <div class="box">
            <div class="image">
                <img src="image/blog-5.jpg" alt="Radiology equipment in hospital">
            </div>
            <div class="content">
                <div class="icon">
                    <a href="#"> <i class="fas fa-calendar"></i> 18 October, 2024 </a>
                    <a href="#"> <i class="fas fa-user-md"></i> Dr. Aditya Singh </a>
                </div>
                <h3>How Radiology Helps Detect Diseases Early</h3>
                <p>Modern imaging techniques like MRI and CT scans are critical in diagnosing illnesses before symptoms even appear — learn how they work.</p>
                <a href="#" class="btn"> learn more <span class="fas fa-chevron-right"></span> </a>
            </div>
        </div>

        <div class="box">
            <div class="image">
                <img src="image/blog-6.jpg" alt="Urology health awareness">
            </div>
            <div class="content">
                <div class="icon">
                    <a href="#"> <i class="fas fa-calendar"></i> 02 September, 2024 </a>
                    <a href="#"> <i class="fas fa-user-md"></i> Dr. Rohan Deshmukh </a>
                </div>
                <h3>Why You Shouldn’t Ignore Urinary Symptoms</h3>
                <p>Even mild urinary issues can indicate serious problems. Understand when to see a urologist and what preventive steps you can take early.</p>
                <a href="#" class="btn"> learn more <span class="fas fa-chevron-right"></span> </a>
            </div>
        </div>

    </div>

</section>


<!-- blogs section ends -->

<!-- footer section starts  -->

<section class="footer">

    <div class="box-container">

        <div class="box">
            <h3>quick links</h3>
            <a href="#home"> <i class="fas fa-chevron-right"></i> home </a>
            <a href="#about"> <i class="fas fa-chevron-right"></i> about </a>
            <a href="#services"> <i class="fas fa-chevron-right"></i> services </a>
            <a href="#doctors"> <i class="fas fa-chevron-right"></i> doctors </a>
            <a href="#appointment"> <i class="fas fa-chevron-right"></i> appointment </a>
            <a href="#review"> <i class="fas fa-chevron-right"></i> review </a>
            <a href="#blogs"> <i class="fas fa-chevron-right"></i> blogs </a>
            <a href="visual.html"> <i class="fas fa-chevron-right"></i> DATA VISUALLY </a>
        </div>

        <div class="box">
            <h3>our services</h3>
            <a href="#"> <i class="fas fa-chevron-right"></i> dental care </a>
            <a href="#"> <i class="fas fa-chevron-right"></i> message therapy </a>
            <a href="#"> <i class="fas fa-chevron-right"></i> cardioloty </a>
            <a href="#"> <i class="fas fa-chevron-right"></i> diagnosis </a>
            <a href="#"> <i class="fas fa-chevron-right"></i> ambulance service </a>
        </div>

        <div class="box">
            <h3>appointment info</h3>
            <a href="#"> <i class="fas fa-phone"></i> +8801688238801 </a>
            <a href="#"> <i class="fas fa-phone"></i> +8801782546978 </a>
            <a href="#"> <i class="fas fa-envelope"></i> wincoder9@gmail.com </a>
            <a href="#"> <i class="fas fa-envelope"></i> sujoncse26@gmail.com </a>
            <a href="#"> <i class="fas fa-map-marker-alt"></i> sylhet, bangladesh </a>
        </div>


        <div class="box">
            <h3>follow us</h3>
            <a href="#"> <i class="fab fa-faceappointment-f"></i> faceappointment </a>
            <a href="https://x.com/MaxHealthcare?ref_src=twsrc%5Egoogle%7Ctwcamp%5Eserp%7Ctwgr%5Eauthor"> <i class="fab fa-twitter"></i> twitter </a>
             <a href="https://www.facebook.com/MaxHospitalsIndia/" class="fab fa-facebook-f">FaceBook</a>
            <a href="#"> <i class="fab fa-instagram"></i> instagram </a>
            <a href="#"> <i class="fab fa-linkedin"></i> linkedin </a>
            <a href="#"> <i class="fab fa-pinterest"></i> pinterest </a>
        </div>

   
</section>

<!-- footer section ends -->


<!-- js file link  -->
<script src="js/script.js"></script>

</body>
</html>

