CREATE TABLE student(
stdid number,
std_name varchar(30) NOT NULL,
std_join_date DATE DEFAULT SYSDATE,
std_status varchar(10),
PRIMARY KEY (StdID),
CONSTRAINT CHK_student CHECK(std_status='PASS' OR std_status='FAIL')
);

CREATE TABLE project(
projectcode varchar(10),
project_name varchar(40) NOT NULL UNIQUE,
project_start_date date NOT NULL,
project_end_date date,
PRIMARY KEY (projectcode)
);

CREATE TABLE project_allocation(
projectcode varchar(10),
stdid number,
std_proj_alloc_date date,
std_proj_submit_date date,
PRIMARY KEY(projectcode,stdid)
);

DROP table student;
DROP table project;
DROP table project_allocation;


insert into student values (101,'Jhonny','01-JUL-06','FAIL');
insert into student values (116,'Nayak','16-AUG-05','FAIL');
insert into student values (202,'Meera','30-JAN-06','FAIL');
insert into student values (205,'Ravi','11-FEB-06','FAIL');
insert into student values (304,'Hari','25-NOV-06','PASS');
insert into student values (307,'Nancy','15-JAN-07','PASS');
insert into student values (403,'Nick','21-JAN-07','PASS');

insert into project values ('P001','Environmental Pollution','02-AUG-05','11-DEC-06');
insert into project values ('P002','Learning Curve','01-FEB-06','15-MAR-06');
insert into project values ('P003','Culture Database','03-JAN-07','');

insert into project_allocation values ('P001',101,'01-AUG-05','11-DEC-2006');
insert into project_allocation values ('P001',116,'16-AUG-05','11-DEC-2006');
insert into project_allocation values ('P002',202,'01-FEB-06','14-JAN-2007');
insert into project_allocation values ('P002',307,'15-JAN-07','');
insert into project_allocation values ('P002',205,'11-FEB-06','');
insert into project_allocation values ('P003',403,'21-JAN-07','');
insert into project_allocation values ('P003',304,'03-JAN-07','');
insert into project_allocation values ('P003',101,'03-JAN-07',''); 
insert into project_allocation values ('P003',116,'03-JAN-07','');
insert into project_allocation values ('P003',202,'15-JAN-07','');


SELECT project_name, std_name from student st, project pr, project_allocation pa where pa.projectcode=pr.projectcode and st.stdid=pa.stdid;
SELECT std_name from student where std_status = 'PASS';
SELECT * from student where (extract (month from std_join_date))=11;
SELECT * from project where project_start_date > '01-JAN-2006';
SELECT st.stdid, std_name from student st, project pr , project_allocation pa where pa.stdid=st.stdid and pa.projectcode=pr.projectcode and pr.project_name = 'Effects of IT';
SELECT * from project where project_end_date is null;
SELECT * from student st, project_allocation pa where pa.stdid=st.stdid and projectcode='P002' and std_proj_submit_date is null;
SELECT (project_end_date - project_start_date) as P002_Duration from project where projectcode='P002';
SELECT project_name, std_name, (std_proj_submit_date - std_proj_alloc_date) as Duration from student st, project pr, project_allocation pa where st.stdid = pa.stdid and pr.projectcode = pa.projectcode;
ALTER table project add project_partner_id number;
SELECT * FROM project;
UPDATE project set project_partner_id=101 where projectcode='P001';
UPDATE project set project_partner_id=202 where projectcode='P002';
UPDATE project set project_partner_id=116 where projectcode='P003';
SELECT * FROM project;
INSERT into project values ('P004', 'Election Rage', '01-MAR-2007','','');
SELECT * FROM project;
DELETE from project where project_name = 'Culture Database';
SELECT * FROM project;
SELECT * from project where (months_between(project_end_date,project_start_date))>13;
SELECT project_name,count(pa.stdid) from student st,project pr,project_allocation pa where st.stdid=pa.stdid and pr.projectcode=pa.projectcode and extract(month from std_proj_alloc_date)=2 and extract(year from std_proj_alloc_date)=7 group by project_name;