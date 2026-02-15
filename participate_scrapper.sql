-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1:3306
-- Generation Time: Feb 15, 2026 at 05:42 AM
-- Server version: 8.3.0
-- PHP Version: 8.2.18

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `tender_automation_with_ai`
--

-- --------------------------------------------------------

--
-- Table structure for table `participate_scrapper`
--

DROP TABLE IF EXISTS `participate_scrapper`;
CREATE TABLE IF NOT EXISTS `participate_scrapper` (
  `id` int NOT NULL AUTO_INCREMENT,
  `category_search` varchar(255) DEFAULT NULL,
  `bid_number` varchar(100) DEFAULT NULL,
  `item_name` text,
  `quantity` varchar(255) DEFAULT NULL,
  `dept_address` text,
  `start_date` varchar(100) DEFAULT NULL,
  `end_date` varchar(100) DEFAULT NULL,
  `corrigendum_json` longtext,
  `representation_json` longtext,
  `link` text,
  `scraped_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `bid_number` (`bid_number`)
) ENGINE=MyISAM AUTO_INCREMENT=23 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `participate_scrapper`
--

INSERT INTO `participate_scrapper` (`id`, `category_search`, `bid_number`, `item_name`, `quantity`, `dept_address`, `start_date`, `end_date`, `corrigendum_json`, `representation_json`, `link`, `scraped_at`) VALUES
(1, 'Biochemistry Analyzer (Semi-Automated)', 'GEM/2026/B/7153406', 'Biochemistry Analyzer (Semi-Automated)', '1', 'Panchayats and Rural Housing Department Gujarat', '31-01-2026 10:59 AM', '16-02-2026 11:00 AM', 'N/A', 'N/A', 'https://bidplus.gem.gov.in/showbidDocument/8888584', '2026-02-14 16:34:12'),
(2, 'Biochemistry Analyzer (Semi-Automated)', 'GEM/2026/B/7186124', 'Biochemistry Analyzer (Semi-Automated)', '1', 'Bhopal Gas Tragedy Relief and Rehabilitation Department Madhya Pradesh', '03-02-2026 4:49 PM', '17-02-2026 9:00 PM', 'N/A', 'N/A', 'https://bidplus.gem.gov.in/showbidDocument/8925828', '2026-02-14 16:34:14'),
(3, 'Biochemistry Analyzer (Semi-Automated)', 'GEM/2026/B/7224969', 'Biochemistry Analyzer (Semi-Automated)', '2', 'Panchayats and Rural Housing Department Gujarat', '11-02-2026 7:27 PM', '21-02-2026 8:00 PM', 'N/A', 'N/A', 'https://bidplus.gem.gov.in/showbidDocument/8969893', '2026-02-14 16:34:16'),
(4, 'Biochemistry Analyzer (Semi-Automated)', 'GEM/2026/B/7224431', 'Biochemistry Analyzer (Semi-Automated)', '2', 'Panchayats and Rural Housing Department Gujarat', '11-02-2026 7:20 PM', '21-02-2026 8:00 PM', 'N/A', 'N/A', 'https://bidplus.gem.gov.in/showbidDocument/8969286', '2026-02-14 16:34:18'),
(5, 'Biochemistry Analyzer (Semi-Automated)', 'GEM/2026/B/7137267', 'Biochemistry Analyzer (Semi-Automated)', '1', 'Ministry of Defence\nDepartment of Defence', '22-01-2026 11:29 AM', '16-02-2026 5:00 PM', '{\"title\": \"×\\nCorrigendum\", \"data\": [{\"change\": \"Modified On: 2026-02-06 13:14:06 | Bid extended to 2026-02-16 17:00:00\"}, {\"change\": \"Bid Opening Date: 2026-02-16 17:30:00\"}, {\"change\": \"Modified On: 2026-02-06 12:41:06 | Bid extended to 2026-02-09 12:00:00 (Auto Extension)\"}, {\"change\": \"Bid Opening Date: 2026-02-09 12:30:00 (Auto Extension)\"}]}', 'N/A', 'https://bidplus.gem.gov.in/showbidDocument/8870102', '2026-02-14 16:34:22'),
(6, 'Biochemistry Analyzer (Semi-Automated)', 'GEM/2026/B/7214007', 'Biochemistry Analyzer (Semi-Automated)', '4', 'Ministry of Health and Family Welfare\nDepartment of Health and Family Welfare', '09-02-2026 6:18 PM', '20-02-2026 11:00 AM', 'N/A', 'N/A', 'https://bidplus.gem.gov.in/showbidDocument/8957508', '2026-02-14 16:34:24'),
(7, 'Biochemistry Analyzer (Semi-Automated)', 'GEM/2026/B/7150832', 'Biochemistry Analyzer (Semi-Automated)', '8', 'Health and Family Welfare Department Tripura', '10-02-2026 11:14 AM', '23-02-2026 12:00 PM', 'N/A', 'N/A', 'https://bidplus.gem.gov.in/showbidDocument/8885420', '2026-02-14 16:34:28'),
(8, 'Biochemistry Analyzer (Semi-Automated)', 'GEM/2026/B/7231819', 'Biochemistry Analyzer (Semi-Automated)', '1', 'Health & Family Welfare Department Gujarat', '12-02-2026 6:41 PM', '27-02-2026 7:00 PM', 'N/A', 'N/A', 'https://bidplus.gem.gov.in/showbidDocument/8977483', '2026-02-14 16:34:31'),
(9, 'Biochemistry Analyzer (Semi-Automated)', 'GEM/2026/B/7231202', 'Biochemistry Analyzer (Semi-Automated)', '11', 'Health and Family Welfare Department Odisha', '12-02-2026 6:22 PM', '23-02-2026 7:00 PM', 'N/A', 'N/A', 'https://bidplus.gem.gov.in/showbidDocument/8976798', '2026-02-14 16:34:35'),
(10, 'Biochemistry Analyzer (Semi-Automated)', 'GEM/2026/B/7218069', 'Biochemistry Analyzer (Semi-Automated)', '16', 'Health and Family Welfare Department Delhi', '13-02-2026 5:25 PM', '23-02-2026 6:00 PM', 'N/A', 'N/A', 'https://bidplus.gem.gov.in/showbidDocument/8962161', '2026-02-14 16:34:38'),
(11, 'Fully Automatic Biochemistry Analyzer (V2)', 'GEM/2025/B/6940864', 'Fully Automatic Biochemistry Analyzer (V2)', '1', 'Health & Family Welfare Department Gujarat', '13-01-2026 4:57 PM', '05-03-2026 5:00 PM', '{\"title\": \"×\\nCorrigendum\", \"data\": [{\"change\": \"Modified On: 2026-01-29 11:42:40 | Bid extended to 2026-03-05 17:00:00\"}, {\"change\": \"Bid Opening Date: 2026-03-05 17:30:00\"}, {\"change\": \"Modified On: 2026-01-28 22:30:24 | Bid extended to 2026-01-31 17:00:00 (Auto Extension)\"}, {\"change\": \"Bid Opening Date: 2026-01-31 17:30:00 (Auto Extension)\"}]}', '{\"title\": \"×\\nPublish Representations\", \"data\": []}', 'https://bidplus.gem.gov.in/showbidDocument/8645146', '2026-02-14 16:35:46'),
(12, 'Fully Automatic Biochemistry Analyzer (V2)', 'GEM/2026/B/7188449', 'Fully Automatic Biochemistry Analyzer (V2)', '1', 'Agriculture and Co-operation Department Gujarat', '04-02-2026 8:21 AM', '19-02-2026 9:00 AM', 'N/A', 'N/A', 'https://bidplus.gem.gov.in/showbidDocument/8928412', '2026-02-14 16:35:48'),
(13, 'Fully Automatic Biochemistry Analyzer (V2)', 'GEM/2026/B/7189467', 'Fully Automatic Biochemistry Analyzer (V2)', '2', 'Health and Family Welfare Department Mizoram', '04-02-2026 12:01 PM', '16-02-2026 11:00 AM', 'N/A', '{\"title\": \"×\\nPublish Representations\", \"data\": [{\"field\": \"section\", \"old\": \"Query\", \"new\": \"Reply\"}, {\"field\": \"Product/Service specification\", \"old\": \"Specification as per tender - Probe dispensers : Probe dispensers must have level detectors and must typically use between 2-25 μl of sample Requested Specifications - Probe dispensers : Probe dispensers must have level detectors and must typically use between 2-50 μl of sample Justification - In advanced biochemistry analyzers, a standard volume range of 2–50 µL is adequate to perform all types of tests, depending on the methods, modes, and manufacturer specifications. The current specification limits participation to a few makes. Expanding this range will promote fair technical comparability across widely accepted platforms and prevent the unnecessary exclusion of suitable products.\", \"new\": \"The bid specification is desired by Specialists/End users and at present we cannot deviate from these specifications\"}, {\"field\": \"\", \"old\": \"Specification as per tender - Minimum number of STAT samples at a Time : ≥ 10 Requested Specifications - Minimum number of STAT samples at a Time : any position usable for STAT to enable priority analysis. Justification - Allowing any position on the sample disk to be used for STAT samples promotes a more competitive and inclusive procurement process by accommodating a broader range of instrument configurations. Therefore, requesting to amend the specifications to enable other participants to participate in tender and provide better instrument with superior specifications.\", \"new\": \"The bid specification is desired by Specialists/End users and at present we cannot deviate from these specifications\"}, {\"field\": \"Product/Service specification\", \"old\": \"Bid Requirement: Minimum sample capacity at a time - 35-49. Amendment Requested: Minimum sample capacity at a time - 26-34. Justification remarks: Sample capacity does not affect instrument performance or throughput, as the instrument is equipped with a continuous sample loading facility.\", \"new\": \"The bid specification is desired by Specialists/End users and at present we cannot deviate from these specifications\"}]}', 'https://bidplus.gem.gov.in/showbidDocument/8929567', '2026-02-14 16:35:53'),
(14, 'Fully Automatic Biochemistry Analyzer (V2)', 'GEM/2026/B/7204528', 'Fully Automatic Biochemistry Analyzer (V2)', '2', 'Animal Husbandry Dairy Development and Fisheries Department Maharashtra', '06-02-2026 6:46 PM', '16-02-2026 7:00 PM', 'N/A', 'N/A', 'https://bidplus.gem.gov.in/showbidDocument/8946516', '2026-02-14 16:35:55'),
(15, 'Fully Automatic Biochemistry Analyzer (V2)', 'GEM/2026/B/7195127', 'Fully Automatic Biochemistry Analyzer (V2)', '1', 'Himachal Pradesh University, Shimla', '05-02-2026 12:03 PM', '18-02-2026 2:00 PM', 'N/A', 'N/A', 'https://bidplus.gem.gov.in/showbidDocument/8935954', '2026-02-14 16:35:57'),
(16, 'Fully Automatic Biochemistry Analyzer (V2)', 'GEM/2026/B/7206506', 'Fully Automatic Biochemistry Analyzer (V2)', '1', 'SKUAST Kashmir', '07-02-2026 1:30 PM', '17-02-2026 2:00 PM', 'N/A', 'N/A', 'https://bidplus.gem.gov.in/showbidDocument/8948748', '2026-02-14 16:35:59'),
(17, 'Fully Automatic Biochemistry Analyzer (V2)', 'GEM/2025/B/7055668', 'Fully Automatic Biochemistry Analyzer (V2)', '1', 'Medical Education Department Uttar Pradesh', '13-01-2026 1:24 PM', '20-02-2026 9:00 PM', '{\"title\": \"×\\nCorrigendum\", \"data\": [{\"change\": \"Modified On: 2026-02-09 11:17:13 | Bid extended to 2026-02-20 21:00:00\"}, {\"change\": \"Bid Opening Date: 2026-02-20 21:30:00\"}, {\"change\": \"Modified On: 2026-01-30 17:00:58 | Bid extended to 2026-02-10 21:00:00\"}, {\"change\": \"Bid Opening Date: 2026-02-10 21:30:00\"}]}', 'N/A', 'https://bidplus.gem.gov.in/showbidDocument/8776188', '2026-02-14 16:36:03'),
(18, 'Fully Automatic Biochemistry Analyzer (V2)', 'GEM/2025/B/7058292', 'Fully Automatic Biochemistry Analyzer (V2)', '1', 'Medical Education Department Uttar Pradesh', '31-12-2025 1:43 PM', '16-02-2026 10:00 AM', '{\"title\": \"×\\nCorrigendum\", \"data\": [{\"change\": \"Modified On: 2026-02-09 12:52:38 | Bid extended to 2026-02-16 10:00:00\"}, {\"change\": \"Bid Opening Date: 2026-02-16 10:30:00\"}]}', '{\"title\": \"×\\nPublish Representations\", \"data\": [{\"field\": \"section\", \"old\": \"Query\", \"new\": \"Reply\"}, {\"field\": \"Other\", \"old\": \"As per Rule 153(III) of GFR 2017, DPIIT order dated September 16, 2020, and subsequent order dated February 16, 2021, by the Department of Pharmaceuticals (DOP), certain Medical Device items listed in Annex I have been specified. Under these guidelines, only Class I local suppliers are eligible to participate in bidding for these items, regardless of purchase value. Since it is part of GFR 2017 & in form of order so every buyer has to use \\\"Reserve for Make in India\\\" instead of \\\"Preference to Make in India\\\" for all products listed in Annexure-I. It is noteworthy that Annexure-I includes item no. 134, which refers to the \\\"Fully Automatic Bio Chemistry Analyser.\", \"new\": \"Not Accepted The desired Instrument with similar specification with TDM of Drugs are not available as made in India\"}, {\"field\": \"Product/Service specification\", \"old\": \"Request to add BIS certification as per the NHSRC circular dated 24th July 2018. BIS certification is available for the Fully Automatic Biochemistry Analyser. Link for NHRC Circular for reference: http://164.100.117.80/sites/default/files/Guideline regarding requirement and non-requirement of USFDA CE Certification etc. in Procurement of Medical Devices.\", \"new\": \"Not Accepted The desired Instrument with similar specification with TDM of drugs are not available as made in India Thus BIS is not applicable\"}, {\"field\": \"\", \"old\": \"Bid Requirement: System should be USFDA and European CE approved Changes Requested: CE / USFDA / BIS Justification: As per circular No. P-45014/33/2021/BE-11(E-64737) Dated: 20th Dec 2022 issued by Ministry of Commerce & Industry (Public Procurement Section), Clause No. 1b (Mandatory USFDA / European CE or any other similar Foreign Certification as alternative in without specifying any equivalent Indian Certification as procurement of Medical Devices) Categorically informing that government agencies must ensure that their tender s do not include restrictive and discriminatory conditions against local Manufacturer / suppliers. Hence, kindly consider the CE certificate instead of European CE for the subject tender.\", \"new\": \"Accepted\"}]}', 'https://bidplus.gem.gov.in/showbidDocument/8779305', '2026-02-14 16:36:09'),
(19, 'Fully Automatic Biochemistry Analyzer (V2)', 'GEM/2026/B/7230983', 'Fully Automatic Biochemistry Analyzer (V2)', '1', 'Ministry of Youth Affairs and Sports\nDepartment of Sports', '12-02-2026 5:23 PM', '23-02-2026 5:00 PM', 'N/A', 'N/A', 'https://bidplus.gem.gov.in/showbidDocument/8976555', '2026-02-14 16:36:11'),
(20, 'Fully Automatic Biochemistry Analyzer (V2)', 'GEM/2026/B/7234133', 'Fully Automatic Biochemistry Analyzer (V2)', '1', 'Ministry of Science and Technology\nDepartment of Scientific and Industrial Research (DSIR)', '13-02-2026 3:24 PM', '06-03-2026 4:00 PM', 'N/A', 'N/A', 'https://bidplus.gem.gov.in/showbidDocument/8980103', '2026-02-14 16:36:13'),
(21, 'Fully Automatic Biochemistry Analyzer (V2)', 'GEM/2026/B/7155123', 'Fully Automatic Biochemistry Analyzer (V2)', '1', 'Ministry of Coal\nCOAL INDIA LIMITED', '14-02-2026 9:00 AM', '25-02-2026 1:00 PM', 'N/A', 'N/A', 'https://bidplus.gem.gov.in/showbidDocument/8890530', '2026-02-14 16:36:26'),
(22, 'Veterinary Hematology Analyzer (V2)', 'GEM/2026/B/7204282', 'Veterinary Hematology Analyzer (V2)', '2', 'Animal Husbandry Dairy Development and Fisheries Department Maharashtra', '06-02-2026 6:22 PM', '16-02-2026 7:00 PM', 'N/A', 'N/A', 'https://bidplus.gem.gov.in/showbidDocument/8946233', '2026-02-14 16:36:51');
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
