create database testing_system;
use testing_system;
-- drop database if exists testing_symtem;

create table Department(
	DepartmentID int auto_increment primary key,
	DepartmentName varchar(100)	not null
);
insert into Department(DepartmentName)
values ('Design'),('Sales'),('Marketing'),('IT'),('Manager');


select * from Department; 	 

-- drop table if exists `Position`;
-- truncate table Department; xoa tat ca du lieu trong 1 bang

create table `Position`(
	PositionID int auto_increment primary key,
    PositionName varchar(100) not null
);


drop table `Position`;
insert into `Position`(PositionName)
values ('Dev'),('Tester'),('Scrum Master'),('Business Analyst'),('Project Manager');
select * from `Position`;
-- delete from `Position` where PositionID in (1,2,3,4);  xoa chi tiet du lieu trong 1 bang


create table `Account`(
	AccountID int auto_increment primary key,
    Email varchar(100) not null,
    Username varchar(50) not null,
    Fullname varchar(100) not null,
    DepartmentID int,
    PositionID int,
    CreateDate date,
    foreign key (DepartmentID) references Department(DepartmentID),
    foreign key (PositionID) references `Position`(PositionID)
);
-- drop table `Account`;

insert into `Account`(AccountID, Email, Username, Fullname, DepartmentID, PositionID, CreateDate)
values ('1','truongtansang@gmail.com', 'grandmaster00', 'truongtansang', '4', '1', '2017-02-23'),
		('2', 'hoangminhchinh@gmail.com', 'gogigam27', 'hoangminhchinh', '4', '2', '2016-03-22' ),
        ('3', 'hoanghoatham@gmail.com', 'wreckingball11', 'hoanghoatham', '4', '3', '2018-12-21'),
        ('4', 'nongducmanh@gmail.com', 'badboy76', 'nongducmanh', '4', '4', '2018-08-27'),
        ('5', 'tolam@gmail.com', 'policeman24', 'tolam', '4', '5', '2026-08-12');
select * from `Account`;

create table `Group`(
	GroupID int auto_increment primary key,
    GroupName varchar(100), 
    CreatorID int,
    CreateDate date
);
insert into `Group`(GroupName, CreatorID, CreateDate)
values ('LazyGroup', '777','2009-12-01'),
	   ('CreatorGroup', '666', '2012-05-12'),
	   ('IdealGroup', '555', '2014-07-05'),
       ('PervertGroup', '444', '2008-06-05'),
       ('AstroboyGroup', '333', '2017-02-22');
select * from `Group`;


create table GroupAccount(
	GroupID int,
    AccountID int,
    JoinDate datetime
    );
insert into GroupAccount(GroupID, AccountID, JoinDate)
values ('24', '324', '2012-06-29'),
	   ('17', '148', '2017-02-11'),
	   ('54', '586', '2012-02-12'),
       ('32', '530', '2015-02-23'),
       ('47', '675', '2019-03-23');
	
select * from GroupAccount;


create table TypeQuestion(
	TypeID int auto_increment primary key,
    TypeName varchar(500)
    );

insert into TypeQuestion(TypeName)
values ('Essay'), ('Multiple-Choice');

select * from TypeQuestion;

create table CategoryQuestion(
	CategoryID int auto_increment primary key,
    CategoryName varchar(200)
);
insert into CategoryQuestion(CategoryName)
values ('Jave'),('Net'),('SQL'),('Postman'),('Ruby');

select * from CategoryQuestion;

create table Question(
	QuestionID int auto_increment primary key,
    Content varchar(500),
    CategoryID int,
    TypeID int,
    CreatorID int,
    CreateDate date,
    foreign key (CategoryID) references CategoryQuestion(CategoryID)
);
-- insert into Question(QuestionID)
-- values ('1'), ('2');

-- select * from Question;


create table Answer(
	AnswerID int auto_increment primary key,
    Content varchar(500),
    QuestionID int,
--     foreign key (QuestionID) references Question(QuestionID),
    isCorrect boolean not null default false    -- bool: đáp án đúng or sai
);


insert into Answer(Content, QuestionID, isCorrect)
values ('Dap an 1',1, true),('Dap an 2',0, false),('Dap an 3',4, true),('Dap an 4',0, false);

select 
	AnswerID,
    QuestionID,
    case when isCorrect then '1' else '0' end as TrangThai
from Answer;

select * from Answer;
-- drop table if exists Answer;


create table Exam(
	ExamID int auto_increment primary key,
    `Code` int,
    Title varchar(200),
    CategoryID int,
    Duration int,
    CreatorID int,
    CreateDate date
);
-- drop table Exam;
insert into Exam(Title, CategoryID, Duration)
values ('Kiem tra toan', 2, 120),
	   ('Kiem tra van', 1, 60),
       ('Kiem tra lich su', 3, 90),
       ('kiem tra hoa',4, 70),
       ('kiem tra dia',6, 60);
select * from Exam;

create table ExamQuestion(
	ExamID int,
    foreign key (ExamID) references Exam(ExamID),
    QuestionID int
);
drop table ExamQuestion;
select * from ExamQuestion;

