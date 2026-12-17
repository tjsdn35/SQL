-- 집계 함수 : AGGREGATE 함수
-- 직원의 월급합
-- COUNT()
-- MIN()
-- MAX()
-- SUM()
-- AVG()

-- 직원 인원수, 직원월급합, 평균월급, 최대월급, 최소월급
SELECT COUNT(EMPLOYEE_ID)    "직원 인원수",
       SUM(SALARY)           직원월급합,
       AVG(SALARY)           평균월급,
       MAX(SALARY)           최대월급,
       MIN(SALARY)           최소월급
  FROM EMPLOYEES;

--


-- 월급평균
SELECT  691416
FROM

-- 부사수
SELECT COUNT(DEPARTMENT_ID), COUNT(DISTINCT, DEPARTMENT_ID) 
FROM EMPLOYEES;



-- 부서 50, 60, 80번 부서가 아닌 부서의 인원수, 월급합, 월급평균
SELECT  COUNT(EMPLOYEE_ID)   부서의인원수, 
        SUM(SALARY)          월급합, 
        TO_CHAR( AVG(SALARY), '999,999.000' )          월급평균
FROM    EMPLOYEES
WHERE   DEPARTMENT_ID NOT IN ( 50, 60, 80 );

-- 부서별 인원수, 월급합
SELECT  DEPARTMENT_ID        부서번호,
        COUNT(EMPLOYEE_ID)   부서의인원수, 
        SUM(SALARY)          월급합 
FROM    EMPLOYEES;

-- ORA-00937: 단일 그룹의 그룹 함수가 아닙니다
SELECT  DEPARTMENT_ID        부서번호,
        COUNT(EMPLOYEE_ID)   부서의인원수, 
        SUM(SALARY)          월급합 
FROM    EMPLOYEES
-- WHERE    -- 조건 : 출력
GROUP BY DEPARTMENT_ID  -- 제거, COUNT(EMPLOYEE_ID), SUM(SALARY)
-- HAVING   -- 조건 : 통계조건
ORDER BY DEPARTMENT_ID ASC;

-----------------------------------------
SQL 문 실행 순서
1.FROM
2.WHERE
3.GROUP BY
4.SELECT
5.ORDER BY

SELECT   DEPARTMENT_ID        부서번호,
         COUNT(EMPLOYEE_ID)   부서의인원수, 
         SUM(SALARY)          월급합 
FROM     EMPLOYEES
WHERE   DEPARTMENT_ID >=50    -- 작동
-- WHERE    부서번호 >=50     -- 에러
GROUP BY DEPARTMENT_ID  -- 제거, COUNT(EMPLOYEE_ID), SUM(SALARY)
-- ORDER BY DEPARTMENT_ID ASC;
 ORDER BY 부서번호 ASC;
-- ORDER BY 1 ASC;

-- 부서별 인원수가 5명이상인 부서번호
SELECT   DEPARTMENT_ID        부서번호,
         COUNT(EMPLOYEE_ID)   부서의인원수
FROM     EMPLOYEES
-- WHERE    COUNT(EMPLOYEE_ID) >= 5 -- 에러 ORA-00934: 그룹 함수는 허가되지 않습니다
GROUP BY DEPARTMENT_ID
HAVING COUNT(EMPLOYEE_ID) >= 5;     -- 집게함수로 조건

-- 부서별 월급총계가 20000 이상인 부서번호
SELECT    DEPARTMENT_ID        부서번호,
          SUM(SALARY)          부서별월급총계 
FROM      EMPLOYEES
-- WHERE     
GROUP BY  DEPARTMENT_ID
HAVING    SUM(SALARY) >= 20000
ORDER BY  DEPARTMENT_ID ;

-- JOB_ID 별 인원수 
SELECT    JOB_ID,
          COUNT(EMPLOYEE_ID)      인원수 
FROM      EMPLOYEES    
GROUP BY  JOB_ID
ORDER BY  JOB_ID ;

-- 전체인원수의 합을 마지막 추가로 출력
SELECT    JOB_ID,
          COUNT(EMPLOYEE_ID)      인원수 
FROM      EMPLOYEES    
GROUP BY  ROLLUP(JOB_ID)
ORDER BY  JOB_ID ;

--

SELECT    JOB_ID,
          COUNT(EMPLOYEE_ID)      인원수 
FROM      EMPLOYEES    
GROUP BY  CUBE(JOB_ID)
ORDER BY  JOB_ID ;

-- 부서별 모우고 같은부서는 직업별 인원수, 월급평균
SELECT  DEPARTMENT_ID, 
        JOB_ID,
        COUNT(EMPLOYEE_ID),
        ROUND(AVG(SALARY), 3),
        TO_CHAR(AVG(SALARY), '999,999.000')
FROM    EMPLOYEES
GROUP BY DEPARTMENT_ID, JOB_ID
ORDER BY DEPARTMENT_ID, JOB_ID;

--------  ROLLUP, CUBE       --------------------
-- ROLLUP
SELECT  DEPARTMENT_ID, 
        JOB_ID,
        COUNT(EMPLOYEE_ID),
        ROUND(AVG(SALARY), 3),
        TO_CHAR(AVG(SALARY), '999,999.000')
FROM    EMPLOYEES
GROUP BY ROLLUP(DEPARTMENT_ID, JOB_ID)
ORDER BY DEPARTMENT_ID, JOB_ID;

---------------
-- CUBE
SELECT  DEPARTMENT_ID, 
        JOB_ID,
        COUNT(EMPLOYEE_ID),
        ROUND(AVG(SALARY), 3),
        TO_CHAR(AVG(SALARY), '999,999.000')
FROM    EMPLOYEES
GROUP BY CUBE(DEPARTMENT_ID, JOB_ID)
ORDER BY DEPARTMENT_ID, JOB_ID;

-------------------------------------------------
결합연산자 - 줄단위 결합
 조건
 1.UNION     중복 제거
 2.UNION ALL 중복 포함
 3.INTERSECT 교집합 : 공통부분
 4.MINUS     차집합 : A - B

SELECT * FROM EMPLOYEES WHERE DEPARTMENT_ID = 80; -- 34
SELECT * FROM EMPLOYEES WHERE DEPARTMENT_ID = 50; -- 45


SELECT * FROM EMPLOYEES WHERE DEPARTMENT_ID = 80
UNION
SELECT * FROM EMPLOYEES WHERE DEPARTMENT_ID = 50; -- 79

--주의
SELECT EMPLOYEE_ID,  FIRST_NAME        FROM EMPLOYEES
UNION
SELECT DEPARTMENT_ID, DEPARTMENT_NAME   FROM DEPARTMENTS;


































