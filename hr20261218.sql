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
  
  -- 부서명,  부서위치(국가번호, CITY, STREE_ADDRESS)
  SELECT      D.DEPARTMENT_NAME   부서명, 
              L.COUNTRY_ID        국가,
              L.CITY              부서위치,
              L.STREET_ADDRESS    "도로명 주소"
   FROM       DEPARTMENTS   D  
     JOIN     LOCATIONS     L  
      ON      D.LOCATION_ID = L.LOCATION_ID
    ORDER BY  D.DEPARTMENT_NAME ASC   
  ; 
   
  -- 부서명, 부서장이름 
  SELECT       D.DEPARTMENT_NAME                   부서명, 
               E.FIRST_NAME || ' ' || E.LAST_NAME  부서장이름 
   FROM        DEPARTMENTS  D
    JOIN       EMPLOYEES    E
     ON        D.MANAGER_ID  =  E.EMPLOYEE_ID
   ORDER BY    D.DEPARTMENT_ID  ASC
   ; -- 11
   
   -- 모든 부서명 출력 (LEFT OUTER JOIN)
  SELECT       D.DEPARTMENT_NAME                   부서명, 
               E.FIRST_NAME || ' ' || E.LAST_NAME  부서장이름 
   FROM        DEPARTMENTS  D  LEFT  JOIN       EMPLOYEES    E
     ON        D.MANAGER_ID  =  E.EMPLOYEE_ID
   ORDER BY    D.DEPARTMENT_ID  ASC
   ; -- 27 
  
  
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
  
  -- 109 명의 정보출력
  
  SELECT    E.FIRST_NAME, E.LAST_NAME, D.DEPARTMENT_NAME, L.CITY, L.STREET_ADDRESS 
   FROM      EMPLOYEES  E  
             LEFT JOIN   DEPARTMENTS  D   ON   E.DEPARTMENT_ID = D.DEPARTMENT_ID
             LEFT JOIN   LOCATIONS    L   ON   D.LOCATION_ID   = L.LOCATION_ID
  ORDER BY   E.EMPLOYEE_ID ASC
  ;  -- 109 
  
  
  -- 직원명, 부서명, 국가몀, 부서위치(CITY, STREE_ADDRESS) 
  SELECT        E.FIRST_NAME || ' ' || LAST_NAME     직원명, 
                D.department_name                    부서명, 
                c.country_name                       국가몀, 
                L.CITY                               도시,
                L.STREET_ADDRESS                      도로명주소 
   FROM         EMPLOYEES                            E
    JOIN        DEPARTMENTS                          D   
     ON         E.DEPARTMENT_ID   =  D.DEPARTMENT_ID 
    JOIN        LOCATIONS                            L
     ON         D.LOCATION_ID     =  L.LOCATION_ID
    JOIN        COUNTRIES                            C  
     ON         L.COUNTRY_ID      =  C.COUNTRY_ID
   ORDER BY     E.EMPLOYEE_ID  ASC   
 ;  -- 106
 
 -- 모든직원이름, 부서명, 국가몀, 부서위치(CITY, STREE_ADDRESS) 
 SELECT         E.FIRST_NAME || ' ' || LAST_NAME     직원명, 
                D.department_name                    부서명, 
                c.country_name                       국가몀, 
                L.CITY                               도시,
                L.STREET_ADDRESS                      도로명주소 
   FROM         EMPLOYEES                            E
    LEFT JOIN   DEPARTMENTS                          D   
     ON         E.DEPARTMENT_ID   =  D.DEPARTMENT_ID 
    LEFT JOIN   LOCATIONS                            L
     ON         D.LOCATION_ID     =  L.LOCATION_ID
    LEFT JOIN     COUNTRIES                            C  
     ON         L.COUNTRY_ID      =  C.COUNTRY_ID
   ORDER BY     E.EMPLOYEE_ID  ASC   
 ;  -- 109
       
   
  -- 부서명 , 국가 : 모든 부서 : 27줄이상  
   SELECT     D.department_name    부서명 ,    
              c.country_name       국가
    FROM      DEPARTMENTS     D
     JOIN     LOCATIONS       L
      ON      D.LOCATION_ID  =   L.LOCATION_ID
     JOIN     COUNTRIES       C
      ON      L.COUNTRY_ID  =    C.COUNTRY_ID
    ORDER BY  D.DEPARTMENT_ID ASC
   ; -- 27
  
  -- 직원명, REGION
  SELECT        FIRST_NAME || ' ' || LAST_NAME     직원명, 
                REGION_NAME                        REGION명
   FROM         EMPLOYEES      E
   JOIN         DEPARTMENTS    D   ON   E.DEPARTMENT_ID =  D.DEPARTMENT_ID
   JOIN         LOCATIONS      L   ON   D.LOCATION_ID   =  L.LOCATION_ID
   JOIN         COUNTRIES      C   ON   L.COUNTRY_ID    =  C.COUNTRY_ID
   JOIN         REGIONS        R   ON   C.REGION_ID     =  R.REGION_ID
   ORDER BY     EMPLOYEE_ID  ASC
  ;  -- 106
  
  -- 모든 직원을 출력
   SELECT       FIRST_NAME  || ' ' || LAST_NAME     직원명, 
                REGION_NAME                        REGION명
   FROM         EMPLOYEES      E
   LEFT  JOIN   DEPARTMENTS    D   ON   E.DEPARTMENT_ID =  D.DEPARTMENT_ID
   LEFT  JOIN   LOCATIONS      L   ON   D.LOCATION_ID   =  L.LOCATION_ID
   LEFT  JOIN   COUNTRIES      C   ON   L.COUNTRY_ID    =  C.COUNTRY_ID
   LEFT  JOIN   REGIONS        R   ON   C.REGION_ID     =  R.REGION_ID
   ORDER BY     EMPLOYEE_ID  ASC
  ;  -- 109
  
     
  
  -- 직원명, 부서위치 단 it 부서만 
    SELECT     E.FIRST_NAME   || ' ' || E.LAST_NAME                          직원명, 
               D.DEPARTMENT_NAME                                             부서명, 
               L.STATE_PROVINCE || ' ' || L.CITY || ' ' || L.STREET_ADDRESS  주소 
     FROM      EMPLOYEES      E
       JOIN      DEPARTMENTS    D   ON   E.DEPARTMENT_ID  =  D.DEPARTMENT_ID
       JOIN      LOCATIONS      L   ON   D.LOCATION_ID    =  L.LOCATION_ID
     WHERE      D.DEPARTMENT_NAME  = 'IT'  -- 조건 : 출력  
    ORDER BY   EMPLOYEE_ID ASC 
    ;
     
  -- 부서명별 월급평균  
  
  1) 부서번호, 월급평균
  SELECT         D.DEPARTMENT_ID           부서번호,       
                 ROUND(AVG(SALARY), 3)     월급평균
   FROM          DEPARTMENTS     D
   LEFT JOIN     EMPLOYEES       E    ON   D.DEPARTMENT_ID  =  E.DEPARTMENT_ID
   GROUP BY      D.DEPARTMENT_ID 
   ORDER BY      D.DEPARTMENT_ID ;
   
   
  2) 부서명, 월급평균
  SELECT         D.DEPARTMENT_NAME         부서명,       
                 ROUND(AVG(SALARY), 3)     월급평균
   FROM          DEPARTMENTS     D
   LEFT JOIN     EMPLOYEES       E    ON   D.DEPARTMENT_ID  =  E.DEPARTMENT_ID
   GROUP BY      D.DEPARTMENT_NAME
   ORDER BY      D.DEPARTMENT_NAME ;
  
  -- 직원이름, 담당업무
  ---    사번, 업무시작일, 업무종료일, 담당업무, 부서번호

  SELECT   JH.employee_id                           사번,
           TO_CHAR(JH.start_date, 'YYYY-MM-DD')     업무시작일, 
           TO_CHAR(JH.END_DATE,   'YYYY-MM-DD')     업무종료일, 
           JH.job_id         담당업무, 
           JH.DEPARTMENT_ID  부서번호
   FROM    JOB_HISTORY    JH  
  UNION  
  SELECT   E.EMPLOYEE_ID                            사번, 
           TO_CHAR(E.HIRE_DATE, 'YYYY-MM-DD')       업무시작일, 
           '재직중'                                 업무종료일, 
           E.JOB_ID                                 담당업무, 
           E.DEPARTMENT_ID                          부서번호
   FROM    EMPLOYEES      E  
   
 --  ORDER BY  사번 ASC
 ;
    
    
 -- INLINE VIEW : 인라인 뷰 - ORDER BY 사용가능
 ---- SUBQUERY 는 ORDER BY 사용 불가  
 ---- 가상의 TABLE : 
 -- SELECT * FROM (인라인 뷰)
 SELECT  사번, 업무시작일, 업무종료일, 담당업무, 부서번호
  FROM   (
    SELECT   JH.employee_id                         사번,
           TO_CHAR(JH.start_date, 'YYYY-MM-DD')     업무시작일, 
           TO_CHAR(JH.END_DATE,   'YYYY-MM-DD')     업무종료일, 
           JH.job_id         담당업무, 
           JH.DEPARTMENT_ID  부서번호
   FROM    JOB_HISTORY    JH  
   UNION  
   SELECT   E.EMPLOYEE_ID                            사번, 
           TO_CHAR(E.HIRE_DATE, 'YYYY-MM-DD')       업무시작일, 
           '재직중'                                 업무종료일, 
           E.JOB_ID                                 담당업무, 
           E.DEPARTMENT_ID                          부서번호
    FROM    EMPLOYEES      E     
  )   T
  ORDER BY  사번 ASC, 업무시작일 ASC
  ;
 
  --    사번, 직원이름, 업무시작일, 업무종료일, 담당업무, 부서번호
    
  SELECT  사번, E.FIRST_NAME || ' ' || E.LAST_NAME, 업무시작일, 업무종료일, 담당업무, 부서번호
  FROM   (
    SELECT   JH.employee_id                         사번,
           TO_CHAR(JH.start_date, 'YYYY-MM-DD')     업무시작일, 
           TO_CHAR(JH.END_DATE,   'YYYY-MM-DD')     업무종료일, 
           JH.job_id         담당업무, 
           JH.DEPARTMENT_ID  부서번호
   FROM    JOB_HISTORY    JH  
   UNION  
   SELECT   E.EMPLOYEE_ID                            사번, 
           TO_CHAR(E.HIRE_DATE, 'YYYY-MM-DD')       업무시작일, 
           '재직중'                                 업무종료일, 
           E.JOB_ID                                 담당업무, 
           E.DEPARTMENT_ID                          부서번호
    FROM    EMPLOYEES      E     
  )   T
  JOIN   EMPLOYEES  E 
   ON    T.사번  =  E.EMPLOYEE_ID    
  ORDER BY  사번 ASC, 업무시작일 ASC  
    
    
    
    
   
   