-- MySQL dump 10.13  Distrib 8.0.43, for Win64 (x86_64)
--
-- Host: 127.0.0.1    Database: medical_dashboard
-- ------------------------------------------------------
-- Server version	8.0.43

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `appointments`
--

DROP TABLE IF EXISTS `appointments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `appointments` (
  `id` int NOT NULL AUTO_INCREMENT,
  `patient_id` int DEFAULT NULL,
  `doctor_id` int DEFAULT NULL,
  `hospital_id` int DEFAULT NULL,
  `appointment_date` date DEFAULT NULL,
  `appointment_time` time DEFAULT NULL,
  `status` varchar(20) DEFAULT 'pending',
  `reason` text,
  `consultation_notes` text,
  `symptoms` text,
  `vital_signs` text,
  `notes` text,
  `diagnosis` text,
  `treatment_plan` text,
  `medications` text,
  `instructions` text,
  `follow_up_date` date DEFAULT NULL,
  `doctor_signature` varchar(255) DEFAULT NULL,
  `treatment` text,
  `prescription` text,
  `next_visit` date DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `patient_id` (`patient_id`),
  KEY `doctor_id` (`doctor_id`),
  KEY `hospital_id` (`hospital_id`),
  CONSTRAINT `appointments_ibfk_1` FOREIGN KEY (`patient_id`) REFERENCES `patients` (`id`),
  CONSTRAINT `appointments_ibfk_2` FOREIGN KEY (`doctor_id`) REFERENCES `doctors` (`id`),
  CONSTRAINT `appointments_ibfk_3` FOREIGN KEY (`hospital_id`) REFERENCES `hospitals` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `appointments`
--

LOCK TABLES `appointments` WRITE;
/*!40000 ALTER TABLE `appointments` DISABLE KEYS */;
INSERT INTO `appointments` VALUES (1,1,1,1,'2025-08-06','10:30:00','completed','cold and fever','• Patient\'s history: 29-year-old male, non-smoker, with a history of seasonal allergies. Reports onset of dry cough and fatigue since last week, worsened in the past 2 days. No shortness of breath or wheezing.\r\n• Physical examination findings: Clear chest on auscultation, throat redness, no lymphadenopathy, nasal congestion observed.\r\n• Tests recommended: CBC, chest X-ray if symptoms persist beyond 7 days.\r\n• Patient\'s concerns addressed: Fear of COVID; advised current symptoms are not indicative, but asked to monitor temperature and oxygen saturation.','• Persistent cough for 5 days\r\n• Mild chest pain while coughing\r\n• Fatigue\r\n• Occasional low-grade fever','• Blood Pressure: 122/78 mmHg\r\n• Heart Rate: 88 bpm\r\n• Temperature: 99.4°F\r\n• Respiratory Rate: 18/min\r\n• Oxygen Saturation: 96%\r\n• Weight: 68 kg',NULL,'• Primary Diagnosis: Acute Bronchitis\r\n• Secondary Diagnosis: Allergic Rhinitis\r\n• ICD Codes: J20.9 (Acute Bronchitis, unspecified), J30.9 (Allergic rhinitis, unspecified)','• Immediate treatment steps: Start prescribed medications, rest, and increase fluid intake.\r\n• Lifestyle modifications: Avoid cold beverages, maintain hydration.\r\n• Dietary recommendations: Warm fluids, light meals. Avoid allergens (dust, pollen).\r\n• Activity restrictions: Avoid strenuous physical activities for 5 days.\r\n• Further tests/procedures needed: Chest X-ray only if no improvement in 7–10 days.','1.Levocetirizine 5mg – 1 tablet – Once daily – 7 days – After dinner\r\n2.Dextromethorphan Syrup 10ml – 10ml – Thrice daily – 5 days – After meals\r\n3.Paracetamol 500mg – 1 tablet – Thrice daily – 3 days – After meals (if fever persists)\r\n4.Steam inhalation – 2 times a day – 5 days – Before bed and in morning','• Take medications after meals as prescribed.\r\n• Avoid cold air, dusty environments, and smoking areas.\r\n• Watch for high fever (>101°F), breathlessness, or worsening symptoms – return to hospital immediately.\r\n• Return if symptoms don’t improve in 5–7 days.\r\n• Maintain a light and warm diet.\r\n• Avoid vigorous activity until full recovery.','2025-08-06','Manjunatha',NULL,NULL,NULL,'2025-08-05 08:09:10'),(2,1,3,1,'2025-08-06','10:20:00','completed','checkup','• Patient’s History: Rajesh reports persistent cough with intermittent blood-tinged sputum, fatigue, and progressive weight loss over the last 4–5 weeks. No known history of TB, non-smoker, no chronic illnesses. Lives in shared accommodation.\r\n• Physical Examination: Crepitations in upper lobe during auscultation, pallor observed, mild lymph node enlargement in neck.\r\n• Tests Recommended:\r\n   -Chest X-ray (PA view)\r\n   -Sputum AFB test\r\n   -Complete Blood Count (CBC)\r\n   -ESR and CRP\r\n   -HIV test (as standard TB protocol)\r\n• Patient Concerns Addressed: Concerned about weight loss and contagiousness. Counseled on precautions and testing process.','• Persistent cough (>3 weeks)\r\n• Fever (102.5°F)\r\n• Night sweats\r\n• Loss of appetite\r\n• Chest pain while coughing\r\n• Weight loss (approx. 5 kg in 1 month)\r\n• Fatigue and general weakness','• Blood Pressure: 110/70 mmHg\r\n• Heart Rate: 96 bpm\r\n• Temperature: 102.5°F\r\n• Respiratory Rate: 24/min\r\n• Oxygen Saturation: 94%\r\n• Weight: 58 kg',NULL,'• Primary Diagnosis: Suspected Pulmonary Tuberculosis (PTB)\r\n• Secondary Diagnosis: Mild Anemia\r\n• ICD Codes: A15.0 (Tuberculosis of lung), D50.9 (Iron deficiency anemia, unspecified)','• Immediate Treatment Steps:\r\nStarted on empirical anti-tubercular treatment (Category I) as per RNTCP protocol (until sputum/X-ray confirms).\r\nNutritional supplements initiated.\r\n• Lifestyle Modifications:\r\nIsolate from others as much as possible\r\nMaintain hygiene when coughing/sneezing\r\n• Dietary Recommendations:\r\nHigh-protein, high-calorie diet with supplements (e.g., eggs, dairy, legumes)\r\n• Activity Restrictions:\r\n\r\nAvoid heavy physical exertion, take adequate rest\r\n• Further Tests/Procedures Needed:\r\nMantoux test\r\nLiver Function Test (to monitor medication effects)\r\nFollow-up radiological review in 2 weeks','1.Rifampicin + Isoniazid + Pyrazinamide + Ethambutol – Fixed Dose Combination – Once daily – 2 months – Empty stomach\r\n2.Iron Supplement (Ferrous Sulfate 325mg) – 1 tablet – Once daily – 1 month – After meals\r\n3.Multivitamin Tablet – 1 tablet – Once daily – 30 days – After meals\r\n4.Paracetamol 500mg – 1 tablet – Thrice daily – 3 days – If fever persists\r\n5.ORS Sachets – 1 after every loose motion – As needed – Rehydration','• Take TB medications strictly at the same time every day\r\n• Avoid alcohol and liver-damaging drugs\r\n• Do not miss doses; inform hospital immediately in case of side effects\r\n• Stay isolated until sputum test is negative\r\n• Return immediately if symptoms worsen (shortness of breath, bleeding, vomiting)\r\n• Avoid sharing utensils or close contact with family\r\n• Rest, hydrate, and eat well – protein and calorie intake is essential\r\n• Attend scheduled follow-ups without fail','2025-08-06','Harish',NULL,NULL,NULL,'2025-08-05 10:49:44'),(3,1,3,1,'2025-08-06','10:20:00','completed','health issue','• Patient’s History: Reports increased thirst, polyuria, and fatigue over the past 3 months. Mild tingling and numbness in lower limbs for the past month. Family history of diabetes (mother). No history of smoking or alcohol.\r\n• Physical Examination: Reduced vibratory sensation in feet, slight loss of deep tendon reflexes, blurred vision in Snellen chart, no foot ulcers observed.\r\n• Tests Recommended:\r\nHbA1c\r\nFasting & Postprandial Blood Sugar\r\nLipid profile\r\nKidney function test (KFT)\r\nNerve conduction study\r\nFoot exam (monofilament testing)\r\n• Patient’s Concerns Addressed: Educated on the seriousness of diabetic complications, medication adherence, diet control, and daily foot care.','• Numbness and tingling in both feet\r\n• Fatigue and blurred vision\r\n• Increased thirst and urination\r\n• Occasional dizziness\r\n• Unexplained weight loss over the last 2 months','• Blood Pressure: 140/90 mmHg\r\n• Heart Rate: 92 bpm\r\n• Temperature: 98.9°F\r\n• Respiratory Rate: 16/min\r\n• Oxygen Saturation: 97%\r\n• Weight: 75 kg',NULL,'• Primary Diagnosis: Type 2 Diabetes Mellitus\r\n• Secondary Diagnosis: Early Diabetic Neuropathy\r\n• ICD Codes: E11.9 (Type 2 diabetes mellitus without complications), G63.2 (Diabetic polyneuropathy)','• Immediate Treatment Steps:\r\nInitiate oral hypoglycemic agents\r\nStart lifestyle intervention and foot care education\r\n• Lifestyle Modifications:\r\nRegular blood sugar monitoring\r\n30 mins daily walk, weight loss if possible\r\n• Dietary Recommendations:\r\nLow glycemic index foods, avoid sugar, junk food, and saturated fats\r\nSmall, frequent meals\r\n• Activity Restrictions:\r\nAvoid barefoot walking\r\nNo vigorous physical activity until glucose is stabilized\r\n• Further Tests/Procedures Needed:\r\nEye fundus exam\r\nRegular HbA1c check every 3 months','1.Metformin 500mg – 1 tablet – Twice daily – Continuous – After meals\r\n2.Pregabalin 75mg – 1 capsule – Once daily – 30 days – At bedtime (for neuropathy)\r\n3.Multivitamin (Neurobion Forte) – 1 tablet – Once daily – 1 month – After meals\r\n4.Telmisartan 40mg – 1 tablet – Once daily – Continuous – For BP control\r\n5.Glimepiride 1mg – 1 tablet – Once daily – Morning – Before breakfast','• Strictly adhere to medication schedule\r\n• Check blood sugar at home using glucometer – fasting and post-meal\r\n• Follow diabetic diet plan as advised\r\n• Avoid sweets, alcohol, sugary beverages\r\n• Examine feet daily for cuts, wounds, blisters\r\n• Contact hospital if vision worsens, dizziness, or blood sugar < 70 mg/dL\r\n• Schedule regular reviews every month','2025-08-06','Harish',NULL,NULL,NULL,'2025-08-05 11:32:00'),(4,2,1,1,'2025-08-07','11:00:00','completed','leg pain','• Patient’s History: Reports increased thirst, polyuria, and fatigue over the past 3 months. Mild tingling and numbness in lower limbs for the past month. Family history of diabetes (mother). No history of smoking or alcohol.\r\n• Physical Examination: Reduced vibratory sensation in feet, slight loss of deep tendon reflexes, blurred vision in Snellen chart, no foot ulcers observed.\r\n• Tests Recommended:\r\n\r\nHbA1c\r\n\r\nFasting & Postprandial Blood Sugar\r\n\r\nLipid profile\r\n\r\nKidney function test (KFT)\r\n\r\nNerve conduction study\r\n\r\nFoot exam (monofilament testing)\r\n• Patient’s Concerns Addressed: Educated on the seriousness of diabetic complications, medication adherence, diet control, and daily foot care.','• Numbness and tingling in both feet\r\n• Fatigue and blurred vision\r\n• Increased thirst and urination\r\n• Occasional dizziness\r\n• Unexplained weight loss over the last 2 months','• Blood Pressure: 140/90 mmHg\r\n• Heart Rate: 92 bpm\r\n• Temperature: 98.9°F\r\n• Respiratory Rate: 16/min\r\n• Oxygen Saturation: 97%\r\n• Weight: 75 kg',NULL,'• Primary Diagnosis: Type 2 Diabetes Mellitus\r\n• Secondary Diagnosis: Early Diabetic Neuropathy\r\n• ICD Codes: E11.9 (Type 2 diabetes mellitus without complications), G63.2 (Diabetic polyneuropathy)\r\n\r\n','• Immediate Treatment Steps:\r\nInitiate oral hypoglycemic agents\r\nStart lifestyle intervention and foot care education\r\n• Lifestyle Modifications:\r\nRegular blood sugar monitoring\r\n30 mins daily walk, weight loss if possible\r\n• Dietary Recommendations:\r\nLow glycemic index foods, avoid sugar, junk food, and saturated fats\r\nSmall, frequent meals\r\n• Activity Restrictions:\r\nAvoid barefoot walking\r\nNo vigorous physical activity until glucose is stabilized\r\n• Further Tests/Procedures Needed:\r\nEye fundus exam\r\nRegular HbA1c check every 3 months','1.Metformin 500mg – 1 tablet – Twice daily – Continuous – After meals\r\n2.Pregabalin 75mg – 1 capsule – Once daily – 30 days – At bedtime (for neuropathy)\r\n3.Multivitamin (Neurobion Forte) – 1 tablet – Once daily – 1 month – After meals\r\n4.Telmisartan 40mg – 1 tablet – Once daily – Continuous – For BP control\r\n5.Glimepiride 1mg – 1 tablet – Once daily – Morning – Before breakfast','• Strictly adhere to medication schedule\r\n• Check blood sugar at home using glucometer – fasting and post-meal\r\n• Follow diabetic diet plan as advised\r\n• Avoid sweets, alcohol, sugary beverages\r\n• Examine feet daily for cuts, wounds, blisters\r\n• Contact hospital if vision worsens, dizziness, or blood sugar < 70 mg/dL\r\n• Schedule regular reviews every month','2025-08-20','Manjunatha',NULL,NULL,NULL,'2025-08-05 12:47:37'),(5,2,1,1,'2025-08-07','11:00:00','rejected','leg pain',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2025-08-05 12:47:47'),(6,1,5,2,'2025-08-09','10:00:00','completed','checkup','• Patient History: Patient reports onset of fever and body aches 2 days ago, followed by headache, dry cough, and nausea. No known comorbidities. No recent travel, but lives in an area with reported COVID-19 cases.\r\n• Physical Examination Findings: Mild dehydration noted, throat appears mildly inflamed. No signs of pneumonia on auscultation.\r\n• Tests Recommended:\r\n– RT-PCR COVID-19 test (nasal swab)\r\n– CBC, CRP\r\n– Chest X-ray if symptoms worsen\r\n• Patient Concerns Addressed: Asked about test procedures, home isolation, medication side effects, and when to seek help.','• Fever (102.1°F)\r\n• Headache\r\n• Nausea\r\n• Body pain\r\n• Dry cough\r\n• Fatigue','• Blood Pressure: 118/76 mmHg\r\n• Heart Rate: 94 bpm\r\n• Temperature: 102.1°F\r\n• Respiratory Rate: 22/min\r\n• Oxygen Saturation: 94%\r\n• Weight: 67 kg',NULL,'• Primary Diagnosis: COVID-19 (Suspected Viral Infection – SARS-CoV-2)\r\n• Secondary Diagnosis: Mild dehydration\r\n• ICD Code: U07.1 – COVID-19, virus identified','• Immediate Treatment Steps:\r\n– Symptomatic treatment for fever and body pain\r\n– Hydration and rest\r\n• Lifestyle Modifications:\r\n– Home isolation for minimum 7 days or until symptoms resolve\r\n• Dietary Recommendations:\r\n– Light, easily digestible meals\r\n– Adequate fluids, warm soups, fruits\r\n• Activity Restrictions:\r\n– Bed rest; avoid physical exertion\r\n• Further Tests/Procedures:\r\n– Follow-up COVID test if symptoms persist beyond 7 days','Paracetamol 500mg – 1 tablet – Thrice daily – 5 days – After meals\r\n\r\nOndansetron 4mg – 1 tablet – Twice daily – 3 days – Before meals if nausea persists\r\n\r\nORS Sachets – 1 sachet in 1L water – As needed – For hydration\r\n\r\nVitamin C + Zinc tablets – 1 tablet – Once daily – 10 days – After breakfast','• Take medications strictly as advised\r\n• Isolate at home, use a mask if around others\r\n• Avoid cold drinks and oily/spicy food\r\n• Watch for warning signs: breathlessness, chest pain, worsening fever\r\n• Seek immediate care if oxygen saturation falls below 92%\r\n• Maintain good hydration and sleep\r\n• Return if symptoms do not improve within 5 days','2025-08-15','Mohan',NULL,NULL,NULL,'2025-08-06 14:39:01'),(7,1,1,1,'2026-01-20','10:10:00','completed','normal checkup','• Patient\'s history: 48-year-old male, no significant family history of cancer, presenting with chronic abdominal discomfort, intermittent rectal bleeding, and changes in bowel habits for the past 3 months.\r\n• Physical examination findings: Mild tenderness in the lower left quadrant, no palpable masses, mild pallor.\r\n• Any tests recommended: Colonoscopy, biopsy (already done confirming adenocarcinoma), CT scan for staging, full blood panel, liver function tests.\r\n• Patient\'s concerns addressed: Discussed diagnosis, prognosis, and treatment options including surgery and chemotherapy. Patient expressed anxiety regarding side effects of chemotherapy; provided counseling and educational materials.','• Unexplained weight loss (5 kg in last 2 months)\r\n• Persistent fatigue\r\n• Loss of appetite\r\n• Localized pain in lower abdomen\r\n• Night sweats\r\n• Mild fever (100.2°F)','• Blood Pressure: 122/78 mmHg\r\n• Heart Rate: 86 bpm\r\n• Temperature: 100.2°F\r\n• Respiratory Rate: 18/min\r\n• Oxygen Saturation: 96%\r\n• Weight: 62 kg',NULL,'• Primary Diagnosis: Colorectal Cancer – Stage II (Adenocarcinoma)\r\n• Secondary Diagnosis: Iron-deficiency anemia secondary to chronic blood loss\r\n• ICD Codes:\r\nC18.9 (Malignant neoplasm of colon, unspecified)\r\nD50.9 (Iron deficiency anemia, unspecified)','• Immediate treatment steps: Refer to oncology for surgical resection followed by adjuvant chemotherapy.\r\n• Lifestyle modifications: High-protein diet, avoid processed foods, maintain hydration, regular gentle physical activity as tolerated.\r\n• Dietary recommendations: Increase intake of fresh fruits, vegetables, and iron-rich foods; limit red meat and alcohol.\r\n• Activity restrictions: Avoid strenuous exercise during chemotherapy; encourage light walking.\r\n• Further tests/procedures needed: PET scan to rule out metastasis, genetic testing if indicated.','Ferrous Sulfate 325mg – 1 tablet – Once daily – 3 months – After meals.\r\nOndansetron 8mg – 1 tablet – Twice daily – 5 days – 30 minutes before meals (for chemotherapy-induced nausea).\r\nPantoprazole 40mg – 1 tablet – Once daily – 30 minutes before breakfast (gastric protection).','• Take iron supplements after meals to reduce stomach upset.\r\n• Avoid raw or undercooked foods during chemotherapy due to infection risk.\r\n• Report any persistent fever, severe abdominal pain, or sudden weight loss immediately.\r\n• Maintain good oral hygiene to prevent mouth sores during chemotherapy.\r\n• Keep a symptom diary to discuss during follow-up visits.','2026-01-30','Manjunatha',NULL,NULL,NULL,'2025-08-10 17:02:11');
/*!40000 ALTER TABLE `appointments` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `doctors`
--

DROP TABLE IF EXISTS `doctors`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `doctors` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `password` varchar(255) NOT NULL,
  `specialization` varchar(100) DEFAULT NULL,
  `hospital_id` int DEFAULT NULL,
  `phone` varchar(15) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `email` (`email`),
  KEY `hospital_id` (`hospital_id`),
  CONSTRAINT `doctors_ibfk_1` FOREIGN KEY (`hospital_id`) REFERENCES `hospitals` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `doctors`
--

LOCK TABLES `doctors` WRITE;
/*!40000 ALTER TABLE `doctors` DISABLE KEYS */;
INSERT INTO `doctors` VALUES (1,'Manjunatha','Manju123@gmail.com','scrypt:32768:8:1$k0NMb27d7u1G6TfJ$4317bf64bef0597a35de715a03261b93faa2fdd3c14b04dbcf490d5bbd938b8dfcb64dcec7953a8c0c346c0f62c31037f7f28e2409fb6bcbb9f1e87512ec16c3','Orthopedics',1,'9811111111','2025-08-05 08:05:11'),(3,'Harish','Harish123@gmail.com','scrypt:32768:8:1$xrLqgETGJibXhcoY$93d260ce16b371bad28262f8f537308683427c480bd390dbb061e09da805d1d8476fbbc324c5ea2ab8dbeddb68aba0b46de58d3457f6b0a56c258127cb8cc5dc','Surgery',1,'9898000000','2025-08-05 08:06:26'),(4,'Rahul  M D','Rahul123@gmail.com','scrypt:32768:8:1$eLuS8B8g9wFx7tpD$7a757df53826d5ffee255a8260737ffb7deb6c5038dd14bb83dc88e0f3fa8d111bd55b81761a5ab4cafb1516958b08f4894e981852e10fa3bd436624f5219076','Dermatology',1,'9898656571','2025-08-05 13:23:11'),(5,'Mohan','Mohan123@gmail.com','scrypt:32768:8:1$ARrXEqVcwW9CAVEJ$9099ea1e0e8da231b7fb1a57d43bed1e2fed2222e6039876baef1990a204fb43aa2edcd6a65bb5bc042e42dc3e1174494574c5a9440a3770fcd63e3f5aff40eb','Pediatrics',2,'9948986787','2025-08-05 13:37:02');
/*!40000 ALTER TABLE `doctors` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `hospitals`
--

DROP TABLE IF EXISTS `hospitals`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `hospitals` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `password` varchar(255) NOT NULL,
  `address` text,
  `phone` varchar(15) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `email` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `hospitals`
--

LOCK TABLES `hospitals` WRITE;
/*!40000 ALTER TABLE `hospitals` DISABLE KEYS */;
INSERT INTO `hospitals` VALUES (1,'Manipal','Manipal123@gmail.com','scrypt:32768:8:1$GNYZ1lnzcJsXgCrc$223edb4d39a3530b412f8249703215ce876ae954f6ca2c6712d0cbe0b811951095f425f7661476744978db376da62f531176c4d19a62b92099c8fafdc9dc002b','Bengaluru, JP nagar','9898989898','2025-08-05 07:57:57'),(2,'Apolo','Apolo123@gmail.com','scrypt:32768:8:1$4Iq44AMabT2t8DqK$694aacd0489d7f2bfa57f380c42d7b4c4f52452ca8ca1862cfd01c4c952b901b87fc6da5b022d438e9231ed9de4c9b8a3859e173a53c0dcd0f96d80815534399','Bengaluru','9999999999','2025-08-05 13:36:07');
/*!40000 ALTER TABLE `hospitals` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `patient_health_events`
--

DROP TABLE IF EXISTS `patient_health_events`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `patient_health_events` (
  `id` int NOT NULL AUTO_INCREMENT,
  `patient_id` int DEFAULT NULL,
  `event_type` enum('diagnosis','medication','procedure','lab_result','appointment','hospitalization') DEFAULT NULL,
  `event_title` varchar(255) DEFAULT NULL,
  `event_description` text,
  `event_date` date DEFAULT NULL,
  `end_date` date DEFAULT NULL,
  `severity` enum('low','medium','high','critical') DEFAULT NULL,
  `category` varchar(100) DEFAULT NULL,
  `provider_name` varchar(255) DEFAULT NULL,
  `location` varchar(255) DEFAULT NULL,
  `status` enum('active','completed','cancelled','ongoing') DEFAULT NULL,
  `notes` text,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `patient_id` (`patient_id`),
  CONSTRAINT `patient_health_events_ibfk_1` FOREIGN KEY (`patient_id`) REFERENCES `patients` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `patient_health_events`
--

LOCK TABLES `patient_health_events` WRITE;
/*!40000 ALTER TABLE `patient_health_events` DISABLE KEYS */;
/*!40000 ALTER TABLE `patient_health_events` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `patient_medical_history`
--

DROP TABLE IF EXISTS `patient_medical_history`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `patient_medical_history` (
  `id` int NOT NULL AUTO_INCREMENT,
  `patient_id` int DEFAULT NULL,
  `event_type` enum('diagnosis','medication','procedure','lab_result','appointment','hospitalization','surgery','vaccination') DEFAULT NULL,
  `event_title` varchar(255) DEFAULT NULL,
  `event_description` text,
  `event_date` date DEFAULT NULL,
  `end_date` date DEFAULT NULL,
  `severity` enum('low','medium','high','critical') DEFAULT NULL,
  `category` varchar(100) DEFAULT NULL,
  `doctor_name` varchar(255) DEFAULT NULL,
  `hospital_name` varchar(255) DEFAULT NULL,
  `status` enum('active','completed','discontinued','ongoing') DEFAULT NULL,
  `notes` text,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `patient_id` (`patient_id`),
  CONSTRAINT `patient_medical_history_ibfk_1` FOREIGN KEY (`patient_id`) REFERENCES `patients` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `patient_medical_history`
--

LOCK TABLES `patient_medical_history` WRITE;
/*!40000 ALTER TABLE `patient_medical_history` DISABLE KEYS */;
/*!40000 ALTER TABLE `patient_medical_history` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `patients`
--

DROP TABLE IF EXISTS `patients`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `patients` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `password` varchar(255) NOT NULL,
  `phone` varchar(15) DEFAULT NULL,
  `age` int DEFAULT NULL,
  `gender` varchar(10) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `email` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `patients`
--

LOCK TABLES `patients` WRITE;
/*!40000 ALTER TABLE `patients` DISABLE KEYS */;
INSERT INTO `patients` VALUES (1,'Rajesh','Rajesh123@gmail.com','scrypt:32768:8:1$MvHfvWj4g4TvTvIa$4a1a2ae8391932df9063fa3dbdcb79caf74d2ffd4f9d38029ada712fd57c05a7db15ac552976172a4ed67af83d47deb170ddf21447859d08eb19f82b10f0f088','9898988888',34,'Male','2025-08-05 08:08:25'),(2,'Karan','Karan123@gmail.com','scrypt:32768:8:1$Wye7rO6UAgOEgiXS$99dcad363b4a77e4068461eec90ac7db39ef9282181f0a773780d6cb46c9a2f0f36a651e92d6a42186f1305d0aa0a21b4b7e722900aa3bdc020e962232c36527','9898000043',34,'Male','2025-08-05 12:46:48');
/*!40000 ALTER TABLE `patients` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `predictions`
--

DROP TABLE IF EXISTS `predictions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `predictions` (
  `id` int NOT NULL AUTO_INCREMENT,
  `patient_id` int DEFAULT NULL,
  `uploaded_report_id` int DEFAULT NULL,
  `disease_name` varchar(100) DEFAULT NULL,
  `symptoms_detected` text,
  `risk_factors` text,
  `confidence` decimal(5,2) DEFAULT NULL,
  `symptoms` text,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `patient_id` (`patient_id`),
  KEY `uploaded_report_id` (`uploaded_report_id`),
  CONSTRAINT `predictions_ibfk_1` FOREIGN KEY (`patient_id`) REFERENCES `patients` (`id`),
  CONSTRAINT `predictions_ibfk_2` FOREIGN KEY (`uploaded_report_id`) REFERENCES `uploaded_reports` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=17 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `predictions`
--

LOCK TABLES `predictions` WRITE;
/*!40000 ALTER TABLE `predictions` DISABLE KEYS */;
INSERT INTO `predictions` VALUES (3,1,2,'Depression','general discomfort, fatigue, mild symptoms','Genetics, Brain chemistry, Life events, Medical conditions, Medications',29.96,NULL,'2025-08-05 10:55:31'),(4,1,2,'Diabetes','general discomfort, fatigue, mild symptoms','Obesity, Sedentary lifestyle, Family history, Age over 45, Poor diet',16.84,NULL,'2025-08-05 10:55:31'),(5,1,2,'Bronchitis','general discomfort, fatigue, mild symptoms','Smoking, Air pollution, Respiratory infections, Weak immunity',14.88,NULL,'2025-08-05 10:55:31'),(6,1,2,'Anemia','general discomfort, fatigue, mild symptoms','Iron deficiency, Chronic diseases, Blood loss, Genetics, Poor diet',11.16,NULL,'2025-08-05 10:55:31'),(7,1,2,'Influenza','general discomfort, fatigue, mild symptoms','Seasonal changes, Crowded places, Age factors, Weak immune system',5.00,NULL,'2025-08-05 10:55:31'),(8,1,3,'Anemia','fatigue, mild symptoms, general discomfort','Iron deficiency, Chronic diseases, Blood loss, Genetics, Poor diet',25.55,NULL,'2025-08-05 11:37:10'),(9,1,3,'Depression','fatigue, mild symptoms, general discomfort','Genetics, Brain chemistry, Life events, Medical conditions, Medications',23.47,NULL,'2025-08-05 11:37:10'),(10,1,3,'Diabetes','fatigue, mild symptoms, general discomfort','Obesity, Sedentary lifestyle, Family history, Age over 45, Poor diet',22.76,NULL,'2025-08-05 11:37:10'),(11,1,3,'Influenza','fatigue, mild symptoms, general discomfort','Seasonal changes, Crowded places, Age factors, Weak immune system',20.47,NULL,'2025-08-05 11:37:10'),(12,1,3,'Bronchitis','fatigue, mild symptoms, general discomfort','Smoking, Air pollution, Respiratory infections, Weak immunity',5.00,NULL,'2025-08-05 11:37:10'),(13,2,4,'Influenza','fever','Seasonal changes, Crowded places, Age factors, Weak immune system',15.57,NULL,'2025-08-05 12:54:43'),(14,2,4,'Common Cold','fever','Weather changes, Close contact with infected person, Weakened immunity, Stress',6.29,NULL,'2025-08-05 12:54:43'),(15,1,5,'Common Cold','fever','Weather changes, Close contact with infected person, Weakened immunity, Stress',17.38,NULL,'2025-08-06 14:46:50'),(16,1,5,'Influenza','fever','Seasonal changes, Crowded places, Age factors, Weak immune system',8.49,NULL,'2025-08-06 14:46:50');
/*!40000 ALTER TABLE `predictions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `reports`
--

DROP TABLE IF EXISTS `reports`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `reports` (
  `id` int NOT NULL AUTO_INCREMENT,
  `patient_id` int DEFAULT NULL,
  `doctor_id` int DEFAULT NULL,
  `appointment_id` int DEFAULT NULL,
  `report_name` varchar(200) DEFAULT NULL,
  `file_path` varchar(500) DEFAULT NULL,
  `status` varchar(20) DEFAULT 'pending',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `patient_id` (`patient_id`),
  KEY `doctor_id` (`doctor_id`),
  CONSTRAINT `reports_ibfk_1` FOREIGN KEY (`patient_id`) REFERENCES `patients` (`id`),
  CONSTRAINT `reports_ibfk_2` FOREIGN KEY (`doctor_id`) REFERENCES `doctors` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `reports`
--

LOCK TABLES `reports` WRITE;
/*!40000 ALTER TABLE `reports` DISABLE KEYS */;
INSERT INTO `reports` VALUES (1,1,1,NULL,'Blood Test','uploads\\20250805_135710_daily_dairy_1.pdf','completed','2025-08-05 08:26:31'),(2,2,3,NULL,'X-Ray','uploads\\20250805_182744_pancard.pdf','completed','2025-08-05 12:57:01'),(3,1,5,NULL,'Blood Test','uploads\\20250806_202501_Comprehensive_Blood_Test_Report_Project_testing.pdf','completed','2025-08-06 14:54:07'),(4,1,1,NULL,'Blood Test','uploads\\20250811_165815_Medical_Report4.pdf','completed','2025-08-11 11:27:47');
/*!40000 ALTER TABLE `reports` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `symptom_predictions`
--

DROP TABLE IF EXISTS `symptom_predictions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `symptom_predictions` (
  `id` int NOT NULL AUTO_INCREMENT,
  `patient_id` int NOT NULL,
  `symptom_text` text NOT NULL,
  `predicted_diseases` json DEFAULT NULL,
  `symptoms_detected` text,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `patient_id` (`patient_id`),
  CONSTRAINT `symptom_predictions_ibfk_1` FOREIGN KEY (`patient_id`) REFERENCES `patients` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=40 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `symptom_predictions`
--

LOCK TABLES `symptom_predictions` WRITE;
/*!40000 ALTER TABLE `symptom_predictions` DISABLE KEYS */;
INSERT INTO `symptom_predictions` VALUES (34,1,'I have persistent cough with mild fever and shortness of breath when climbing stairs','[{\"disease\": \"Asthma\", \"confidence\": 88.0, \"emergency_advice\": \"Use rescue inhaler immediately. Seek emergency care if breathing doesn\'t improve.\"}, {\"disease\": \"COPD\", \"confidence\": 82.0, \"emergency_advice\": \"Use prescribed inhalers. Avoid smoke and pollutants. Seek care if breathing worsens.\"}]','cough, fever, shortness of breath','2025-08-11 12:32:43'),(35,1,'\"I’ve had a cough for over a week, and in the past two days, it’s been bringing up yellowish mucus. I also have a fever, chills, and sharp chest pain when I breathe deeply.\"','[{\"disease\": \"Viral Infection\", \"confidence\": 88.0, \"emergency_advice\": \"Rest, stay hydrated, monitor fever. Seek care if high fever or difficulty breathing.\"}, {\"disease\": \"Pneumonia\", \"confidence\": 90.0, \"emergency_advice\": \"Complete antibiotic course. Rest and hydrate. Seek care if breathing worsens.\"}]','fever, cough, chest pain','2025-08-11 12:43:29'),(36,1,'\"I’ve been having frequent episodes where my heart races, I start sweating, and I feel short of breath. Sometimes I get so nervous that my hands shake, even if nothing serious is happening.\"','[{\"disease\": \"Heart Disease\", \"confidence\": 85.0, \"emergency_advice\": \"? EMERGENCY: Call 911 immediately. Chew aspirin if prescribed. Avoid physical exertion.\"}, {\"disease\": \"Asthma\", \"confidence\": 82.0, \"emergency_advice\": \"Use rescue inhaler immediately. Seek emergency care if breathing doesn\'t improve.\"}]','anxiety, shortness of breath','2025-08-11 12:43:45'),(37,1,'\"I’ve been having frequent episodes where my heart races, I start sweating, and I feel short of breath. Sometimes I get so nervous that my hands shake, even if nothing serious is happening.\"','[{\"disease\": \"Asthma\", \"confidence\": 89.0, \"emergency_advice\": \"Use rescue inhaler immediately. Seek emergency care if breathing doesn\'t improve.\"}, {\"disease\": \"Heart Disease\", \"confidence\": 86.0, \"emergency_advice\": \"? EMERGENCY: Call 108 immediately. Chew aspirin if prescribed. Avoid physical exertion.\"}]','shortness of breath, anxiety','2025-08-11 12:45:38'),(38,1,'\"I’ve been having frequent episodes where my heart races, I start sweating, and I feel short of breath. Sometimes I get so nervous that my hands shake, even if nothing serious is happening.\"','[{\"disease\": \"Asthma\", \"confidence\": 89.0, \"emergency_advice\": \"Use rescue inhaler immediately. Seek emergency care if breathing doesn\'t improve.\"}, {\"disease\": \"Heart Disease\", \"confidence\": 86.0, \"emergency_advice\": \"? EMERGENCY: Call 108 immediately. Chew aspirin if prescribed. Avoid physical exertion.\"}]','shortness of breath, anxiety','2025-08-11 12:45:56'),(39,1,'\"I’ve noticed that I’m always thirsty and going to the bathroom more than usual, even during the night. My mouth feels dry all the time, and I’ve unintentionally lost some weight over the last month.\"','[{\"disease\": \"Diabetes\", \"confidence\": 94.0, \"emergency_advice\": \"Monitor blood sugar levels. Take medications as prescribed. Seek immediate care if very high/low.\"}, {\"disease\": \"Hyperthyroidism\", \"confidence\": 89.0, \"emergency_advice\": \"Take antithyroid medications. Regular monitoring. Endocrine follow-up.\"}]','weight loss, excessive thirst, frequent urination','2025-08-11 13:07:00');
/*!40000 ALTER TABLE `symptom_predictions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `uploaded_reports`
--

DROP TABLE IF EXISTS `uploaded_reports`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `uploaded_reports` (
  `id` int NOT NULL AUTO_INCREMENT,
  `patient_id` int DEFAULT NULL,
  `filename` varchar(255) DEFAULT NULL,
  `file_path` varchar(500) DEFAULT NULL,
  `file_type` varchar(50) DEFAULT NULL,
  `upload_date` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `processed` tinyint(1) DEFAULT '0',
  PRIMARY KEY (`id`),
  KEY `patient_id` (`patient_id`),
  CONSTRAINT `uploaded_reports_ibfk_1` FOREIGN KEY (`patient_id`) REFERENCES `patients` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `uploaded_reports`
--

LOCK TABLES `uploaded_reports` WRITE;
/*!40000 ALTER TABLE `uploaded_reports` DISABLE KEYS */;
INSERT INTO `uploaded_reports` VALUES (2,1,'Medical Report1.pdf','uploads\\20250805_162531_Medical_Report1.pdf','pdf','2025-08-05 10:55:31',1),(3,1,'Medical Report2.pdf','uploads\\20250805_170710_Medical_Report2.pdf','pdf','2025-08-05 11:37:10',1),(4,2,'Medical Report3.pdf','uploads\\20250805_182443_Medical_Report3.pdf','pdf','2025-08-05 12:54:43',1),(5,1,'Medical Report4.pdf','uploads\\20250806_201650_Medical_Report4.pdf','pdf','2025-08-06 14:46:50',1);
/*!40000 ALTER TABLE `uploaded_reports` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-08-11 18:41:01
