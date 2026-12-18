-- 직원이름, 부서명


-- 카티션 프로덕트 : 카티션 프로덕트(Cartesian Product, 
-- 데카르트 곱)는 두 집합이나 테이블의 원소(행)들을 서로 짝지어 만들 수 있는 
-- 모든 가능한 조합을 구하는 연산
-- CROSS JOIN
SELECT   EMPLOYEES.FIRST_NAME  || ' ' || EMPLOYEES.LAST_NAME    직원이름, 
         DEPARTMENTS.DEPARTMENT_NAME                            부서명
 FROM    EMPLOYEES,  DEPARTMENTS
 ORDER  BY EMPLOYEE_ID
 ; -- 2943 : 109 먕 * 27 부서 
   -- 매칭 조건이 없다
   
SELECT      E.FIRST_NAME  || ' ' || E.LAST_NAME    직원이름, 
            D.DEPARTMENT_NAME                            부서명
 FROM       EMPLOYEES   E,  DEPARTMENTS  D
 ORDER BY   E.EMPLOYEE_ID
 ;
 
 
SELECT      EMPLOYEE_ID, DEPARTMENT_ID FROM  EMPLOYEES;

---- OLD 버전 문법
-- INNER JOIN 양쪽다 존재하는 데이터를 출력한다
SELECT      E.FIRST_NAME || ' ' || E.LAST_NAME   직원이름,
            D.DEPARTMENT_NAME  부서명
 FROM       EMPLOYEES   E,  DEPARTMENTS  D
 WHERE      E.DEPARTMENT_ID = D.DEPARTMENT_ID
 ORDER BY   EMPLOYEE_ID
 ;  -- 106 명 E.DEPARTMENT_ID 가 NULL 인 3명을 제외
 
 -- LEFT  OUTER JOIN : 왼쪽을 전부출력하고 오른쪽은 있으면 출력 없으면 NULL
 -- 모든 직원을 출력해줘
 ---- 단  부서가 없으면 '부서없음'
 ---- 없는쪽에 기호 붙인다
SELECT      E.FIRST_NAME || ' ' || E.LAST_NAME   직원이름,
            D.DEPARTMENT_NAME  부서명
 FROM       EMPLOYEES   E,  DEPARTMENTS  D
 WHERE      E.DEPARTMENT_ID = D.DEPARTMENT_ID(+)
 ORDER BY   EMPLOYEE_ID
 ; 
 
SELECT      E.FIRST_NAME || ' ' || E.LAST_NAME   직원이름,
            NVL(D.DEPARTMENT_NAME, '부서없음')   부서명
 FROM       EMPLOYEES   E,  DEPARTMENTS  D
 WHERE      E.DEPARTMENT_ID = D.DEPARTMENT_ID(+)
 ORDER BY   EMPLOYEE_ID
 ; 
 
 -- RIGTH OUTER JOIN : 오른쪽 기준
 -- 모든 부서명을 출력해라 
 --- 부서명전체 출력하고 부서에 직원이 있으면 직원이름 출력
 --                      부서에 직원이 없으면 NULL                           
 
 SELECT     E.FIRST_NAME || ' ' || E.LAST_NAME   직원이름,
            D.DEPARTMENT_NAME                    부서명
 FROM       EMPLOYEES   E,  DEPARTMENTS  D
 WHERE      E.DEPARTMENT_ID(+) = D.DEPARTMENT_ID
 ORDER BY   EMPLOYEE_ID
 ; 
  -- 122  : 106 명 직원  11 개 부서
  --      : 16 : 27 - 11  
  
 -- FULL OUTER JOIN : 모든직원과 모든 부서명을 전부 출력  - 109(11) + 16(27-11)
--  옛날 문법(+) 에는 FULL OUTER JOIN 명령이  없다
 
 
  ----------------------------------------------------------------------------------
  NEW 문법 
  -- 직원이름, 부서명
  1. CROSS JOIN
  SELECT     E.FIRST_NAME,  E.LAST_NAME, D.DEPARTMENT_NAME             
   FROM      EMPLOYEES  E  CROSS JOIN  DEPARTMENTS  D
  ;  -- 2943  
  
  2. (INNER) JOIN
  -- JOIN 조건은 ON 명령을 사용한다
  SELECT     E.FIRST_NAME,  E.LAST_NAME, D.DEPARTMENT_NAME
   FROM      EMPLOYEES  E  INNER JOIN   DEPARTMENTS  D  
       ON  E.DEPARTMENT_ID = D.DEPARTMENT_ID
   ORDER BY  E.EMPLOYEE_ID 
  ;  -- 106
  
  3. LEFT  (OUTER) JOIN
  SELECT     E.FIRST_NAME,  E.LAST_NAME, D.DEPARTMENT_NAME
   FROM      EMPLOYEES  E  LEFT OUTER JOIN   DEPARTMENTS  D   ON  E.DEPARTMENT_ID = D.DEPARTMENT_ID
   ORDER BY  E.EMPLOYEE_ID 
  ;  -- 109
  
  SELECT     E.FIRST_NAME,  E.LAST_NAME, D.DEPARTMENT_NAME
   FROM       DEPARTMENTS  D  LEFT OUTER JOIN  EMPLOYEES  E   ON  E.DEPARTMENT_ID = D.DEPARTMENT_ID
   ORDER BY  E.EMPLOYEE_ID 
  ;  -- 122
  
  
  4. RIGHT (OUTER) JOIN
  SELECT     E.FIRST_NAME,  E.LAST_NAME, D.DEPARTMENT_NAME
   FROM      EMPLOYEES  E  RIGHT  JOIN   DEPARTMENTS  D   ON  E.DEPARTMENT_ID = D.DEPARTMENT_ID
   ORDER BY  E.EMPLOYEE_ID 
  ;  -- 122
  
  
  5. FULL  (OUTER) JOIN
  
  SELECT     E.FIRST_NAME,  E.LAST_NAME, D.DEPARTMENT_NAME
   FROM      EMPLOYEES  E  FULL  JOIN   DEPARTMENTS  D   ON  E.DEPARTMENT_ID = D.DEPARTMENT_ID
   ORDER BY  E.EMPLOYEE_ID 
  ;  -- 125  : 109(11) + 16(27-11)
  
  
 ------------------------------------------------------
  -- 직원이름, 담당업무(JOB_TITLE) 
  -- INNER JOIN
  SELECT      E.FIRST_NAME , E.LAST_NAME, J.JOB_TITLE
   FROM       EMPLOYEES   E  JOIN  JOBS  J  ON  E.JOB_ID   =  J.JOB_ID
   ORDER BY   E.EMPLOYEE_ID  ASC
   ;  -- 109
   
  -- LEFT OUTER JOIN
  SELECT      E.FIRST_NAME , E.LAST_NAME, J.JOB_TITLE
   FROM       EMPLOYEES   E  LEFT JOIN  JOBS  J  ON  E.JOB_ID   =  J.JOB_ID
   ORDER BY   E.EMPLOYEE_ID  ASC
   ; -- 109
   
  -- RIGHT OUTER JOIN
  SELECT      E.FIRST_NAME , E.LAST_NAME, J.JOB_TITLE
   FROM       EMPLOYEES   E  RIGHT JOIN  JOBS  J  ON  E.JOB_ID   =  J.JOB_ID
   ORDER BY   E.EMPLOYEE_ID  ASC
   ;  -- 109
   
   -- FULL OUTER JOIN
  SELECT      E.FIRST_NAME , E.LAST_NAME, J.JOB_TITLE
   FROM       EMPLOYEES   E  FULL JOIN  JOBS  J  ON  E.JOB_ID   =  J.JOB_ID
   ORDER BY   E.EMPLOYEE_ID  ASC
   ;  -- 109   
  
  -- 부서명, 부서위치(CITY, STREE_ADDRESS)
   
  
  
  -- 직원명, 부서명, 부서위치(CITY, STREE_ADDRESS)
  SELECT     E.FIRST_NAME, E.LAST_NAME, D.DEPARTMENT_NAME, L.CITY, L.STREET_ADDRESS 
   FROM      EMPLOYEES  E, DEPARTMENTS  D,  LOCATIONS  L
   WHERE     E.DEPARTMENT_ID = D.DEPARTMENT_ID
    AND      D.LOCATION_ID   = L.LOCATION_ID
  ORDER BY   E.EMPLOYEE_ID ASC
  ;
  
  SELECT     E.FIRST_NAME, E.LAST_NAME, D.DEPARTMENT_NAME, L.CITY, L.STREET_ADDRESS 
   FROM      EMPLOYEES  E  
             JOIN   DEPARTMENTS  D   ON   E.DEPARTMENT_ID = D.DEPARTMENT_ID
             JOIN   LOCATIONS    L   ON   D.LOCATION_ID   = L.LOCATION_ID
  ORDER BY   E.EMPLOYEE_ID ASC
  ;  -- 106
  
  -- 109 명으 ㅣ 정보출력
  
  SELECT    E.FIRST_NAME, E.LAST_NAME, D.DEPARTMENT_NAME, L.CITY, L.STREET_ADDRESS 
   FROM      EMPLOYEES  E  
             LEFT JOIN   DEPARTMENTS  D   ON   E.DEPARTMENT_ID = D.DEPARTMENT_ID
             LEFT JOIN   LOCATIONS    L   ON   D.LOCATION_ID   = L.LOCATION_ID
  ORDER BY   E.EMPLOYEE_ID ASC
  ;  -- 109 
  
  
  
  
  
  -- 직원명, 부서명, 국가, 부서위치(CITY, STREE_ADDRESS) 
   
  -- 부서명 , 국가 : 모든 부서 : 27줄이상  
    
   -- 직원명, 부서위치 단 it 부서만 
   
   