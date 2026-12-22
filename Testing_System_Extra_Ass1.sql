create database testing_symstem;
use testing_system;

create table if not exists Trainee(
	TraineeID int auto_increment primary key,
    FullName varchar(100),
    BirthDate date,
    Gender enum('male','female','unknown'),
    ET_IQ int check (ET_IQ between 0 and 20),
    ET_Gmath int check (ET_Gmath between 0 and 20),
    ET_English int check (ET_English between 0 and 50),
    TrainingClass int,
    Evaluation_Notes varchar(200)
);
insert into Trainee
    (FullName, BirthDate, Gender, ET_IQ, ET_Gmath, ET_English, TrainingClass, Evaluation_Notes)
values
    ('Nguyen Van A', '2002-05-14', 'male', 15, 17, 42, 1, 'Xuat sac'),
    ('Tran Van B', '2001-09-22', 'male', 18, 16, 45, 1, 'Can hoc hoi them'),
    ('Nguyen Van B', '2003-01-08', 'unknown', 12, 14, 38, 2, 'Dang theo doi');
drop table Trainee;
truncate table Trainee;
select * from Trainee;