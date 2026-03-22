create table departmen(Dno Varchar(10) primary key,
				    Dname Varchar(10) not null,
				    No_of_emp int);

create table emplo(Eno varchar(10) primary key,
					 Ename varchar(10) not null,
					 Basic_sal int default 5000,
					 incentive int check(incentive<Basic_sal),
					 dept_no varchar(10) references departm,
					 mgr_id varchar(10) references emplo);
select * from departmen
select * from emplo

create table Stud(sno Varchar(10) primary key,
				  Sname Varchar(10) not null,
				  age int check(age>0),
				  gender char(1) check(gender in ('M','F')));

create table Cour(Cno Varchar(10) primary key,
				  Cname char(10) not null,
				  Credits int);

create table stud_cour(Sno Varchar(10) references Stud,
					   Cno Varchar(10) references Cour,
					   primary key(Sno,Cno))

select * from Stud
select * from Cour
select * from stud_cour

create table Supp(Sno Varchar(10) primary key,
				  Sname Varchar(10) not null,
				  City Varchar(10));

create table Par(Pno Varchar(10) primary key,
				 Pname Varchar(10) not null,
				 Color char(10),
				 Weight numeric(3,2));
				 
create table supp_par(Sno Varchar(10) references Supp,
					  Pno Varchar(10) references Par,
					  Qty numeric(3,2) check(Qty>0));

select * from Supp
select * from Par
select * from supp_par

create table Programmer(pno Varchar(10) primary key,
					    Pname Varchar(10) not null,
					    Dob date not null,
					    Doj date check(Doj>Dob),
					    Gender char(1) check(Gender in ('M','F')),
					    Sal numeric(7,2));
						
create table studies(pno Varchar(10),foreign key(pno) references Programmer,
					 study_place Varchar(10) not null,
					 course Varchar(10),
					 course_fee numeric(5,2));

create table Software(pno Varchar(10),foreign key(pno) references Programmer,
					  Title Varchar(10) not null,
					  development_cost int not null,
					  selling_cost int check(selling_cost > development_cost));

select * from Programmer
select * from studies
select * from Software