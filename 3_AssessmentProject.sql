CREATE TABLE `TBL_Assessment_Project` (
  `ID_Assessment_Project` int PRIMARY KEY,
  `AssessmentProjectName` varchar(255),
  `FK_ClientName` int
);

CREATE TABLE `TBL_Afo_AssessmentResult` (
  `ID_Afo_Assessmentresult` int PRIMARY KEY
);

CREATE TABLE `TBL_PwCUser` (
  `ID_PwCUser` int PRIMARY KEY,
  `PwCUsername` varchar(255),
  `PwC_EmployeeID` varchar(255),
  `PwC_hashed_EmployeedID` varchar(255)
);

CREATE TABLE `TBL_PwCUserBaseInformation` (
  `ID_PwCUserBaseInformation` int PRIMARY KEY,
  `FK_PwCUser` int,
  `VName` varchar(255),
  `NName` varchar(255),
  `eMail` varchar(255),
  `Phone` varchar(255),
  `Link2CVs` varchar(255),
  `Link2SMime` varchar(255)
);

CREATE TABLE `TBL_PwCUserExtendedInformation` (
  `ID_PwCUserExtendedInformation` int PRIMARY KEY,
  `FK_PwCUser` int,
  `FK_MaturityLevel` int
);

CREATE TABLE `TBL_MaturityLevel` (
  `ID_MaturityLevel` int PRIMARY KEY,
  `MaturityLevel` varchar(255),
  `MaturityLevelDescription` varchar(255)
);

CREATE TABLE `TBL_QualificationType` (
  `ID_Qualification` int PRIMARY KEY,
  `Qualification` varchar(255)
);

CREATE TABLE `TBL_QualifcationEvidenceType` (
  `ID_QualifcationEvidenceType` int PRIMARY KEY,
  `QualificationEvidenceType` varchar(255),
  `Comments` varchar(255),
  `FK_QualificationIssuer` int
);

CREATE TABLE `TBL_QualificationEvidence` (
  `ID_QualificationEvidence` int PRIMARY KEY,
  `Qualification` varchar(255),
  `Achieved` date,
  `Expires` date,
  `FK_QualificationIssuer` int
);

CREATE TABLE `TBL_QualificationIssuer` (
  `ID_QualificationIssuer` int PRIMARY KEY,
  `Issuer` varchar(255),
  `WebsiteIssuer` varchar(255)
);

CREATE TABLE `REL_PwCUser2QualificationType` (
  `ID_QualificationType` int,
  `ID_PwCUser` int
);

CREATE TABLE `REL_Qualification2User` (
  `ID_PwCUser` int,
  `ID_QualificationEvidence` int
);

CREATE TABLE `REL_Assessment_Project2Steckbrief` (
  `ID_Assessment_Project` int,
  `ID_Steckbrief` int
);

ALTER TABLE `TBL_PwCUserBaseInformation` ADD FOREIGN KEY (`FK_PwCUser`) REFERENCES `TBL_PwCUser` (`ID_PwCUser`);

ALTER TABLE `TBL_PwCUserExtendedInformation` ADD FOREIGN KEY (`FK_PwCUser`) REFERENCES `TBL_PwCUser` (`ID_PwCUser`);

ALTER TABLE `TBL_PwCUserExtendedInformation` ADD FOREIGN KEY (`FK_MaturityLevel`) REFERENCES `TBL_MaturityLevel` (`ID_MaturityLevel`);

ALTER TABLE `TBL_QualifcationEvidenceType` ADD FOREIGN KEY (`FK_QualificationIssuer`) REFERENCES `TBL_QualificationIssuer` (`ID_QualificationIssuer`);

ALTER TABLE `TBL_QualificationEvidence` ADD FOREIGN KEY (`FK_QualificationIssuer`) REFERENCES `TBL_QualificationIssuer` (`ID_QualificationIssuer`);

ALTER TABLE `REL_PwCUser2QualificationType` ADD FOREIGN KEY (`ID_QualificationType`) REFERENCES `TBL_QualificationType` (`ID_Qualification`);

ALTER TABLE `REL_PwCUser2QualificationType` ADD FOREIGN KEY (`ID_PwCUser`) REFERENCES `TBL_PwCUser` (`ID_PwCUser`);

ALTER TABLE `REL_Qualification2User` ADD FOREIGN KEY (`ID_PwCUser`) REFERENCES `TBL_PwCUser` (`ID_PwCUser`);

ALTER TABLE `REL_Qualification2User` ADD FOREIGN KEY (`ID_QualificationEvidence`) REFERENCES `TBL_QualificationEvidence` (`ID_QualificationEvidence`);

ALTER TABLE `REL_Assessment_Project2Steckbrief` ADD FOREIGN KEY (`ID_Assessment_Project`) REFERENCES `TBL_Assessment_Project` (`ID_Assessment_Project`);
