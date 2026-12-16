-- 사장님 출력
SELECT *
FROM EMPLOYEES
WHERE MANAGER_ID IS NULL
;

-- KING 이라는 사원 출력
SELECT *
FROM EMPLOYEES
WHERE LAST_NAME = 'king'
;

-- 월급이 5000 이상인 직원정보
-- 직원번호, 직원이름, 월급, 부서정보
-- 월급많은 순서로
--        EMPLOYEE_ID (칼럼명)     직원번호(별칭, Alias)
SELECT     EMPLOYEE_ID             직원번호,
           FIRST_NAME, LAST_NAME    직원이름, 
           SALARY                   월급, 
           DEPARTMENT_ID            부서정보
 FROM      EMPLOYEES  E
 WHERE     SALARY >=5000
 ORDER BY  SALARY DESC;
 
-- 전화번호에 100이 포함된 직원
SELECT  E.employee_id,
        E.first_name || ' ' ||  E.last_name,
        E.phone_number
  FROM EMPLOYEES E
 WHERE PHONE_NUMBER LIKE '%010%';

-- 90 번 부서의 직원번호, 직원이름, 부서번호
SELECT EMPLOYEE_ID                       직원번호,
       FIRST_NAME || ' ' || LAST_NAME    직원이름,
       DEPARTMENT_ID                     부서번호
  FROM EMPLOYEES
 WHERE DEPARTMENT_ID = 90;

-- 부서가 없는 직원번호, 직원이름, 월급, 상사번호, 부서번호
SELECT EMPLOYEE_ID                       직원번호,
       FIRST_NAME || ' ' || LAST_NAME    직원이름,
       SALARY                            월급,
       MANAGER_ID                        상사번호,
       DEPARTMENT_ID                     부서번호
  FROM EMPLOYEES
 WHERE DEPARTMENT_ID IS NULL;
 -- 부서번호가 60, 90 부서의 직원정보(번호, 이름, 이메일, 부서번호)
SELECT EMPLOYEE_ID                       번호,
       FIRST_NAME || ' ' || LAST_NAME    이름,
       EMAIL                             이메일,
       DEPARTMENT_ID                     부서번호
  FROM EMPLOYEES
 WHERE DEPARTMENT_ID = 60
 OR    DEPARTMENT_ID = 90
 ORDER BY FIRST_NAME || ' ' || LAST_NAME  ASC
 ;
-- 월급이 12000 이상인 직원의 번호, 이름, 이메일, 월급을 
-- 월급순(내림차순)으로 출력 같은 월급이면 이름 오름차순으로
SELECT EMPLOYEE_ID                       번호,
       FIRST_NAME || ' ' || LAST_NAME    이름,
       EMAIL                             이메일,
       SALARY                            월급
  FROM EMPLOYEES
 WHERE SALARY >= 12000
 ORDER BY SALARY DESC, FIRST_NAME || ' ' || LAST_NAME ASC
 ;
--  월급이 10000~15000 인 직원의 사번, 이름, 월급, 부서번호
 
--  직원이름이 GRANT 인 직원을 찾으세요  
 
--  사번, 월급, 10% 인상한 월급
