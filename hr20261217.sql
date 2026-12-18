-- 집계 함수 : AGGREGATE 함수
--- 모든 집계함수는 NULL 은 계산에 제외한다
COUNT() 
MIN()
MAX()
SUM()
AVG()

-- 직원 인원수, 직원월급합, 평균월급, 최대월급, 최소월급
SELECT  COUNT(EMPLOYEE_ID)    직원인원수, 
        SUM(SALARY)           직원월급합, 
        AVG(SALARY)           평균월급, 
        MAX(SALARY)           최대월급, 
        MIN(SALARY)           최소월급
 FROM   EMPLOYEES
 ; -- 109	691416	6461.831775700934579439252336448598130841	24000	2100
 
-- 직원수
SELECT  COUNT(*), COUNT(EMPLOYEE_ID), COUNT(SALARY)
 FROM   EMPLOYEES;  -- 109, 109, 107
 
-- 월급평균
SELECT  691416 / 109,  691416 / 107
 FROM   DUAL;  -- 6343.266055045871559633027522935779816514 6461.831775700934579439252336448598130841
 
 
 -- 부서수
 SELECT  COUNT(*), COUNT(DEPARTMENT_ID), COUNT(DISTINCT DEPARTMENT_ID)
  FROM   EMPLOYEES;        -- 109  106  11
 
 SELECT  COUNT(DEPARTMENT_ID)
  FROM   DEPARTMENTS;      -- 27

-- 분산 VARIANCE(), 표준편차 STDDEV()
SELECT VARIANCE(salary), STDDEV(salary), AVG(SALARY)
       FROM employees;
       
-- 부서별 월급 합       
SELECT   SUM(SALARY)  부서별월급합       
 FROM    EMPLOYEES
 WHERE   DEPARTMENT_ID = 60;
 
 
 -- 일반칾럼, 집계함수는 같이 사용할 없다 , GROUP BY 함계 사용하지 않으면
 -- ORA-00937: 단일 그룹의 그룹 함수가 아닙니다
SELECT   DEPARTMENT_ID     부서번호,
         SUM(SALARY)      부서별월급합       
 FROM    EMPLOYEES
 --WHERE   DEPARTMENT_ID = 60;
;       

-- 부서 50, 60, 80번 부서가 아닌 부서의 인원수, 월급합, 월급평균
SELECT    COUNT(EMPLOYEE_ID)                     부서의인원수, 
          SUM(SALARY)                            월급합, 
          TO_CHAR( AVG(SALARY), '999,990.000')   월급평균
 FROM     EMPLOYEES 
 WHERE    DEPARTMENT_ID  NOT  IN (50, 60, 80);

-- 부서별 인원수, 월급합
SELECT    DEPARTMENT_ID        부서번호,
          COUNT(EMPLOYEE_ID)   부서별인원수, 
          SUM(SALARY)          월급합
 FROM     EMPLOYEES  ;
 ------ ORA-00937: 단일 그룹의 그룹 함수가 아닙니다
 
 ---- -- 부서별 인원수, 월급합   ~별  GROUP BY 
 SELECT   DEPARTMENT_ID        부서번호,
          COUNT(EMPLOYEE_ID)   부서별인원수, 
          SUM(SALARY)          월급합
 FROM     EMPLOYEES  
 -- WHERE          -- 조건 : 출력
 GROUP BY  DEPARTMENT_ID   -- 제거,  COUNT(EMPLOYEE_ID), SUM(SALARY) 
--  HAVING        -- 조건 : 통게조건
 ORDER BY   DEPARTMENT_ID  ASC  
;


-----------------------------------------------
SQL 문 실행 순서
1. FROM
2. WHERE
3. GROUP BY
4. SELECT
5. ORDER BY

 SELECT     DEPARTMENT_ID        부서번호,
            COUNT(EMPLOYEE_ID)   부서별인원수, 
            SUM(SALARY)          월급합
 FROM       EMPLOYEES  
 WHERE      DEPARTMENT_ID >= 50         -- 작동
 -- WHERE      부서번호 >= 50           -- 에러
 GROUP BY   DEPARTMENT_ID   -- 제거,  COUNT(EMPLOYEE_ID), SUM(SALARY) 
 -- ORDER BY  DEPARTMENT_ID  ASC  
  ORDER BY  부서번호  ASC  
 -- ORDER BY  1  ASC  
;
 

-- 부서별 인원수가 5명이상인 부서번호
SELECT      DEPARTMENT_ID        부서번호, 
            COUNT(EMPLOYEE_ID)   부서별인원수
 FROM       EMPLOYEES 
 -- WHERE    COUNT(EMPLOYEE_ID) >= 5    -- 에러 ORA-00934: 그룹 함수는 허가되지 않습니다
 GROUP BY   DEPARTMENT_ID
  HAVING     COUNT(EMPLOYEE_ID) >= 5  -- 집게함수로 조건
 ;

-- 부서별 월급총계가 20000 이상인 부서번호
SELECT        DEPARTMENT_ID        부서번호, 
              SUM(SALARY)          부서별월급총계
 FROM         EMPLOYEES
 -- WHERE        
 GROUP  BY    DEPARTMENT_ID
  HAVING      SUM(SALARY) >= 20000   
 ORDER BY   DEPARTMENT_ID
 ;

-- JOB_ID 별 인원수 
SELECT        JOB_ID, 
              COUNT(EMPLOYEE_ID)  인원수 
 FROM         EMPLOYEES 
 GROUP BY     JOB_ID
 ORDER BY     JOB_ID 
;

 -- 전체인원수의 합을 마지막 추가로 출력
SELECT        JOB_ID, 
              COUNT(EMPLOYEE_ID)  인원수 
 FROM         EMPLOYEES 
 GROUP BY     ROLLUP(JOB_ID)
 ORDER BY     JOB_ID 
; 


SELECT        JOB_ID, 
              COUNT(EMPLOYEE_ID)  인원수 
 FROM         EMPLOYEES 
 GROUP BY     CUBE(JOB_ID)
 ORDER BY     JOB_ID 
; 


-- 부서별 모우고 같은부서는 직업별 인원수, 월급평균
SELECT      DEPARTMENT_ID, 
            JOB_ID, 
            COUNT(EMPLOYEE_ID), 
            ROUND(AVG(SALARY), 3),
            TO_CHAR(AVG(SALARY), '999,990.000')
 FROM       EMPLOYEES 
 GROUP BY   DEPARTMENT_ID, JOB_ID;
 
 
SELECT      DEPARTMENT_ID, 
            JOB_ID, 
            COUNT(EMPLOYEE_ID), 
            ROUND(AVG(SALARY), 3),
            TO_CHAR(AVG(SALARY), '999,990.000')
 FROM       EMPLOYEES 
 GROUP BY   ROLLUP(DEPARTMENT_ID, JOB_ID)
 ORDER BY   DEPARTMENT_ID, JOB_ID; 

SELECT      DEPARTMENT_ID, 
            JOB_ID, 
            COUNT(EMPLOYEE_ID), 
            ROUND(AVG(SALARY), 3),
            TO_CHAR(AVG(SALARY), '999,990.000')
 FROM       EMPLOYEES 
 GROUP BY   CUBE(DEPARTMENT_ID, JOB_ID);
 ORDER BY   DEPARTMENT_ID, JOB_ID; 
       
--------------------------
결합연산자 - 줄단위 결합
 조건 -  두테이블의 결합될 칸의 수와 칸 들의 타입이 동일해야한다
1. UNION      중복 제거   
2. UNION ALL  중복 포함
3. INTERSECT  교집합 : 공통부분
4. MINUS      차집합 : A - B 

SELECT  * FROM  EMPLOYEES WHERE  DEPARTMENT_ID = 80;  -- 34
SELECT  * FROM  EMPLOYEES WHERE  DEPARTMENT_ID = 50;  -- 45


SELECT  * FROM  EMPLOYEES WHERE  DEPARTMENT_ID = 80
UNION
SELECT  * FROM  EMPLOYEES WHERE  DEPARTMENT_ID = 50;  -- 79

-- 주의 : 칼럼수가 같고 칼럼끼리 TYPE 같은면 가능하다
SELECT  EMPLOYEE_ID,    FIRST_NAME       FROM  EMPLOYEES
UNION
SELECT  DEPARTMENT_ID,  DEPARTMENT_NAME  FROM  DEPARTMENTS;



-------------------------------------------------------------------------
SUBQUERY : QUERY 문안에 QUERY 가 들어간다 : (서브쿼리)
 -- () 안에는  ORDER BY 는 사용불가
 -- 두번물어봐야 할 때


-- IT 부서의 직원정보를 출력하시오
1. IT부서의 부서번호  : 60
SELECT   DEPARTMENT_ID
 FROM    DEPARTMENTS
 WHERE   DEPARTMENT_NAME = 'IT';  -- 60
 
 2. 직원명단
 SELECT   EMPLOYEE_ID                     직원번호, 
          FIRST_NAME || ' ' || LAST_NAME   직원이름, 
          DEPARTMENT_ID                   부서번호
  FROM    EMPLOYEES
  WHERE   DEPARTMENT_ID  =  60;
  
  1+2)
  SELECT   EMPLOYEE_ID                     직원번호, 
          FIRST_NAME || ' ' || LAST_NAME   직원이름, 
          DEPARTMENT_ID                   부서번호
   FROM    EMPLOYEES
   WHERE   DEPARTMENT_ID  =  (
      SELECT   DEPARTMENT_ID
         FROM    DEPARTMENTS
         WHERE   DEPARTMENT_NAME = 'IT'          
   );


-- 평균월급보다 많은 월급을 받는 사람의 명단

1. 평균월급
   SELECT  AVG(SALARY) FROM EMPLOYEES; 
   -- 6461.831775700934579439252336448598130841

2. 
SELECT     EMPLOYEE_ID                        직원번호, 
           FIRST_NAME || ' ' || LAST_NAME     이름, 
           PHONE_NUMBER                       전화, 
           SALARY                             월급
 FROM      EMPLOYEES   
 WHERE     SALARY  >= 6461.831775700934579439252336448598130841
 ;

1 + 2

SELECT     EMPLOYEE_ID                        직원번호, 
           FIRST_NAME || ' ' || LAST_NAME     이름, 
           PHONE_NUMBER                       전화, 
           SALARY                             월급
 FROM      EMPLOYEES   
 WHERE     SALARY  >= (
     SELECT  AVG(SALARY) FROM EMPLOYEES
 )
 ;
 
 우리회사의 최고월급을 받는 사람과 최저월급을 받는 사람의 명단
 1. 최고월급
  SELECT  MAX(SALARY)  FROM  EMPLOYEES;  -- 24000
 
 2. 최저월급
  SELECT  MIN(SALARY)  FROM  EMPLOYEES;  -- 2100
 
 3. 명단
  SELECT   EMPLOYEE_ID                        직원번호,
           FIRST_NAME || ' ' || LAST_NAME     이름, 
           PHONE_NUMBER                       전화, 
           SALARY                             월급
   FROM   EMPLOYEES
 --  WHERE  SALARY = 24000
 --   OR    SALARY = 2100
   WHERE  SALARY IN( 24000, 2100 )
    ;

1 + 2 + 3
SELECT   EMPLOYEE_ID                        직원번호,
           FIRST_NAME || ' ' || LAST_NAME     이름, 
           PHONE_NUMBER                       전화, 
           SALARY                             월급
   FROM   EMPLOYEES
   WHERE  SALARY = (  SELECT  MAX(SALARY)  FROM  EMPLOYEES )
    OR    SALARY = (  SELECT  MIN(SALARY)  FROM  EMPLOYEES )
    ;

SELECT   EMPLOYEE_ID                        직원번호,
           FIRST_NAME || ' ' || LAST_NAME     이름, 
           PHONE_NUMBER                       전화, 
           SALARY                             월급
   FROM   EMPLOYEES
   WHERE  SALARY IN ( 
       ( SELECT  MAX(SALARY)  FROM  EMPLOYEES ),
       ( SELECT  MIN(SALARY)  FROM  EMPLOYEES )
   )
    ;



