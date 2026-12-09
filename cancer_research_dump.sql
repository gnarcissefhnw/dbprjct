-- MySQL dump 10.13  Distrib 26.7.0, for macos15 (arm64)
--
-- Host: localhost    Database: clinical_research_etl_db
-- ------------------------------------------------------
-- Server version	26.7.0

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `allergies`
--

DROP TABLE IF EXISTS `allergies`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `allergies` (
  `allergy_id` varchar(10) NOT NULL,
  `allergy_name` varchar(100) NOT NULL,
  `Allergy ID` varchar(50) DEFAULT NULL,
  `allergies` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`allergy_id`),
  UNIQUE KEY `allergy_name` (`allergy_name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `allergies`
--

LOCK TABLES `allergies` WRITE;
/*!40000 ALTER TABLE `allergies` DISABLE KEYS */;
INSERT INTO `allergies` VALUES ('AL-ETL001','Penicillin','AL-ETL001','Penicillin'),('AL-ETL002','Latex','AL-ETL002','Latex'),('AL-ETL003','Iodinated Contrast',NULL,'Iodinated Contrast'),('AL-ETL004','Adhesive Tape','AL-ETL004',NULL),('AL-ETL005','Sulfonamide Antibiotics','AL-ETL005','Sulfonamide Antibiotics'),('AL-ETL006','Peanuts',NULL,'Peanuts'),('AL-ETL007','Tree Nuts','AL-ETL007','Tree Nuts'),('AL-ETL008','Eggs','AL-ETL008',NULL),('AL-ETL009','Shellfish',NULL,'Shellfish'),('AL-ETL010','Codeine','AL-ETL010','Codeine'),('AL-ETL011','Chlorhexidine','AL-ETL011','Chlorhexidine'),('AL-ETL012','No Known Allergies',NULL,NULL);
/*!40000 ALTER TABLE `allergies` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cancer_proteins`
--

DROP TABLE IF EXISTS `cancer_proteins`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cancer_proteins` (
  `uniprot_id` varchar(20) NOT NULL,
  `gene_name` varchar(100) DEFAULT NULL,
  `protein_name` varchar(255) DEFAULT NULL,
  `organism` varchar(150) DEFAULT NULL,
  `protein_function` text,
  `data_source` varchar(100) DEFAULT 'UniProt',
  `imported_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`uniprot_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cancer_proteins`
--

LOCK TABLES `cancer_proteins` WRITE;
/*!40000 ALTER TABLE `cancer_proteins` DISABLE KEYS */;
INSERT INTO `cancer_proteins` VALUES ('P00533','EGFR','Epidermal growth factor receptor','Homo sapiens','Receptor tyrosine kinase binding ligands of the EGF family and activating several signaling cascades to convert extracellular cues into appropriate cellular responses (PubMed:10805725, PubMed:12297050, PubMed:12620237, PubMed:12873986, PubMed:15374980, PubMed:15590694, PubMed:17115032, PubMed:19560417, PubMed:21258366, PubMed:27153536, PubMed:2790960, PubMed:35538033, PubMed:9488479). Known ligands include EGF, TGFA/TGF-alpha, AREG, epigen/EPGN, BTC/betacellulin, epiregulin/EREG and HBEGF/heparin-binding EGF (PubMed:12297049, PubMed:15611079, PubMed:17909029, PubMed:20837704, PubMed:27153536, PubMed:2790960, PubMed:7679104, PubMed:8144591, PubMed:9419975). Ligand binding triggers receptor homo- and/or heterodimerization and autophosphorylation on key cytoplasmic residues (PubMed:10026169, PubMed:17349580, PubMed:18046415, PubMed:19560417, PubMed:19836242). The phosphorylated receptor recruits adapter proteins like GRB2 which in turn activates complex downstream signaling cascades (PubMed:10026169, PubMed:17349580, PubMed:18046415, PubMed:19560417, PubMed:19836242). Activates at least 4 major downstream signaling cascades including the RAS-RAF-MEK-ERK, PI3 kinase-AKT, PLCgamma-PKC and STATs modules (PubMed:27153536). May also activate the NF-kappa-B signaling cascade (PubMed:11116146). Also directly phosphorylates other proteins like RGS16, activating its GTPase activity and probably coupling the EGF receptor signaling to the G protein-coupled receptor signaling (PubMed:11602604). Also phosphorylates MUC1 and increases its interaction with SRC and CTNNB1/beta-catenin (PubMed:11483589). Positively regulates cell migration via interaction with CCDC88A/GIV which retains EGFR at the cell membrane following ligand stimulation, promoting EGFR signaling which triggers cell migration (PubMed:20462955). Acts as a positive regulator of cGAS-STING signaling by mediating tyrosine phosphorylation of STING1, promoting production of type I interferon (IFN-alpha and IFN-beta), while inhibiting STING1 ability to regulate autophagy (PubMed:32926474). Plays a role in enhancing learning and memory performance (By similarity). Plays a role in mammalian pain signaling (long-lasting hypersensitivity) (By similarity)','UniProt','2026-11-21 17:01:57'),('P01116','KRAS','GTPase KRas','Homo sapiens','Signal transducer in the Ras-MAPK signaling pathway that regulates cell proliferation and survival (PubMed:22711838, PubMed:23698361). Ras proteins bind GDP/GTP and possess intrinsic GTPase activity (PubMed:20949621, PubMed:39809765). Activates MAPK1/MAPK3 resulting in phosphorylation and ultimately degradation of GJA1 (By similarity). Plays a role in promoting oncogenic events by inducing transcriptional silencing of tumor suppressor genes (TSGs) in colorectal cancer (CRC) cells in a ZNF304-dependent manner (PubMed:24623306). Recognized by LZTR1 that mediates its ubiquitination by a BCR (BTB-CUL3-RBX1) E3 ubiquitin-protein ligase complex (PubMed:40934300)','UniProt','2026-11-21 17:01:57'),('P04637','TP53','Cellular tumor antigen p53','Homo sapiens','Multifunctional transcription factor that induces cell cycle arrest, DNA repair or apoptosis upon binding to its target DNA sequence (PubMed:11025664, PubMed:12524540, PubMed:12810724, PubMed:15186775, PubMed:15340061, PubMed:17317671, PubMed:17349958, PubMed:19556538, PubMed:20673990, PubMed:20959462, PubMed:22726440, PubMed:24051492, PubMed:24652652, PubMed:35618207, PubMed:36634798, PubMed:38653238, PubMed:9840937). Acts as a tumor suppressor in many tumor types; induces growth arrest or apoptosis depending on the physiological circumstances and cell type (PubMed:11025664, PubMed:12524540, PubMed:12810724, PubMed:15186775, PubMed:15340061, PubMed:17189187, PubMed:17317671, PubMed:17349958, PubMed:19556538, PubMed:20673990, PubMed:20959462, PubMed:22726440, PubMed:24051492, PubMed:24652652, PubMed:38653238, PubMed:9840937). Negatively regulates cell division by controlling expression of a set of genes required for this process (PubMed:11025664, PubMed:12524540, PubMed:12810724, PubMed:15186775, PubMed:15340061, PubMed:17317671, PubMed:17349958, PubMed:19556538, PubMed:20673990, PubMed:20959462, PubMed:22726440, PubMed:24051492, PubMed:24652652, PubMed:9840937). One of the activated genes is an inhibitor of cyclin-dependent kinases. Apoptosis induction seems to be mediated either by stimulation of BAX and FAS antigen expression, or by repression of Bcl-2 expression (PubMed:12524540, PubMed:17189187). Its pro-apoptotic activity is activated via its interaction with PPP1R13B/ASPP1 or TP53BP2/ASPP2 (PubMed:12524540). However, this activity is inhibited when the interaction with PPP1R13B/ASPP1 or TP53BP2/ASPP2 is displaced by PPP1R13L/iASPP (PubMed:12524540). In cooperation with mitochondrial PPIF is involved in activating oxidative stress-induced necrosis; the function is largely independent of transcription. Induces the transcription of long intergenic non-coding RNA p21 (lincRNA-p21) and lincRNA-Mkln1. LincRNA-p21 participates in TP53-dependent transcriptional repression leading to apoptosis and seems to have an effect on cell-cycle regulation. Implicated in Notch signaling cross-over. Prevents CDK7 kinase activity when associated to CAK complex in response to DNA damage, thus stopping cell cycle progression. Isoform 2 enhances the transactivation activity of isoform 1 from some but not all TP53-inducible promoters. Isoform 4 suppresses transactivation activity and impairs growth suppression mediated by isoform 1. Isoform 7 inhibits isoform 1-mediated apoptosis. Regulates the circadian clock by repressing CLOCK-BMAL1-mediated transcriptional activation of PER2 (PubMed:24051492)','UniProt','2026-11-21 17:01:57'),('P38398','BRCA1','Breast cancer type 1 susceptibility protein','Homo sapiens','E3 ubiquitin-protein ligase that specifically mediates the formation of \'Lys-6\'-linked polyubiquitin chains and plays a central role in DNA repair by facilitating cellular responses to DNA damage (PubMed:10500182, PubMed:12887909, PubMed:12890688, PubMed:14976165, PubMed:16818604, PubMed:17525340, PubMed:19261748). It is unclear whether it also mediates the formation of other types of polyubiquitin chains (PubMed:12890688). The BRCA1-BARD1 heterodimer coordinates a diverse range of cellular pathways such as DNA damage repair, ubiquitination and transcriptional regulation to maintain genomic stability (PubMed:12890688, PubMed:14976165, PubMed:20351172). Regulates centrosomal microtubule nucleation (PubMed:18056443). Required for appropriate cell cycle arrests after ionizing irradiation in both the S-phase and the G2 phase of the cell cycle (PubMed:10724175, PubMed:11836499, PubMed:12183412, PubMed:19261748). Required for FANCD2 targeting to sites of DNA damage (PubMed:12887909). Inhibits lipid synthesis by binding to inactive phosphorylated ACACA and preventing its dephosphorylation (PubMed:16326698). Contributes to homologous recombination repair (HRR) via its direct interaction with PALB2, fine-tunes recombinational repair partly through its modulatory role in the PALB2-dependent loading of BRCA2-RAD51 repair machinery at DNA breaks (PubMed:19369211). Component of the BRCA1-RBBP8 complex which regulates CHEK1 activation and controls cell cycle G2/M checkpoints on DNA damage via BRCA1-mediated ubiquitination of RBBP8 (PubMed:16818604). Acts as a transcriptional activator (PubMed:20160719)','UniProt','2026-11-21 17:01:57'),('P51587','BRCA2','Breast cancer type 2 susceptibility protein','Homo sapiens','Tumor suppressor protein that maintains genome stability primarily by repairing damaged DNA through homologous recombination (HR) (PubMed:11239456, PubMed:12442171, PubMed:15115758, PubMed:15199141, PubMed:15671039, PubMed:15937124, PubMed:17515903, PubMed:17515904, PubMed:18317453, PubMed:19303847, PubMed:20729832, PubMed:20729858, PubMed:20729859, PubMed:21719596, PubMed:27941124, PubMed:37499663, PubMed:37515771). Facilitates the repair of double-strand breaks (DSBs) by binding and mediating the loading of the RAD51 protein onto single-stranded DNA (ssDNA), thereby promoting the activity of RAD51, which catalyzes DNA strand exchange (PubMed:11239456, PubMed:12442171, PubMed:15937124, PubMed:17515903, PubMed:17515904, PubMed:18317453, PubMed:19303847, PubMed:20729832, PubMed:20729858, PubMed:20729859, PubMed:27941124, PubMed:37499663). BRCA2 nucleates and stabilizes RAD51 on ssDNA directly and delivers RAD51 to ssDNA-double-stranded DNA (dsDNA) junctions by sliding along dsDNA backbone (PubMed:12442171, PubMed:19303847, PubMed:37499663). RAD51 targeting to ssDNA promotes removal of replication protein-A (RPA) from ssDNA and stabilization of RAD51-ssDNA filaments by blocking ATP hydrolysis (PubMed:20729859). May play a role in the extension step after strand invasion at replication-dependent DNA double-strand breaks; together with PALB2 is involved in both POLH localization at collapsed replication forks and DNA polymerization activity (PubMed:24485656). Required to prevent R-loop-associated DNA damage and thus transcription-associated genomic instability (PubMed:24896180). Silencing of BRCA2 promotes R-loop accumulation at actively transcribed genes in replicating and non-replicating cells, suggesting that BRCA2 mediates the control of R-loop associated genomic instability, independently of its known role in homologous recombination (PubMed:24896180). Also promotes RAD51 loading to telomeric regions, facilitating telomere replication and capping (PubMed:21076401). Also required for homologous recombination during meiosis by promoting the recruitment of RAD51 and DMC1 recombinases to meiotic DSB sites, enabling proper chromosome pairing and crossing over (PubMed:26976601). Also promotes homologous recombination by inactivating the FIGNL1-FIRRM complex to protect RAD51 filament from premature disassembly (PubMed:37515771). Together with NPM1, may also regulate centrosome duplication (PubMed:21084279)','UniProt','2026-11-21 17:01:57');
/*!40000 ALTER TABLE `cancer_proteins` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `diagnoses`
--

DROP TABLE IF EXISTS `diagnoses`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `diagnoses` (
  `diagnosis_id` varchar(10) NOT NULL,
  `diagnosis_name` varchar(150) NOT NULL,
  PRIMARY KEY (`diagnosis_id`),
  UNIQUE KEY `diagnosis_name` (`diagnosis_name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `diagnoses`
--

LOCK TABLES `diagnoses` WRITE;
/*!40000 ALTER TABLE `diagnoses` DISABLE KEYS */;
INSERT INTO `diagnoses` VALUES ('DX-ETL001','Breast cancer'),('DX-ETL003','Colorectal cancer'),('DX-ETL012','Endometrial cancer'),('DX-ETL011','Head and neck cancer'),('DX-ETL008','Hodgkin lymphoma'),('DX-ETL007','Melanoma'),('DX-ETL009','Non-hodgkin lymphoma'),('DX-ETL002','Non-small cell lung cancer'),('DX-ETL005','Ovarian cancer'),('DX-ETL006','Pancreatic cancer'),('DX-ETL004','Prostate cancer'),('DX-ETL010','Renal cell carcinoma');
/*!40000 ALTER TABLE `diagnoses` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `gdc_cases`
--

DROP TABLE IF EXISTS `gdc_cases`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `gdc_cases` (
  `gdc_case_id` char(36) NOT NULL,
  `project_id` varchar(100) DEFAULT NULL,
  `primary_site` varchar(150) DEFAULT NULL,
  `disease_type` varchar(200) DEFAULT NULL,
  `mrn` int DEFAULT NULL,
  `imported_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`gdc_case_id`),
  KEY `fk_gdc_cases_patients` (`mrn`),
  CONSTRAINT `fk_gdc_cases_patients` FOREIGN KEY (`mrn`) REFERENCES `patients` (`mrn`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `gdc_cases`
--

LOCK TABLES `gdc_cases` WRITE;
/*!40000 ALTER TABLE `gdc_cases` DISABLE KEYS */;
INSERT INTO `gdc_cases` VALUES ('00016c8f-a0be-4319-9c42-4f3bcd90ac92','FM-AD','Breast','Epithelial Neoplasms, NOS',990006,'2026-11-21 16:37:37'),('00020414-9bae-435d-8b8d-94c0a574fe30','CCDI-MCI','Brain','Gliomas',990004,'2026-11-21 16:37:37'),('00048fa6-4318-42ef-9709-7dedb0d938b3','FM-AD','Bronchus and lung','Adenomas and Adenocarcinomas',990001,'2026-11-21 16:37:37'),('0004d251-3f70-4395-b175-c94c2f5b1b81','TCGA-LIHC','Liver and intrahepatic bile ducts','Adenomas and Adenocarcinomas',990005,'2026-11-21 16:37:37'),('00061f34-c891-4f9c-b8d6-3ca68b98c875','FM-AD','Pancreas','Ductal and Lobular Neoplasms',990003,'2026-11-21 16:37:37'),('0008bdfb-24a3-50fa-b112-89966d6ca423','TARGET-CCSK','Kidney','Complex Mixed and Stromal Neoplasms',990002,'2026-11-21 16:37:37'),('000992ea-8591-4742-b200-2dc611b18870','ALCHEMIST-ALCH','Not Reported','Not Reported',NULL,'2026-11-21 16:37:37'),('000aa4f6-473f-4cc1-9392-ab8872019fe7','FM-AD','Stomach','Adenomas and Adenocarcinomas',NULL,'2026-11-21 16:37:37'),('000d566c-96c7-4f1c-b36e-fa2222467983','TCGA-PRAD','Prostate gland','Adenomas and Adenocarcinomas',NULL,'2026-11-21 16:37:37'),('000da8b9-7511-4097-ae68-2c0f0cfe6f85','FM-AD','Bronchus and lung','Adenomas and Adenocarcinomas',990001,'2026-11-21 16:37:37'),('000e0a5a-82fc-45a2-ab70-b1dcead463a7','FM-AD','Bronchus and lung','Adenomas and Adenocarcinomas',990001,'2026-11-21 16:37:37'),('000e753e-5425-5b6b-af54-2ebe31da991e','TARGET-WT','Kidney','Complex Mixed and Stromal Neoplasms',990002,'2026-11-21 16:37:37'),('000ead0d-abf5-4606-be04-1ea31b999840','CPTAC-3','Kidney','Adenomas and Adenocarcinomas',990002,'2026-11-21 16:37:37'),('00115367-8271-47b9-a987-fa1c59a7bd65','BEATAML1.0-COHORT','Hematopoietic and reticuloendothelial systems','Myeloid Leukemias',NULL,'2026-11-21 16:37:37'),('0011a67b-1ba9-4a32-a6b8-7850759a38cf','TCGA-READ','Rectum','Adenomas and Adenocarcinomas',NULL,'2026-11-21 16:37:37'),('00122778-a366-47ea-8e7c-0c9eac4a8401','CCDI-MCI','Eye and adnexa','Soft Tissue Tumors and Sarcomas, NOS',NULL,'2026-11-21 16:37:37'),('0012e4c4-bb57-5a72-b923-44d031b1a705','TARGET-NBL','Adrenal gland','Neuroepitheliomatous Neoplasms',NULL,'2026-11-21 16:37:37'),('0014362c-6687-4462-b8a2-8a0002823f7a','FM-AD','Unknown','Epithelial Neoplasms, NOS',NULL,'2026-11-21 16:37:37'),('0014c2a8-850a-4305-a0d0-8a08b815a641','FM-AD','Uterus, NOS','Cystic, Mucinous and Serous Neoplasms',NULL,'2026-11-21 16:37:37'),('001887aa-36d0-463f-8bca-dec7043b4f2e','TCGA-LIHC','Liver and intrahepatic bile ducts','Adenomas and Adenocarcinomas',990005,'2026-11-21 16:37:37');
/*!40000 ALTER TABLE `gdc_cases` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `insurance_details`
--

DROP TABLE IF EXISTS `insurance_details`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `insurance_details` (
  `insurance_id` varchar(10) NOT NULL,
  `mrn` int NOT NULL,
  `insurance_provider` varchar(100) NOT NULL,
  `insurance_id_number` varchar(50) NOT NULL,
  `insurance_group_number` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`insurance_id`),
  KEY `fk_insurance_patient` (`mrn`),
  CONSTRAINT `fk_insurance_patient` FOREIGN KEY (`mrn`) REFERENCES `patients` (`mrn`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `insurance_details`
--

LOCK TABLES `insurance_details` WRITE;
/*!40000 ALTER TABLE `insurance_details` DISABLE KEYS */;
INSERT INTO `insurance_details` VALUES ('INS-ETL001',990001,'Northstar Health Plan','DEMO-700000',NULL),('INS-ETL002',990002,'Cedar Valley Mutual','DEMO-700001','GRP-3001'),('INS-ETL003',990003,'Evergreen Coverage','DEMO-700002','GRP-3002'),('INS-ETL004',990004,'Pioneer Health Assurance','DEMO-700003','GRP-3003'),('INS-ETL005',990005,'SummitCare','DEMO-700004','GRP-3004'),('INS-ETL006',990006,'Northstar Health Plan','DEMO-700005','GRP-3005'),('INS-ETL007',990007,'Cedar Valley Mutual','DEMO-700006',NULL),('INS-ETL008',990008,'Evergreen Coverage','DEMO-700007','GRP-3007'),('INS-ETL009',990009,'Pioneer Health Assurance','DEMO-700008','GRP-3008'),('INS-ETL010',990010,'SummitCare','DEMO-700009','GRP-3009'),('INS-ETL011',990011,'Northstar Health Plan','DEMO-700010','GRP-3010'),('INS-ETL012',990012,'Cedar Valley Mutual','DEMO-700011','GRP-3011'),('INS-ETL013',990013,'Evergreen Coverage','DEMO-700012',NULL),('INS-ETL014',990014,'Pioneer Health Assurance','DEMO-700013','GRP-3013'),('INS-ETL015',990015,'SummitCare','DEMO-700014','GRP-3014'),('INS-ETL016',990016,'Northstar Health Plan','DEMO-700015','GRP-3015'),('INS-ETL017',990017,'Cedar Valley Mutual','DEMO-700016','GRP-3016'),('INS-ETL018',990018,'Evergreen Coverage','DEMO-700017','GRP-3000'),('INS-ETL019',990019,'Pioneer Health Assurance','DEMO-700018',NULL),('INS-ETL020',990020,'SummitCare','DEMO-700019','GRP-3002'),('INS-ETL021',990021,'Northstar Health Plan','DEMO-700020','GRP-3003'),('INS-ETL022',990022,'Cedar Valley Mutual','DEMO-700021','GRP-3004'),('INS-ETL023',990023,'Evergreen Coverage','DEMO-700022','GRP-3005'),('INS-ETL024',990024,'Pioneer Health Assurance','DEMO-700023','GRP-3006'),('INS-ETL025',990025,'SummitCare','DEMO-700024',NULL),('INS-ETL026',990026,'Northstar Health Plan','DEMO-700025','GRP-3008'),('INS-ETL027',990027,'Cedar Valley Mutual','DEMO-700026','GRP-3009'),('INS-ETL028',990028,'Evergreen Coverage','DEMO-700027','GRP-3010'),('INS-ETL029',990029,'Pioneer Health Assurance','DEMO-700028','GRP-3011'),('INS-ETL030',990030,'SummitCare','DEMO-700029','GRP-3012'),('INS-ETL031',990031,'Northstar Health Plan','DEMO-700030',NULL),('INS-ETL032',990032,'Cedar Valley Mutual','DEMO-700031','GRP-3014'),('INS-ETL033',990033,'Evergreen Coverage','DEMO-700032','GRP-3015'),('INS-ETL034',990034,'Pioneer Health Assurance','DEMO-700033','GRP-3016'),('INS-ETL035',990035,'SummitCare','DEMO-700034','GRP-3000'),('INS-ETL036',990036,'Northstar Health Plan','DEMO-700035','GRP-3001'),('INS-ETL037',990037,'Cedar Valley Mutual','DEMO-700036',NULL),('INS-ETL038',990038,'Evergreen Coverage','DEMO-700037','GRP-3003'),('INS-ETL039',990039,'Pioneer Health Assurance','DEMO-700038','GRP-3004'),('INS-ETL040',990040,'SummitCare','DEMO-700039','GRP-3005'),('INS-ETL041',990041,'Northstar Health Plan','DEMO-700040','GRP-3006'),('INS-ETL042',990042,'Cedar Valley Mutual','DEMO-700041','GRP-3007'),('INS-ETL043',990043,'Evergreen Coverage','DEMO-700042',NULL),('INS-ETL044',990044,'Pioneer Health Assurance','DEMO-700043','GRP-3009'),('INS-ETL045',990045,'SummitCare','DEMO-700044','GRP-3010'),('INS-ETL046',990046,'Northstar Health Plan','DEMO-700045','GRP-3011'),('INS-ETL047',990047,'Cedar Valley Mutual','DEMO-700046','GRP-3012'),('INS-ETL048',990048,'Evergreen Coverage','DEMO-700047','GRP-3013'),('INS-ETL049',990049,'Pioneer Health Assurance','DEMO-700048',NULL),('INS-ETL050',990050,'SummitCare','DEMO-700049','GRP-3015');
/*!40000 ALTER TABLE `insurance_details` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `medications`
--

DROP TABLE IF EXISTS `medications`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `medications` (
  `medication_id` varchar(10) NOT NULL,
  `medication_name` varchar(100) NOT NULL,
  `dosage` varchar(50) NOT NULL,
  PRIMARY KEY (`medication_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `medications`
--

LOCK TABLES `medications` WRITE;
/*!40000 ALTER TABLE `medications` DISABLE KEYS */;
INSERT INTO `medications` VALUES ('MED-ETL001','Pembrolizumab','Per study protocol'),('MED-ETL002','Paclitaxel','Protocol-defined; see study record'),('MED-ETL003','Carboplatin','Per study protocol'),('MED-ETL004','Doxorubicin','Protocol-defined; see study record'),('MED-ETL005','Cyclophosphamide','Per study protocol'),('MED-ETL006','Trastuzumab','Protocol-defined; see study record'),('MED-ETL007','Letrozole','Per study protocol'),('MED-ETL008','Tamoxifen','Protocol-defined; see study record'),('MED-ETL009','Capecitabine','Per study protocol'),('MED-ETL010','Ondansetron','Protocol-defined; see study record'),('MED-ETL011','Filgrastim','Per study protocol'),('MED-ETL012','Dexamethasone','Protocol-defined; see study record');
/*!40000 ALTER TABLE `medications` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `patient_allergies`
--

DROP TABLE IF EXISTS `patient_allergies`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `patient_allergies` (
  `mrn` int NOT NULL,
  `allergy_id` varchar(10) NOT NULL,
  PRIMARY KEY (`mrn`,`allergy_id`),
  KEY `fk_pa_allergy` (`allergy_id`),
  CONSTRAINT `fk_pa_allergy` FOREIGN KEY (`allergy_id`) REFERENCES `allergies` (`allergy_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_pa_patient` FOREIGN KEY (`mrn`) REFERENCES `patients` (`mrn`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `patient_allergies`
--

LOCK TABLES `patient_allergies` WRITE;
/*!40000 ALTER TABLE `patient_allergies` DISABLE KEYS */;
INSERT INTO `patient_allergies` VALUES (990012,'AL-ETL001'),(990023,'AL-ETL001'),(990034,'AL-ETL001'),(990002,'AL-ETL002'),(990010,'AL-ETL002'),(990024,'AL-ETL002'),(990035,'AL-ETL002'),(990046,'AL-ETL002'),(990003,'AL-ETL003'),(990014,'AL-ETL003'),(990036,'AL-ETL003'),(990047,'AL-ETL003'),(990001,'AL-ETL004'),(990004,'AL-ETL004'),(990015,'AL-ETL004'),(990026,'AL-ETL004'),(990048,'AL-ETL004'),(990016,'AL-ETL005'),(990027,'AL-ETL005'),(990038,'AL-ETL005'),(990046,'AL-ETL005'),(990006,'AL-ETL006'),(990028,'AL-ETL006'),(990039,'AL-ETL006'),(990050,'AL-ETL006'),(990007,'AL-ETL007'),(990018,'AL-ETL007'),(990037,'AL-ETL007'),(990040,'AL-ETL007'),(990008,'AL-ETL008'),(990019,'AL-ETL008'),(990030,'AL-ETL008'),(990020,'AL-ETL009'),(990028,'AL-ETL009'),(990031,'AL-ETL009'),(990042,'AL-ETL009'),(990010,'AL-ETL010'),(990032,'AL-ETL010'),(990043,'AL-ETL010'),(990011,'AL-ETL011'),(990019,'AL-ETL011'),(990022,'AL-ETL011'),(990044,'AL-ETL011');
/*!40000 ALTER TABLE `patient_allergies` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `patient_diagnoses`
--

DROP TABLE IF EXISTS `patient_diagnoses`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `patient_diagnoses` (
  `mrn` int NOT NULL,
  `diagnosis_id` varchar(10) NOT NULL,
  PRIMARY KEY (`mrn`,`diagnosis_id`),
  KEY `fk_pd_diagnosis` (`diagnosis_id`),
  CONSTRAINT `fk_pd_diagnosis` FOREIGN KEY (`diagnosis_id`) REFERENCES `diagnoses` (`diagnosis_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_pd_patient` FOREIGN KEY (`mrn`) REFERENCES `patients` (`mrn`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `patient_diagnoses`
--

LOCK TABLES `patient_diagnoses` WRITE;
/*!40000 ALTER TABLE `patient_diagnoses` DISABLE KEYS */;
INSERT INTO `patient_diagnoses` VALUES (990001,'DX-ETL001'),(990013,'DX-ETL001'),(990025,'DX-ETL001'),(990037,'DX-ETL001'),(990049,'DX-ETL001'),(990002,'DX-ETL002'),(990014,'DX-ETL002'),(990021,'DX-ETL002'),(990026,'DX-ETL002'),(990038,'DX-ETL002'),(990050,'DX-ETL002'),(990003,'DX-ETL003'),(990015,'DX-ETL003'),(990027,'DX-ETL003'),(990039,'DX-ETL003'),(990046,'DX-ETL003'),(990004,'DX-ETL004'),(990011,'DX-ETL004'),(990016,'DX-ETL004'),(990028,'DX-ETL004'),(990040,'DX-ETL004'),(990005,'DX-ETL005'),(990017,'DX-ETL005'),(990029,'DX-ETL005'),(990036,'DX-ETL005'),(990041,'DX-ETL005'),(990001,'DX-ETL006'),(990006,'DX-ETL006'),(990018,'DX-ETL006'),(990030,'DX-ETL006'),(990042,'DX-ETL006'),(990007,'DX-ETL007'),(990019,'DX-ETL007'),(990026,'DX-ETL007'),(990031,'DX-ETL007'),(990043,'DX-ETL007'),(990008,'DX-ETL008'),(990020,'DX-ETL008'),(990032,'DX-ETL008'),(990044,'DX-ETL008'),(990009,'DX-ETL009'),(990016,'DX-ETL009'),(990021,'DX-ETL009'),(990033,'DX-ETL009'),(990045,'DX-ETL009'),(990010,'DX-ETL010'),(990022,'DX-ETL010'),(990034,'DX-ETL010'),(990041,'DX-ETL010'),(990046,'DX-ETL010'),(990006,'DX-ETL011'),(990011,'DX-ETL011'),(990023,'DX-ETL011'),(990035,'DX-ETL011'),(990047,'DX-ETL011'),(990012,'DX-ETL012'),(990024,'DX-ETL012'),(990031,'DX-ETL012'),(990036,'DX-ETL012'),(990048,'DX-ETL012');
/*!40000 ALTER TABLE `patient_diagnoses` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `patient_medications`
--

DROP TABLE IF EXISTS `patient_medications`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `patient_medications` (
  `mrn` int NOT NULL,
  `medication_id` varchar(10) NOT NULL,
  PRIMARY KEY (`mrn`,`medication_id`),
  KEY `fk_pm_medication` (`medication_id`),
  CONSTRAINT `fk_pm_medication` FOREIGN KEY (`medication_id`) REFERENCES `medications` (`medication_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_pm_patient` FOREIGN KEY (`mrn`) REFERENCES `patients` (`mrn`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `patient_medications`
--

LOCK TABLES `patient_medications` WRITE;
/*!40000 ALTER TABLE `patient_medications` DISABLE KEYS */;
INSERT INTO `patient_medications` VALUES (990001,'MED-ETL001'),(990013,'MED-ETL001'),(990025,'MED-ETL001'),(990037,'MED-ETL001'),(990049,'MED-ETL001'),(990002,'MED-ETL002'),(990014,'MED-ETL002'),(990026,'MED-ETL002'),(990038,'MED-ETL002'),(990050,'MED-ETL002'),(990003,'MED-ETL003'),(990010,'MED-ETL003'),(990015,'MED-ETL003'),(990022,'MED-ETL003'),(990027,'MED-ETL003'),(990034,'MED-ETL003'),(990039,'MED-ETL003'),(990046,'MED-ETL003'),(990004,'MED-ETL004'),(990016,'MED-ETL004'),(990028,'MED-ETL004'),(990040,'MED-ETL004'),(990005,'MED-ETL005'),(990017,'MED-ETL005'),(990029,'MED-ETL005'),(990041,'MED-ETL005'),(990001,'MED-ETL006'),(990006,'MED-ETL006'),(990013,'MED-ETL006'),(990018,'MED-ETL006'),(990025,'MED-ETL006'),(990030,'MED-ETL006'),(990037,'MED-ETL006'),(990042,'MED-ETL006'),(990049,'MED-ETL006'),(990007,'MED-ETL007'),(990019,'MED-ETL007'),(990031,'MED-ETL007'),(990043,'MED-ETL007'),(990008,'MED-ETL008'),(990020,'MED-ETL008'),(990032,'MED-ETL008'),(990044,'MED-ETL008'),(990004,'MED-ETL009'),(990009,'MED-ETL009'),(990016,'MED-ETL009'),(990021,'MED-ETL009'),(990028,'MED-ETL009'),(990033,'MED-ETL009'),(990040,'MED-ETL009'),(990045,'MED-ETL009'),(990010,'MED-ETL010'),(990022,'MED-ETL010'),(990034,'MED-ETL010'),(990046,'MED-ETL010'),(990011,'MED-ETL011'),(990023,'MED-ETL011'),(990035,'MED-ETL011'),(990047,'MED-ETL011'),(990007,'MED-ETL012'),(990012,'MED-ETL012'),(990019,'MED-ETL012'),(990024,'MED-ETL012'),(990031,'MED-ETL012'),(990036,'MED-ETL012'),(990043,'MED-ETL012'),(990048,'MED-ETL012');
/*!40000 ALTER TABLE `patient_medications` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `patient_protocols`
--

DROP TABLE IF EXISTS `patient_protocols`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `patient_protocols` (
  `mrn` int NOT NULL,
  `protocol_id` varchar(10) NOT NULL,
  PRIMARY KEY (`mrn`,`protocol_id`),
  KEY `fk_pp_protocol` (`protocol_id`),
  CONSTRAINT `fk_pp_patient` FOREIGN KEY (`mrn`) REFERENCES `patients` (`mrn`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_pp_protocol` FOREIGN KEY (`protocol_id`) REFERENCES `protocols` (`protocol_id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `patient_protocols`
--

LOCK TABLES `patient_protocols` WRITE;
/*!40000 ALTER TABLE `patient_protocols` DISABLE KEYS */;
INSERT INTO `patient_protocols` VALUES (990001,'PR-ETL001'),(990005,'PR-ETL001'),(990009,'PR-ETL001'),(990013,'PR-ETL001'),(990017,'PR-ETL001'),(990021,'PR-ETL001'),(990025,'PR-ETL001'),(990029,'PR-ETL001'),(990033,'PR-ETL001'),(990037,'PR-ETL001'),(990041,'PR-ETL001'),(990045,'PR-ETL001'),(990049,'PR-ETL001'),(990001,'PR-ETL002'),(990002,'PR-ETL002'),(990006,'PR-ETL002'),(990009,'PR-ETL002'),(990010,'PR-ETL002'),(990014,'PR-ETL002'),(990017,'PR-ETL002'),(990018,'PR-ETL002'),(990022,'PR-ETL002'),(990025,'PR-ETL002'),(990026,'PR-ETL002'),(990030,'PR-ETL002'),(990033,'PR-ETL002'),(990034,'PR-ETL002'),(990038,'PR-ETL002'),(990041,'PR-ETL002'),(990042,'PR-ETL002'),(990046,'PR-ETL002'),(990049,'PR-ETL002'),(990050,'PR-ETL002'),(990003,'PR-ETL003'),(990007,'PR-ETL003'),(990011,'PR-ETL003'),(990015,'PR-ETL003'),(990019,'PR-ETL003'),(990023,'PR-ETL003'),(990027,'PR-ETL003'),(990031,'PR-ETL003'),(990035,'PR-ETL003'),(990039,'PR-ETL003'),(990043,'PR-ETL003'),(990047,'PR-ETL003'),(990004,'PR-ETL004'),(990008,'PR-ETL004'),(990012,'PR-ETL004'),(990016,'PR-ETL004'),(990020,'PR-ETL004'),(990024,'PR-ETL004'),(990028,'PR-ETL004'),(990032,'PR-ETL004'),(990036,'PR-ETL004'),(990040,'PR-ETL004'),(990044,'PR-ETL004'),(990048,'PR-ETL004');
/*!40000 ALTER TABLE `patient_protocols` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `patients`
--

DROP TABLE IF EXISTS `patients`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `patients` (
  `mrn` int NOT NULL,
  `last_name` varchar(50) NOT NULL,
  `first_name` varchar(50) NOT NULL,
  `sex` varchar(20) NOT NULL,
  `date_of_birth` date NOT NULL,
  `address` varchar(255) NOT NULL,
  `phone_number` varchar(20) NOT NULL,
  `text_message` varchar(5) NOT NULL,
  PRIMARY KEY (`mrn`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `patients`
--

LOCK TABLES `patients` WRITE;
/*!40000 ALTER TABLE `patients` DISABLE KEYS */;
INSERT INTO `patients` VALUES (990001,'Morgan','Ava','Female','1950-12-28','769 Example Avenue, Sampletown, ZZ 46048','+1-202-555-0100','Yes'),(990002,'Patel','Noah','Male','1962-12-21','152 Example Avenue, Sampletown, ZZ 23434','+1-202-555-0101','No'),(990003,'Chen','Mia','Female','1989-12-05','614 Example Avenue, Sampletown, ZZ 65302','+1-202-555-0102','Yes'),(990004,'Rivera','Liam','Male','1943-11-08','105 Example Avenue, Sampletown, ZZ 38657','+1-202-555-0103','No'),(990005,'Kim','Zoe','Female','1961-11-15','626 Example Avenue, Sampletown, ZZ 13478','+1-202-555-0104','Yes'),(990006,'Brown','Ethan','Male','1991-05-09','743 Example Avenue, Sampletown, ZZ 95181','+1-202-555-0105','No'),(990007,'Singh','Nora','Female','1989-11-21','235 Example Avenue, Sampletown, ZZ 68878','+1-202-555-0106','Yes'),(990008,'Garcia','Lucas','Male','1993-11-13','838 Example Avenue, Sampletown, ZZ 10851','+1-202-555-0107','No'),(990009,'Martin','Ivy','Female','1955-04-29','442 Example Avenue, Sampletown, ZZ 54597','+1-202-555-0108','Yes'),(990010,'Wilson','Mason','Male','1965-12-06','230 Example Avenue, Sampletown, ZZ 54118','+1-202-555-0109','No'),(990011,'Taylor','Ella','Female','1950-03-04','399 Example Avenue, Sampletown, ZZ 22676','+1-202-555-0110','Yes'),(990012,'Anderson','Leo','Male','1973-03-17','628 Example Avenue, Sampletown, ZZ 44671','+1-202-555-0111','No'),(990013,'Thomas','Aria','Female','1944-11-24','480 Example Avenue, Sampletown, ZZ 80284','+1-202-555-0112','Yes'),(990014,'Moore','Oliver','Male','1952-03-14','90 Example Avenue, Sampletown, ZZ 82357','+1-202-555-0113','No'),(990015,'Jackson','Maya','Female','1967-04-21','643 Example Avenue, Sampletown, ZZ 57400','+1-202-555-0114','Yes'),(990016,'White','Elijah','Male','1992-10-18','731 Example Avenue, Sampletown, ZZ 19116','+1-202-555-0115','No'),(990017,'Harris','Ruby','Female','1945-02-10','243 Example Avenue, Sampletown, ZZ 47930','+1-202-555-0116','Yes'),(990018,'Clark','James','Male','1948-02-28','897 Example Avenue, Sampletown, ZZ 23238','+1-202-555-0117','No'),(990019,'Lewis','Luna','Female','1975-02-07','474 Example Avenue, Sampletown, ZZ 93320','+1-202-555-0118','Yes'),(990020,'Young','Henry','Male','1973-09-24','389 Example Avenue, Sampletown, ZZ 56566','+1-202-555-0119','No'),(990021,'Walker','Amara','Female','1959-10-19','283 Example Avenue, Sampletown, ZZ 99593','+1-202-555-0120','Yes'),(990022,'Hall','Jack','Male','1947-05-29','660 Example Avenue, Sampletown, ZZ 32431','+1-202-555-0121','No'),(990023,'Allen','Sofia','Female','1988-12-02','260 Example Avenue, Sampletown, ZZ 31417','+1-202-555-0122','Yes'),(990024,'King','Daniel','Male','1982-06-22','286 Example Avenue, Sampletown, ZZ 93886','+1-202-555-0123','No'),(990025,'Wright','Chloe','Female','1990-12-20','711 Example Avenue, Sampletown, ZZ 52504','+1-202-555-0124','Yes'),(990026,'Scott','Theo','Male','1946-01-07','851 Example Avenue, Sampletown, ZZ 14207','+1-202-555-0125','No'),(990027,'Green','Layla','Female','1969-04-20','284 Example Avenue, Sampletown, ZZ 18675','+1-202-555-0126','Yes'),(990028,'Baker','Benjamin','Male','1959-12-06','907 Example Avenue, Sampletown, ZZ 51245','+1-202-555-0127','No'),(990029,'Adams','Grace','Female','1960-01-29','521 Example Avenue, Sampletown, ZZ 61856','+1-202-555-0128','Yes'),(990030,'Nelson','Samuel','Male','1982-03-02','281 Example Avenue, Sampletown, ZZ 28301','+1-202-555-0129','No'),(990031,'Carter','Isla','Female','1963-02-16','584 Example Avenue, Sampletown, ZZ 80644','+1-202-555-0130','Yes'),(990032,'Mitchell','David','Male','1964-07-28','608 Example Avenue, Sampletown, ZZ 66155','+1-202-555-0131','No'),(990033,'Perez','Naomi','Female','1993-05-09','380 Example Avenue, Sampletown, ZZ 38746','+1-202-555-0132','Yes'),(990034,'Roberts','Julian','Male','1953-05-30','515 Example Avenue, Sampletown, ZZ 21915','+1-202-555-0133','No'),(990035,'Turner','Freya','Female','1945-03-24','166 Example Avenue, Sampletown, ZZ 92240','+1-202-555-0134','Yes'),(990036,'Phillips','Isaac','Male','1955-05-10','442 Example Avenue, Sampletown, ZZ 88172','+1-202-555-0135','No'),(990037,'Campbell','Elena','Female','1946-09-13','400 Example Avenue, Sampletown, ZZ 88104','+1-202-555-0136','Yes'),(990038,'Parker','Sebastian','Male','1982-12-29','267 Example Avenue, Sampletown, ZZ 82512','+1-202-555-0137','No'),(990039,'Evans','Clara','Female','1942-01-12','748 Example Avenue, Sampletown, ZZ 25014','+1-202-555-0138','Yes'),(990040,'Edwards','Owen','Male','1989-03-05','797 Example Avenue, Sampletown, ZZ 94012','+1-202-555-0139','No'),(990041,'Collins','Leah','Female','1971-07-09','310 Example Avenue, Sampletown, ZZ 66985','+1-202-555-0140','Yes'),(990042,'Stewart','Gabriel','Male','1955-03-11','13 Example Avenue, Sampletown, ZZ 44522','+1-202-555-0141','No'),(990043,'Morris','Stella','Female','1985-11-29','529 Example Avenue, Sampletown, ZZ 23947','+1-202-555-0142','Yes'),(990044,'Rogers','Caleb','Male','1967-10-11','529 Example Avenue, Sampletown, ZZ 89818','+1-202-555-0143','No'),(990045,'Reed','Alice','Female','1958-11-05','392 Example Avenue, Sampletown, ZZ 31174','+1-202-555-0144','Yes'),(990046,'Cook','Nathan','Male','1989-05-23','950 Example Avenue, Sampletown, ZZ 10074','+1-202-555-0145','No'),(990047,'Bailey','Eva','Female','1994-09-26','510 Example Avenue, Sampletown, ZZ 12552','+1-202-555-0146','Yes'),(990048,'Bell','Miles','Male','1951-01-14','909 Example Avenue, Sampletown, ZZ 50306','+1-202-555-0147','No'),(990049,'Cooper','Sarah','Female','1962-06-26','256 Example Avenue, Sampletown, ZZ 84364','+1-202-555-0148','Yes'),(990050,'Ward','Adrian','Male','1948-01-25','759 Example Avenue, Sampletown, ZZ 73699','+1-202-555-0149','No');
/*!40000 ALTER TABLE `patients` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `protocols`
--

DROP TABLE IF EXISTS `protocols`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `protocols` (
  `protocol_id` varchar(10) NOT NULL,
  `study_protocol_number` varchar(50) NOT NULL,
  `ibis_protocol_number` varchar(50) NOT NULL,
  `study_protocol_name` varchar(100) NOT NULL,
  `study_drug_assignment` varchar(100) NOT NULL,
  PRIMARY KEY (`protocol_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `protocols`
--

LOCK TABLES `protocols` WRITE;
/*!40000 ALTER TABLE `protocols` DISABLE KEYS */;
INSERT INTO `protocols` VALUES ('PR-ETL001','ONC-2024-001','IBIS-ONC-001','Observational Oncology Outcomes Study','Usual care; observational'),('PR-ETL002','ONC-2024-002','IBIS-ONC-002','Immunotherapy Follow-up Registry','No assigned study drug'),('PR-ETL003','ONC-2025-003','IBIS-ONC-003','Supportive Care and Quality of Life Study','Supportive care per treating team'),('PR-ETL004','ONC-2025-004','IBIS-ONC-004','Longitudinal Cancer Treatment Registry','Treatment recorded; no random assignment');
/*!40000 ALTER TABLE `protocols` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `staff`
--

DROP TABLE IF EXISTS `staff`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `staff` (
  `staff_id` varchar(10) NOT NULL,
  `staff_name` varchar(100) NOT NULL,
  `credentials` varchar(20) NOT NULL,
  PRIMARY KEY (`staff_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `staff`
--

LOCK TABLES `staff` WRITE;
/*!40000 ALTER TABLE `staff` DISABLE KEYS */;
INSERT INTO `staff` VALUES ('ST-ETL001','Dr. Harper Lane','MD'),('ST-ETL002','Dr. Jordan Ellis','MD, PhD'),('ST-ETL003','Morgan Reed','RN'),('ST-ETL004','Taylor Brooks','RN'),('ST-ETL005','Casey Nguyen','PharmD'),('ST-ETL006','Riley Shah','CRC'),('ST-ETL007','Jamie Flores','NP'),('ST-ETL008','Avery Chen','MD');
/*!40000 ALTER TABLE `staff` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tumor_characteristics`
--

DROP TABLE IF EXISTS `tumor_characteristics`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tumor_characteristics` (
  `tumor_id` int NOT NULL AUTO_INCREMENT,
  `mrn` int NOT NULL,
  `primary_site` varchar(150) DEFAULT NULL,
  `tumor_type` varchar(150) DEFAULT NULL,
  `tumor_stage` varchar(30) DEFAULT NULL,
  `tumor_grade` varchar(30) DEFAULT NULL,
  `diagnosis_date` date DEFAULT NULL,
  `data_source` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`tumor_id`),
  KEY `fk_tumor_patient` (`mrn`),
  CONSTRAINT `fk_tumor_patient` FOREIGN KEY (`mrn`) REFERENCES `patients` (`mrn`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=64 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tumor_characteristics`
--

LOCK TABLES `tumor_characteristics` WRITE;
/*!40000 ALTER TABLE `tumor_characteristics` DISABLE KEYS */;
INSERT INTO `tumor_characteristics` VALUES (1,990001,'Bronchus and lung','Non-Small Cell Lung Carcinoma','Stage II',NULL,NULL,'Clinical EHR Seed'),(2,990002,'Kidney','Renal Cell Carcinoma','Stage III',NULL,NULL,'Clinical EHR Seed'),(3,990003,'Pancreas','Pancreatic Ductal Adenocarcinoma','Stage IV',NULL,NULL,'Clinical EHR Seed'),(4,990004,'Brain','Glioblastoma','Stage I',NULL,NULL,'Clinical EHR Seed'),(5,990005,'Liver and intrahepatic bile ducts','Hepatocellular Carcinoma','Stage II',NULL,NULL,'Clinical EHR Seed'),(6,990006,'Breast','Invasive Ductal Carcinoma','Stage III',NULL,NULL,'Clinical EHR Seed'),(7,990007,'Bronchus and lung','Non-Small Cell Lung Carcinoma','Stage IV',NULL,NULL,'Clinical EHR Seed'),(8,990008,'Kidney','Renal Cell Carcinoma','Stage I',NULL,NULL,'Clinical EHR Seed'),(9,990009,'Pancreas','Pancreatic Ductal Adenocarcinoma','Stage II',NULL,NULL,'Clinical EHR Seed'),(10,990010,'Brain','Glioblastoma','Stage III',NULL,NULL,'Clinical EHR Seed'),(11,990011,'Liver and intrahepatic bile ducts','Hepatocellular Carcinoma','Stage IV',NULL,NULL,'Clinical EHR Seed'),(12,990012,'Breast','Invasive Ductal Carcinoma','Stage I',NULL,NULL,'Clinical EHR Seed'),(13,990013,'Bronchus and lung','Non-Small Cell Lung Carcinoma','Stage II',NULL,NULL,'Clinical EHR Seed'),(14,990014,'Kidney','Renal Cell Carcinoma','Stage III',NULL,NULL,'Clinical EHR Seed'),(15,990015,'Pancreas','Pancreatic Ductal Adenocarcinoma','Stage IV',NULL,NULL,'Clinical EHR Seed'),(16,990016,'Brain','Glioblastoma','Stage I',NULL,NULL,'Clinical EHR Seed'),(17,990017,'Liver and intrahepatic bile ducts','Hepatocellular Carcinoma','Stage II',NULL,NULL,'Clinical EHR Seed'),(18,990018,'Breast','Invasive Ductal Carcinoma','Stage III',NULL,NULL,'Clinical EHR Seed'),(19,990019,'Bronchus and lung','Non-Small Cell Lung Carcinoma','Stage IV',NULL,NULL,'Clinical EHR Seed'),(20,990020,'Kidney','Renal Cell Carcinoma','Stage I',NULL,NULL,'Clinical EHR Seed'),(21,990021,'Pancreas','Pancreatic Ductal Adenocarcinoma','Stage II',NULL,NULL,'Clinical EHR Seed'),(22,990022,'Brain','Glioblastoma','Stage III',NULL,NULL,'Clinical EHR Seed'),(23,990023,'Liver and intrahepatic bile ducts','Hepatocellular Carcinoma','Stage IV',NULL,NULL,'Clinical EHR Seed'),(24,990024,'Breast','Invasive Ductal Carcinoma','Stage I',NULL,NULL,'Clinical EHR Seed'),(25,990025,'Bronchus and lung','Non-Small Cell Lung Carcinoma','Stage II',NULL,NULL,'Clinical EHR Seed'),(26,990026,'Kidney','Renal Cell Carcinoma','Stage III',NULL,NULL,'Clinical EHR Seed'),(27,990027,'Pancreas','Pancreatic Ductal Adenocarcinoma','Stage IV',NULL,NULL,'Clinical EHR Seed'),(28,990028,'Brain','Glioblastoma','Stage I',NULL,NULL,'Clinical EHR Seed'),(29,990029,'Liver and intrahepatic bile ducts','Hepatocellular Carcinoma','Stage II',NULL,NULL,'Clinical EHR Seed'),(30,990030,'Breast','Invasive Ductal Carcinoma','Stage III',NULL,NULL,'Clinical EHR Seed'),(31,990031,'Bronchus and lung','Non-Small Cell Lung Carcinoma','Stage IV',NULL,NULL,'Clinical EHR Seed'),(32,990032,'Kidney','Renal Cell Carcinoma','Stage I',NULL,NULL,'Clinical EHR Seed'),(33,990033,'Pancreas','Pancreatic Ductal Adenocarcinoma','Stage II',NULL,NULL,'Clinical EHR Seed'),(34,990034,'Brain','Glioblastoma','Stage III',NULL,NULL,'Clinical EHR Seed'),(35,990035,'Liver and intrahepatic bile ducts','Hepatocellular Carcinoma','Stage IV',NULL,NULL,'Clinical EHR Seed'),(36,990036,'Breast','Invasive Ductal Carcinoma','Stage I',NULL,NULL,'Clinical EHR Seed'),(37,990037,'Bronchus and lung','Non-Small Cell Lung Carcinoma','Stage II',NULL,NULL,'Clinical EHR Seed'),(38,990038,'Kidney','Renal Cell Carcinoma','Stage III',NULL,NULL,'Clinical EHR Seed'),(39,990039,'Pancreas','Pancreatic Ductal Adenocarcinoma','Stage IV',NULL,NULL,'Clinical EHR Seed'),(40,990040,'Brain','Glioblastoma','Stage I',NULL,NULL,'Clinical EHR Seed'),(41,990041,'Liver and intrahepatic bile ducts','Hepatocellular Carcinoma','Stage II',NULL,NULL,'Clinical EHR Seed'),(42,990042,'Breast','Invasive Ductal Carcinoma','Stage III',NULL,NULL,'Clinical EHR Seed'),(43,990043,'Bronchus and lung','Non-Small Cell Lung Carcinoma','Stage IV',NULL,NULL,'Clinical EHR Seed'),(44,990044,'Kidney','Renal Cell Carcinoma','Stage I',NULL,NULL,'Clinical EHR Seed'),(45,990045,'Pancreas','Pancreatic Ductal Adenocarcinoma','Stage II',NULL,NULL,'Clinical EHR Seed'),(46,990046,'Brain','Glioblastoma','Stage III',NULL,NULL,'Clinical EHR Seed'),(47,990047,'Liver and intrahepatic bile ducts','Hepatocellular Carcinoma','Stage IV',NULL,NULL,'Clinical EHR Seed'),(48,990048,'Breast','Invasive Ductal Carcinoma','Stage I',NULL,NULL,'Clinical EHR Seed'),(49,990049,'Bronchus and lung','Non-Small Cell Lung Carcinoma','Stage II',NULL,NULL,'Clinical EHR Seed'),(50,990050,'Kidney','Renal Cell Carcinoma','Stage III',NULL,NULL,'Clinical EHR Seed');
/*!40000 ALTER TABLE `tumor_characteristics` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `visits`
--

DROP TABLE IF EXISTS `visits`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `visits` (
  `visit_id` int NOT NULL AUTO_INCREMENT,
  `mrn` int NOT NULL,
  `date_of_visit` date NOT NULL,
  `type_of_visit` varchar(100) NOT NULL,
  `test_result_value` varchar(50) DEFAULT NULL,
  `treatment_given` varchar(100) DEFAULT NULL,
  `staff_id` varchar(10) DEFAULT NULL,
  `comments` text,
  PRIMARY KEY (`visit_id`),
  KEY `fk_visit_patient` (`mrn`),
  KEY `fk_visit_staff` (`staff_id`),
  CONSTRAINT `fk_visit_patient` FOREIGN KEY (`mrn`) REFERENCES `patients` (`mrn`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_visit_staff` FOREIGN KEY (`staff_id`) REFERENCES `staff` (`staff_id`) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=105 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `visits`
--

LOCK TABLES `visits` WRITE;
/*!40000 ALTER TABLE `visits` DISABLE KEYS */;
INSERT INTO `visits` VALUES (5,990001,'2026-04-15','Screening',NULL,NULL,'ST-ETL001','Synthetic training record'),(6,990008,'2026-02-17','Baseline assessment','RECIST: partial response','Immunotherapy','ST-ETL002','Follow-up documented'),(7,990015,'2026-02-23','Treatment follow-up','Imaging: review pending','Radiotherapy','ST-ETL003','Study coordinator reviewed entry'),(8,990022,'2024-05-11','Imaging follow-up','CEA result recorded in study file','Supportive care','ST-ETL004','Imaging report referenced; not included'),(9,990029,'2025-05-01','Adverse event review','CA-125 result recorded in study file','Surgery follow-up','ST-ETL005',NULL),(10,990036,'2024-06-18','End-of-study visit','Routine follow-up; no result entered','No treatment recorded','ST-ETL006','Synthetic training record'),(11,990043,'2025-06-24','Screening','RECIST: stable disease','Chemotherapy','ST-ETL007','Follow-up documented'),(12,990050,'2025-03-09','Baseline assessment','RECIST: partial response','Immunotherapy','ST-ETL008','Study coordinator reviewed entry'),(13,990007,'2026-08-09','Treatment follow-up','Imaging: review pending','Radiotherapy','ST-ETL001','Imaging report referenced; not included'),(14,990015,'2026-02-12','Imaging follow-up','CEA result recorded in study file','Supportive care','ST-ETL002',NULL),(15,990022,'2025-12-07','Adverse event review',NULL,'Surgery follow-up','ST-ETL003','Synthetic training record'),(16,990029,'2025-12-31','End-of-study visit','Routine follow-up; no result entered','No treatment recorded','ST-ETL004','Follow-up documented'),(17,990036,'2025-02-12','Screening','RECIST: stable disease','Chemotherapy','ST-ETL005','Study coordinator reviewed entry'),(18,990043,'2025-10-27','Baseline assessment','RECIST: partial response',NULL,'ST-ETL006','Imaging report referenced; not included'),(19,990050,'2025-03-24','Treatment follow-up','Imaging: review pending','Radiotherapy','ST-ETL007',NULL),(20,990007,'2025-04-07','Imaging follow-up','CEA result recorded in study file','Supportive care','ST-ETL008','Synthetic training record'),(21,990014,'2024-09-10','Adverse event review','CA-125 result recorded in study file','Surgery follow-up','ST-ETL001','Follow-up documented'),(22,990021,'2024-03-06','End-of-study visit','Routine follow-up; no result entered','No treatment recorded','ST-ETL002','Study coordinator reviewed entry'),(23,990029,'2024-01-22','Screening','RECIST: stable disease','Chemotherapy','ST-ETL003','Imaging report referenced; not included'),(24,990036,'2025-07-21','Baseline assessment','RECIST: partial response','Immunotherapy','ST-ETL004',NULL),(25,990043,'2025-08-25','Treatment follow-up',NULL,'Radiotherapy','ST-ETL005','Synthetic training record'),(26,990050,'2024-01-08','Imaging follow-up','CEA result recorded in study file','Supportive care','ST-ETL006','Follow-up documented'),(27,990007,'2025-12-25','Adverse event review','CA-125 result recorded in study file','Surgery follow-up','ST-ETL007','Study coordinator reviewed entry'),(28,990014,'2024-03-01','End-of-study visit','Routine follow-up; no result entered','No treatment recorded','ST-ETL008','Imaging report referenced; not included'),(29,990021,'2024-03-10','Screening','RECIST: stable disease','Chemotherapy','ST-ETL001',NULL),(30,990028,'2026-05-30','Baseline assessment','RECIST: partial response','Immunotherapy','ST-ETL002','Synthetic training record'),(31,990035,'2024-03-13','Treatment follow-up','Imaging: review pending',NULL,'ST-ETL003','Follow-up documented'),(32,990043,'2024-08-31','Imaging follow-up','CEA result recorded in study file','Supportive care','ST-ETL004','Study coordinator reviewed entry'),(33,990050,'2025-11-16','Adverse event review','CA-125 result recorded in study file','Surgery follow-up','ST-ETL005','Imaging report referenced; not included'),(34,990007,'2024-08-07','End-of-study visit','Routine follow-up; no result entered','No treatment recorded','ST-ETL006',NULL),(35,990014,'2024-05-15','Screening',NULL,'Chemotherapy','ST-ETL007','Synthetic training record'),(36,990021,'2026-08-15','Baseline assessment','RECIST: partial response','Immunotherapy','ST-ETL008','Follow-up documented'),(37,990028,'2025-08-13','Treatment follow-up','Imaging: review pending','Radiotherapy','ST-ETL001','Study coordinator reviewed entry'),(38,990035,'2024-09-05','Imaging follow-up','CEA result recorded in study file','Supportive care','ST-ETL002','Imaging report referenced; not included'),(39,990042,'2026-04-06','Adverse event review','CA-125 result recorded in study file','Surgery follow-up','ST-ETL003',NULL),(40,990049,'2024-07-13','End-of-study visit','Routine follow-up; no result entered','No treatment recorded','ST-ETL004','Synthetic training record'),(41,990007,'2024-04-09','Screening','RECIST: stable disease','Chemotherapy','ST-ETL005','Follow-up documented'),(42,990014,'2025-03-17','Baseline assessment','RECIST: partial response','Immunotherapy','ST-ETL006','Study coordinator reviewed entry'),(43,990021,'2025-03-09','Treatment follow-up','Imaging: review pending','Radiotherapy','ST-ETL007','Imaging report referenced; not included'),(44,990028,'2025-04-23','Imaging follow-up','CEA result recorded in study file',NULL,'ST-ETL008',NULL),(45,990035,'2024-02-25','Adverse event review',NULL,'Surgery follow-up','ST-ETL001','Synthetic training record'),(46,990042,'2025-10-31','End-of-study visit','Routine follow-up; no result entered','No treatment recorded','ST-ETL002','Follow-up documented'),(47,990049,'2024-04-10','Screening','RECIST: stable disease','Chemotherapy','ST-ETL003','Study coordinator reviewed entry'),(48,990006,'2025-02-16','Baseline assessment','RECIST: partial response','Immunotherapy','ST-ETL004','Imaging report referenced; not included'),(49,990013,'2024-12-13','Treatment follow-up','Imaging: review pending','Radiotherapy','ST-ETL005',NULL),(50,990021,'2024-09-11','Imaging follow-up','CEA result recorded in study file','Supportive care','ST-ETL006','Synthetic training record'),(51,990028,'2024-07-13','Adverse event review','CA-125 result recorded in study file','Surgery follow-up','ST-ETL007','Follow-up documented'),(52,990035,'2025-04-04','End-of-study visit','Routine follow-up; no result entered','No treatment recorded','ST-ETL008','Study coordinator reviewed entry'),(53,990042,'2025-03-08','Screening','RECIST: stable disease','Chemotherapy','ST-ETL001','Imaging report referenced; not included'),(54,990049,'2024-10-12','Baseline assessment','RECIST: partial response','Immunotherapy','ST-ETL002',NULL),(55,990006,'2024-09-12','Treatment follow-up',NULL,'Radiotherapy','ST-ETL003','Synthetic training record'),(56,990013,'2025-03-29','Imaging follow-up','CEA result recorded in study file','Supportive care','ST-ETL004','Follow-up documented'),(57,990020,'2024-04-10','Adverse event review','CA-125 result recorded in study file',NULL,'ST-ETL005','Study coordinator reviewed entry'),(58,990027,'2025-10-29','End-of-study visit','Routine follow-up; no result entered','No treatment recorded','ST-ETL006','Imaging report referenced; not included'),(59,990035,'2026-05-06','Screening','RECIST: stable disease','Chemotherapy','ST-ETL007',NULL),(60,990042,'2026-09-19','Baseline assessment','RECIST: partial response','Immunotherapy','ST-ETL008','Synthetic training record'),(61,990049,'2026-08-06','Treatment follow-up','Imaging: review pending','Radiotherapy','ST-ETL001','Follow-up documented'),(62,990006,'2024-06-19','Imaging follow-up','CEA result recorded in study file','Supportive care','ST-ETL002','Study coordinator reviewed entry'),(63,990013,'2025-05-12','Adverse event review','CA-125 result recorded in study file','Surgery follow-up','ST-ETL003','Imaging report referenced; not included'),(64,990020,'2024-08-06','End-of-study visit','Routine follow-up; no result entered','No treatment recorded','ST-ETL004',NULL),(65,990027,'2026-07-13','Screening',NULL,'Chemotherapy','ST-ETL005','Synthetic training record'),(66,990034,'2024-06-17','Baseline assessment','RECIST: partial response','Immunotherapy','ST-ETL006','Follow-up documented'),(67,990041,'2024-01-03','Treatment follow-up','Imaging: review pending','Radiotherapy','ST-ETL007','Study coordinator reviewed entry'),(68,990049,'2024-09-28','Imaging follow-up','CEA result recorded in study file','Supportive care','ST-ETL008','Imaging report referenced; not included'),(69,990006,'2024-10-19','Adverse event review','CA-125 result recorded in study file','Surgery follow-up','ST-ETL001',NULL),(70,990013,'2025-12-14','End-of-study visit','Routine follow-up; no result entered',NULL,'ST-ETL002','Synthetic training record'),(71,990020,'2026-03-13','Screening','RECIST: stable disease','Chemotherapy','ST-ETL003','Follow-up documented'),(72,990027,'2025-11-08','Baseline assessment','RECIST: partial response','Immunotherapy','ST-ETL004','Study coordinator reviewed entry'),(73,990034,'2025-05-13','Treatment follow-up','Imaging: review pending','Radiotherapy','ST-ETL005','Imaging report referenced; not included'),(74,990041,'2024-07-13','Imaging follow-up','CEA result recorded in study file','Supportive care','ST-ETL006',NULL),(75,990048,'2024-08-10','Adverse event review',NULL,'Surgery follow-up','ST-ETL007','Synthetic training record'),(76,990005,'2025-08-16','End-of-study visit','Routine follow-up; no result entered','No treatment recorded','ST-ETL008','Follow-up documented'),(77,990013,'2025-07-09','Screening','RECIST: stable disease','Chemotherapy','ST-ETL001','Study coordinator reviewed entry'),(78,990020,'2026-02-04','Baseline assessment','RECIST: partial response','Immunotherapy','ST-ETL002','Imaging report referenced; not included'),(79,990027,'2024-02-28','Treatment follow-up','Imaging: review pending','Radiotherapy','ST-ETL003',NULL),(80,990034,'2025-08-21','Imaging follow-up','CEA result recorded in study file','Supportive care','ST-ETL004','Synthetic training record'),(81,990041,'2025-05-29','Adverse event review','CA-125 result recorded in study file','Surgery follow-up','ST-ETL005','Follow-up documented'),(82,990048,'2024-06-10','End-of-study visit','Routine follow-up; no result entered','No treatment recorded','ST-ETL006','Study coordinator reviewed entry'),(83,990005,'2026-09-10','Screening','RECIST: stable disease',NULL,'ST-ETL007','Imaging report referenced; not included'),(84,990012,'2024-03-23','Baseline assessment','RECIST: partial response','Immunotherapy','ST-ETL008',NULL),(85,990019,'2024-03-11','Treatment follow-up',NULL,'Radiotherapy','ST-ETL001','Synthetic training record'),(86,990027,'2024-03-10','Imaging follow-up','CEA result recorded in study file','Supportive care','ST-ETL002','Follow-up documented'),(87,990034,'2026-06-01','Adverse event review','CA-125 result recorded in study file','Surgery follow-up','ST-ETL003','Study coordinator reviewed entry'),(88,990041,'2025-02-17','End-of-study visit','Routine follow-up; no result entered','No treatment recorded','ST-ETL004','Imaging report referenced; not included'),(89,990048,'2026-08-22','Screening','RECIST: stable disease','Chemotherapy','ST-ETL005',NULL),(90,990005,'2024-09-09','Baseline assessment','RECIST: partial response','Immunotherapy','ST-ETL006','Synthetic training record'),(91,990012,'2025-08-31','Treatment follow-up','Imaging: review pending','Radiotherapy','ST-ETL007','Follow-up documented'),(92,990019,'2025-09-26','Imaging follow-up','CEA result recorded in study file','Supportive care','ST-ETL008','Study coordinator reviewed entry'),(93,990026,'2025-03-05','Adverse event review','CA-125 result recorded in study file','Surgery follow-up','ST-ETL001','Imaging report referenced; not included'),(94,990033,'2025-08-20','End-of-study visit','Routine follow-up; no result entered','No treatment recorded','ST-ETL002',NULL),(95,990041,'2025-06-19','Screening',NULL,'Chemotherapy','ST-ETL003','Synthetic training record'),(96,990048,'2026-08-15','Baseline assessment','RECIST: partial response',NULL,'ST-ETL004','Follow-up documented'),(97,990005,'2024-07-28','Treatment follow-up','Imaging: review pending','Radiotherapy','ST-ETL005','Study coordinator reviewed entry'),(98,990012,'2026-01-03','Imaging follow-up','CEA result recorded in study file','Supportive care','ST-ETL006','Imaging report referenced; not included'),(99,990019,'2024-09-01','Adverse event review','CA-125 result recorded in study file','Surgery follow-up','ST-ETL007',NULL),(100,990026,'2025-02-09','End-of-study visit','Routine follow-up; no result entered','No treatment recorded','ST-ETL008','Synthetic training record'),(101,990033,'2025-11-18','Screening','RECIST: stable disease','Chemotherapy','ST-ETL001','Follow-up documented'),(102,990040,'2024-11-03','Baseline assessment','RECIST: partial response','Immunotherapy','ST-ETL002','Study coordinator reviewed entry'),(103,990047,'2024-11-19','Treatment follow-up','Imaging: review pending','Radiotherapy','ST-ETL003','Imaging report referenced; not included'),(104,990005,'2024-01-10','Imaging follow-up','CEA result recorded in study file','Supportive care','ST-ETL004',NULL);
/*!40000 ALTER TABLE `visits` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping routines for database 'clinical_research_etl_db'
--
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-10  0:37:43
