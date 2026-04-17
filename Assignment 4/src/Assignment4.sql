SELECT * FROM bookslibrary;
SELECT * FROM bookslibrary ORDER BY PRICE;
SELECT ISBN , BOOKTITLE FROM bookslibrary ORDER BY booktitle DESC;
SELECT MIN(PRICE),MAX(PRICE) FROM bookslibrary;
SELECT * FROM bookslibrary WHERE PRICE BETWEEN 250 AND 700;
SELECT * FROM bookslibrary WHERE PRICE > 500;
SELECT COUNT(ISBN) FROM bookslibrary WHERE BOOKTITLE LIKE '%COMPUTER%';
SELECT PUBLICATION FROM bookslibrary WHERE PUBLICATION > '01012021';
SELECT COUNT(AUTHOR) FROM bookslibrary WHERE language1 <> 'ENG';
SELECT * FROM bookslibrary WHERE publishername IS NULL;
SELECT COUNT(ISBN) FROM bookslibrary WHERE publishername IS NOT NULL;
SELECT SUM(PRICE) FROM bookslibrary;
SELECT COUNT(ISBN) FROM bookslibrary WHERE PRICE > 250 AND PRICE < 1000;
SELECT * from bookslibrary where author = 'NISHANT';
SELECT * from bookslibrary where author <> 'SINGH';


SELECT * FROM hospitalmanagement;
SELECT DOCTORID , doctorname FROM hospitalmanagement;
SELECT * FROM hospitalmanagement WHERE specialization = 'CARDIO';
SELECT COUNT(DOCTORID),specialization FROM hospitalmanagement GROUP BY specialization;
SELECT * FROM hospitalmanagement WHERE salary BETWEEN 50000 AND 100000;
SELECT DISTINCT DOCTORNAME FROM hospitalmanagement;
SELECT PATIENTNAME,PATIENTNO,dateadmitted,datedischarge FROM hospitalmanagement WHERE doctorname = 'XYZ';
SELECT COUNT(PATIENTNO)FROM hospitalmanagement WHERE SPECIALIZATION = 'COVID';
SELECT PATIENTNO, PATIENTNAME, SPECIALIZATION, dateadmitted FROM hospitalmanagement WHERE dateadmitted > '010121';
SELECT PATIENTNO, PATIENTNAME, SPECIALIZATION, dateadmitted FROM hospitalmanagement WHERE dateadmitted BETWEEN '010121' AND '310121';
DELETE FROM hospitalmanagement WHERE doctorname = 'ABC';
UPDATE hospitalmanagement SET doctorname = 'ABC' WHERE doctorname = 'XYZ';