-- 부서명, 직원명단
SELECT    D.DEPARTMENT_NAME                     부서명, 
          E.FIRST_NAME || ' ' ||  E.LAST_NAME   직원명단
 FROM     DEPARTMENTS   D  JOIN EMPLOYEES  E 
  ON  D.DEPARTMENT_ID = E.DEPARTMENT_ID
 ;


가상테이블 - SQL문(SELECT) 으로 만든 가상테이블을 실제 테이블인것 처럼 상ㅅㅇ
1. inline view

SELECT  * FROM (
  SELECT     D.DEPARTMENT_NAME                     부서명, 
             E.FIRST_NAME || ' ' ||  E.LAST_NAME   직원명단
   FROM      DEPARTMENTS   D  FULL JOIN EMPLOYEES  E 
       ON  D.DEPARTMENT_ID = E.DEPARTMENT_ID
   ORDER BY  D.DEPARTMENT_ID   
) T
WHERE  부서명  IS  NULL
;

2. view -- 영구적으로 보관 : 저장한다
CREATE  VIEW  VEW_DEPT_EMP (부서명,  직원명단)
AS
  SELECT    D.DEPARTMENT_NAME                     , 
            E.FIRST_NAME || ' ' ||  E.LAST_NAME  
  FROM      DEPARTMENTS   D  JOIN EMPLOYEES  E 
   ON       D.DEPARTMENT_ID = E.DEPARTMENT_ID
;

SELECT * FROM  VEW_DEPT_EMP
 WHERE   부서명 = 'IT';
 

3. with 문
WITH  A  (부서명,  직원명단)
 AS
   (
     SELECT    D.DEPARTMENT_NAME   , 
               E.FIRST_NAME || ' ' ||  E.LAST_NAME  
     FROM      DEPARTMENTS   D  JOIN EMPLOYEES  E 
      ON       D.DEPARTMENT_ID = E.DEPARTMENT_ID
    )  
 SELECT * FROM A; 

--------------------------------------------------------------------------
비등가 조인 : NON EQUI JOIN - 조건이 = 이 아닌 조인문
직원연봉등급
월급             등급
20000 초과       S
15001~20000  :   A
10001~15000  :   B
 5001~10000  :   C
 3001~ 5000  :   D
    0~ 3000  :   E
    
직원번호  직원명  월급  등급
SELECT      E.EMPLOYEE_ID                        직원번호
          , E.FIRST_NAME || ' ' || E.LAST_NAME   직원명
          , E.SALARY                             월급
          , CASE
              WHEN   SALARY > 20000                     THEN   'S'
              WHEN   SALARY  BETWEEN 15001  AND  20000  THEN   'A'
              WHEN   SALARY  BETWEEN 10001  AND  15000  THEN   'B'
              WHEN   SALARY  BETWEEN  5001  AND  10000  THEN   'C'
              WHEN   SALARY  BETWEEN  3001  AND   5000  THEN   'D'
              ELSE                                             'E'   
            END   "등급"
 FROM       EMPLOYEES   E
 ;
 
-------------------------------
-- TABLE  생성
CREATE   TABLE   SALGRADE 
(
      GRADE   VARCHAR2(1)   PRIMARY  KEY
    , LOSAL   NUMBER(11) 
    , HISAL   NUMBER(11)
);

INSERT INTO  SALGRADE (GRADE, LOSAL, HISAL) VALUES ('S', 20001, 99999999999 );
INSERT INTO  SALGRADE (GRADE, LOSAL, HISAL) VALUES ('A', 15001, 20000);
INSERT INTO  SALGRADE (GRADE, LOSAL, HISAL) VALUES ('B', 10001, 15000);
INSERT INTO  SALGRADE (GRADE, LOSAL, HISAL) VALUES ('C',  5001, 10000);
INSERT INTO  SALGRADE (GRADE, LOSAL, HISAL) VALUES ('D',  3001,  5000);
INSERT INTO  SALGRADE (GRADE, LOSAL, HISAL) VALUES ('E',     0,  3000);
COMMIT;

직원번호  직원명  월급  등급
SELECT      E.EMPLOYEE_ID                        직원번호
            , E.FIRST_NAME || ' ' || E.LAST_NAME   직원명
            , E.SALARY                             월급
            , SG.GRADE                             등급
 FROM       EMPLOYEES   E,  SALGRADE  SG
 WHERE      E.SALARY   BETWEEN   SG.LOSAL  AND  SG.HISAL
 ORDER BY   E.EMPLOYEE_ID
 ;
---------------------------------------------------------------------
-- 계층형 쿼리 : hirerachy 
LEVEL  : 게층형 쿼리의 레벨을 구하는 예약어
직원번호,  직원명, 레벨, 부서명
SELECT     E.EMPLOYEE_ID                                                    직원번호,  
           LPAD(' ', 3*(LEVEL-1)) || E.FIRST_NAME || ' ' || E.LAST_NAME     직원명,  
           LEVEL                                                            레벨, 
           D.DEPARTMENT_NAME                                                부서명
 FROM      EMPLOYEES   E,   DEPARTMENTS  D
 WHERE     E.DEPARTMENT_ID  =  D.DEPARTMENT_ID
--  START     WITH     E.MANAGER_ID  IS NULL        -- 출발점
    START     WITH     E.MANAGER_ID  = 101        -- 출발점
  CONNECT BY  PRIOR  E.EMPLOYEE_ID  =  E.MANAGER_ID
  ;
  
 ----------------------------------------------------------
 분석함수와 WINDOW 함수
 1. ROW_NUMBER()  : 줄번호
 2. RANK()        : 석차
 3. DENSE_RANK()  : 석차
 4. NTILE()       : 그룹으로 분히
 5. LIST_ARR()
 ;
 자료를 10개만 출력 - 페이징기법 : DATABASE 에서 10개만 조회
전채
 SELECT      EMPLOYEE_ID, FIRST_NAME, LAST_NAME, SALARY
  FROM       EMPLOYEES E
  ORDER BY   SALARY  DESC  NULLS LAST
  ;

1) OLD 문법  ROWNUM -- 의사칼럼
SELECT      ROWNUM, EMPLOYEE_ID, FIRST_NAME, LAST_NAME, SALARY
 FROM       EMPLOYEES  E
 WHERE      ROWNUM  BETWEEN  1 AND 10
 ORDER BY   SALARY  DESC  NULLS LAST
  ;
정렬하거나 할때 순서문제로 사용불편 : - 비추

2) ANSI  문법 : ROW_NUMBER() 함수

 SELECT *
  FROM
   (
       SELECT ROW_NUMBER()  OVER ( ORDER BY SALARY DESC NULLS LAST ) AS RN,
              EMPLOYEE_ID, FIRST_NAME, LAST_NAME, SALARY
         FROM EMPLOYEES      
   )  T
   WHERE  T.RN  BETWEEN  1  AND  10;
 
  MYSQL 페이징 
    SELECT * FROM TABLE1  LIMIT 0, 10; -- 1~10 까지 조회한다 ROW_NUMBER() 속도가 빠른다(자료가 많지 않을때)
     
 3) ORACLE 12C 부터가능한 OFFSET
    SELECT      *
     FROM       EMPLOYEES
     ORDER BY   SALARY  DESC   NULLS  LAST
     OFFSET     10 ROWS FETCH  NEXT 10 ROWS ONLY;  -- 0 부터
     -- 11 ~ 20
     -- 
 
 -------------------------------------
 RANK()  
 월급순으로 석차
 사번, 이름, 월급, 석차
 SELECT  EMPLOYEE_ID,   FIRST_NAME, LAST_NAME, SALARY,
         RANK()  OVER (ORDER BY SALARY DESC NULLS LAST)  석차
  FROM   EMPLOYEES;       -- 1 2 2 4  5

 SELECT  EMPLOYEE_ID,   FIRST_NAME, LAST_NAME, SALARY,
         DENSE_RANK()   OVER (ORDER BY SALARY DESC NULLS LAST)  석차
  FROM   EMPLOYEES;       -- 1 2 2 3 4
  
 석차 1 ~ 10 등까지 출력
 
 SELECT * FROM (
     SELECT  EMPLOYEE_ID,   FIRST_NAME, LAST_NAME, SALARY,
             RANK()  OVER (ORDER BY SALARY DESC NULLS LAST)  석차
      FROM   EMPLOYEES
  ) T  
  WHERE  T.석차 BETWEEN 1 AND 10
  ;   
 
 -------------------------------------------
 LISTAGG() 여러줄을 한줄짜리 문자열로 변경
 
  SELECT  DEPARTMENT_ID                          FROM  EMPLOYEES;
  
  SELECT  DISTINCT DEPARTMENT_ID                 FROM  EMPLOYEES;
 
  SELECT  LISTAGG(DISTINCT DEPARTMENT_ID, ',')   FROM  EMPLOYEES;
  
  SELECT  LISTAGG(DISTINCT DEPARTMENT_ID, ',')  WITHIN GROUP(ORDER BY DEPARTMENT_ID DESC)   
   FROM  EMPLOYEES;

--------------------------------------------------------------------------
-- DDL  : DATA DEFINITION LANGUAGE
--------------------------------------------------------------------------
계정(ACCOUNT)생성 - 관리자 권한으로 가능 : sys <- sys / as sysdba 
                                           system/Oracle1234
sky 
1234


PS C:\> docker exec -it oracle21c bash
bash-4.4$ sqlplus /nolog

SQL*Plus: Release 21.0.0.0.0 - Production on Mon Dec 21 12:40:45 2026
Version 21.3.0.0.0

Copyright (c) 1982, 2021, Oracle.  All rights reserved.

SQL> conn / as sysdba
Connected.
SQL>

--- ORACLE 12C 부터 추가되는 명령 c##계정명으로 변경 -> 계정명
SQL> ALTER  SESSION SET "_ORACLE_SCRIPT"=true;
Session altered.

SQL> CREATE USER SKY IDENTIFIED BY 1234;
User created.

SQL> GRANT  CONNECT, RESOURCE TO SKY;
Grant succeeded.

--- ORACLE 12C 부터 추가되는 명령
SQL> ALTER USER SKY DEFAULT TABLESPACE
  2  USERS QUOTA UNLIMITED ON USERS;
User altered.

SQL> SHOW USER
USER is "SYS"
SQL> CONN SKY/1234
Connected.
SQL> SHOW USER
USER is "SKY"
SQL>

-------------------------------------------
HR 계정의 DATA를 SKY 계정으로 가져온다
SQLPLUS 에서 작업
-- 먼저 HR 로 로그인한다
PS> docker exec -it oracle21c bash
PS C:\Windows\system32> cd \
PS C:\> docker exec -it oracle21c bash
bash-4.4$ sqlplus /nolog

SQL*Plus: Release 21.0.0.0.0 - Production on Mon Dec 21 14:27:21 2026
Version 21.3.0.0.0

Copyright (c) 1982, 2021, Oracle.  All rights reserved.

-- HR 롤 로그인
SQL> conn hr/1234
Connected.

-- HR 계정에서 EMPLYEES 테이블에 대한 SELECT 권한 부여 SKY 계정에게
SQL> GRANT  SELECT  ON  EMPLOYEES  TO SKY;
Grant succeeded.

-- SKY 로 로그인
SQL> CONN  SKY/1234
Connected.
SQL> SHOW USER
USER is "SKY"
-- TABLE 목록 조회
SQL> SELECT * FROM TAB;
no rows selected

SQL> SELECT * FROM HR.EMPLOYEES;
SHOW USER;
USER이(가) "SKY"입니다.

------------------------------------------------------------------
SKY 게정에서 실행

HR TABLE 을 SKY 로 복사한다
HR  의 EMPLOYEES TABLE 을 SKY 계정으로 가져오기

[1]. 테이블 생성
 1. 테이블 복사
   대상 : 테이블 구조, 데이터 (제약조건일부 NOT NULL 만 복사)
   1) 구조, 데이터 복사 다 복사, 제약조건은 일부만 복사
     drop table emp1;
     CREATE TABLE  EMP1
      AS 
          SELECT  *  FROM  HR.EMPLOYEES ;
          
   2) 구조, 데이터 복사 50번 부서, 80번 부서만
      CREATE TABLE  EMP2
      AS 
          SELECT  *  FROM  HR.EMPLOYEES
           WHERE  DEPARTMENT_ID  IN (80, 50);
          
    3)  구조만 복사  , DATA 빼고
      CREATE TABLE  EMP3
       AS 
          SELECT  *  FROM  HR.EMPLOYEES
           WHERE 1 = 0;
          
          
     4) 구조만 복사된 테이블 EMP4 에 데이터 만 추가
        -- 구조만 복사
       CREATE TABLE  EMP4
       AS 
          SELECT  *  FROM  HR.EMPLOYEES
           WHERE 1 = 0;   
       
       -- 데이터를 복사   
       INSERT INTO EMP4
         SELECT * FROM HR.EMPLOYEES;
       COMMIT; 
          
    5) 일부칼럼만 복사해서 새로운 테이블 생성
     CREATE TABLE  EMP5
      AS
        SELECT   EMPLOYEE_ID                      EMPID,
                 FIRST_NAME || ' '|| LAST_NAME    ENAME,
                 SALARY                           SAL,
                 SALARY * NVL(COMMISSION_PCT, 0)  COMM,
                 MANAGER_ID                       MGR,
                 DEPARTMENT_ID                    DEPTID
         FROM    HR.EMPLOYEES;
      
    ---------------------------------------------------------------
    테이블 생성방법
    SQLDEVELOPER 메뉴를 사용해서 생성
      SKY 계정 테이블 -> 오른쪽마우스 -> 새 테이블 -> TABLE1 생성
      EMPID        NUMBER(6, 0)        PRIMARY KEY -- 사번     숫자(6, 0)      기본키
     ,ENAME        VARCHAR2(30 BYTE)   NOT NULL    -- 이름     문자(30 BYTE)   필수입력
     ,TEL          VARCHAR2(20 BYTE)   NULL        -- 전화     문자(20 BYTE) 
     ,EMAIL        VARCHAR2(320 BYTE)              -- 이메일   문자(320)
    
    -----------------------------------------
    SQL SCRIPT 로 테이블 생성
    CREATE TABLE TABLE2 
    (
        EMPID        NUMBER(6, 0)        PRIMARY KEY -- 사번     숫자(6, 0)      기본키
        ,ENAME        VARCHAR2(30 BYTE)   NOT NULL    -- 이름     문자(30 BYTE)   필수입력
        ,TEL          VARCHAR2(20 BYTE)   NULL        -- 전화     문자(20 BYTE) 
        ,EMAIL        VARCHAR2(320 BYTE)              -- 이메일   문자(320)
    ) ;
      
    [2] 테이블 제거 - 영구적으로 구조와 데이터를 삭제한다  
    DROP TABLE EMP1;
   
   ------ 
    HR 롤 계정변경해서 실행
   ------ 
      DROP TABLE EMPLOYEES;
      -- ORA-02449: 외래 키에 의해 참조되는 고유/기본 키가 테이블에 있습니다
      -- 삭제 안됨 : 외래키가 설정되어 있으면 내가 부모일때 삭제불능
      --            자식은 삭제가능   
      -- 부모를 삭제 하려면 모든 자식을 지우면 부모도 지원진다



















