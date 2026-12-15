create database testing_system;
use testing_system;
-- drop database if exists testing_symtem;

create table Department(
	DepartmentID int auto_increment primary key,
	DepartmentName varchar(100)	
);
insert into Department(DepartmentName)
values ('Design'),('Sales'),('Marketing'),('IT');

select * from Department; 	 


-- /*drop table if exists `Position`;*/
-- /*truncate table Department;*/


create table `Position`(
	PositionID int auto_increment primary key,
    PositionName varchar(100)
);
insert into `Position`(PositionName)
values ('Dev'), ('Test'), ('Scrum Master'), ('PM');

-- select * from `Position`;

create table `Account`(
	AccountID int auto_increment primary key,
    Email varchar(100),
    Username varchar(50),
    Fullname varchar(100),
    DepartmentID int,
    PositionID int,
    CreateDate datetime,
    foreign key (DepartmentID) references Department(DepartmentID),
    foreign key (PositionID) references `Position`(PositionID)
);

-- select * from `Account`;

create table `Group`(
	GroupID int auto_increment primary key,
    GroupName varchar(100), 
    CreatorID int,
    CreateDate date
);

create table GroupAccount(
	GroupID int,
    AccountID int,
    JoinDate datetime
    );
    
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
insert into Question(QuestionID)
values ('1'), ('2');

select * from Question;


create table Answer(
	AnswerID int auto_increment primary key,
    Content varchar(500),
    QuestionID int,
--     foreign key (QuestionID) references Question(QuestionID),
    isCorrect boolean not null default false    -- bool: đáp án đúng or sai
);


insert into Answer(Content, QuestionID, isCorrect)
values ('Dap an dung',1, true),('Dap an sai',0, false);

select 
	AnswerID,
    QuestionID,
    case when isCorrect then '1' else '0' end as TrangThai
from Answer;

-- drop table if exists Answer;a


create table Exam(
	ExamID int auto_increment primary key,
    `Code` int,
    Title varchar(200),
    CategoryID int,
    Duration datetime,
    CreatorID int,
    CreateDate date
);

create table ExamQuestion(
	ExamID int,
    foreign key (ExamID) references Exam(ExamID),
    QuestionID int
);

select * from Exam;
select * from ExamQuestion;

