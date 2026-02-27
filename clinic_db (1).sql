-- phpMyAdmin SQL Dump
-- version 4.8.3
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: May 28, 2020 at 12:43 PM
-- Server version: 5.6.47-cll-lve
-- PHP Version: 7.2.7

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
SET AUTOCOMMIT = 0;
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `clinic_db`
--

-- --------------------------------------------------------

--
-- Table structure for table `admin`
--

CREATE TABLE `admin` (
  `id` int(11) NOT NULL,
  `username` varchar(500) NOT NULL,
  `loginid` varchar(30) NOT NULL,
  `password` varchar(100) NOT NULL,
  `fname` varchar(50) NOT NULL,
  `lname` varchar(500) NOT NULL,
  `gender` varchar(500) NOT NULL,
  `dob` text NOT NULL,
  `mobileno` text NOT NULL,
  `addr` varchar(500) NOT NULL,
  `notes` varchar(200) NOT NULL,
  `image` varchar(2000) NOT NULL,
  `created_on` date NOT NULL,
  `updated_on` date NOT NULL,
  `role_id` int(11) NOT NULL,
  `last_login` date NOT NULL,
  `delete_status` int(11) NOT NULL DEFAULT '0'
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `admin`
--

INSERT INTO `admin` (`id`, `username`, `loginid`, `password`, `fname`, `lname`, `gender`, `dob`, `mobileno`, `addr`, `notes`, `image`, `created_on`, `updated_on`, `role_id`, `last_login`, `delete_status`) VALUES
(1, 'admin', 'admin@gmail.com', 'aa7f019c326413d5b8bcad4314228bcd33ef557f5d81c7cc977f7728156f4357', 'admin', 'admin', 'Male', '2018-11-26', '9423979339', '<p>Maharashtra, India</p>\r\n', '<p>admin panel</p>\r\n', 'profile.jpg', '2018-04-30', '2019-10-15', 1, '0000-00-00', 0);

-- --------------------------------------------------------

--
-- Table structure for table `appointment`
--

CREATE TABLE `appointment` (
  `appointmentid` int(10) NOT NULL,
  `appointmenttype` varchar(25) NOT NULL,
  `patientid` int(10) NOT NULL,
  `roomid` int(10) NOT NULL,
  `departmentid` int(10) NOT NULL,
  `appointmentdate` date NOT NULL,
  `appointmenttime` time NOT NULL,
  `doctorid` int(10) NOT NULL,
  `status` varchar(10) NOT NULL,
  `app_reason` text NOT NULL,
  `delete_status` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `appointment`
--

INSERT INTO `appointment` (`appointmentid`, `appointmenttype`, `patientid`, `roomid`, `departmentid`, `appointmentdate`, `appointmenttime`, `doctorid`, `status`, `app_reason`, `delete_status`) VALUES
(1,  'Consultation', 1,  101, 1, '2025-04-01', '09:00:00', 1,  'Approved', 'General checkup', 0),
(2,  'Follow-up',     2,  102, 1, '2025-04-01', '09:30:00', 2,  'Active',   'Medication review', 0),
(3,  'Consultation', 3,  103, 2, '2025-04-02', '10:00:00', 3,  'Waiting',  'New symptoms', 0),
(4,  'Follow-up',     4,  104, 2, '2025-04-02', '10:30:00', 4,  'Inactive', 'Routine follow-up', 0),
(5,  'Consultation', 5,  105, 3, '2025-04-03', '11:00:00', 5,  'Approved', 'Initial consult', 0),
(6,  'Follow-up',     6,  106, 3, '2025-04-03', '11:30:00', 6,  'Active',   'Test results discussion', 0),
(7,  'Consultation', 7,  107, 4, '2025-04-04', '12:00:00', 7,  'Waiting',  'Severe pain', 0),
(8,  'Follow-up',     8,  108, 4, '2025-04-04', '12:30:00', 8,  'Approved', 'Chemotherapy follow-up', 0),
(9,  'Consultation', 9,  109, 5, '2025-04-05', '13:00:00', 9,  'Active',   'Image review', 0),
(10, 'Follow-up',    10, 110, 5, '2025-04-05', '13:30:00',10,  'Waiting',  'Scan follow-up', 0),
(11, 'Consultation', 11, 101, 6, '2025-04-06', '09:15:00',11,  'Approved', 'Urinary symptoms', 0),
(12, 'Follow-up',    12, 102, 6, '2025-04-06', '09:45:00',12,  'Active',   'Post-op check', 0),
(13, 'Consultation', 13, 103, 1, '2025-04-07', '10:15:00', 1,  'Waiting',  'Chest pain', 0),
(14, 'Follow-up',    14, 104, 1, '2025-04-07', '10:45:00', 2,  'Inactive', 'Medication adjustment', 0),
(15, 'Consultation', 15, 105, 2, '2025-04-08', '11:15:00', 3,  'Approved', 'Headache evaluation', 0),
(16, 'Follow-up',    16, 106, 2, '2025-04-08', '11:45:00', 4,  'Active',   'Therapy progress', 0),
(17, 'Consultation', 17, 107, 3, '2025-04-09', '12:15:00', 5,  'Waiting',  'Lump assessment', 0),
(18, 'Follow-up',    18, 108, 3, '2025-04-09', '12:45:00', 6,  'Approved', 'Treatment side-effects', 0),
(19, 'Consultation', 19, 109, 4, '2025-04-10', '13:15:00', 7,  'Active',   'Neurological exam', 0),
(20, 'Follow-up',    20, 110, 4, '2025-04-10', '13:45:00', 8,  'Waiting',  'Oncology review', 0),
(21, 'Consultation', 21, 101, 5, '2025-04-11', '09:05:00', 9,  'Approved', 'X-ray consult', 0),
(22, 'Follow-up',    22, 102, 5, '2025-04-11', '09:35:00',10,  'Active',   'Radiology follow-up', 0),
(23, 'Consultation', 23, 103, 6, '2025-04-12', '10:05:00',11,  'Waiting',  'Kidney pain', 0),
(24, 'Follow-up',    24, 104, 6, '2025-04-12', '10:35:00',12,  'Inactive', 'Post-treatment check', 0),
(25, 'Consultation', 25, 105, 1, '2025-04-13', '11:05:00', 1,  'Approved', 'ECG review', 0),
(26, 'Follow-up',    26, 106, 1, '2025-04-13', '11:35:00', 2,  'Active',   'Blood pressure follow-up', 0),
(27, 'Consultation', 27, 107, 2, '2025-04-14', '12:05:00', 3,  'Waiting',  'Seizure evaluation', 0),
(28, 'Follow-up',    28, 108, 2, '2025-04-14', '12:35:00', 4,  'Approved', 'Medication compliance', 0),
(29, 'Consultation', 29, 109, 3, '2025-04-15', '13:05:00', 5,  'Active',   'Breast lump review', 0),
(30, 'Follow-up',    30, 110, 3, '2025-04-15', '13:35:00', 6,  'Waiting',  'Chemo scheduling', 0),
(31, 'Consultation', 31, 101, 4, '2025-04-16', '09:10:00', 7,  'Approved', 'Stroke follow-up', 0),
(32, 'Follow-up',    32, 102, 4, '2025-04-16', '09:40:00', 8,  'Active',   'Radiation side-effects', 0),
(33, 'Consultation', 33, 103, 5, '2025-04-17', '10:10:00', 9,  'Waiting',  'Image interpretation', 0),
(34, 'Follow-up',    34, 104, 5, '2025-04-17', '10:40:00',10,  'Inactive', 'Follow-up imaging', 0),
(35, 'Consultation', 35, 105, 6, '2025-04-18', '11:10:00',11,  'Approved', 'Urinary infection', 0),
(36, 'Follow-up',    36, 106, 6, '2025-04-18', '11:40:00',12,  'Active',   'Post procedure review', 0),
(37, 'Consultation', 37, 107, 1, '2025-04-19', '12:10:00', 1,  'Waiting',  'Palpitations', 0),
(38, 'Follow-up',    38, 108, 1, '2025-04-19', '12:40:00', 2,  'Approved', 'Device check', 0),
(39, 'Consultation', 39, 109, 2, '2025-04-20', '13:10:00', 3,  'Active',   'Dizziness', 0),
(40, 'Follow-up',    40, 110, 2, '2025-04-20', '13:40:00', 4,  'Waiting',  'Neuro-therapy', 0),
(41, 'Consultation', 41, 101, 3, '2025-04-21', '09:20:00', 5,  'Approved', 'Oncology consult', 0),
(42, 'Follow-up',    42, 102, 3, '2025-04-21', '09:50:00', 6,  'Active',   'Tumor marker review', 0),
(43, 'Consultation', 43, 103, 4, '2025-04-22', '10:20:00', 7,  'Waiting',  'Neuro-imaging', 0),
(44, 'Follow-up',    44, 104, 4, '2025-04-22', '10:50:00', 8,  'Inactive', 'Therapy assessment', 0),
(45, 'Consultation', 45, 105, 5, '2025-04-23', '11:20:00', 9,  'Approved', 'X-ray consult', 0),
(46, 'Follow-up',    46, 106, 5, '2025-04-23', '11:50:00',10,  'Active',   'Radiology feedback', 0),
(47, 'Consultation', 47, 107, 6, '2025-04-24', '12:20:00',11,  'Waiting',  'Urology consult', 0),
(48, 'Follow-up',    48, 108, 6, '2025-04-24', '12:50:00',12,  'Approved', 'Post-op imaging', 0),
(49, 'Consultation', 49, 109, 1, '2025-04-25', '13:20:00', 1,  'Active',   'Arrhythmia review', 0),
(50, 'Follow-up',    50, 110, 1, '2025-04-25', '13:50:00', 2,  'Waiting',  'Chronic care follow-up', 0);

-- --------------------------------------------------------

--
-- Table structure for table `billing`
--

CREATE TABLE `billing` (
  `billingid` int(10) NOT NULL,
  `patientid` int(10) NOT NULL,
  `appointmentid` int(10) NOT NULL,
  `billingdate` date NOT NULL,
  `billingtime` time NOT NULL,
  `discount` float(10,2) NOT NULL,
  `taxamount` float(10,2) NOT NULL,
  `discountreason` text NOT NULL,
  `discharge_time` time NOT NULL,
  `discharge_date` date NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

INSERT INTO billing
(billingid, patientid, appointmentid, billingdate, billingtime, discount, taxamount, discountreason, discharge_time, discharge_date)
VALUES
(1,  1,  1,  '2025-04-01','09:00:00',  0.00, 120.00, '', '11:00:00', '2025-04-01'),
(2,  2,  2,  '2025-04-01','09:30:00', 50.00, 115.00, '', '11:30:00', '2025-04-01'),
(3,  3,  3,  '2025-04-02','10:00:00',  0.00, 130.00, '', '12:00:00', '2025-04-02'),
(4,  4,  4,  '2025-04-02','10:30:00', 25.00, 110.00, '', '12:30:00', '2025-04-02'),
(5,  5,  5,  '2025-04-03','11:00:00',  0.00, 145.00, '', '13:00:00', '2025-04-03'),
(6,  6,  6,  '2025-04-03','11:30:00',  0.00, 140.00, '', '13:30:00', '2025-04-03'),
(7,  7,  7,  '2025-04-04','12:00:00', 30.00, 150.00, '', '14:00:00', '2025-04-04'),
(8,  8,  8,  '2025-04-04','12:30:00',  0.00, 125.00, '', '14:30:00', '2025-04-04'),
(9,  9,  9,  '2025-04-05','13:00:00',  0.00, 160.00, '', '15:00:00', '2025-04-05'),
(10, 10, 10, '2025-04-05','13:30:00', 20.00, 150.00, '', '15:30:00', '2025-04-05'),
(11, 11, 11, '2025-04-06','09:15:00',  0.00, 110.00, '', '11:15:00', '2025-04-06'),
(12, 12, 12, '2025-04-06','09:45:00',  0.00, 105.00, '', '11:45:00', '2025-04-06'),
(13, 13, 13, '2025-04-07','10:15:00', 10.00, 115.00, '', '12:15:00', '2025-04-07'),
(14, 14, 14, '2025-04-07','10:45:00',  0.00, 112.00, '', '12:45:00', '2025-04-07'),
(15, 15, 15, '2025-04-08','11:15:00',  0.00, 138.00, '', '13:15:00', '2025-04-08'),
(16, 16, 16, '2025-04-08','11:45:00', 40.00, 132.00, '', '13:45:00', '2025-04-08'),
(17, 17, 17, '2025-04-09','12:15:00',  0.00, 155.00, '', '14:15:00', '2025-04-09'),
(18, 18, 18, '2025-04-09','12:45:00',  0.00, 148.00, '', '14:45:00', '2025-04-09'),
(19, 19, 19, '2025-04-10','13:15:00', 25.00, 170.00, '', '15:15:00', '2025-04-10'),
(20, 20, 20, '2025-04-10','13:45:00',  0.00, 160.00, '', '15:45:00', '2025-04-10'),
(21, 21, 21, '2025-04-11','09:05:00',  0.00, 108.00, '', '11:05:00', '2025-04-11'),
(22, 22, 22, '2025-04-11','09:35:00',  0.00, 107.00, '', '11:35:00', '2025-04-11'),
(23, 23, 23, '2025-04-12','10:05:00', 15.00, 118.00, '', '12:05:00', '2025-04-12'),
(24, 24, 24, '2025-04-12','10:35:00',  0.00, 116.00, '', '12:35:00', '2025-04-12'),
(25, 25, 25, '2025-04-13','11:05:00',  0.00, 135.00, '', '13:05:00', '2025-04-13'),
(26, 26, 26, '2025-04-13','11:35:00',  0.00, 130.00, '', '13:35:00', '2025-04-13'),
(27, 27, 27, '2025-04-14','12:05:00', 35.00, 142.00, '', '14:05:00', '2025-04-14'),
(28, 28, 28, '2025-04-14','12:35:00',  0.00, 128.00, '', '14:35:00', '2025-04-14'),
(29, 29, 29, '2025-04-15','13:05:00', 12.00, 165.00, '', '15:05:00', '2025-04-15'),
(30, 30, 30, '2025-04-15','13:35:00',  0.00, 158.00, '', '15:35:00', '2025-04-15'),
(31, 31, 31, '2025-04-16','09:10:00',  0.00, 111.00, '', '11:10:00', '2025-04-16'),
(32, 32, 32, '2025-04-16','09:40:00',  0.00, 109.00, '', '11:40:00', '2025-04-16'),
(33, 33, 33, '2025-04-17','10:10:00',  0.00, 119.00, '', '12:10:00', '2025-04-17'),
(34, 34, 34, '2025-04-17','10:40:00', 20.00, 115.00, '', '12:40:00', '2025-04-17'),
(35, 35, 35, '2025-04-18','11:10:00',  0.00, 136.00, '', '13:10:00', '2025-04-18'),
(36, 36, 36, '2025-04-18','11:40:00',  0.00, 131.00, '', '13:40:00', '2025-04-18'),
(37, 37, 37, '2025-04-19','12:10:00',  0.00, 147.00, '', '14:10:00', '2025-04-19'),
(38, 38, 38, '2025-04-19','12:40:00', 10.00, 129.00, '', '14:40:00', '2025-04-19'),
(39, 39, 39, '2025-04-20','13:10:00',  0.00, 162.00, '', '15:10:00', '2025-04-20'),
(40, 40, 40, '2025-04-20','13:40:00',  0.00, 159.00, '', '15:40:00', '2025-04-20'),
(41, 41, 41, '2025-04-21','09:20:00',  0.00, 113.00, '', '11:20:00', '2025-04-21'),
(42, 42, 42, '2025-04-21','09:50:00',  0.00, 110.00, '', '11:50:00', '2025-04-21'),
(43, 43, 43, '2025-04-22','10:20:00', 18.00, 120.00, '', '12:20:00', '2025-04-22'),
(44, 44, 44, '2025-04-22','10:50:00',  0.00, 117.00, '', '12:50:00', '2025-04-22'),
(45, 45, 45, '2025-04-23','11:20:00',  0.00, 137.00, '', '13:20:00', '2025-04-23'),
(46, 46, 46, '2025-04-23','11:50:00',  0.00, 134.00, '', '13:50:00', '2025-04-23'),
(47, 47, 47, '2025-04-24','12:20:00',  0.00, 149.00, '', '14:20:00', '2025-04-24'),
(48, 48, 48, '2025-04-24','12:50:00', 25.00, 130.00, '', '14:50:00', '2025-04-24'),
(49, 49, 49, '2025-04-25','13:20:00',  0.00, 168.00, '', '15:20:00', '2025-04-25'),
(50, 50, 50, '2025-04-25','13:50:00',  0.00, 165.00, '', '15:50:00', '2025-04-25');

-- --------------------------------------------------------

--
-- Table structure for table `billing_records`
--

CREATE TABLE `billing_records` (
  `billingservice_id` int(10) NOT NULL,
  `billingid` int(10) NOT NULL,
  `bill_type_id` int(10) NOT NULL COMMENT 'id of service charge or treatment charge',
  `bill_type` varchar(250) NOT NULL,
  `bill_amount` float(10,2) NOT NULL,
  `bill_date` date NOT NULL,
  `status` varchar(10) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

INSERT INTO billing_records 
(billingservice_id, billingid, bill_type_id, bill_type, bill_amount, bill_date, status)
VALUES
-- Billing ID 1–5
(1, 1, 1, 'Consultation Fee', 500.00, '2025-04-01', 'Paid'),
(2, 1, 2, 'ECG Test', 350.00, '2025-04-01', 'Completed'),
(3, 2, 1, 'Follow-up Consultation', 400.00, '2025-04-01', 'Paid'),
(4, 2, 2, 'Blood Test', 250.00, '2025-04-01', 'Pending'),
(5, 3, 1, 'Neurology Consultation', 700.00, '2025-04-02', 'Paid'),
(6, 3, 2, 'MRI Scan', 1200.00, '2025-04-02', 'Completed'),
(7, 4, 1, 'Critical Care Service', 900.00, '2025-04-02', 'Paid'),
(8, 4, 2, 'Ventilator Support', 500.00, '2025-04-02', 'Pending'),
(9, 5, 1, 'Oncology Consultation', 1000.00, '2025-04-03', 'Paid'),
(10, 5, 2, 'Chemotherapy Session', 2500.00, '2025-04-03', 'Completed'),

-- Billing ID 6–10
(11, 6, 1, 'Oncology Review', 800.00, '2025-04-03', 'Paid'),
(12, 6, 2, 'Lab Analysis', 400.00, '2025-04-03', 'Pending'),
(13, 7, 1, 'Neurological Evaluation', 700.00, '2025-04-04', 'Paid'),
(14, 7, 2, 'CT Brain Scan', 900.00, '2025-04-04', 'Completed'),
(15, 8, 1, 'Oncology Follow-up', 950.00, '2025-04-04', 'Paid'),
(16, 8, 2, 'Radiation Therapy', 2200.00, '2025-04-04', 'Completed'),
(17, 9, 1, 'Radiology Consultation', 600.00, '2025-04-05', 'Paid'),
(18, 9, 2, 'CT Abdomen Scan', 1000.00, '2025-04-05', 'Completed'),
(19, 10, 1, 'Radiology Follow-up', 550.00, '2025-04-05', 'Pending'),
(20, 10, 2, 'Ultrasound', 700.00, '2025-04-05', 'Paid'),

-- Billing ID 11–15
(21, 11, 1, 'Urology Consultation', 650.00, '2025-04-06', 'Paid'),
(22, 11, 2, 'Urine Culture Test', 300.00, '2025-04-06', 'Completed'),
(23, 12, 1, 'Urology Follow-up', 500.00, '2025-04-06', 'Pending'),
(24, 12, 2, 'Post-Op Ultrasound', 450.00, '2025-04-06', 'Completed'),
(25, 13, 1, 'Cardiology Consultation', 750.00, '2025-04-07', 'Paid'),
(26, 13, 2, 'Echocardiogram', 850.00, '2025-04-07', 'Completed'),
(27, 14, 1, 'Cardiology Follow-up', 400.00, '2025-04-07', 'Paid'),
(28, 14, 2, 'Blood Pressure Test', 200.00, '2025-04-07', 'Completed'),
(29, 15, 1, 'Neurology Consultation', 850.00, '2025-04-08', 'Paid'),
(30, 15, 2, 'EEG Test', 600.00, '2025-04-08', 'Pending'),

-- Billing ID 16–20
(31, 16, 1, 'Neurology Follow-up', 550.00, '2025-04-08', 'Paid'),
(32, 16, 2, 'MRI Follow-up', 1300.00, '2025-04-08', 'Completed'),
(33, 17, 1, 'Oncology Screening', 1000.00, '2025-04-09', 'Paid'),
(34, 17, 2, 'CT Chest', 1500.00, '2025-04-09', 'Completed'),
(35, 18, 1, 'Oncology Treatment', 1250.00, '2025-04-09', 'Pending'),
(36, 18, 2, 'Lab Marker Test', 450.00, '2025-04-09', 'Paid'),
(37, 19, 1, 'Neuro Consultation', 800.00, '2025-04-10', 'Paid'),
(38, 19, 2, 'MRI Brain', 1450.00, '2025-04-10', 'Completed'),
(39, 20, 1, 'Oncology Review', 950.00, '2025-04-10', 'Paid'),
(40, 20, 2, 'Radiation Therapy', 2200.00, '2025-04-10', 'Completed'),

-- Billing ID 21–25
(41, 21, 1, 'Radiology Consultation', 600.00, '2025-04-11', 'Paid'),
(42, 21, 2, 'CT Chest', 1100.00, '2025-04-11', 'Completed'),
(43, 22, 1, 'Radiology Follow-up', 500.00, '2025-04-11', 'Pending'),
(44, 22, 2, 'X-Ray Analysis', 300.00, '2025-04-11', 'Completed'),
(45, 23, 1, 'Urology Screening', 800.00, '2025-04-12', 'Paid'),
(46, 23, 2, 'Ultrasound Scan', 400.00, '2025-04-12', 'Completed'),
(47, 24, 1, 'Urology Follow-up', 600.00, '2025-04-12', 'Paid'),
(48, 24, 2, 'Urine Analysis', 250.00, '2025-04-12', 'Pending'),
(49, 25, 1, 'Cardiology Consultation', 900.00, '2025-04-13', 'Paid'),
(50, 25, 2, 'Stress Test', 600.00, '2025-04-13', 'Completed'),

-- Billing ID 26–30
(51, 26, 1, 'Cardiology Follow-up', 500.00, '2025-04-13', 'Paid'),
(52, 26, 2, 'Blood Test', 300.00, '2025-04-13', 'Completed'),
(53, 27, 1, 'Neurology Consultation', 700.00, '2025-04-14', 'Paid'),
(54, 27, 2, 'EEG Scan', 950.00, '2025-04-14', 'Completed'),
(55, 28, 1, 'Neurology Follow-up', 550.00, '2025-04-14', 'Pending'),
(56, 28, 2, 'MRI Follow-up', 1200.00, '2025-04-14', 'Paid'),
(57, 29, 1, 'Oncology Consultation', 900.00, '2025-04-15', 'Paid'),
(58, 29, 2, 'CT Abdomen', 1350.00, '2025-04-15', 'Completed'),
(59, 30, 1, 'Oncology Follow-up', 700.00, '2025-04-15', 'Paid'),
(60, 30, 2, 'PET Scan', 2500.00, '2025-04-15', 'Completed'),

-- Billing ID 31–35
(61, 31, 1, 'Neurology Consultation', 850.00, '2025-04-16', 'Paid'),
(62, 31, 2, 'CT Scan', 950.00, '2025-04-16', 'Completed'),
(63, 32, 1, 'Oncology Review', 950.00, '2025-04-16', 'Paid'),
(64, 32, 2, 'Radiation Session', 2300.00, '2025-04-16', 'Completed'),
(65, 33, 1, 'Radiology Consultation', 600.00, '2025-04-17', 'Pending'),
(66, 33, 2, 'Ultrasound', 500.00, '2025-04-17', 'Completed'),
(67, 34, 1, 'Radiology Follow-up', 550.00, '2025-04-17', 'Paid'),
(68, 34, 2, 'MRI Abdomen', 1600.00, '2025-04-17', 'Completed'),
(69, 35, 1, 'Urology Consultation', 700.00, '2025-04-18', 'Paid'),
(70, 35, 2, 'Urine Test', 300.00, '2025-04-18', 'Pending'),

-- Billing ID 36–40
(71, 36, 1, 'Urology Follow-up', 500.00, '2025-04-18', 'Paid'),
(72, 36, 2, 'Ultrasound Scan', 400.00, '2025-04-18', 'Completed'),
(73, 37, 1, 'Cardiology Consultation', 800.00, '2025-04-19', 'Paid'),
(74, 37, 2, 'Echocardiogram', 1000.00, '2025-04-19', 'Completed'),
(75, 38, 1, 'Cardiology Device Check', 600.00, '2025-04-19', 'Pending'),
(76, 38, 2, 'Pacemaker Review', 850.00, '2025-04-19', 'Completed'),
(77, 39, 1, 'Neurology Consultation', 750.00, '2025-04-20', 'Paid'),
(78, 39, 2, 'EEG Test', 600.00, '2025-04-20', 'Completed'),
(79, 40, 1, 'Neurology Therapy', 650.00, '2025-04-20', 'Paid'),
(80, 40, 2, 'Physical Therapy Session', 400.00, '2025-04-20', 'Completed'),

-- Billing ID 41–45
(81, 41, 1, 'Oncology Consultation', 950.00, '2025-04-21', 'Paid'),
(82, 41, 2, 'Radiation Session', 2300.00, '2025-04-21', 'Completed'),
(83, 42, 1, 'Oncology Follow-up', 800.00, '2025-04-21', 'Paid'),
(84, 42, 2, 'Lab Analysis', 400.00, '2025-04-21', 'Pending'),
(85, 43, 1, 'Radiology Consultation', 600.00, '2025-04-22', 'Paid'),
(86, 43, 2, 'MRI Spine', 1200.00, '2025-04-22', 'Completed'),
(87, 44, 1, 'Neurology Review', 700.00, '2025-04-22', 'Paid'),
(88, 44, 2, 'CT Head', 950.00, '2025-04-22', 'Completed'),
(89, 45, 1, 'Radiology Consultation', 600.00, '2025-04-23', 'Pending'),
(90, 45, 2, 'Ultrasound', 400.00, '2025-04-23', 'Completed'),

-- Billing ID 46–50
(91, 46, 1, 'Radiology Review', 550.00, '2025-04-23', 'Paid'),
(92, 46, 2, 'MRI Scan', 1400.00, '2025-04-23', 'Completed'),
(93, 47, 1, 'Urology Consultation', 700.00, '2025-04-24', 'Paid'),
(94, 47, 2, 'Urine Culture', 300.00, '2025-04-24', 'Completed'),
(95, 48, 1, 'Urology Follow-up', 500.00, '2025-04-24', 'Pending'),
(96, 48, 2, 'Ultrasound Follow-up', 400.00, '2025-04-24', 'Completed'),
(97, 49, 1, 'Cardiology Consultation', 800.00, '2025-04-25', 'Paid'),
(98, 49, 2, 'ECG', 350.00, '2025-04-25', 'Completed'),
(99, 50, 1, 'Cardiology Follow-up', 600.00, '2025-04-25', 'Paid'),
(100,50, 2, 'Stress Test', 700.00, '2025-04-25', 'Completed');

-- --------------------------------------------------------

--
-- Table structure for table `department`
--

CREATE TABLE `department` (
  `departmentid` int(10) NOT NULL,
  `departmentname` varchar(100) NOT NULL,
  `description` text NOT NULL,
  `status` varchar(10) NOT NULL,
  `delete_status` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `department`
--

INSERT INTO department (departmentid, departmentname, description, status, delete_status)
VALUES
(1, 'Cardiology Department', 'Focuses on heart conditions', 'Active', 0),
(2, 'ICU Department', 'ICU department for people with serious illness', 'Active', 0),
(3, 'Neurology Department', 'Neurology department for treating diseases of nervous system', 'Active', 0),
(4, 'Oncology Department', 'Specializes in cancer treatment', 'Active', 0),
(5, 'Radiology Department', 'Uses medical imaging like X-rays, CT scans, and MRIs', 'Active', 0),
(6, 'Urology Department', 'Specializes in diagnosing and treating conditions of the urinary tract and the male reproductive system', 'Active', 0);

-- --------------------------------------------------------

--
-- Table structure for table `doctor`
--

CREATE TABLE `doctor` (
  `doctorid` int(10) NOT NULL,
  `doctorname` varchar(50) NOT NULL,
  `mobileno` varchar(15) NOT NULL,
  `departmentid` int(10) NOT NULL,
  `loginid` varchar(25) NOT NULL,
  `password` text NOT NULL,
  `status` varchar(10) NOT NULL,
  `education` varchar(25) NOT NULL,
  `experience` float(11,1) NOT NULL,
  `consultancy_charge` float(10,2) NOT NULL,
  `delete_status` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `doctor`
--
INSERT INTO `doctor` (`doctorid`, `doctorname`, `mobileno`, `departmentid`, `loginid`, `password`, `status`, `education`, `experience`, `consultancy_charge`, `delete_status`) VALUES
-- Cardiology Department (id = 1)
(1, 'Dr. Arjun Mehta', '9876543210', 1, 'arjun@gmail.com', '0390024610415f44c9d5ca4a01dd96bb09fc95e6450bfd740a9a4cf4abcc8130', 'Active', 'MD Cardiology', 8.5, 1200.00, 0),
(2, 'Dr. Sneha Kapoor', '9123456780', 1, 'sneha@gmail.com', '0390024610415f44c9d5ca4a01dd96bb09fc95e6450bfd740a9a4cf4abcc8130', 'Active', 'DM Cardiology', 6.0, 1100.00, 0),

-- ICU Department (id = 2)
(3, 'Dr. Rajesh Kumar', '9812312312', 2, 'rajesh@gmail.com', '0390024610415f44c9d5ca4a01dd96bb09fc95e6450bfd740a9a4cf4abcc8130', 'Active', 'MBBS, MD Critical Care', 10.0, 900.00, 0),
(4, 'Dr. Priya Sharma', '9898989898', 2, 'priya@gmail.com', '0390024610415f44c9d5ca4a01dd96bb09fc95e6450bfd740a9a4cf4abcc8130', 'Active', 'MD Anesthesiology', 7.5, 950.00, 0),

-- Neurology Department (id = 3)
(5, 'Dr. Neeraj Sinha', '9822212345', 3, 'neeraj@gmail.com', '0390024610415f44c9d5ca4a01dd96bb09fc95e6450bfd740a9a4cf4abcc8130', 'Active', 'DM Neurology', 9.0, 1300.00, 0),
(6, 'Dr. Kavita Rao', '9988776655', 3, 'kavita@gmail.com', '0390024610415f44c9d5ca4a01dd96bb09fc95e6450bfd740a9a4cf4abcc8130', 'Active', 'MD Neurology', 5.5, 1000.00, 0),

-- Oncology Department (id = 4)
(7, 'Dr. Manish Patel', '9900011223', 4, 'manish@gmail.com', '0390024610415f44c9d5ca4a01dd96bb09fc95e6450bfd740a9a4cf4abcc8130', 'Active', 'DM Oncology', 11.0, 1500.00, 0),
(8, 'Dr. Reema Joshi', '9988007766', 4, 'reema@gmail.com', '0390024610415f44c9d5ca4a01dd96bb09fc95e6450bfd740a9a4cf4abcc8130', 'Active', 'MD Oncology', 7.8, 1400.00, 0),

-- Radiology Department (id = 5)
(9, 'Dr. Aditya Singh', '9876001122', 5, 'aditya@gmai.com', '0390024610415f44c9d5ca4a01dd96bb09fc95e6450bfd740a9a4cf4abcc8130', 'Active', 'MD Radiology', 8.0, 800.00, 0),
(10, 'Dr. Meena Verma', '9899007788', 5, 'meena@gmai.com', '0390024610415f44c9d5ca4a01dd96bb09fc95e6450bfd740a9a4cf4abcc8130', 'Active', 'DM Radiology', 6.5, 750.00, 0),

-- Urology Department (id = 6)
(11, 'Dr. Rohan Deshmukh', '9865432109', 6, 'rohan@gmai.com', '0390024610415f44c9d5ca4a01dd96bb09fc95e6450bfd740a9a4cf4abcc8130', 'Active', 'MCh Urology', 9.2, 1250.00, 0),
(12, 'Dr. Anjali Iyer', '9845012345', 6, 'anjali@gmai.com', '0390024610415f44c9d5ca4a01dd96bb09fc95e6450bfd740a9a4cf4abcc8130', 'Active', 'MS Urology', 5.7, 1150.00, 0);


-- --------------------------------------------------------

--
-- Table structure for table `doctor_timings`
--

CREATE TABLE `doctor_timings` (
  `doctor_timings_id` int(10) NOT NULL,
  `doctorid` int(10) NOT NULL,
  `start_time` time NOT NULL,
  `end_time` time NOT NULL,
  `available_day` varchar(15) NOT NULL,
  `status` varchar(10) NOT NULL,
  `delete_status` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `doctor_timings`
--

INSERT INTO `doctor_timings` (`doctor_timings_id`, `doctorid`, `start_time`, `end_time`, `available_day`, `status`, `delete_status`)
VALUES
-- Doctor 1: Cardiology Department
(1,  1, '09:00:00', '13:00:00', 'Monday',    'Active', 0),
(2,  1, '09:00:00', '13:00:00', 'Tuesday',   'Active', 0),
(3,  1, '09:00:00', '13:00:00', 'Wednesday', 'Active', 0),
(4,  1, '10:00:00', '14:00:00', 'Thursday',  'Active', 0),
(5,  1, '10:00:00', '14:00:00', 'Friday',    'Active', 0),

-- Doctor 2: Cardiology Department
(6,  2, '14:00:00', '18:00:00', 'Monday',    'Active', 0),
(7,  2, '14:00:00', '18:00:00', 'Tuesday',   'Active', 0),
(8,  2, '14:00:00', '18:00:00', 'Wednesday', 'Active', 0),
(9,  2, '15:00:00', '19:00:00', 'Thursday',  'Active', 0),
(10, 2, '15:00:00', '19:00:00', 'Friday',    'Active', 0),

-- Doctor 3: ICU Department
(11, 3, '08:00:00', '12:00:00', 'Monday',    'Active', 0),
(12, 3, '08:00:00', '12:00:00', 'Tuesday',   'Active', 0),
(13, 3, '08:00:00', '12:00:00', 'Wednesday', 'Active', 0),
(14, 3, '09:00:00', '13:00:00', 'Thursday',  'Active', 0),
(15, 3, '09:00:00', '13:00:00', 'Friday',    'Active', 0),

-- Doctor 4: ICU Department
(16, 4, '13:00:00', '17:00:00', 'Monday',    'Active', 0),
(17, 4, '13:00:00', '17:00:00', 'Tuesday',   'Active', 0),
(18, 4, '13:00:00', '17:00:00', 'Wednesday', 'Active', 0),
(19, 4, '14:00:00', '18:00:00', 'Thursday',  'Active', 0),
(20, 4, '14:00:00', '18:00:00', 'Friday',    'Active', 0),

-- Doctor 5: Neurology Department
(21, 5, '09:30:00', '13:30:00', 'Monday',    'Active', 0),
(22, 5, '09:30:00', '13:30:00', 'Tuesday',   'Active', 0),
(23, 5, '09:30:00', '13:30:00', 'Wednesday', 'Active', 0),
(24, 5, '10:00:00', '14:00:00', 'Thursday',  'Active', 0),
(25, 5, '10:00:00', '14:00:00', 'Friday',    'Active', 0),

-- Doctor 6: Neurology Department
(26, 6, '14:00:00', '18:00:00', 'Monday',    'Active', 0),
(27, 6, '14:00:00', '18:00:00', 'Tuesday',   'Active', 0),
(28, 6, '14:00:00', '18:00:00', 'Wednesday', 'Active', 0),
(29, 6, '15:00:00', '19:00:00', 'Thursday',  'Active', 0),
(30, 6, '15:00:00', '19:00:00', 'Friday',    'Active', 0),

-- Doctor 7: Oncology Department
(31, 7, '08:30:00', '12:30:00', 'Monday',    'Active', 0),
(32, 7, '08:30:00', '12:30:00', 'Tuesday',   'Active', 0),
(33, 7, '08:30:00', '12:30:00', 'Wednesday', 'Active', 0),
(34, 7, '09:00:00', '13:00:00', 'Thursday',  'Active', 0),
(35, 7, '09:00:00', '13:00:00', 'Friday',    'Active', 0),

-- Doctor 8: Oncology Department
(36, 8, '13:00:00', '17:00:00', 'Monday',    'Active', 0),
(37, 8, '13:00:00', '17:00:00', 'Tuesday',   'Active', 0),
(38, 8, '13:00:00', '17:00:00', 'Wednesday', 'Active', 0),
(39, 8, '14:00:00', '18:00:00', 'Thursday',  'Active', 0),
(40, 8, '14:00:00', '18:00:00', 'Friday',    'Active', 0),

-- Doctor 9: Radiology Department
(41, 9, '09:00:00', '13:00:00', 'Monday',    'Active', 0),
(42, 9, '09:00:00', '13:00:00', 'Tuesday',   'Active', 0),
(43, 9, '09:00:00', '13:00:00', 'Wednesday', 'Active', 0),
(44, 9, '10:00:00', '14:00:00', 'Thursday',  'Active', 0),
(45, 9, '10:00:00', '14:00:00', 'Friday',    'Active', 0),

-- Doctor 10: Radiology Department
(46, 10, '14:00:00', '18:00:00', 'Monday',    'Active', 0),
(47, 10, '14:00:00', '18:00:00', 'Tuesday',   'Active', 0),
(48, 10, '14:00:00', '18:00:00', 'Wednesday', 'Active', 0),
(49, 10, '15:00:00', '19:00:00', 'Thursday',  'Active', 0),
(50, 10, '15:00:00', '19:00:00', 'Friday',    'Active', 0),

-- Doctor 11: Urology Department
(51, 11, '09:00:00', '13:00:00', 'Monday',    'Active', 0),
(52, 11, '09:00:00', '13:00:00', 'Tuesday',   'Active', 0),
(53, 11, '09:00:00', '13:00:00', 'Wednesday', 'Active', 0),
(54, 11, '10:00:00', '14:00:00', 'Thursday',  'Active', 0),
(55, 11, '10:00:00', '14:00:00', 'Friday',    'Active', 0),

-- Doctor 12: Urology Department
(56, 12, '14:00:00', '18:00:00', 'Monday',    'Active', 0),
(57, 12, '14:00:00', '18:00:00', 'Tuesday',   'Active', 0),
(58, 12, '14:00:00', '18:00:00', 'Wednesday', 'Active', 0),
(59, 12, '15:00:00', '19:00:00', 'Thursday',  'Active', 0),
(60, 12, '15:00:00', '19:00:00', 'Friday',    'Active', 0);

-- --------------------------------------------------------

--
-- Table structure for table `manage_website`
--

CREATE TABLE `manage_website` (
  `id` int(11) NOT NULL,
  `business_name` varchar(600) NOT NULL,
  `business_email` varchar(600) NOT NULL,
  `business_web` varchar(500) NOT NULL,
  `portal_addr` varchar(500) NOT NULL,
  `addr` varchar(600) NOT NULL,
  `curr_sym` varchar(600) NOT NULL,
  `curr_position` varchar(500) NOT NULL,
  `front_end_en` varchar(500) NOT NULL,
  `date_format` date NOT NULL,
  `def_tax` varchar(500) NOT NULL,
  `logo` varchar(500) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `manage_website`
--

INSERT INTO `manage_website` (`id`, `business_name`, `business_email`, `business_web`, `portal_addr`, `addr`, `curr_sym`, `curr_position`, `front_end_en`, `date_format`, `def_tax`, `logo`) VALUES
(1, 'Mayuri K', 'mayuri.infospace@gmail.com', '#', '#', '<p>Maharashtra, India</p>\r\n', '$', 'right', '0', '0000-00-00', '0.20', 'logo for hospital system.jpg');

-- --------------------------------------------------------

--
-- Table structure for table `medicine`
--

CREATE TABLE `medicine` (
  `medicineid` int(10) NOT NULL,
  `medicinename` varchar(25) NOT NULL,
  `medicinecost` float(10,2) NOT NULL,
  `description` text NOT NULL,
  `status` varchar(10) NOT NULL,
  `delete_status` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

INSERT INTO medicine 
(medicineid, medicinename, medicinecost,description, status,delete_status)
VALUES
-- 🫀 Cardiology Department
(1,  'Aspirin',            15.00, 'Blood thinner used to prevent blood clots in cardiac patients.', 'Active', 0),
(2,  'Clopidogrel',        45.00, 'Antiplatelet medicine for heart attack and stroke prevention.', 'Active', 0),
(3,  'Atorvastatin',       60.00, 'Used to lower cholesterol levels and prevent heart disease.', 'Active', 0),
(4,  'Metoprolol',         40.00, 'Beta-blocker for high blood pressure and angina.', 'Active', 0),
(5,  'Nitroglycerin',      25.00, 'Vasodilator for chest pain (angina).', 'Active', 0),

-- 🏥 ICU Department
(6,  'Dopamine',           120.00, 'Used to treat low blood pressure and cardiac arrest in ICU.', 'Active', 0),
(7,  'Epinephrine',        80.00, 'Emergency drug for cardiac arrest and allergic reactions.', 'Active', 0),
(8,  'Midazolam',          150.00, 'Sedative used for patient relaxation and procedures.', 'Active', 0),
(9,  'Furosemide',         35.00, 'Diuretic used to remove excess fluid in ICU patients.', 'Active', 0),
(10, 'Heparin',            55.00, 'Anticoagulant to prevent clot formation in critical patients.', 'Active', 0),

-- 🧠 Neurology Department
(11, 'Levetiracetam',      65.00, 'Antiepileptic used to control seizures.', 'Active', 0),
(12, 'Diazepam',           25.00, 'Used to treat anxiety, muscle spasms, and seizures.', 'Active', 0),
(13, 'Gabapentin',         70.00, 'Used for neuropathic pain and seizure disorders.', 'Active', 0),
(14, 'Carbamazepine',      50.00, 'Anticonvulsant used in epilepsy and trigeminal neuralgia.', 'Active', 0),
(15, 'Paracetamol',        10.00, 'Pain relief and fever reduction for neurological pain.', 'Active', 0),

-- 🎗️ Oncology Department
(16, 'Cyclophosphamide',  250.00, 'Chemotherapy drug used for multiple cancers.', 'Active', 0),
(17, 'Cisplatin',         300.00, 'Used for lung, ovarian, and bladder cancer treatments.', 'Active', 0),
(18, 'Methotrexate',      200.00, 'Chemotherapy and immunosuppressive medication.', 'Active', 0),
(19, 'Paclitaxel',        400.00, 'Chemotherapy used for breast and ovarian cancer.', 'Active', 0),
(20, 'Ondansetron',        30.00, 'Anti-nausea medicine for chemotherapy patients.', 'Active', 0),

-- 🩻 Radiology Department
(21, 'Iohexol',           350.00, 'Contrast dye used in X-ray and CT scans.', 'Active', 0),
(22, 'Barium Sulfate',    200.00, 'Oral contrast agent used in imaging studies.', 'Active', 0),
(23, 'Saline Solution',    15.00, 'Used to dilute and flush IV contrast agents.', 'Active', 0),
(24, 'Paracetamol',        10.00, 'Pain relief for post-imaging discomfort.', 'Active', 0),
(25, 'Hydrocortisone',     40.00, 'Steroid for allergic reaction to contrast dye.', 'Active', 0),

-- 🚻 Urology Department
(26, 'Tamsulosin',         45.00, 'Used for treating enlarged prostate and urinary retention.', 'Active', 0),
(27, 'Finasteride',        60.00, 'Used for benign prostatic hyperplasia (BPH).', 'Active', 0),
(28, 'Ciprofloxacin',      30.00, 'Antibiotic for urinary tract infections (UTI).', 'Active', 0),
(29, 'Amoxicillin',        25.00, 'Broad-spectrum antibiotic for urinary infections.', 'Active', 0),
(30, 'Paracetamol',        10.00, 'Pain relief for post-catheterization discomfort.', 'Active', 0),

-- 💊 General Common Medicines (used across departments)
(31, 'Ibuprofen',          20.00, 'Pain reliever and anti-inflammatory drug.', 'Active', 0),
(32, 'Ranitidine',         15.00, 'Used to reduce stomach acid and prevent ulcers.', 'Active', 0),
(33, 'Omeprazole',         25.00, 'Proton pump inhibitor for acid reflux and gastritis.', 'Active', 0),
(34, 'Dextrose',           12.00, 'IV fluid used for hydration and glucose support.', 'Active', 0),
(35, 'Normal Saline',      10.00, 'Used in IV drips and medication dilution.', 'Active', 0),
(36, 'Vitamin B Complex',  18.00, 'Nutritional supplement for general recovery.', 'Active', 0),
(37, 'Morphine',           90.00, 'Strong opioid analgesic for severe pain management.', 'Active', 0),
(38, 'Insulin',            75.00, 'Used for blood sugar control in diabetic patients.', 'Active', 0),
(39, 'Azithromycin',       45.00, 'Antibiotic used for respiratory and bacterial infections.', 'Active', 0),
(40, 'Prednisolone',       55.00, 'Steroid to reduce inflammation in multiple conditions.', 'Active', 0);

--
-- Dumping data for table `medicine`
--

-- --------------------------------------------------------

--
-- Table structure for table `orders`
--

CREATE TABLE `orders` (
  `orderid` int(10) NOT NULL,
  `patientid` int(10) NOT NULL,
  `doctorid` int(10) NOT NULL,
  `prescriptionid` int(10) NOT NULL,
  `orderdate` date NOT NULL,
  `deliverydate` date NOT NULL,
  `address` text NOT NULL,
  `mobileno` varchar(15) NOT NULL,
  `note` text NOT NULL,
  `status` varchar(10) NOT NULL,
  `payment_type` varchar(20) NOT NULL,
  `card_no` varchar(20) NOT NULL,
  `cvv_no` varchar(5) NOT NULL,
  `expdate` date NOT NULL,
  `card_holder` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

INSERT INTO orders
(orderid, patientid, doctorid, prescriptionid, orderdate, deliverydate, address, mobileno, note,status, payment_type, card_no, cvv_no, expdate, card_holder)
VALUES
(1,  1,  1,  101, '2025-04-01', '2025-04-03', '45 MG Road',                 '9876543210', 'Medicine delivery for consultation', 'Delivered', 'Card', '4111111111111111', '123', '2026-12-31', 'Aarav Mehta'),
(2,  2,  2,  102, '2025-04-01', '2025-04-03', '12 Ashok Nagar',              '9876512345', 'Follow-up prescription',             'Processing','COD',  '',                  '',    '2026-12-31', 'Priya Sharma'),
(3,  3,  3,  103, '2025-04-02', '2025-04-04', '221 Nehru Place',             '9867543210', 'Initial meds and lab orders',        'Delivered', 'Card', '4111111111111112', '123', '2026-12-31', 'Rohan Singh'),
(4,  4,  4,  104, '2025-04-02', '2025-04-04', '9 Residency Road',            '9898989898', 'Post-procedure medicines',           'Delivered', 'Card', '4111111111111113', '123', '2026-12-31', 'Sneha Iyer'),
(5,  5,  5,  105, '2025-04-03', '2025-04-05', '45 Navrangpura',             '9823456789', 'Oncology supportive meds',          'Pending',   'COD',  '',                  '',    '2026-12-31', 'Vikram Patel'),
(6,  6,  6,  106, '2025-04-03', '2025-04-05', '54 Lake Town',               '9832123456', 'Antibiotics + analgesics',          'Delivered', 'Card', '4111111111111114', '123', '2026-12-31', 'Ananya Das'),
(7,  7,  7,  107, '2025-04-04', '2025-04-06', '12 MG Road',                 '9845012345', 'ICU discharge meds',                'Delivered', 'Card', '4111111111111115', '123', '2026-12-31', 'Arjun Nair'),
(8,  8,  8,  108, '2025-04-04', '2025-04-06', '32 Gachibowli',              '9876012345', 'Chemotherapy support meds',         'Processing','COD',  '',                  '',    '2026-12-31', 'Kavita Rao'),
(9,  9,  9,  109, '2025-04-05', '2025-04-07', '78 Patel Colony',            '9856789012', 'Radiology post-scan medicine',      'Delivered', 'Card', '4111111111111116', '123', '2026-12-31', 'Ravi Kumar'),
(10, 10, 10, 110, '2025-04-05', '2025-04-07', '21 Connaught Place',         '9811112233', 'Follow-up meds',                    'Delivered', 'Card', '4111111111111117', '123', '2026-12-31', 'Neha Gupta'),
(11, 11, 11, 111, '2025-04-06', '2025-04-08', '4 Fort Road',                '9822223344', 'Urology antibiotics & analgesic',   'Delivered', 'Card', '4111111111111118', '123', '2026-12-31', 'Manoj Pillai'),
(12, 12, 12, 112, '2025-04-06', '2025-04-08', '12 MG Marg',                '9833334455', 'Post-op wound care meds',           'Processing','COD',  '',                  '',    '2026-12-31', 'Tanya Verma'),
(13, 13, 1,  113, '2025-04-07', '2025-04-09', '19 Shastri Nagar',           '9844445566', 'Cardio follow-up prescriptions',    'Delivered', 'Card', '4111111111111119', '123', '2026-12-31', 'Rahul Joshi'),
(14, 14, 2,  114, '2025-04-07', '2025-04-09', '98 Kalupur',                 '9855556677', 'Medication refill',                 'Pending',   'COD',  '',                  '',    '2026-12-31', 'Meena Shah'),
(15, 15, 3,  115, '2025-04-08', '2025-04-10', '8 Residency Road',           '9866667788', 'Neurology meds & supplements',      'Delivered', 'Card', '4111111111111120', '123', '2026-12-31', 'Aditya Rao'),
(16, 16, 4,  116, '2025-04-08', '2025-04-10', '66 Park Street',             '9877778899', 'Analgesics and sleep aid',          'Delivered', 'Card', '4111111111111121', '123', '2026-12-31', 'Sonia Paul'),
(17, 17, 5,  117, '2025-04-09', '2025-04-11', '23 Gandhi Road',             '9888889900', 'Antibiotics & supportive care',     'Processing','COD',  '',                  '',    '2026-12-31', 'Vikas Sharma'),
(18, 18, 6,  118, '2025-04-09', '2025-04-11', '14 Nehru Road',              '9899990011', 'Oncology medication refill',        'Delivered', 'Card', '4111111111111122', '123', '2026-12-31', 'Pooja Jain'),
(19, 19, 7,  119, '2025-04-10', '2025-04-12', '78 Lajpat Nagar',            '9820011223', 'Neurology treatment meds',          'Delivered', 'Card', '4111111111111123', '123', '2026-12-31', 'Suresh Yadav'),
(20, 20, 8,  120, '2025-04-10', '2025-04-12', '45 MG Road',                 '9831122334', 'Cancer care medicines',             'Pending',   'COD',  '',                  '',    '2026-12-31', 'Anjali Singh'),
(21, 21, 9,  121, '2025-04-11', '2025-04-13', '15 CG Road',                 '9842233445', 'Radiology post-test meds',          'Delivered', 'Card', '4111111111111124', '123', '2026-12-31', 'Deepak Patel'),
(22, 22, 10, 122, '2025-04-11', '2025-04-13', '10 Model Town',              '9853344556', 'OTC meds and supplements',          'Delivered', 'Card', '4111111111111125', '123', '2026-12-31', 'Ritika Malhotra'),
(23, 23, 11, 123, '2025-04-12', '2025-04-14', '21 Salt Lake',               '9864455667', 'Urology antibiotics',               'Processing','COD',  '',                  '',    '2026-12-31', 'Nikhil Das'),
(24, 24, 12, 124, '2025-04-12', '2025-04-14', '9 Marine Drive',             '9875566778', 'Post-op meds',                      'Delivered', 'Card', '4111111111111126', '123', '2026-12-31', 'Roshni Pillai'),
(25, 25, 1,  125, '2025-04-13', '2025-04-15', '5 Tilak Road',               '9886677889', 'Cardiology medication pack',        'Delivered', 'Card', '4111111111111127', '123', '2026-12-31', 'Sanjay Bansal'),
(26, 26, 2,  126, '2025-04-13', '2025-04-15', '89 Sector 22',               '9897788990', 'Antacids & vitamins',               'Pending',   'COD',  '',                  '',    '2026-12-31', 'Kiran Kaur'),
(27, 27, 3,  127, '2025-04-14', '2025-04-16', '32 MG Road',                 '9828899001', 'Neurology follow-up meds',          'Delivered', 'Card', '4111111111111128', '123', '2026-12-31', 'Harish Menon'),
(28, 28, 4,  128, '2025-04-14', '2025-04-16', '22 Juhu Lane',               '9839900112', 'General antibiotics',               'Delivered', 'Card', '4111111111111129', '123', '2026-12-31', 'Divya Sharma'),
(29, 29, 5,  129, '2025-04-15', '2025-04-17', '56 Ballygunge',              '9841011223', 'Oncology supportive drugs',         'Processing','COD',  '',                  '',    '2026-12-31', 'Amit Chatterjee'),
(30, 30, 6,  130, '2025-04-15', '2025-04-17', '14 Jubilee Hills',           '9852122334', 'Post-chemo meds',                   'Delivered', 'Card', '4111111111111130', '123', '2026-12-31', 'Neelam Reddy'),
(31, 31, 7,  131, '2025-04-16', '2025-04-18', '7 Civil Lines',              '9863233445', 'Neurology supplements',             'Delivered', 'Card', '4111111111111131', '123', '2026-12-31', 'Gaurav Khanna'),
(32, 32, 8,  132, '2025-04-16', '2025-04-18', '19 Gomti Nagar',             '9874344556', 'OTC pain relief',                   'Pending',   'COD',  '',                  '',    '2026-12-31', 'Pallavi Tiwari'),
(33, 33, 9,  133, '2025-04-17', '2025-04-19', '2 MG Road',                  '9885455667', 'Radiology contrast pre-med',        'Delivered', 'Card', '4111111111111132', '123', '2026-12-31', 'Rakesh Verma'),
(34, 34, 10, 134, '2025-04-17', '2025-04-19', '13 Park Street',             '9896566778', 'MRI prep meds',                     'Delivered', 'Card', '4111111111111133', '123', '2026-12-31', 'Smita Roy'),
(35, 35, 11, 135, '2025-04-18', '2025-04-20', '16 Anna Nagar',              '9827677889', 'Urology antibiotics & pain meds',   'Processing','COD',  '',                  '',    '2026-12-31', 'Vivek Anand'),
(36, 36, 12, 136, '2025-04-18', '2025-04-20', '28 CG Road',                 '9838788990', 'Post-procedure care pack',          'Delivered', 'Card', '4111111111111134', '123', '2026-12-31', 'Shreya Patel'),
(37, 37, 1,  137, '2025-04-19', '2025-04-21', '5 Residency Road',           '9849899001', 'Cardio medication refill',          'Delivered', 'Card', '4111111111111135', '123', '2026-12-31', 'Rajeev Raina'),
(38, 38, 2,  138, '2025-04-19', '2025-04-21', '2 Howrah Road',              '9850900112', 'Device maintenance meds',           'Delivered', 'Card', '4111111111111136', '123', '2026-12-31', 'Aditi Ghosh'),
(39, 39, 3,  139, '2025-04-20', '2025-04-22', '9 MG Road',                  '9861011223', 'Neurology therapy meds',            'Processing','COD',  '',                  '',    '2026-12-31', 'Sahil Kapoor'),
(40, 40, 4,  140, '2025-04-20', '2025-04-22', '8 Patel Nagar',              '9872122334', 'Follow-up medication',              'Delivered', 'Card', '4111111111111137', '123', '2026-12-31', 'Ritu Nanda'),
(41, 41, 5,  141, '2025-04-21', '2025-04-23', '6 Race Course Road',         '9883233445', 'Radiology prescribed meds',         'Delivered', 'Card', '4111111111111138', '123', '2026-12-31', 'Arvind Joshi'),
(42, 42, 6,  142, '2025-04-21', '2025-04-23', '77 Marine Drive',            '9894344556', 'Oncology supportive meds',         'Pending',   'COD',  '',                  '',    '2026-12-31', 'Lakshmi Nair'),
(43, 43, 7,  143, '2025-04-22', '2025-04-24', '12 MG Road',                 '9825455667', 'Urology post-op medicines',         'Delivered', 'Card', '4111111111111139', '123', '2026-12-31', 'Ajay Kumar'),
(44, 44, 8,  144, '2025-04-22', '2025-04-24', '8 Sector 17',                '9836566778', 'Neurology follow-up pack',          'Delivered', 'Card', '4111111111111140', '123', '2026-12-31', 'Nisha Bhatia'),
(45, 45, 9,  145, '2025-04-23', '2025-04-25', '4 MG Road',                  '9847677889', 'Radiology & pain meds',             'Processing','COD',  '',                  '',    '2026-12-31', 'Kunal Deshmukh'),
(46, 46, 10, 146, '2025-04-23', '2025-04-25', '21 Sector 10',               '9858788990', 'Imaging-related meds',              'Delivered', 'Card', '4111111111111141', '123', '2026-12-31', 'Simran Gill'),
(47, 47, 11, 147, '2025-04-24', '2025-04-26', '67 Gandhi Nagar',            '9869899001', 'Urology meds & catheter care',      'Delivered', 'Card', '4111111111111142', '123', '2026-12-31', 'Dhruv Sharma'),
(48, 48, 12, 148, '2025-04-24', '2025-04-26', '13 Church Street',           '9870900112', 'Post-procedure meds',               'Pending',   'COD',  '',                  '',    '2026-12-31', 'Rhea Fernandes'),
(49, 49, 1,  149, '2025-04-25', '2025-04-27', '24 MG Road',                 '9881011223', 'Cardiology follow-up meds',         'Delivered', 'Card', '4111111111111143', '123', '2026-12-31', 'Abhishek Malhotra'),
(50, 50, 2,  150, '2025-04-25', '2025-04-27', '55 Fort Road',               '9892122334', 'General prescription refill',       'Delivered', 'Card', '4111111111111144', '123', '2026-12-31', 'Pallavi Mehta');

-- --------------------------------------------------------

--
-- Table structure for table `patient`
--

CREATE TABLE `patient` (
  `patientid` int(10) NOT NULL,
  `patientname` varchar(50) NOT NULL,
  `admissiondate` date NOT NULL,
  `admissiontime` time NOT NULL,
  `address` varchar(250) NOT NULL,
  `mobileno` varchar(15) NOT NULL,
  `city` varchar(25) NOT NULL,
  `pincode` varchar(20) NOT NULL,
  `loginid` varchar(50) NOT NULL,
  `password` text NOT NULL,
  `bloodgroup` varchar(20) NOT NULL,
  `gender` varchar(10) NOT NULL,
  `dob` date NOT NULL,
  `status` varchar(10) NOT NULL,
  `delete_status` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `patient`
--

INSERT INTO `patient` 
(`patientid`, `patientname`, `admissiondate`, `admissiontime`, `address`, `mobileno`, `city`, `pincode`, `loginid`, `password`, `bloodgroup`, `gender`, `dob`, `status`, `delete_status`) VALUES
(1, 'Aarav Mehta', '2025-01-12', '10:15:00', '45 MG Road', '9876543210', 'Mumbai', '400001', 'aarav@gmail.com', '0390024610415f44c9d5ca4a01dd96bb09fc95e6450bfd740a9a4cf4abcc8130', 'A+', 'Male', '1995-04-21', 'Active', 0),
(2, 'Priya Sharma', '2025-02-08', '11:30:00', '12 Ashok Nagar', '9876512345', 'Delhi', '110001', 'priya@gmail.com', '0390024610415f44c9d5ca4a01dd96bb09fc95e6450bfd740a9a4cf4abcc8130', 'B+', 'Female', '1992-08-10', 'Active', 0),
(3, 'Rohan Singh', '2025-03-15', '09:45:00', '221 Nehru Place', '9867543210', 'Jaipur', '302001', 'rohan@gmail.com', '0390024610415f44c9d5ca4a01dd96bb09fc95e6450bfd740a9a4cf4abcc8130', 'O+', 'Male', '1989-03-30', 'Active', 0),
(4, 'Sneha Iyer', '2025-01-25', '14:00:00', '9 Residency Road', '9898989898', 'Bangalore', '560001', 'sneha@gmail.com', '0390024610415f44c9d5ca4a01dd96bb09fc95e6450bfd740a9a4cf4abcc8130', 'AB+', 'Female', '1996-06-05', 'Active', 0),
(5, 'Vikram Patel', '2025-02-17', '12:20:00', '45 Navrangpura', '9823456789', 'Ahmedabad', '380009', 'vikram@gmail.com', '0390024610415f44c9d5ca4a01dd96bb09fc95e6450bfd740a9a4cf4abcc8130', 'B-', 'Male', '1988-07-19', 'Active', 0),
(6, 'Ananya Das', '2025-03-12', '10:40:00', '54 Lake Town', '9832123456', 'Kolkata', '700064', 'ananya@gmail.com', '0390024610415f44c9d5ca4a01dd96bb09fc95e6450bfd740a9a4cf4abcc8130', 'O-', 'Female', '1994-01-25', 'Active', 0),
(7, 'Arjun Nair', '2025-02-05', '09:00:00', '12 MG Road', '9845012345', 'Kochi', '682001', 'arjun@gmail.com', '0390024610415f44c9d5ca4a01dd96bb09fc95e6450bfd740a9a4cf4abcc8130', 'A-', 'Male', '1990-09-12', 'Active', 0),
(8, 'Kavita Rao', '2025-01-28', '16:00:00', '32 Gachibowli', '9876012345', 'Hyderabad', '500032', 'kavita@gmail.com', '0390024610415f44c9d5ca4a01dd96bb09fc95e6450bfd740a9a4cf4abcc8130', 'AB-', 'Female', '1987-11-10', 'Active', 0),
(9, 'Ravi Kumar', '2025-03-02', '15:15:00', '78 Patel Colony', '9856789012', 'Chennai', '600001', 'ravi@gmail.com', '0390024610415f44c9d5ca4a01dd96bb09fc95e6450bfd740a9a4cf4abcc8130', 'O+', 'Male', '1985-05-17', 'Active', 0),
(10, 'Neha Gupta', '2025-02-18', '13:10:00', '21 Connaught Place', '9811112233', 'Delhi', '110001', 'neha@gmail.com', '0390024610415f44c9d5ca4a01dd96bb09fc95e6450bfd740a9a4cf4abcc8130', 'B+', 'Female', '1993-03-09', 'Active', 0),
(11, 'Manoj Pillai', '2025-01-15', '10:00:00', '4 Fort Road', '9822223344', 'Thiruvananthapuram', '695001', 'manoj@gmail.com', '0390024610415f44c9d5ca4a01dd96bb09fc95e6450bfd740a9a4cf4abcc8130', 'A+', 'Male', '1991-12-05', 'Active', 0),
(12, 'Tanya Verma', '2025-02-14', '17:10:00', '12 MG Marg', '9833334455', 'Lucknow', '226001', 'tanya@gmail.com', '0390024610415f44c9d5ca4a01dd96bb09fc95e6450bfd740a9a4cf4abcc8130', 'O-', 'Female', '1997-07-13', 'Active', 0),
(13, 'Rahul Joshi', '2025-03-10', '11:25:00', '19 Shastri Nagar', '9844445566', 'Pune', '411001', 'rahul@gmail.com', '0390024610415f44c9d5ca4a01dd96bb09fc95e6450bfd740a9a4cf4abcc8130', 'B-', 'Male', '1986-02-17', 'Active', 0),
(14, 'Meena Shah', '2025-01-30', '08:50:00', '98 Kalupur', '9855556677', 'Ahmedabad', '380002', 'meena@gmail.com', '0390024610415f44c9d5ca4a01dd96bb09fc95e6450bfd740a9a4cf4abcc8130', 'AB+', 'Female', '1998-10-08', 'Active', 0),
(15, 'Aditya Rao', '2025-02-25', '12:15:00', '8 Residency Road', '9866667788', 'Bangalore', '560025', 'aditya@gmail.com', '0390024610415f44c9d5ca4a01dd96bb09fc95e6450bfd740a9a4cf4abcc8130', 'O+', 'Male', '1992-11-02', 'Active', 0);

-- --------------------------------------------------------

--
-- Table structure for table `payment`
--

CREATE TABLE `payment` (
  `paymentid` int(10) NOT NULL,
  `patientid` int(10) NOT NULL,
  `appointmentid` int(10) NOT NULL,
  `paiddate` date NOT NULL,
  `paidtime` time NOT NULL,
  `paidamount` float(10,2) NOT NULL,
  `status` varchar(10) NOT NULL,
  `cardholder` varchar(50) NOT NULL,
  `cardnumber` int(25) NOT NULL,
  `cvvno` int(5) NOT NULL,
  `expdate` date NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

INSERT INTO payment 
(paymentid, patientid, appointmentid, paiddate, paidtime, paidamount, status,cardholder, cardnumber, cvvno, expdate)
VALUES
(1,  1,  1,  '2025-04-01', '10:00:00', 1200.00, 'Paid',      'Aarav Mehta',     4111111111111111, 123, '2026-12-31'),
(2,  2,  2,  '2025-04-01', '10:15:00',  950.00,  'Completed', 'Priya Sharma',    4111111111111112, 123, '2026-12-31'),
(3,  3,  3,  '2025-04-02', '11:00:00', 1100.00,  'Paid',      'Rohan Singh',     4111111111111113, 123, '2026-12-31'),
(4,  4,  4,  '2025-04-02', '11:10:00', 1300.00,  'Pending',   'Sneha Iyer',      4111111111111114, 123, '2026-12-31'),
(5,  5,  5,  '2025-04-03', '11:20:00', 2700.00,  'Paid',      'Vikram Patel',    4111111111111115, 123, '2026-12-31'),
(6,  6,  6,  '2025-04-03', '11:30:00', 1500.00,  'Completed', 'Ananya Das',      4111111111111116, 123, '2026-12-31'),
(7,  7,  7,  '2025-04-04', '09:45:00', 1900.00,  'Paid',      'Arjun Nair',      4111111111111117, 123, '2026-12-31'),
(8,  8,  8,  '2025-04-04', '09:50:00', 2400.00,  'Completed', 'Kavita Rao',      4111111111111118, 123, '2026-12-31'),
(9,  9,  9,  '2025-04-05', '10:30:00', 1600.00,  'Paid',      'Ravi Kumar',      4111111111111119, 123, '2026-12-31'),
(10, 10, 10, '2025-04-05', '10:40:00', 1250.00,  'Completed', 'Neha Gupta',      4111111111111120, 123, '2026-12-31'),
(11, 11, 11, '2025-04-06', '10:45:00',  850.00,  'Paid',      'Manoj Pillai',    4111111111111121, 123, '2026-12-31'),
(12, 12, 12, '2025-04-06', '11:00:00', 1300.00,  'Pending',   'Tanya Verma',     4111111111111122, 123, '2026-12-31'),
(13, 13, 13, '2025-04-07', '11:20:00',  950.00,  'Paid',      'Rahul Joshi',     4111111111111123, 123, '2026-12-31'),
(14, 14, 14, '2025-04-07', '11:30:00',  700.00,  'Completed', 'Meena Shah',      4111111111111124, 123, '2026-12-31'),
(15, 15, 15, '2025-04-08', '11:45:00', 1600.00,  'Paid',      'Aditya Rao',      4111111111111125, 123, '2026-12-31'),
(16, 16, 16, '2025-04-08', '11:50:00', 1000.00,  'Completed', 'Sonia Paul',      4111111111111126, 123, '2026-12-31'),
(17, 17, 17, '2025-04-09', '12:10:00', 1800.00,  'Paid',      'Vikas Sharma',    4111111111111127, 123, '2026-12-31'),
(18, 18, 18, '2025-04-09', '12:20:00', 2200.00,  'Completed', 'Pooja Jain',      4111111111111128, 123, '2026-12-31'),
(19, 19, 19, '2025-04-10', '09:30:00', 1500.00,  'Paid',      'Suresh Yadav',    4111111111111129, 123, '2026-12-31'),
(20, 20, 20, '2025-04-10', '09:45:00', 2600.00,  'Completed', 'Anjali Singh',    4111111111111130, 123, '2026-12-31'),
(21, 21, 21, '2025-04-11', '10:00:00', 1750.00,  'Paid',      'Deepak Patel',    4111111111111131, 123, '2026-12-31'),
(22, 22, 22, '2025-04-11', '10:15:00', 1100.00,  'Completed', 'Ritika Malhotra', 4111111111111132, 123, '2026-12-31'),
(23, 23, 23, '2025-04-12', '10:25:00', 1350.00,  'Paid',      'Nikhil Das',      4111111111111133, 123, '2026-12-31'),
(24, 24, 24, '2025-04-12', '10:40:00',  950.00,  'Completed', 'Roshni Pillai',   4111111111111134, 123, '2026-12-31'),
(25, 25, 25, '2025-04-13', '11:00:00', 1200.00,  'Paid',      'Sanjay Bansal',   4111111111111135, 123, '2026-12-31'),
(26, 26, 26, '2025-04-13', '11:15:00', 1000.00,  'Completed', 'Kiran Kaur',      4111111111111136, 123, '2026-12-31'),
(27, 27, 27, '2025-04-14', '11:20:00', 1500.00,  'Paid',      'Harish Menon',    4111111111111137, 123, '2026-12-31'),
(28, 28, 28, '2025-04-14', '11:30:00', 1400.00,  'Completed', 'Divya Sharma',    4111111111111138, 123, '2026-12-31'),
(29, 29, 29, '2025-04-15', '11:45:00', 2500.00,  'Paid',      'Amit Chatterjee', 4111111111111139, 123, '2026-12-31'),
(30, 30, 30, '2025-04-15', '11:55:00', 2100.00,  'Completed', 'Neelam Reddy',    4111111111111140, 123, '2026-12-31'),
(31, 31, 31, '2025-04-16', '12:10:00', 1350.00,  'Paid',      'Gaurav Khanna',   4111111111111141, 123, '2026-12-31'),
(32, 32, 32, '2025-04-16', '12:20:00', 1000.00,  'Completed', 'Pallavi Tiwari',  4111111111111142, 123, '2026-12-31'),
(33, 33, 33, '2025-04-17', '09:00:00',  950.00,  'Paid',      'Rakesh Verma',    4111111111111143, 123, '2026-12-31'),
(34, 34, 34, '2025-04-17', '09:15:00', 1500.00,  'Completed', 'Smita Roy',       4111111111111144, 123, '2026-12-31'),
(35, 35, 35, '2025-04-18', '09:30:00',  850.00,  'Paid',      'Vivek Anand',     4111111111111145, 123, '2026-12-31'),
(36, 36, 36, '2025-04-18', '09:45:00', 1250.00,  'Completed', 'Shreya Patel',    4111111111111146, 123, '2026-12-31'),
(37, 37, 37, '2025-04-19', '10:00:00', 1000.00,  'Paid',      'Rajeev Raina',    4111111111111147, 123, '2026-12-31'),
(38, 38, 38, '2025-04-19', '10:15:00', 1450.00,  'Completed', 'Aditi Ghosh',     4111111111111148, 123, '2026-12-31'),
(39, 39, 39, '2025-04-20', '10:30:00', 1800.00,  'Paid',      'Sahil Kapoor',    4111111111111149, 123, '2026-12-31'),
(40, 40, 40, '2025-04-20', '10:45:00',  900.00,  'Completed', 'Ritu Nanda',      4111111111111150, 123, '2026-12-31'),
(41, 41, 41, '2025-04-21', '11:00:00', 1700.00,  'Paid',      'Arvind Joshi',    4111111111111151, 123, '2026-12-31'),
(42, 42, 42, '2025-04-21', '11:10:00', 1300.00,  'Completed', 'Lakshmi Nair',    4111111111111152, 123, '2026-12-31'),
(43, 43, 43, '2025-04-22', '11:25:00', 1450.00,  'Paid',      'Ajay Kumar',      4111111111111153, 123, '2026-12-31'),
(44, 44, 44, '2025-04-22', '11:35:00',  950.00,  'Completed', 'Nisha Bhatia',    4111111111111154, 123, '2026-12-31'),
(45, 45, 45, '2025-04-23', '11:45:00', 1750.00,  'Paid',      'Kunal Deshmukh',  4111111111111155, 123, '2026-12-31'),
(46, 46, 46, '2025-04-23', '11:55:00', 1100.00,  'Completed', 'Simran Gill',     4111111111111156, 123, '2026-12-31'),
(47, 47, 47, '2025-04-24', '12:10:00', 1350.00,  'Paid',      'Dhruv Sharma',    4111111111111157, 123, '2026-12-31'),
(48, 48, 48, '2025-04-24', '12:20:00', 1000.00,  'Completed', 'Rhea Fernandes',  4111111111111158, 123, '2026-12-31'),
(49, 49, 49, '2025-04-25', '12:30:00', 1500.00,  'Paid',      'Abhishek Malhotra',4111111111111159,123, '2026-12-31'),
(50, 50, 50, '2025-04-25', '12:45:00', 1200.00,  'Completed', 'Pallavi Mehta',   4111111111111160, 123, '2026-12-31');

-- --------------------------------------------------------

--
-- Table structure for table `prescription`
--

CREATE TABLE `prescription` (
  `prescriptionid` int(10) NOT NULL,
  `treatment_records_id` int(10) NOT NULL,
  `doctorid` int(10) NOT NULL,
  `patientid` int(10) NOT NULL,
  `delivery_type` varchar(10) NOT NULL COMMENT 'Delivered through appointment or online order',
  `delivery_id` int(10) NOT NULL COMMENT 'appointmentid or orderid',
  `prescriptiondate` date NOT NULL,
  `status` varchar(10) NOT NULL,
  `appointmentid` int(10) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

INSERT INTO prescription
(prescriptionid, treatment_records_id, doctorid, patientid, delivery_type, delivery_id, prescriptiondate, status, appointmentid)
VALUES
(1,  2001, ((1-1)%12)+1,  1, 'Appointment', 1, '2025-04-01', 'Issued', 1),
(2,  2002, ((2-1)%12)+1,  2, 'Appointment', 2, '2025-04-01', 'Issued', 2),
(3,  2003, ((3-1)%12)+1,  3, 'Appointment', 3, '2025-04-02', 'Issued', 3),
(4,  2004, ((4-1)%12)+1,  4, 'Appointment', 4, '2025-04-02', 'Issued', 4),
(5,  2005, ((5-1)%12)+1,  5, 'Appointment', 5, '2025-04-03', 'Issued', 5),
(6,  2006, ((6-1)%12)+1,  6, 'Appointment', 6, '2025-04-03', 'Issued', 6),
(7,  2007, ((7-1)%12)+1,  7, 'Appointment', 7, '2025-04-04', 'Issued', 7),
(8,  2008, ((8-1)%12)+1,  8, 'Appointment', 8, '2025-04-04', 'Issued', 8),
(9,  2009, ((9-1)%12)+1,  9, 'Appointment', 9, '2025-04-05', 'Issued', 9),
(10, 2010, ((10-1)%12)+1, 10, 'Appointment',10, '2025-04-05', 'Issued',10),
(11, 2011, ((11-1)%12)+1, 11, 'Appointment',11, '2025-04-06', 'Issued',11),
(12, 2012, ((12-1)%12)+1, 12, 'Appointment',12, '2025-04-06', 'Issued',12),
(13, 2013, ((13-1)%12)+1, 13, 'Appointment',13, '2025-04-07', 'Issued',13),
(14, 2014, ((14-1)%12)+1, 14, 'Appointment',14, '2025-04-07', 'Issued',14),
(15, 2015, ((15-1)%12)+1, 15, 'Appointment',15, '2025-04-08', 'Issued',15),
(16, 2016, ((16-1)%12)+1, 16, 'Appointment',16, '2025-04-08', 'Issued',16),
(17, 2017, ((17-1)%12)+1, 17, 'Appointment',17, '2025-04-09', 'Issued',17),
(18, 2018, ((18-1)%12)+1, 18, 'Appointment',18, '2025-04-09', 'Issued',18),
(19, 2019, ((19-1)%12)+1, 19, 'Appointment',19, '2025-04-10', 'Issued',19),
(20, 2020, ((20-1)%12)+1, 20, 'Appointment',20, '2025-04-10', 'Issued',20),
(21, 2021, ((21-1)%12)+1, 21, 'Appointment',21, '2025-04-11', 'Issued',21),
(22, 2022, ((22-1)%12)+1, 22, 'Appointment',22, '2025-04-11', 'Issued',22),
(23, 2023, ((23-1)%12)+1, 23, 'Appointment',23, '2025-04-12', 'Issued',23),
(24, 2024, ((24-1)%12)+1, 24, 'Appointment',24, '2025-04-12', 'Issued',24),
(25, 2025, ((25-1)%12)+1, 25, 'Appointment',25, '2025-04-13', 'Issued',25),
(26, 2026, ((26-1)%12)+1, 26, 'Appointment',26, '2025-04-13', 'Issued',26),
(27, 2027, ((27-1)%12)+1, 27, 'Appointment',27, '2025-04-14', 'Issued',27),
(28, 2028, ((28-1)%12)+1, 28, 'Appointment',28, '2025-04-14', 'Issued',28),
(29, 2029, ((29-1)%12)+1, 29, 'Appointment',29, '2025-04-15', 'Issued',29),
(30, 2030, ((30-1)%12)+1, 30, 'Appointment',30, '2025-04-15', 'Issued',30),
(31, 2031, ((31-1)%12)+1, 31, 'Appointment',31, '2025-04-16', 'Issued',31),
(32, 2032, ((32-1)%12)+1, 32, 'Appointment',32, '2025-04-16', 'Issued',32),
(33, 2033, ((33-1)%12)+1, 33, 'Appointment',33, '2025-04-17', 'Issued',33),
(34, 2034, ((34-1)%12)+1, 34, 'Appointment',34, '2025-04-17', 'Issued',34),
(35, 2035, ((35-1)%12)+1, 35, 'Appointment',35, '2025-04-18', 'Issued',35),
(36, 2036, ((36-1)%12)+1, 36, 'Appointment',36, '2025-04-18', 'Issued',36),
(37, 2037, ((37-1)%12)+1, 37, 'Appointment',37, '2025-04-19', 'Issued',37),
(38, 2038, ((38-1)%12)+1, 38, 'Appointment',38, '2025-04-19', 'Issued',38),
(39, 2039, ((39-1)%12)+1, 39, 'Appointment',39, '2025-04-20', 'Issued',39),
(40, 2040, ((40-1)%12)+1, 40, 'Appointment',40, '2025-04-20', 'Issued',40),
(41, 2041, ((41-1)%12)+1, 41, 'Appointment',41, '2025-04-21', 'Issued',41),
(42, 2042, ((42-1)%12)+1, 42, 'Appointment',42, '2025-04-21', 'Issued',42),
(43, 2043, ((43-1)%12)+1, 43, 'Appointment',43, '2025-04-22', 'Issued',43),
(44, 2044, ((44-1)%12)+1, 44, 'Appointment',44, '2025-04-22', 'Issued',44),
(45, 2045, ((45-1)%12)+1, 45, 'Appointment',45, '2025-04-23', 'Issued',45),
(46, 2046, ((46-1)%12)+1, 46, 'Appointment',46, '2025-04-23', 'Issued',46),
(47, 2047, ((47-1)%12)+1, 47, 'Appointment',47, '2025-04-24', 'Issued',47),
(48, 2048, ((48-1)%12)+1, 48, 'Appointment',48, '2025-04-24', 'Issued',48),
(49, 2049, ((49-1)%12)+1, 49, 'Appointment',49, '2025-04-25', 'Issued',49),
(50, 2050, ((50-1)%12)+1, 50, 'Appointment',50, '2025-04-25', 'Issued',50);

-- --------------------------------------------------------

--
-- Table structure for table `prescription_records`
--

CREATE TABLE `prescription_records` (
  `prescription_record_id` int(10) NOT NULL,
  `prescription_id` int(10) NOT NULL,
  `medicine_name` varchar(25) NOT NULL,
  `cost` float(10,2) NOT NULL,
  `unit` int(10) NOT NULL,
  `dosage` varchar(25) NOT NULL,
  `status` varchar(10) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

INSERT INTO prescription_records
(prescription_record_id, prescription_id, medicine_name, cost, unit, dosage, status)
VALUES
-- 🫀 Cardiology Patients (1–5)
(1, 1, 'Aspirin', 15.00, 2, '1 tablet daily', 'Active'),
(2, 1, 'Atorvastatin', 60.00, 1, '1 tablet at night', 'Active'),
(3, 2, 'Clopidogrel', 45.00, 2, '1 tablet daily', 'Active'),
(4, 2, 'Metoprolol', 40.00, 1, '1 tablet twice daily', 'Active'),
(5, 3, 'Nitroglycerin', 25.00, 1, 'As needed for chest pain', 'Active'),
(6, 3, 'Aspirin', 15.00, 2, '1 tablet daily', 'Active'),
(7, 4, 'Atorvastatin', 60.00, 1, '1 tablet at night', 'Active'),
(8, 5, 'Clopidogrel', 45.00, 1, '1 tablet daily', 'Active'),

-- 🏥 ICU Patients (6–10)
(9, 6, 'Epinephrine', 80.00, 1, 'IV as required', 'Active'),
(10, 6, 'Heparin', 55.00, 1, 'Injection 2 times daily', 'Active'),
(11, 7, 'Furosemide', 35.00, 2, '1 tablet daily', 'Active'),
(12, 7, 'Midazolam', 150.00, 1, 'As required for sedation', 'Active'),
(13, 8, 'Dopamine', 120.00, 1, 'IV infusion 2ml/hr', 'Active'),
(14, 9, 'Heparin', 55.00, 1, 'Injection daily', 'Active'),
(15, 10, 'Furosemide', 35.00, 1, '1 tablet daily', 'Active'),

-- 🧠 Neurology Patients (11–15)
(16, 11, 'Levetiracetam', 65.00, 2, '1 tablet twice daily', 'Active'),
(17, 11, 'Diazepam', 25.00, 1, '1 tablet at night', 'Active'),
(18, 12, 'Gabapentin', 70.00, 1, '1 tablet daily', 'Active'),
(19, 12, 'Carbamazepine', 50.00, 1, '1 tablet twice daily', 'Active'),
(20, 13, 'Paracetamol', 10.00, 2, '1 tablet as needed', 'Active'),
(21, 14, 'Diazepam', 25.00, 1, '1 tablet at night', 'Active'),
(22, 15, 'Gabapentin', 70.00, 1, '1 tablet twice daily', 'Active'),

-- 🎗️ Oncology Patients (16–20)
(23, 16, 'Cisplatin', 300.00, 1, 'IV once weekly', 'Active'),
(24, 16, 'Ondansetron', 30.00, 1, 'Before chemo', 'Active'),
(25, 17, 'Methotrexate', 200.00, 1, 'IV once weekly', 'Active'),
(26, 18, 'Paclitaxel', 400.00, 1, 'IV once in 3 weeks', 'Active'),
(27, 18, 'Ondansetron', 30.00, 1, 'Before chemo', 'Active'),
(28, 19, 'Cyclophosphamide', 250.00, 1, 'IV weekly', 'Active'),
(29, 20, 'Methotrexate', 200.00, 1, 'IV weekly', 'Active'),

-- 🩻 Radiology Patients (21–25)
(30, 21, 'Iohexol', 350.00, 1, 'IV during scan', 'Active'),
(31, 22, 'Barium Sulfate', 200.00, 1, 'Oral 30 min before scan', 'Active'),
(32, 23, 'Paracetamol', 10.00, 1, '1 tablet as needed', 'Active'),
(33, 24, 'Hydrocortisone', 40.00, 1, 'Injection post-scan', 'Active'),
(34, 25, 'Saline Solution', 15.00, 1, 'IV flush', 'Active'),

-- 🚻 Urology Patients (26–30)
(35, 26, 'Tamsulosin', 45.00, 1, '1 tablet daily', 'Active'),
(36, 26, 'Ciprofloxacin', 30.00, 1, '1 tablet twice daily', 'Active'),
(37, 27, 'Finasteride', 60.00, 1, '1 tablet daily', 'Active'),
(38, 28, 'Amoxicillin', 25.00, 1, '1 tablet thrice daily', 'Active'),
(39, 29, 'Paracetamol', 10.00, 1, '1 tablet as needed', 'Active'),
(40, 30, 'Tamsulosin', 45.00, 1, '1 tablet daily', 'Active'),

-- 💊 General / Mixed (31–50)
(41, 31, 'Ibuprofen', 20.00, 2, '1 tablet after meals', 'Active'),
(42, 31, 'Ranitidine', 15.00, 1, '1 tablet daily', 'Active'),
(43, 32, 'Omeprazole', 25.00, 1, '1 tablet before breakfast', 'Active'),
(44, 33, 'Dextrose', 12.00, 1, 'IV as required', 'Active'),
(45, 34, 'Normal Saline', 10.00, 1, 'IV 100ml', 'Active'),
(46, 35, 'Vitamin B Complex', 18.00, 1, '1 tablet daily', 'Active'),
(47, 36, 'Morphine', 90.00, 1, 'As directed for pain', 'Active'),
(48, 37, 'Insulin', 75.00, 1, 'As per glucose level', 'Active'),
(49, 38, 'Azithromycin', 45.00, 1, '1 tablet daily', 'Active'),
(50, 39, 'Prednisolone', 55.00, 1, '1 tablet daily', 'Active'),
(51, 40, 'Omeprazole', 25.00, 1, '1 tablet before food', 'Active'),
(52, 41, 'Paracetamol', 10.00, 1, 'As needed for fever', 'Active'),
(53, 42, 'Ibuprofen', 20.00, 1, '1 tablet twice daily', 'Active'),
(54, 43, 'Amoxicillin', 25.00, 1, '1 tablet thrice daily', 'Active'),
(55, 44, 'Ciprofloxacin', 30.00, 1, '1 tablet twice daily', 'Active'),
(56, 45, 'Atorvastatin', 60.00, 1, '1 tablet nightly', 'Active'),
(57, 46, 'Hydrocortisone', 40.00, 1, 'Injection as directed', 'Active'),
(58, 47, 'Diazepam', 25.00, 1, '1 tablet before sleep', 'Active'),
(59, 48, 'Levetiracetam', 65.00, 1, '1 tablet twice daily', 'Active'),
(60, 49, 'Clopidogrel', 45.00, 1, '1 tablet daily', 'Active'),
(61, 50, 'Paracetamol', 10.00, 1, 'As needed', 'Active');

-- --------------------------------------------------------

--
-- Table structure for table `room`
--

CREATE TABLE `room` (
  `roomid` int(10) NOT NULL,
  `roomtype` varchar(25) NOT NULL,
  `roomno` int(10) NOT NULL,
  `noofbeds` int(10) NOT NULL,
  `room_tariff` float(10,2) NOT NULL,
  `status` varchar(10) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `room`
--

INSERT INTO `room` (`roomid`, `roomtype`, `roomno`, `noofbeds`, `room_tariff`, `status`) VALUES
(15, 'GENERAL WARD', 1, 20, 500.00, 'Active'),
(16, 'SPECIAL WARD', 2, 10, 100.00, 'Active'),
(17, 'GENERAL WARD', 2, 10, 500.00, 'Active'),
(18, 'GENERAL WARD', 121, 13, 150.00, 'Active'),
(19, 'GENERAL WARD', 850, 11, 500.00, 'Active');

-- --------------------------------------------------------

--
-- Table structure for table `service_type`
--

CREATE TABLE `service_type` (
  `service_type_id` int(10) NOT NULL,
  `service_type` varchar(100) NOT NULL,
  `servicecharge` float(10,2) NOT NULL,
  `description` text NOT NULL,
  `status` varchar(10) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `service_type`
--

INSERT INTO `service_type` (`service_type_id`, `service_type`, `servicecharge`, `description`, `status`) VALUES
(10, 'X-ray', 250.00, 'To take fractured photo copy', 'Active'),
(11, 'Scanning', 450.00, 'To scan body from injury', 'Active'),
(12, 'MRI', 300.00, 'Regarding body scan', 'Active'),
(13, 'Blood Testing', 150.00, 'To detect the type of disease', 'Active'),
(14, 'Diagnosis', 210.00, 'To analyse the diagnosis', 'Active');

-- --------------------------------------------------------

--
-- Table structure for table `tbl_email_config`
--

CREATE TABLE `tbl_email_config` (
  `e_id` int(21) NOT NULL,
  `name` varchar(500) NOT NULL,
  `mail_driver_host` varchar(5000) NOT NULL,
  `mail_port` int(50) NOT NULL,
  `mail_username` varchar(50) NOT NULL,
  `mail_password` varchar(30) NOT NULL,
  `mail_encrypt` varchar(300) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `tbl_email_config`
--

INSERT INTO `tbl_email_config` (`e_id`, `name`, `mail_driver_host`, `mail_port`, `mail_username`, `mail_password`, `mail_encrypt`) VALUES
(1, 'Upturn India Technologies', 'mail.upturnit.com', 587, 'contact.info@upturnit.com', 'x(ilz?cWumI2', 'sdsad');

-- --------------------------------------------------------

--
-- Table structure for table `tbl_permission`
--

CREATE TABLE `tbl_permission` (
  `id` int(11) NOT NULL,
  `name` varchar(200) NOT NULL,
  `display_name` varchar(200) NOT NULL,
  `operation` varchar(200) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 ROW_FORMAT=COMPACT;

--
-- Dumping data for table `tbl_permission`
--

INSERT INTO `tbl_permission` (`id`, `name`, `display_name`, `operation`) VALUES
(1, 'repairs', 'Repairs', 'repairs'),
(2, 'create_repair', 'Create Repair	', 'create_repair	'),
(3, 'edit_repair', 'Edit Repair', 'edit_repair'),
(4, 'delete_repair', 'Delete Repair', 'delete_repair'),
(5, 'manage_category', 'Manage Category', 'manage_category'),
(6, 'sales', 'Sales', 'sales'),
(7, 'invoices', 'Invoices', 'invoices'),
(8, 'edit_invoice', 'Edit Invoice', 'edit_invoice'),
(9, 'add_payment', 'Add Payment', 'add_payment'),
(10, 'custom_reports', 'Custom Reports', 'custom_reports'),
(11, 'financial_overview', 'Financial Overview', 'financial_overview'),
(12, 'manage_expense', 'Manage Expense', 'manage_expense'),
(13, 'create_expense', 'Create Expense', 'create_expense'),
(14, 'edit_expense', 'Edit Expense', 'edit_expense'),
(15, 'delete_expense', 'Delete Expense', 'delete_expense'),
(16, 'generate_invoice', 'Generate Invoice', 'generate_invoice'),
(17, 'products', 'Products', 'products'),
(18, 'create_product', 'Create Product', 'create_product'),
(19, 'edit_product', 'Edit Product', 'edit_product'),
(20, 'delete_product', 'Delete Product', 'delete_product'),
(21, 'users', 'Users', 'users'),
(22, 'create_user', 'Create User', 'create_user'),
(23, 'edit_user', 'Edit User', 'edit_user'),
(24, 'delete_user', 'Delete User', 'delete_user'),
(25, 'manage_roles', 'Manage Roles', 'manage_roles'),
(26, 'settings', 'Settings', 'settings'),
(27, 'communication', 'Communication', 'communication'),
(28, 'create_communication', 'Create Communication', 'create_communication'),
(29, 'delete_communication', 'Delete Communication', 'delete_communication'),
(30, 'payroll', 'Payroll', 'payroll'),
(31, 'create_payroll', 'Create Payroll', 'create_payroll'),
(32, 'edit_payroll', 'Edit Payroll', 'edit_payroll'),
(33, 'delete_payroll', 'Delete Payroll', 'delete_payroll'),
(34, 'departments', 'Departments', 'departments'),
(35, 'saved_items', 'Saved Item', 'saved_items'),
(36, 'create_saved_item', 'Create Saved Item', 'create_saved_item'),
(37, 'edit_saved_item', 'Edit Saved Item', 'edit_saved_item'),
(38, 'delete_saved_item', 'Delete Saved Item', 'delete_saved_item'),
(39, 'dashboard', 'Dashboard', 'dashboard'),
(40, 'clients_statistics', 'Clients Statistics', 'clients_statistics'),
(41, 'invoices_statistics', 'Invoices Statistics', 'invoices_statistics'),
(42, 'repairs_statistics', 'Repairs Statistics', 'repairs_statistics'),
(43, 'financial_overview_graph', 'Financial Overview Graph', 'financial_overview_graph'),
(44, 'calendar', 'Calendar', 'calendar');

-- --------------------------------------------------------

--
-- Table structure for table `tbl_permission_role`
--

CREATE TABLE `tbl_permission_role` (
  `id` int(30) NOT NULL,
  `permission_id` int(30) NOT NULL,
  `role_id` int(30) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `tbl_permission_role`
--

INSERT INTO `tbl_permission_role` (`id`, `permission_id`, `role_id`) VALUES
(1, 1, 1),
(2, 2, 1),
(3, 3, 1),
(4, 4, 1),
(5, 5, 1),
(6, 6, 1),
(7, 7, 1),
(8, 8, 1),
(9, 9, 1),
(10, 10, 1),
(11, 11, 1),
(12, 12, 1),
(13, 13, 1),
(14, 14, 1),
(15, 15, 1),
(16, 16, 1),
(17, 17, 1),
(18, 18, 1),
(19, 19, 1),
(20, 20, 1),
(21, 21, 1),
(22, 22, 1),
(23, 23, 1),
(24, 24, 1),
(25, 25, 1),
(26, 26, 1),
(27, 27, 1),
(28, 28, 1),
(29, 29, 1),
(30, 30, 1),
(31, 31, 1),
(32, 32, 1),
(33, 33, 1),
(34, 34, 1),
(35, 35, 1),
(36, 36, 1),
(37, 37, 1),
(38, 38, 1),
(39, 39, 1),
(40, 40, 1),
(41, 41, 1),
(42, 42, 1),
(43, 43, 1),
(44, 44, 1),
(45, 1, 2),
(46, 2, 2),
(47, 6, 2),
(48, 9, 2),
(49, 12, 2),
(50, 17, 2),
(51, 35, 2),
(52, 39, 2),
(53, 40, 2),
(54, 41, 2),
(55, 42, 2),
(56, 43, 2),
(57, 44, 2),
(236, 34, 4),
(237, 1, 3),
(238, 2, 3),
(239, 3, 3),
(240, 4, 3),
(241, 5, 3),
(242, 6, 3),
(243, 7, 3),
(244, 8, 3),
(245, 9, 3),
(246, 10, 3),
(247, 13, 3),
(248, 14, 3),
(249, 17, 3),
(250, 18, 3),
(251, 26, 3),
(252, 27, 3),
(253, 28, 3),
(254, 29, 3),
(255, 34, 3),
(256, 35, 3),
(257, 36, 3),
(258, 37, 3),
(259, 38, 3),
(260, 39, 3),
(261, 40, 3),
(262, 41, 3),
(263, 42, 3),
(264, 43, 3),
(265, 44, 3);

-- --------------------------------------------------------

--
-- Table structure for table `tbl_role`
--

CREATE TABLE `tbl_role` (
  `id` int(11) NOT NULL,
  `role_name` varchar(200) NOT NULL,
  `slug` varchar(500) NOT NULL,
  `delete_status` int(11) NOT NULL DEFAULT '0'
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `tbl_role`
--

INSERT INTO `tbl_role` (`id`, `role_name`, `slug`, `delete_status`) VALUES
(1, 'Admin', 'admin', 0),
(2, 'client', 'client', 0),
(3, 'Technicians', 'technicians', 0);

-- --------------------------------------------------------

--
-- Table structure for table `tbl_sms_config`
--

CREATE TABLE `tbl_sms_config` (
  `id` int(11) NOT NULL,
  `sms_username` varchar(200) NOT NULL,
  `sms_password` varchar(200) NOT NULL,
  `sms_senderid` varchar(200) NOT NULL,
  `created_at` date NOT NULL,
  `delete_status` int(11) NOT NULL DEFAULT '0'
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `tbl_sms_config`
--

INSERT INTO `tbl_sms_config` (`id`, `sms_username`, `sms_password`, `sms_senderid`, `created_at`, `delete_status`) VALUES
(1, 'nikhilbhalerao007', '123456789', 'UPTURN', '2019-10-10', 0);

-- --------------------------------------------------------

--
-- Table structure for table `treatment`
--

CREATE TABLE `treatment` (
  `treatmentid` int(11) NOT NULL,
  `treatmenttype` varchar(25) NOT NULL,
  `treatment_cost` decimal(10,2) NOT NULL,
  `note` text NOT NULL,
  `status` varchar(10) NOT NULL,
  `delete_status` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

INSERT INTO `treatment` (`treatmentid`, `treatmenttype`, `treatment_cost`, `note`, `status`, `delete_status`) VALUES
-- 🫀 Cardiology Treatments
(1, 'ECG Test', 500.00, 'Electrocardiogram test to monitor heart rhythm.', 'Active', 0),
(2, 'Angioplasty', 15000.00, 'Procedure to open narrowed or blocked blood vessels.', 'Active', 0),
(3, 'Echocardiogram', 1200.00, 'Ultrasound of the heart to check its function.', 'Active', 0),

-- 🏥 ICU Treatments
(4, 'Ventilator Support', 2500.00, 'Assisted breathing using mechanical ventilation.', 'Active', 0),
(5, 'Critical Monitoring', 1800.00, 'Continuous monitoring of vital parameters.', 'Active', 0),
(6, 'Emergency Resuscitation', 2000.00, 'CPR and life-support treatment for emergencies.', 'Active', 0),

-- 🧠 Neurology Treatments
(7, 'EEG Test', 1000.00, 'Electroencephalogram to measure brain activity.', 'Active', 0),
(8, 'Nerve Conduction Study', 1300.00, 'Diagnostic test for nerve damage or dysfunction.', 'Active', 0),
(9, 'Stroke Management', 8000.00, 'Emergency treatment plan for stroke patients.', 'Active', 0),

-- 🎗️ Oncology Treatments
(10, 'Chemotherapy Session', 5500.00, 'Drug therapy treatment for cancer patients.', 'Active', 0),
(11, 'Radiation Therapy', 7000.00, 'High-energy radiation used to kill cancer cells.', 'Active', 0),
(12, 'Tumor Surgery', 20000.00, 'Surgical removal of malignant tumors.', 'Active', 0),

-- 🩻 Radiology Treatments
(13, 'CT Scan', 2500.00, 'Computed tomography scan for internal imaging.', 'Active', 0),
(14, 'MRI Scan', 3500.00, 'Magnetic resonance imaging for detailed body images.', 'Active', 0),
(15, 'X-Ray', 400.00, 'Radiographic imaging to detect fractures or infections.', 'Active', 0),

-- 🚻 Urology Treatments
(16, 'Cystoscopy', 3000.00, 'Endoscopic procedure to view the bladder and urethra.', 'Active', 0),
(17, 'Kidney Stone Removal', 9000.00, 'Surgical or laser removal of kidney stones.', 'Active', 0),
(18, 'Prostate Surgery', 11000.00, 'Surgery to remove or reduce enlarged prostate.', 'Active', 0),

-- 💊 General Treatments (common to all)
(19, 'Physiotherapy Session', 800.00, 'Rehabilitation and muscle strengthening session.', 'Active', 0),
(20, 'Blood Test', 300.00, 'General diagnostic blood examination.', 'Active', 0),
(21, 'Vaccination', 400.00, 'Preventive immunization injection.', 'Active', 0),
(22, 'Wound Dressing', 250.00, 'Sterile cleaning and dressing of wounds.', 'Active', 0),
(23, 'IV Fluid Administration', 150.00, 'Intravenous fluid for hydration and medication.', 'Active', 0),
(24, 'Fever Treatment', 200.00, 'General treatment for viral or bacterial fever.', 'Active', 0),
(25, 'Pain Management', 500.00, 'Therapy and medication to manage acute or chronic pain.', 'Active', 0);

--
-- Dumping data for table `treatment`
--
-- --------------------------------------------------------

--
-- Table structure for table `treatment_records`
--

CREATE TABLE `treatment_records` (
  `treatment_records_id` int(10) NOT NULL,
  `treatmentid` int(10) NOT NULL,
  `appointmentid` int(10) NOT NULL,
  `patientid` int(10) NOT NULL,
  `doctorid` int(10) NOT NULL,
  `treatment_description` text NOT NULL,
  `uploads` varchar(100) NOT NULL,
  `treatment_date` date NOT NULL,
  `treatment_time` time NOT NULL,
  `status` varchar(10) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

INSERT INTO treatment_records
(treatment_records_id, treatmentid, appointmentid, patientid, doctorid, treatment_description, uploads, treatment_date, treatment_time, status)
VALUES
-- 🫀 Cardiology (Patients 1–5, Doctors 1–2)
(1, 1, 1, 1, 1, 'ECG performed; mild tachycardia detected.', 'report_1.pdf', '2025-04-01', '10:00:00', 'Completed'),
(2, 2, 2, 2, 2, 'Angioplasty performed successfully; stent placed.', 'report_2.pdf', '2025-04-01', '11:00:00', 'Completed'),
(3, 3, 3, 3, 1, 'Echocardiogram shows mild valve leakage.', 'report_3.pdf', '2025-04-02', '10:15:00', 'Completed'),
(4, 1, 4, 4, 2, 'ECG and cholesterol test done; normal results.', 'report_4.pdf', '2025-04-02', '10:30:00', 'Completed'),
(5, 2, 5, 5, 1, 'Coronary angioplasty follow-up; patient stable.', 'report_5.pdf', '2025-04-03', '11:30:00', 'Completed'),

-- 🏥 ICU (Patients 6–10, Doctors 3–4)
(6, 4, 6, 6, 3, 'Ventilator support provided for 8 hours.', 'report_6.pdf', '2025-04-03', '09:00:00', 'Completed'),
(7, 5, 7, 7, 4, 'Critical monitoring post-surgery; vitals stable.', 'report_7.pdf', '2025-04-04', '09:30:00', 'Completed'),
(8, 6, 8, 8, 3, 'Resuscitation performed; full recovery noted.', 'report_8.pdf', '2025-04-04', '09:45:00', 'Completed'),
(9, 5, 9, 9, 4, 'Post-ICU observation; oxygen weaned off.', 'report_9.pdf', '2025-04-05', '10:00:00', 'Completed'),
(10, 4, 10, 10, 3, 'Ventilator session reduced; patient improving.', 'report_10.pdf', '2025-04-05', '10:30:00', 'Completed'),

-- 🧠 Neurology (Patients 11–15, Doctors 5–6)
(11, 7, 11, 11, 5, 'EEG test performed; slight seizure activity noted.', 'report_11.pdf', '2025-04-06', '10:45:00', 'Completed'),
(12, 8, 12, 12, 6, 'Nerve conduction study for peripheral neuropathy.', 'report_12.pdf', '2025-04-06', '11:00:00', 'Completed'),
(13, 9, 13, 13, 5, 'Stroke management initiated; partial recovery.', 'report_13.pdf', '2025-04-07', '11:20:00', 'Completed'),
(14, 8, 14, 14, 6, 'Nerve conduction and muscle reflex test.', 'report_14.pdf', '2025-04-07', '11:30:00', 'Completed'),
(15, 7, 15, 15, 5, 'EEG follow-up performed; medication adjusted.', 'report_15.pdf', '2025-04-08', '11:45:00', 'Completed'),

-- 🎗️ Oncology (Patients 16–20, Doctors 7–8)
(16, 10, 16, 16, 7, 'First chemotherapy session completed successfully.', 'report_16.pdf', '2025-04-08', '12:00:00', 'Completed'),
(17, 11, 17, 17, 8, 'Radiation therapy administered for breast cancer.', 'report_17.pdf', '2025-04-09', '09:15:00', 'Completed'),
(18, 12, 18, 18, 7, 'Tumor surgery completed successfully.', 'report_18.pdf', '2025-04-09', '09:30:00', 'Completed'),
(19, 10, 19, 19, 8, 'Chemotherapy cycle 2 administered.', 'report_19.pdf', '2025-04-10', '09:45:00', 'Completed'),
(20, 11, 20, 20, 7, 'Radiation therapy for head-neck carcinoma.', 'report_20.pdf', '2025-04-10', '10:00:00', 'Completed'),

-- 🩻 Radiology (Patients 21–25, Doctors 9–10)
(21, 13, 21, 21, 9, 'CT scan abdomen; mild fatty liver detected.', 'report_21.pdf', '2025-04-11', '10:15:00', 'Completed'),
(22, 14, 22, 22, 10, 'MRI spine shows mild degeneration.', 'report_22.pdf', '2025-04-11', '10:30:00', 'Completed'),
(23, 15, 23, 23, 9, 'X-Ray chest performed; no infection found.', 'report_23.pdf', '2025-04-12', '10:45:00', 'Completed'),
(24, 13, 24, 24, 10, 'CT scan with contrast for abdominal pain.', 'report_24.pdf', '2025-04-12', '11:00:00', 'Completed'),
(25, 14, 25, 25, 9, 'MRI brain scan; no abnormality detected.', 'report_25.pdf', '2025-04-13', '11:15:00', 'Completed'),

-- 🚻 Urology (Patients 26–30, Doctors 11–12)
(26, 16, 26, 26, 11, 'Cystoscopy procedure performed; no obstruction.', 'report_26.pdf', '2025-04-13', '11:30:00', 'Completed'),
(27, 17, 27, 27, 12, 'Kidney stone removal performed via laser.', 'report_27.pdf', '2025-04-14', '11:45:00', 'Completed'),
(28, 18, 28, 28, 11, 'Prostate surgery successful; stable recovery.', 'report_28.pdf', '2025-04-14', '12:00:00', 'Completed'),
(29, 17, 29, 29, 12, 'Follow-up after lithotripsy; no residual stones.', 'report_29.pdf', '2025-04-15', '09:00:00', 'Completed'),
(30, 16, 30, 30, 11, 'Cystoscopy for urinary retention performed.', 'report_30.pdf', '2025-04-15', '09:15:00', 'Completed'),

-- 💊 General (Patients 31–50, Doctors 1–12)
(31, 19, 31, 31, 1, 'Physiotherapy for lower back pain.', 'report_31.pdf', '2025-04-16', '09:30:00', 'Completed'),
(32, 20, 32, 32, 2, 'Full blood test for general check-up.', 'report_32.pdf', '2025-04-16', '09:45:00', 'Completed'),
(33, 21, 33, 33, 3, 'Vaccination for hepatitis B administered.', 'report_33.pdf', '2025-04-17', '10:00:00', 'Completed'),
(34, 22, 34, 34, 4, 'Wound dressing for minor injury.', 'report_34.pdf', '2025-04-17', '10:15:00', 'Completed'),
(35, 23, 35, 35, 5, 'IV fluids given for dehydration.', 'report_35.pdf', '2025-04-18', '10:30:00', 'Completed'),
(36, 24, 36, 36, 6, 'Fever treatment using antipyretics.', 'report_36.pdf', '2025-04-18', '10:45:00', 'Completed'),
(37, 25, 37, 37, 7, 'Pain management session completed.', 'report_37.pdf', '2025-04-19', '11:00:00', 'Completed'),
(38, 20, 38, 38, 8, 'Blood test for thyroid function.', 'report_38.pdf', '2025-04-19', '11:15:00', 'Completed'),
(39, 19, 39, 39, 9, 'Post-fracture physiotherapy conducted.', 'report_39.pdf', '2025-04-20', '11:30:00', 'Completed'),
(40, 22, 40, 40, 10, 'Wound dressing after minor cut.', 'report_40.pdf', '2025-04-20', '11:45:00', 'Completed'),
(41, 25, 41, 41, 11, 'Pain therapy for shoulder strain.', 'report_41.pdf', '2025-04-21', '12:00:00', 'Completed'),
(42, 24, 42, 42, 12, 'Fever management and rest advised.', 'report_42.pdf', '2025-04-21', '12:15:00', 'Completed'),
(43, 19, 43, 43, 1, 'Rehabilitation for muscle strain.', 'report_43.pdf', '2025-04-22', '09:00:00', 'Completed'),
(44, 20, 44, 44, 2, 'Routine blood test performed.', 'report_44.pdf', '2025-04-22', '09:15:00', 'Completed'),
(45, 23, 45, 45, 3, 'IV fluids administered for fatigue.', 'report_45.pdf', '2025-04-23', '09:30:00', 'Completed'),
(46, 21, 46, 46, 4, 'Vaccination for tetanus given.', 'report_46.pdf', '2025-04-23', '09:45:00', 'Completed'),
(47, 24, 47, 47, 5, 'Treatment for seasonal flu.', 'report_47.pdf', '2025-04-24', '10:00:00', 'Completed'),
(48, 25, 48, 48, 6, 'Pain management and physiotherapy session.', 'report_48.pdf', '2025-04-24', '10:15:00', 'Completed'),
(49, 20, 49, 49, 7, 'General blood test and diet advice.', 'report_49.pdf', '2025-04-25', '10:30:00', 'Completed'),
(50, 19, 50, 50, 8, 'Physical therapy for joint stiffness.', 'report_50.pdf', '2025-04-25', '10:45:00', 'Completed');

-- --------------------------------------------------------

--
-- Table structure for table `user`
--

CREATE TABLE `user` (
  `userid` int(11) NOT NULL,
  `loginname` varchar(50) NOT NULL,
  `password` varchar(10) NOT NULL,
  `patientname` varchar(50) NOT NULL,
  `mobileno` varchar(15) NOT NULL,
  `email` varchar(50) NOT NULL,
  `createddateandtime` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Indexes for dumped tables
--

-- join view for patient doctor and treatment
SELECT p.patientname, d.doctorname, t.treatmenttype, tr.treatment_date, tr.status
FROM treatment_records tr
JOIN patient p ON tr.patientid = p.patientid
JOIN doctor d ON tr.doctorid = d.doctorid
JOIN treatment t ON tr.treatmentid = t.treatmentid;

--
-- Indexes for table `admin`
--
ALTER TABLE `admin`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `appointment`
--
ALTER TABLE `appointment`
  ADD PRIMARY KEY (`appointmentid`);

--
-- Indexes for table `billing`
--
ALTER TABLE `billing`
  ADD PRIMARY KEY (`billingid`);

--
-- Indexes for table `billing_records`
--
ALTER TABLE `billing_records`
  ADD PRIMARY KEY (`billingservice_id`);

--
-- Indexes for table `department`
--
ALTER TABLE `department`
  ADD PRIMARY KEY (`departmentid`);

--
-- Indexes for table `doctor`
--
ALTER TABLE `doctor`
  ADD PRIMARY KEY (`doctorid`);

--
-- Indexes for table `doctor_timings`
--
ALTER TABLE `doctor_timings`
  ADD PRIMARY KEY (`doctor_timings_id`);

--
-- Indexes for table `manage_website`
--
ALTER TABLE `manage_website`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `medicine`
--
ALTER TABLE `medicine`
  ADD PRIMARY KEY (`medicineid`);

--
-- Indexes for table `orders`
--
ALTER TABLE `orders`
  ADD PRIMARY KEY (`orderid`);

--
-- Indexes for table `patient`
--
ALTER TABLE `patient`
  ADD PRIMARY KEY (`patientid`),
  ADD KEY `loginid` (`loginid`);

--
-- Indexes for table `payment`
--
ALTER TABLE `payment`
  ADD PRIMARY KEY (`paymentid`);

--
-- Indexes for table `tbl_email_config`
--
ALTER TABLE `tbl_email_config`
  ADD PRIMARY KEY (`e_id`);

--
-- Indexes for table `tbl_permission`
--
ALTER TABLE `tbl_permission`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `tbl_permission_role`
--
ALTER TABLE `tbl_permission_role`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `tbl_role`
--
ALTER TABLE `tbl_role`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `tbl_sms_config`
--
ALTER TABLE `tbl_sms_config`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `treatment`
--
ALTER TABLE `treatment`
  ADD PRIMARY KEY (`treatmentid`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `admin`
--
ALTER TABLE `admin`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `appointment`
--
ALTER TABLE `appointment`
  MODIFY `appointmentid` int(10) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `department`
--
ALTER TABLE `department`
  MODIFY `departmentid` int(10) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `doctor`
--
ALTER TABLE `doctor`
  MODIFY `doctorid` int(10) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `doctor_timings`
--
ALTER TABLE `doctor_timings`
  MODIFY `doctor_timings_id` int(10) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `manage_website`
--
ALTER TABLE `manage_website`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `medicine`
--
ALTER TABLE `medicine`
  MODIFY `medicineid` int(10) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `patient`
--
ALTER TABLE `patient`
  MODIFY `patientid` int(10) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `tbl_email_config`
--
ALTER TABLE `tbl_email_config`
  MODIFY `e_id` int(21) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `tbl_permission`
--
ALTER TABLE `tbl_permission`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=45;

--
-- AUTO_INCREMENT for table `tbl_permission_role`
--
ALTER TABLE `tbl_permission_role`
  MODIFY `id` int(30) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=266;

--
-- AUTO_INCREMENT for table `tbl_role`
--
ALTER TABLE `tbl_role`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `tbl_sms_config`
--
ALTER TABLE `tbl_sms_config`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `treatment`
--
ALTER TABLE `treatment`
  MODIFY `treatmentid` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
