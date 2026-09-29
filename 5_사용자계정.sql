/*
	사용자 계정
    - 데이터베이스에 접속할 수 있는 로그인 계정
    - root 계정은 모든 권한을 가진 계정이기 때믄에 실제 사용시 위험할 수 있음
    - 프로젝트별로 계정을 따로 만들고 필요한 권한만 부여하는 것이 일반적
*/
-- create user '계정명'@'접속위치' identified by 'YOUR_SECRET'
-- localhost: 같은 컴퓨터(내 컴퓨터)에서만 접속
-- 'apple'@'%': 어디서든 접속 가능
-- 'apple'@'192.168.0.%': 192.168.0.으로 시작하는 내부망에서만 접속이 가능
-- 'apple'@'192.168.0.10': 특정 ip에서만 접속 가능 
 
create user 'apple'@'localhost' identified by 'YOUR_SECRET';

-- grant 권한종류 on 데이터베이스명.테이블명 to '계정명'@'접속위치';
-- all: 모든 일반 권한. select, insert, update, delete, create, drop, alter, index
-- ai.*: ai 데이터베이스 안의 모든 테이블 (*.* 모든 데이터베이스 모든 테이블, ai.member ai 데이터베이스의 member테이블)
grant all on ai.* to 'apple'@'localhost';

show grants for 'apple'@'localhost';

create user 'banana'@'localhost' identified by 'YOUR_SECRET';
grant select on ai.* to 'banana'@'localhost';


create user 'orange'@'localhost' identified by 'YOUR_SECRET';
grant select, insert, update, delete on ai.* to 'orange'@'localhost';
-- 권한 회수
revoke delete on ai.* from 'orange'@'localhost';


-- 사용자 비밀번호 바꾸기
alter user 'banana'@'localhost' identified by 'YOUR_SECRET';


-- 사용자 삭제
drop user 'banana'@'localhost';


-- 테스트 데이터 베이스 만들기
create database testdb;

create table member(
	idx int auto_increment primary key,
    useid varchar(20) unique not null,
    userpw varchar(20) not null,
    name varchar(20) not null,
	hp varchar(20) not null,
    email varchar(50) not null,
    ssn1 char(6) not null,
    ssn2 char(7) not null,
    zipcode varchar(5),
    address1 varchar(100),
    address2 varchar(100),
    address3 varchar(100),
    regdate datetime default now(),
    point int default 1000
);

create user 'user1'@'192.168.162.%' identified by 'YOUR_SECRET';
grant select, update, insert on testdb.* to 'user1'@'192.168.162.%';


use ai;

select * from member;

