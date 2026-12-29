create database system_error101;
use system_error101;

create table if not exists Trainee(
	TraineeID int auto_increment primary key,
    FullName varchar(100) not null,
    BirthDate date,
    Gender enum('male','female','unknown'),
    ET_IQ int not null ,
    ET_Gmath int not null,
    ET_English int not null,
    TrainingClass varchar(100) not null,
    Evaluation_Notes varchar(200),
    VTI_Account varchar(100) unique not null
);
insert into Trainee
    (FullName, BirthDate, Gender, ET_IQ, ET_Gmath, ET_English, TrainingClass, Evaluation_Notes, VTI_Account)
values
    ('Nguyen Van A', '2002-05-14', 'male', 15, 17, 48, 'Database01', 'Xuat sac','VanA22'),
    ('Tran Van B', '2001-09-22', 'male', 18, 16, 7, 'Database01', 'Can hoc hoi them','VanB44'),
    ('Nguyen Van B', '2003-01-08', 'unknown', 12, 14, 22, 'Database02', 'Dang theo doi','Bnguyen45'),
    ('Hoang Van D', '2003-09-12', 'male', 10, 11, 25, 'Java01', 'Needs practice', 'dat05'),
	('Vo Ngoc Ha', '2004-11-08', 'female', 19, 18, 48, 'Database03', 'Excellent', 'ha06'),
	('Bui Duc Tam', '2003-02-18', 'male', 14, 15, 32, 'Java03', 'Gioi', 'tam10'),
	('Hoang Thuy Linh', '2004-04-22', 'female', 17, 16, 40, 'Java02', 'kha', 'linh06'),
	('Vu Manh Dung', '2003-06-30', 'unknown', 11, 12, 28, 'Java03', 'Ga', 'dung02'),
	('Tran Viet Hoan', '2004-08-14', 'male', 20, 20, 50, 'Java01', 'Hoi non', 'hoan01');
drop table Trainee;
truncate table Trainee;
select * from Trainee
where ET_IQ between 0 and 20
and	ET_Gmath between 0 and 20
and ET_English between 0 and 50;

select * from Trainee
where ET_IQ > 10
and   ET_Gmath > 10
and   ET_English > 25
order by month(BirthDate);


select month(BirthDate), group_concat(FullName)
from Trainee
where ET_IQ > 10
and   ET_Gmath > 10
and ET_English > 25 
group by month(BirthDate);


