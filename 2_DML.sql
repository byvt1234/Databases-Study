/*
	DML(Data Manipulation Language, 데이터 조작어)
    select: 데이터를 조회(검색)
    insert: 데이터를 테이블에 삽입
    update: 데이터를 수정
    delete: 데이터를 삭제 
*/
-- 테이블 재구성
drop table member;

create table member(
	idx int auto_increment primary key,
    userid varchar(20) unique not null,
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

alter table member add gender varchar(10) not null;

insert into member (userid, userpw, name, hp, email, ssn1, ssn2, zipcode, address1, address2, address3, gender) values ('apple', '1111', '김사과', '010-0000-2401', 'student-f6bcd818@example.com', '001011', '4011111', '12345', '서울 서초구', '양재동', '111-11', '여자');
insert into member (userid, userpw, name, hp, email, ssn1, ssn2, zipcode, address1, address2, address3, gender) values ('banana', '2222', '반하나', '010-0000-0634', 'student-ac8d6b5a@example.com', '001011', '4011111', '12345', '서울 서초구', '양재동', '111-11', '여자');
insert into member (userid, userpw, name, hp, email, ssn1, ssn2, zipcode, address1, address2, address3, gender) values ('orange', '3333', '오렌지', '010-0000-5877', 'student-d4054f12@example.com', '001011', '4011111', '12345', '서울 서초구', '양재동', '111-11', '남자');
insert into member (userid, userpw, name, hp, email, ssn1, ssn2, zipcode, address1, address2, address3, gender) values ('melon', '4444', '이메론', '010-0000-9879', 'student-c634a1dd@example.com', '001011', '4011111', '12345', '서울 서초구', '양재동', '111-11', '남자');
insert into member (userid, userpw, name, hp, email, ssn1, ssn2, zipcode, address1, address2, address3, gender) values ('cherry', '5555', '채리', '010-0000-8896', 'student-8b33ff2c@example.com', '001011', '4011111', '12345', '서울 서초구', '양재동', '111-11', '여자');
insert into member (userid, userpw, name, hp, email, ssn1, ssn2, zipcode, address1, address2, address3, gender, regdate) values ('berry', '6666', '배애리', '010-0000-7088', 'student-4327a324@example.com', '001011', '4011111', '12345', '서울 서초구', '양재동', '111-11', '여자', null);


select * from member;


create table voca (
	eng varchar(50) primary key,
    kor varchar(50) not null,
    level int default 1,
    regdate datetime default now()
);

-- 테이블 확인하기
use ai;

desc voca;

insert into voca values ('apple', '사과', 1, now());
select * from voca;
insert into voca (eng, kor) values ('banana', '바나나');
insert into voca values ('orange', '오렌지', null, null);
/*
Error Code: 1062. Duplicate entry 'orange' for key 'voca.PRIMARY'	0.000 sec
insert into voca values ('orange', '오렌지', null, null);
프라이머리 키 중복 데이터는 오류
*/
insert into voca (eng, kor) values ('melon', '메론');
insert into voca (eng, kor, level) values ('avocado', '아보카도', 2);

delete from voca;
delete from voca where eng = 'banana';
-- where절에 나오는 '='는 같다 앞에 나오는 '='는 대입

update voca set level = 1; -- 전체 레벨을 1로 변경
update voca set level = 2 where eng = 'avocado';

desc member;
alter table member add gender varchar(10) not null;
select * from member;

-- 회원가입
insert into member (useid, userpw, name, hp, email, ssn1, ssn2, zipcode, address1, address2, address3, gender) values ('apple', '1111', '김사과', '010-0000-2401', 'student-f6bcd818@example.com', '001011', '4011111', '12345', '서울 서초구', '양재동', '111-11', '여자');
insert into member (useid, userpw, name, hp, email, ssn1, ssn2, zipcode, address1, address2, address3, gender) values ('banana', '2222', '반하나', '010-0000-0634', 'student-ac8d6b5a@example.com', '001011', '4011111', '12345', '서울 서초구', '양재동', '111-11', '여자');
insert into member (useid, userpw, name, hp, email, ssn1, ssn2, zipcode, address1, address2, address3, gender) values ('orange', '3333', '오렌지', '010-0000-5877', 'student-d4054f12@example.com', '001011', '4011111', '12345', '서울 서초구', '양재동', '111-11', '남자');
insert into member (useid, userpw, name, hp, email, ssn1, ssn2, zipcode, address1, address2, address3, gender) values ('melon', '4444', '이메론', '010-0000-9879', 'student-c634a1dd@example.com', '001011', '4011111', '12345', '서울 서초구', '양재동', '111-11', '남자');
insert into member (useid, userpw, name, hp, email, ssn1, ssn2, zipcode, address1, address2, address3, gender) values ('cherry', '5555', '채리', '010-0000-8896', 'student-8b33ff2c@example.com', '001011', '4011111', '12345', '서울 서초구', '양재동', '111-11', '여자');


-- 컬럼명 변경
ALTER TABLE member
RENAME COLUMN useid TO userid;
update member set point = 0;
update member set point = 0 where idx = 5;
update member set point = point + 100;
update member set point = point - 100;
update member set point = point + 100 where idx = 2;
-- update member set point = point + 100 where userid = 'banana';
-- idx 값 변경 idx가 primary key이기 때문에 큰 값으로 옮긴 뒤 다시 변경
UPDATE member SET idx = 1003 WHERE idx = 3;
UPDATE member SET idx = 1004 WHERE idx = 4;
UPDATE member SET idx = 1005 WHERE idx = 5;
UPDATE member SET idx = 1006 WHERE idx = 6;

UPDATE member SET idx = 2 WHERE idx = 1003;
UPDATE member SET idx = 3 WHERE idx = 1004;
UPDATE member SET idx = 4 WHERE idx = 1005;
UPDATE member SET idx = 5 WHERE idx = 1006;


select userid from member;
select userid, name from member;
select hp, userid, name from member;

select 100;
select 100 + 50;
select 100 + 50 as 덧셈;
select 100 + 50 as '덧셈 연산';
select ''; -- 빈 문자열
select null; -- 데이터가 없음
select 100 + ''; 
select 100 + null; -- null과의 연산은 무조건 null

/*
	산술 연산자: +, -, *, /, mod(나머지 값), div(몫)
    비교 연산자: =, <, >, <=, >=, <>(다르다)
    대입 연산자: =
    논리 연산자: and, or, not, xor
    is: 양쪽에 피연산자가 모두 같으면 true, 아니면 false
    between A and B: A 보다는 크거나 같고, B 보다는 작거나 같으면 true, 아니면 false
    in: 매개변수로 전달된 리스트에 값이 존재하면 true 아니면 false
    like: 패턴으로 문자열을 검색하여 값이 존재하면 true, 아니면 false
*/

select * from member;
-- 포인트가 150이상인 멤버의 아이디, 이름, 포인트를 검색
select userid, name, point
from member
where point >= 150;

-- 포인트가 150 이상이고 200 이하인 멤버의 아이디, 이름, 포인트, 성별
select userid, name, point, gender
from member
where point between 150 and 200; -- where point >= 150 and point <= 200; 동일

-- 로그인
select userid from member
where userid = 'apple' and userpw = '1111'; -- 성공
select userid from member
where userid = 'apple' and userpw = '2222'; -- 실패

-- 이름이 김사과, 반하나, 오렌지인 사람의 모든 정보를 검색
select *from member
where name = '김사과' or name = '반하나' or name = '오렌지';
select * from member
where name in ('김사과', '반하나', '오렌지');

insert into member (userid, userpw, name, hp, email, ssn1, ssn2, zipcode, address1, address2, address3, gender, regdate) values ('berry', '6666', '배애리', '010-0000-7088', 'student-4327a324@example.com', '001011', '4011111', '12345', '서울 서초구', '양재동', '111-11', '여자', null);
-- regdate가 null인 멤버 검색
select * from member
where regdate is null;
UPDATE member SET idx = 7 WHERE idx = 1007;
select * from member;

-- 아이디가 a로 시작하는 멤버의 정보 검색
select * from member
where userid like 'a%'; -- 'a%' a로 시작하는 문자열
-- 아이디가 a로 끝나는 멤버의 정보 검색
select * from member
where userid like '%a'; -- '%a' a로 끝나는 문자열
-- 아이디가 a를 포함하는 멤버의 정보 검색
select * from member
where userid like '%a%'; -- '%a%' a를 포함하는 문자열
-- 이메일이 '.com'으로 끝나는 멤버의 정보 검색
select * from member
where email like '%.com';
-- 이름이 3자인 멤버 검색
select * from member
where name like '___';
-- 이름이 첫 글자가 '김'씨인 멤버 검색
select * from member
where name like '김__';


select * from member
order by idx; -- 오름차순 asc 생략 
select * from member
order by idx desc; -- 내림차순
-- 멤버를 포인트 순으로 정렬
select * from member
order by point desc;
-- 멤버를 포인트 순으로 정렬, 단 포인트가 같으면 가입 최신춘으로 정렬
select * from member
order by point desc, regdate desc;


-- limit: 일부 로우(레코드)를 검색
-- limit 검색할 로우의 개수, limit 시작로우(인덱스) 가져올 로우의 개수
select * from member limit 2;
select * from member limit 2, 3; -- 인덱스 2번부터 3개 가져옴
-- 멤버에서 포인트 순으로 내림차순 정렬하고 포인트가 같다면 가입 순으로 내림차순 한 뒤에 top 3개 검색
select * from member
order by point desc, regdate desc
limit 3;


/*
	group
    select 그룹을 맺을 컬럼 또는 집계함수 from 테이블 group by 그룹을 맺을 컬럼
*/
select gender from member
group by gender; -- 단순 성별 그룹

select gender, count(idx) as 인원수 
from member
group by gender;

select gender, count(idx) as 인원수
from member
group by gender having gender = '여자';
select gender, count(idx) as 인원수
from member
where gender = '여자' group by gender;
-- 성별로 그룹을 맺고 인원수가 3명 이상인 성별을 검색
select gender, count(idx) as 인원수
from member
group by gender having 인원수 >= 3;
-- 멤버 중 포인트가 50 이상인 멤버중에서 성별로 그룹을 나눈 뒤
-- 각 그룹의 포인트 평균을 구하고 평균의 포인트가 100이상인 성별을 출력
-- 단 성별이 남, 여 모두 출력된다면 포인트가 높은 성별 우선
select gender, avg(point) as 포인트평균
from member
where point >= 50
group by gender having 포인트평균 >= 100
order by 포인트평균 desc;

select * from member;









