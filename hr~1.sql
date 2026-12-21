--  부서명, 직원명단
 SELECT  D.DEPARTMENT_NAME                   부서명,
            E.FIRST_NAME || ' ' || E.LAST_NAME  직원명단
    FROM    DEPARTMENTS D  JOIN EMPLOYEES E 
        ON D.DEPARTMENT_ID = E.DEPARTMENT_ID
    ORDER BY D.DEPARTMENT_ID
;

가상테이블 - SQL문(SELECT)으로 만든 가상테이블을 실제
1. inline view

SELECT * FROM (
    SELECT  D.DEPARTMENT_NAME                   부서명,
            E.FIRST_NAME || ' ' || E.LAST_NAME  직원명단
    FROM    DEPARTMENTS D   FULL JOIN EMPLOYEES E 
        ON D.DEPARTMENT_ID = E.DEPARTMENT_ID
    ORDER BY D.DEPARTMENT_ID
)T
WHERE 부서명 IS NULL
;

2. view -- 영구적으로 보관 : 저장한다
CREATE VIEW VEW_DEPT_EMP (부서명, 직원명단)
AS
  SELECT    D.DEPARTMENT_NAME                   ,
            E.FIRST_NAME || ' ' || E.LAST_NAME 
    FROM    DEPARTMENTS D  JOIN EMPLOYEES E 
    ON      D.DEPARTMENT_ID = E.DEPARTMENT_ID
;

SELECT * FROM VEW_DEPT_EMP
WHERE 부서명 = 'IT';

3. with
WITH A (부서명, 직원명단)
AS
  (
    SELECT  D.DEPARTMENT_NAME                  ,
            E.FIRST_NAME || ' ' || E.LAST_NAME 
    FROM    DEPARTMENTS D  JOIN EMPLOYEES E 
     ON     D.DEPARTMENT_ID = E.DEPARTMENT_ID
  )

SELECT * FROM A;

----------------------------------------------------
비등가 조인 : NON EQUI JOIN - 조건이 = 이 아닌 조인문 
직원연봉등급
월급            등급
20000 초과   :  S
15000~20000  :  A
10001~15000  :  B
 5001~10000  :  C
 3001~ 5000  :  D
    0~ 3000  :  F

직원번호  직원명  월급  등급
SELECT   E.EMPLOYEE_ID                       직원번호,  
         E.FIRST_NAME || ' ' || E.LAST_NAME  직원명,  
         E.SALARY                            월급,  
         CASE  
           WHEN SALARY > 20000                 THEN 'S'
           WHEN SALARY BETWEEN 15000 AND 20000 THEN 'A'
           WHEN SALARY BETWEEN 10001 AND 15000 THEN 'B'
           WHEN SALARY BETWEEN  5001 AND 10000 THEN 'C'
           WHEN SALARY BETWEEN  3001 AND  5000 THEN 'D'
           ELSE                                     'E'
         END  "등급"
FROM    EMPLOYEES E
;

------------------------------------------------------
CREATE TABLE SALGRADE 
(
    GRADE VARCHAR2(1) PRIMARY KEY,
    LOSAL NUMBER(11),
    HISAL NUMBER(11)
);

INSERT INTO SALGRADE (GRADE, LOSAL, HISAL) VALUES ('S', 20001, 99999999999);
INSERT INTO SALGRADE (GRADE, LOSAL, HISAL) VALUES ('A', 15001, 20000);
INSERT INTO SALGRADE (GRADE, LOSAL, HISAL) VALUES ('B', 10001, 15000);
INSERT INTO SALGRADE (GRADE, LOSAL, HISAL) VALUES ('C',  5001, 10000);
INSERT INTO SALGRADE (GRADE, LOSAL, HISAL) VALUES ('D',  3001,  5000);
INSERT INTO SALGRADE (GRADE, LOSAL, HISAL) VALUES ('E',     0,  3000);

COMMIT;

직원번호, 직원명, 월급, 등급
SELECT     E.EMPLOYEE_ID                       직원번호,
           E.FIRST_NAME || ' ' || E.LAST_NAME  직원명,
           E.SALARY                            월급,
           SG.GRADE                             등급
  FROM     EMPLOYEES E, SALGRADE  SG 
  WHERE    E.SALARY BETWEEN SG.LOSAL AND SG.HISAL
  ORDER BY E.EMPLOYEE_ID
  ;

--------------------------------------------------------
-- 계층형 쿼리 : hirerachy
LEVEL  : 계층형 퀄리의 레벨을 구하는 예약어
직원번호, 직원명, 레벨, 부서명
SELECT   E.EMPLOYEE_ID                                                   직원번호, 
         LPAD(' ', 3*(LEVEL-1)) || E.FIRST_NAME || ' ' || E.LAST_NAME    직원명, 
         LEVEL                                                           레벨, 
         D.DEPARTMENT_NAME                                               부서명
FROM     EMPLOYEES E, DEPARTMENTS D
WHERE    E.DEPARTMENT_ID = D.DEPARTMENT_ID 
-- START  WITH  E.MANAGER_ID    IS  NULL   -- 출발점
 START  WITH  E.MANAGER_ID      = 101    -- 출발점
 CONNECT BY PRIOR E.EMPLOYEE_ID = E.MANAGER_ID
;

----------------------------------------------------------
분석함수와 WINDOW 함수
1. ROW_NUMBER() : 줄번호
2. RANK()       : 석차
3. DENSE_RANK() : 석차
4. NTILE()      : 그룹으로 분리
5. LIST_AGG()   : 여러줄을 한줄짜리 문자열로 변경
;
자료를 10개만 출력 - 페이징기법 : DATABASE 에서 10개만 조회
전체
 SELECT    EMPLOYEE_ID, FIRST_NAME, LAST_NAME, SALARY
 FROM      EMPLOYEES E
 ORDER BY  SALARY DESC NULLS LAST
 ;

1) OLD 문법 ROWNUM -- 의사칼럼
SELECT    ROWNUM EMPLOYEE_ID, FIRST_NAME, LAST_NAME, SALARY
FROM      EMPLOYEES E 
WHERE     ROWNUM BETWEEN 1 AND 10
ORDER BY  SALARY DESC NULLS LAST 
; 
-- ORDER BY  SALARY DESC NULLS LAST - 정렬하거나 할때 
--                      순서문제로 사용불편 : 비추


2) ANSI 문법 : ROW_NUMBER()함수
SELECT *
FROM
 (
   SELECT ROW_NUMBER() OVER (ORDER BY SALARY NULLS LAST) AS RN,
   EMPLOYEE_ID, FIRST_NAME, LAST_NAME, SALARY
   FROM      EMPLOYEES
 ) T
WHERE T.RN BETWEEN 1 AND 10;

MYSQL 페이징
 SELECT * FROM TABLE1 LIMIT 0, 10; -- 1~10까지 조회한다 ROW_NUMBER() 속도가 빠르다(자료가 많지 않을때)


3) ORACLE 12C 부터가능한 OFFSET
 SELECT   * 
 FROM     EMPLOYEES
 ORDER BY SALARY  DESC  NULLS  LAST 
 OFFSET   0 ROWS FETCH NEXT  20 ROWS ONLY; -- 0 부터
 -- 11 ~ 20

-------------------------------------------------
RANK()
월급순으로 석차
사번, 이름, 월급, 석차
SELECT EMPLOYEE_ID, FIRST_NAME, LAST_NAME, SALARY,
       RANK() OVER (ORDER BY SALARY DESC NULLS LAST) 석차
 FROM EMPLOYEES; -- 1 2 3 4 5



-------------------------------------------------
LISTAGG() 여러줄을 한줄짜리 문자열로 변경

SELECT DEPARTMENT_ID                        FROM EMPLOYEES;

SELECT DISTINCT DEPARTMENT_ID               FROM EMPLOYEES;

SELECT LISTAGG(DISTINCT DEPARTMENT_ID, ',') FROM EMPLOYEES;

SELECT LISTAGG(DISTINCT DEPARTMENT_ID, ',') WITHIN GROUP(ORDER BY DEPARTMENT_ID DESC)
FROM EMPLOYEES;

----------------------------------------------------------
-- DDL : DATA DEFINITION LANGUAGE
----------------------------------------------------------
계정(ACCOUNT)생성 - 관리자 권한으로 가능 : sys. system/Oracle1234
sky
1234





























