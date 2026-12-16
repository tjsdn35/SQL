
-- 사장님 출력
SELECT  *
 FROM   EMPLOYEES
 WHERE  MANAGER_ID IS NULL
 ;
 
-- King  이라는 사원을 출력
SELECT  *
 FROM   EMPLOYEES
 WHERE  LAST_NAME = 'King'
 ;
 
-- 월급이 5000 이상인 직원정보 
---- 직원번호, 직원이름, 월급, 부서정보
---- 월급많은 순서로
----      EMPLOYEE_ID (칼럼명)      직원번호(별칭, Alias)
SELECT      EMPLOYEE_ID             직원번호, 
            FIRST_NAME              직원이름,
            LAST_NAME               성,
            SALARY                  월급, 
            DEPARTMENT_ID           부서정보 
 FROM       EMPLOYEES  E
 WHERE      SALARY >= 5000
 ORDER BY   SALARY DESC;


-- 전화번호에 100이 포함된 직원
SELECT      E.employee_id                           직원번호, 
            E.first_name || ' '  ||  E.LAST_NAME    이름, 
            E.phone_number                          전화
 FROM       EMPLOYEES  E  
 WHERE      E.phone_number  LIKE  '%010%'  
 -- ORDER BY 
 ;

-- 90 번 부서의 직원번호, 직원이름, 부서번호
SELECT     EMPLOYEE_ID                     직원번호, 
           FIRST_NAME || ' ' || LAST_NAME  직원이름, 
           DEPARTMENT_ID                   부서번호 
 FROM      EMPLOYEES
 WHERE     DEPARTMENT_ID  = 90 
 ;

-- 부서가 없는 직원번호, 직원이름, 월급, 상사번호, 부서번호
SELECT      EMPLOYEE_ID                     직원번호, 
            FIRST_NAME || ' ' || LAST_NAME  직원이름, 
            SALARY                          월급, 
            MANAGER_ID                      상사번호, 
            DEPARTMENT_ID                   부서번호 
  FROM      EMPLOYEES
  WHERE     DEPARTMENT_ID  IS NULL
 ;

 -- 부서번호가 60, 90 부서의 직원정보(번호, 이름, 이메일, 부서번호), 이름순으로
 SELECT     EMPLOYEE_ID                     직원번호, 
            FIRST_NAME || ' ' || LAST_NAME  직원이름, 
            EMAIL                           이메일,             
            DEPARTMENT_ID                   부서번호 
  FROM      EMPLOYEES
  WHERE     DEPARTMENT_ID  = 60
   OR       DEPARTMENT_ID  = 90  
   ORDER BY  FIRST_NAME || ' ' || LAST_NAME  ASC
   -- ORDER BY  직원이름  ASC
   -- ORDER BY  2  ASC
 ;
 
 SELECT     EMPLOYEE_ID                     직원번호, 
            FIRST_NAME || ' ' || LAST_NAME  직원이름, 
            EMAIL                           이메일,             
            DEPARTMENT_ID                   부서번호 
  FROM      EMPLOYEES
  WHERE     DEPARTMENT_ID  IN ( 60, 90 )
  ORDER BY  FIRST_NAME || ' ' || LAST_NAME  ASC
   -- ORDER BY  직원이름  ASC
   -- ORDER BY  2  ASC
 ;

-- 월급이 12000 이상인 직원의 번호, 이름, 이메일, 월급을 
--   월급순(내림차순)으로 출력 같은 월급이면  이름 오름차순
SELECT      EMPLOYEE_ID                     직원번호, 
            FIRST_NAME || ' ' || LAST_NAME  직원이름, 
            EMAIL                           이메일,             
            SALARY                          월급
  FROM      EMPLOYEES
 WHERE      SALARY  >=  12000 
 ORDER BY   SALARY   DESC,  FIRST_NAME || ' ' || LAST_NAME  ASC
 ;

--  월급이 10000~15000 인 직원의 사번, 이름, 월급, 부서번호
  SELECT     EMPLOYEE_ID                     직원번호, 
             FIRST_NAME || ' ' || LAST_NAME  직원이름,             
             SALARY                          월급,
             DEPARTMENT_ID                   이메일             
   FROM      EMPLOYEES
   WHERE     SALARY  BETWEEN  10000 AND 15000
   -- ORDER BY 
 ;
 
  SELECT     EMPLOYEE_ID                     직원번호, 
             FIRST_NAME || ' ' || LAST_NAME  직원이름,             
             SALARY                          월급,
             DEPARTMENT_ID                   이메일             
   FROM      EMPLOYEES
   WHERE     10000 <= SALARY  
    AND               SALARY <=  15000
   -- ORDER BY 
 ;
 
--  직원이름이 GRANT 인 직원을 찾으세요  
--  UPPER(), LOWER(), INITCAP()
 SELECT      EMPLOYEE_ID                     직원번호, 
             FIRST_NAME || ' ' || LAST_NAME  직원이름,             
             SALARY                          월급,
             DEPARTMENT_ID                   부서번호          
  FROM       EMPLOYEES
 WHERE       UPPER(FIRST_NAME) = 'GRANT' 
  OR         UPPER(LAST_NAME)  = 'GRANT'  
 -- ORDER BY 
 ;
 
--  사번, 이름, 월급, 10% 인상한 월급
SELECT      EMPLOYEE_ID                      사번, 
            FIRST_NAME || ' ' || LAST_NAME   이름, 
            SALARY                           월급, 
            SALARY * 1.1                     "10% 인상한 월급"
  FROM      EMPLOYEES
-- WHERE
-- ORDER BY 
 ;
 
 --  사번, 이름, 월급, 보너스, 연봉, 부서
 -- 보너스 :  월급 * 보너스퍼센트  
 -- 데이터가 NULL 일때 처리 명령 : NVL( COMMISSION_PCT,  0 )
 -- NULL 값이 일반값을 계산하면 결과 NULL
 -- 연봉 : 월급 * 12 + 보너스 
SELECT      EMPLOYEE_ID                                      사번
           , FIRST_NAME || ' ' || LAST_NAME                  이름 
           , SALARY                                          월급 
        --   , COMMISSION_PCT                                 보너스퍼센트
           , NVL(COMMISSION_PCT, 0)                           보너스퍼센트
           , NVL(SALARY  * COMMISSION_PCT, 0)                 보너스           
           , SALARY * 12 + NVL(SALARY  * COMMISSION_PCT, 0)   연봉
           , DEPARTMENT_ID                                    부서번호
  FROM      EMPLOYEES
 -- WHERE
 -- ORDER BY 
 ;
 
 -- 날짜 ----------------------------------
 ALTER SESSION  SET NLS_DATE_FORMAT='YYYY-MM-DD HH24:MI:SS'
 
 
SELECT  7 / 2 FROM DUAL;   -- 3.5

SELECT  SYSDATE FROM DUAL; -- 2026-12-16 05:39:44

-- 어제, 오늘, 내일
SELECT  SYSDATE - 1   어제, 
        SYSDATE       오늘, 
        SYSDATE + 1   내일
 FROM   DUAL;

-- 1주일전날짜, 현재, 1주일후날짜
SELECT  SYSDATE - 7   "1주일전날짜", 
        SYSDATE       오늘, 
        SYSDATE + 7   "1주일후날짜"
 FROM   DUAL;
 
SELECT SQRT(4), ROUND(SQRT(2), 3)
   --  , SQRT(-4) -- 수학에서 SQRT(음수) 들어가지 못한다
FROM DUAL;

 
 -- 변환 함수
 TO_DATE(문자) -> 날짜
 TO_NUMBER(문자) -> 숫자
 TO_CHAR(날짜) -> 문자
 TO_CHAR(문자, 포맷) -> 문자형식
 
 반올림   ROUND( 실수, 자리수) 
    ROUND( 123.45678 , 3)  -> 123.457 
 짤림     TRUNC( 실수, 자리수) 
    TRUNC( 123.45678 , 3)  -> 123.456 

 
 SELECT ROUND( 123.45678 , 3) FROM DUAL;
 
 SELECT SYSDATE, SYSTIMESTAMP
 FROM   DUAL;
 
 -- 2027년 12월 25일  -> 내년 XMAS 까지 몇일 남았나 : 날짜1 - 날짜2
 -- 날짜는 문자로 표시  '2027-12-25'
 SELECT  TO_DATE('2027-12-25') - SYSDATE
  FROM   DUAL;
 
 
 -- 월별처리
 -- 함수
 ADD_MONTHS(  날짜, 숫자)
 MONTH_BETWEEN( 날짜1, 날짜2 )
 
 
 
 
 
 
 
 
 
 