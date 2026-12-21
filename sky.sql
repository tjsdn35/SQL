SHOW USER

SELECT * FROM TAB;

HR 계정의 DATA를 SKY 계정으로 가져온다
SQLPLUS 에서 작업
-- 먼저 HR 로 로그인한다

---------------------------
HR TABLE 을 SKY로 복사한다
1. 테이블 생성
    테이블 복사
    대상 :  테이블 구조, 데이터 (제약조건일부 NOT NULL 만 복사)

    1) 구조, 데이터복사, 전체복사, 제약조건일부만 복사
    CREATE TABLE EMP1
      AS
        SELECT * FROM HR.EMPLOYEES;

    2) 구조, 데이터복사, 50번, 80번 부서만 복사
    CREATE TABLE EMP2
      AS
        SELECT * FROM HR.EMPLOYEES
        WHERE DEPARTMENT_ID IN (50,80);

    3) 구조만 복사, DATA 빼고
    CREATE TABLE EMP3
     AS
        SELECT * FROM HR.EMPLOYEES
        WHERE 1 = 0;
    4) 구조만 복사된 테이블 EMP4에 데이터 만 추가
    -- 구조만 복사
    CREATE TABLE EMP4
     AS
        SELECT * FROM HR.EMPLOYEES
        WHERE 1 = 0;
    
    -- 데이터를 복사
    INSERT INTO EMP4
     SELECT * FROM HR.EMPLOYEES;
    COMMIT;
    
    5) 일부칼럼만 복사해서 새로운 테이블 생성
    CREATE TABLE EMP5
    AS
        SELECT  EMPLOYEE_ID                      EMPID,
                FIRST_NAME || ' ' || LAST_NAME   ENAME,
                SALARY                           SAL,
                SALARY * NVL(COMMISSION_PCT, 0)  COMM,
                MANAGER_ID                       MGR,
                DEPARTMENT_ID                    DEPTID
        FROM    HR.EMPLOYEES;
  
 --------------------------------------------------------
 테이블 생성방법
 SQLDEVELOPER 메뉴를 사용해서 생성
  SKY 계정 > 오른쪽 마우스 > 새 테이블 > TABLE1 생성
  
  EMPID     NUMBER(6, 0)        PRIMARY KEY -- 사번         숫자(6,0)         기본키
 ,ENAME     VARCHAR2(30 BYTE)   NOT NULL    -- 이름         문자(30 BYTE)     필수입력
 ,TEL       VARCHAR2(20 BYTE)   NULL        -- 전화         문자(20 BYTE)
 ,EMAIL     VARCHAR2(320 BYTE)              -- 이메일       문자(320)
    
---------------------------------------------------  
 SQL SCRIPT 로 테이블 생성   
 CREATE TABLE TABLE2   
  (
  EMPID     NUMBER(6, 0)        PRIMARY KEY -- 사번         숫자(6,0)         기본키
 ,ENAME     VARCHAR2(30 BYTE)   NOT NULL    -- 이름         문자(30 BYTE)     필수입력
 ,TEL       VARCHAR2(20 BYTE)   NULL        -- 전화         문자(20 BYTE)
 ,EMAIL     VARCHAR2(320 BYTE)              -- 이메일       문자(320)
  );


 
2. 테이블 제거 - 영구적으로 구조와 데이터를 삭제한다   
 DROP TABLE EMP1;   
-- 삭제 안됨 : 외래키가 설정되어 있으면 내가 부모일때 삭제불능
--              자식은 삭제가능 
-- 부모를 삭제 하려면 모든 자식을 지우면 부모도 지워진다  
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    