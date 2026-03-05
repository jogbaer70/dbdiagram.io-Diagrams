CREATE TABLE `TBL_Steckbrieftyp` (
  `PK_Steckbrieftyp` int PRIMARY KEY,
  `Steckbrieftyp` varchar(255)
);

CREATE TABLE `TBL_Steckbrief` (
  `ID_Steckbrief` int PRIMARY KEY,
  `Steckbriefname` varchar(255),
  `Version` varchar(255),
  `Zulassungsfaehig` boolean,
  `CC_notwendig` boolean,
  `PortalLink` varchar(255),
  `Beschreibung` varchar(255),
  `FK_Steckbrieftyp` int
);

CREATE TABLE `TBL_gemSpec` (
  `ID_gemSpec` int PRIMARY KEY,
  `gemSpecName` varchar(255),
  `Dokumentenkuerzel` varchar(255),
  `Version` varchar(255),
  `gueltig` bool
);

CREATE TABLE `TBL_AFO` (
  `ID_AFO` int PRIMARY KEY,
  `Titel` varchar(255),
  `Beschreibung` varchar(255),
  `Pruefaspekt` varchar(255),
  `Mindestumfang` varchar(255),
  `Hinweise` varchar(255),
  `FK_Verbindlichkeit` int,
  `FK_Prueftiefe` int
);

CREATE TABLE `TBL_Verbindlichkeit` (
  `ID_Verbindlichkeit` int PRIMARY KEY,
  `Verbindlichkeit` varchar(255)
);

CREATE TABLE `TBL_Prueftiefe` (
  `ID_Prueftiefe` int PRIMARY KEY,
  `Prueftiefe` varchar(255)
);

CREATE TABLE `REL_Steckbrief_gemSpec` (
  `ID_Steckbrief` int,
  `ID_Spec` int
);

CREATE TABLE `REL_gemSpec_AFO` (
  `ID_AFO` int,
  `ID_gemSpec` int
);

CREATE TABLE `TBL_Gutachtentyp` (
  `ID_Gutachtentyp` int PRIMARY KEY,
  `Gutachtentyp` varchar(255)
);

CREATE TABLE `TBL_Produkt` (
  `ID_Produkt` int PRIMARY KEY,
  `Produktname` varchar(255),
  `FK_Produkttyp` int
);

CREATE TABLE `TBL_Produkttyp` (
  `ID_Produkttyp` int PRIMARY KEY,
  `Produkttyp` varchar(255)
);

CREATE TABLE `REL_Steckbrief_Gutachtentyp` (
  `ID_Steckbrief` int,
  `ID_Gutachtentyp` int
);

CREATE TABLE `TBL_Hersteller` (
  `ID_Hersteller` int PRIMARY KEY,
  `Herstellername` varchar(255)
);

CREATE TABLE `REL_Hersteller_Produkt` (
  `ID_Produkt` int,
  `ID_Hersteller` int
);

CREATE TABLE `REL_Produkt_Produkttyp` (
  `ID_Produkttyp` int,
  `ID_Steckbrief` int
);

CREATE TABLE `REL_AFO2Pruefverfahren` (
  `ID_AFO` int,
  `ID_Pruefverfahren` int
);

CREATE TABLE `TBL_Pruefverfahren` (
  `ID_Pruefverfahren` int PRIMARY KEY,
  `Pruefverfahren` varchar(255)
);

ALTER TABLE `REL_Steckbrief_gemSpec` COMMENT = 'Verknüpfungstabelle für n:n zwischen Steckbriefen und gemSpecs';

ALTER TABLE `REL_gemSpec_AFO` COMMENT = 'Verknüpfungstabelle für n:n zwischen AFOs und gemSpecs';

ALTER TABLE `TBL_Pruefverfahren` COMMENT = 'Prüfkompetenz festlegen und verbinden je Prüfverfahren';

ALTER TABLE `TBL_Steckbrief` ADD FOREIGN KEY (`FK_Steckbrieftyp`) REFERENCES `TBL_Steckbrieftyp` (`PK_Steckbrieftyp`);

ALTER TABLE `TBL_AFO` ADD FOREIGN KEY (`FK_Verbindlichkeit`) REFERENCES `TBL_Verbindlichkeit` (`ID_Verbindlichkeit`);

ALTER TABLE `TBL_AFO` ADD FOREIGN KEY (`FK_Prueftiefe`) REFERENCES `TBL_Prueftiefe` (`ID_Prueftiefe`);

ALTER TABLE `REL_Steckbrief_gemSpec` ADD FOREIGN KEY (`ID_Steckbrief`) REFERENCES `TBL_Steckbrief` (`ID_Steckbrief`);

ALTER TABLE `REL_Steckbrief_gemSpec` ADD FOREIGN KEY (`ID_Spec`) REFERENCES `TBL_gemSpec` (`ID_gemSpec`);

ALTER TABLE `REL_gemSpec_AFO` ADD FOREIGN KEY (`ID_AFO`) REFERENCES `TBL_AFO` (`ID_AFO`);

ALTER TABLE `REL_gemSpec_AFO` ADD FOREIGN KEY (`ID_gemSpec`) REFERENCES `TBL_gemSpec` (`ID_gemSpec`);

ALTER TABLE `TBL_Produkt` ADD FOREIGN KEY (`FK_Produkttyp`) REFERENCES `TBL_Produkttyp` (`ID_Produkttyp`);

ALTER TABLE `REL_Steckbrief_Gutachtentyp` ADD FOREIGN KEY (`ID_Steckbrief`) REFERENCES `TBL_Steckbrief` (`ID_Steckbrief`);

ALTER TABLE `REL_Steckbrief_Gutachtentyp` ADD FOREIGN KEY (`ID_Gutachtentyp`) REFERENCES `TBL_Gutachtentyp` (`ID_Gutachtentyp`);

ALTER TABLE `REL_Hersteller_Produkt` ADD FOREIGN KEY (`ID_Produkt`) REFERENCES `TBL_Steckbrief` (`ID_Steckbrief`);

ALTER TABLE `REL_Hersteller_Produkt` ADD FOREIGN KEY (`ID_Hersteller`) REFERENCES `TBL_Hersteller` (`ID_Hersteller`);

ALTER TABLE `REL_Produkt_Produkttyp` ADD FOREIGN KEY (`ID_Produkttyp`) REFERENCES `TBL_Produkttyp` (`ID_Produkttyp`);

ALTER TABLE `REL_Produkt_Produkttyp` ADD FOREIGN KEY (`ID_Steckbrief`) REFERENCES `TBL_Steckbrief` (`ID_Steckbrief`);

ALTER TABLE `REL_AFO2Pruefverfahren` ADD FOREIGN KEY (`ID_AFO`) REFERENCES `TBL_AFO` (`ID_AFO`);

ALTER TABLE `REL_AFO2Pruefverfahren` ADD FOREIGN KEY (`ID_Pruefverfahren`) REFERENCES `TBL_Pruefverfahren` (`ID_Pruefverfahren`);

ALTER TABLE `TBL_Steckbrief` ADD FOREIGN KEY (`Version`) REFERENCES `TBL_Steckbrief` (`PortalLink`);
