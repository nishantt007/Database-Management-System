SELECT author,booktitle from bookslibrary group by language1,author,booktitle order by language1;
SELECT * FROM bookslibrary where price > 500;
SELECT author from bookslibrary group by author having count(isbn)>3;
SELECT publishername,booktitle from bookslibrary where price >250 order by author;
SELECT avg(price) as nishant_avg from bookslibrary where author = 'NISHANT';
SELECT avg(price) as price_avg,author from bookslibrary group by author;
SELECT COUNT(ISBN) as no_of_books,publishername from bookslibrary group by publishername;
SELECT author,booktitle from bookslibrary where price = (select max(price) from bookslibrary);
SELECT author,booktitle from bookslibrary where price = (select min(price) from bookslibrary);
SELECT author,booktitle from bookslibrary where price < (select max(price) from bookslibrary) ORDER BY price DESC fetch FIRST 1 rows ONLY;



SELECT DISTINCT doctorname from hospitalmanagement;
SELECT COUNT(DOCTORID),SPECIALIZATION FROM hospitalmanagement GROUP BY specialization;
SELECT COUNT(PATIENTNO) AS CARDIO_PATIENT FROM hospitalmanagement WHERE SPECIALIZATION = 'CARDIO';
SELECT DOCTORID, DOCTORNAME FROM hospitalmanagement WHERE specialization <> 'CARD';
SELECT COUNT(DOCTORID),SPECIALIZATION FROM HOSPITALMANAGEMENT WHERE SALARY = 50000 GROUP BY SPECIALIZATION;
SELECT PATIENTNO,PATIENTNAME FROM hospitalmanagement WHERE dateadmitted = (SELECT MIN(DATEADMITTED) FROM hospitalmanagement);
SELECT AVG(COUNT) FROM ( SELECT COUNT(PATIENTNO) AS COUNT FROM hospitalmanagement WHERE EXTRACT (MONTH FROM dateadmitted) = 4);
SELECT COUNT(PATIENTNO),EXTRACT (MONTH FROM datedischarge)as month FROM hospitalmanagement WHERE datedischarge BETWEEN '01012021' AND '30052021' group by extract(month from datedischarge);
SELECT COUNT(patientno) as No_of_patients from hospitalmanagement where dateadmitted > sysdate-183;
SELECT specs from (select count(doctorid) as count,specialization as specs from hospitalmanagement group by specialization) where count = (select min(count) from (select count(doctorid) as count,specialization as specs from hospitalmanagement group by specialization));
SELECT doctorname from hospitalmanagement where salary = (select max(salary) from hospitalmanagement);
SELECT avg(salary),specialization from hospitalmanagement group by specialization;
SELECT min(count) from (select count(patientno) as count from hospitalmanagement group by specialization); 
SELECT avg(count) from ( select count(patientno) as count from hospitalmanagement group by specialization);
SELECT a.doctorid, count(b.patientno)as patients from hospitalmanagement a,hospitalmanagement b where a.doctorid = b.doctorid group by a.doctorid;