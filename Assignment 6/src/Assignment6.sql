SELECT * FROM TRACK WHERE stcode1 = 'ST' AND stcode2 IN ('BYC','DR','GPR');
SELECT * FROM TRACK WHERE distance > 15;
SELECT ID FROM BUSHALTS WHERE stcode = 'DR';
SELECT bus.name FROM BUS, BUSHALTS, STATION WHERE bus.id = bushalts.id AND bushalts.seqno = 0 AND bushalts.stcode = station.stcode AND station.name = 'THANE' ORDER BY bus.name asc;
SELECT station.stcode FROM STATION, BUS, BUSHALTS WHERE bus.id = bushalts.id and station.stcode = bushalts.stcode AND bus.name = 'ST_DL_LOCAL' ORDER BY bushalts.seqno;
SELECT bus.name FROM BUS, STATION, BUSHALTS WHERE bus.id = bushalts.id AND station.stcode = bushalts.stcode AND bushalts.stcode = 'KYN' AND bushalts.timein!=bushalts.timeout and bushalts.seqno < 3 ORDER BY bus.name;
SELECT stcode1, stcode2 FROM TRACK ORDER BY distance DESC fetch first 1 rows only;
SELECT ID FROM BUSHALTS ORDER BY timeout DESC fetch first 1 rows only;

DELETE FROM STATION WHERE stcode = 'ST';
DELETE FROM TRACK WHERE stcode1 = 'ST' OR stcode2 = 'ST';
DELETE FROM BUSHALTS WHERE stcode = 'ST';

DELETE FROM BUS WHERE ID = 'KP11';
DELETE FROM BUSHALTS WHERE ID = 'KP11';