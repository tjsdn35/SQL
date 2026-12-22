DML: DATA DEFINITION
구조(테이블) 
생성: CREATE TABLE
변경: ALTER TABLE
제거: DROP TABLE

회원관리
번호        숫자(6)       기본키     자동증가
이름        문자(300)     필수입력
아이디      문자(12)      필수입력
암호        문자(12)      필수입력
이메일      문자(12)
가입일      날짜          기본값   오늘

-- 테이블 제거
DROP   TABLE MEMBERLIST;

-- 테이블 생성
CREATE TABLE MEMBERLIST 
(
    MEMID      NUMBER(6)       PRIMARY KEY, 
    NAME       VARCHAR2(300)   NOT NULL,   
    USERID     VARCHAR2(12)    NOT NULL,   
    PASSWORD   VARCHAR2(12)    NOT NULL,    
    EMAIL      VARCHAR2(12),                            
    REGDATE    DATE           DEFAULT SYSDATE 
);

---------------------
데이터 추가 : ROW 가 추가
INSERT INTO MEMBERLIST (MEMID, NAME, USERID, PASSWORD, EMAIL, REGDATE )
VALUES                 ( 1, '김일', 'KIM1', '1234', 'KIM1', SYSDATE  );
INSERT INTO MEMBERLIST 
VALUES                 ( 2, '김이', 'KIM2', '1234', 'KIM2', SYSDATE  );
INSERT INTO MEMBERLIST (MEMID, NAME, USERID, PASSWORD, EMAIL, REGDATE )
VALUES                 ( 3, '김삼', 'KIM3', '1234', 'KIM3', SYSDATE  );
INSERT INTO MEMBERLIST (MEMID, NAME, USERID, PASSWORD, EMAIL, REGDATE )
VALUES                 ( 4, '김사', 'KIM4', '1234', 'KIM4', SYSDATE  );
INSERT INTO MEMBERLIST (MEMID, NAME, USERID, PASSWORD, EMAIL, REGDATE )
VALUES                 ( 5, '김오', 'KIM5', '1234', 'KIM5', SYSDATE  );

COMMIT;

SELECT * FROM MEMBERLIST;
------------------
데이터 수정 : ROW 변경 되지 않는다, 조건에 맞는 데이터만 수정,
              조건이 없으면 모든 데이터를 수정
UPDATE MEMBERLIST
SET    EMAIL = 'GIM3',
       PASSWORD = '4321'
WHERE  MEMID = 3;

COMMIT;

ROLLBACK;
----------------
데이터 삭제 -- ROWS 가 변경된다 데이터 줄이 삭제
            -- WHERE 없음 전체 삭제
DELETE FROM MEMBERLIST 
WHERE MEMID = 2;

----------------------------
COMMIT;

SELECT * FROM MEMBERLIST;
----------------------------
구조(테이블)변경

칼럼 추가
 전화번호 칼럼 추가

ALTER TABLE MEMBERLIST
ADD ( PHONE  VARCHAR2(20) );

칼럼 제거
ALTER TABLE MEMBERLIST
DROP COLUMN PHONE;

칼럼 속성변경 - 크기를 늘리거나 줄인다
ALTER TABLE MEMBERLIST
 MODIFY (NAME VARCHAR2(600) );


-------------------------------------
-- 제약조건 연습
1. 기본키       PRIMARY KEY
2. 필수입력     NOT NULL / NULL
3. 중복방지     UNIQUE , 같은 아이디, 이메일, 전화는 입력 안됨
4. DOMAIN 범위 - 정해진 데이터만 입력가능 성별 : 'M', 'F'
5. 외래키       FOREIGN KEY

CREATE TABLE MEMBERLIST2 
(
    MEMID      NUMBER(6)       PRIMARY KEY, 
    NAME       VARCHAR2(300)   NOT NULL,   
    USERID     VARCHAR2(12)    NOT NULL UNIQUE, -- 중복방지  
    PASSWORD   VARCHAR2(12)    NOT NULL,    
    EMAIL      VARCHAR2(12)    UNIQUE,          -- 중복방지               
    REGDATE    DATE           DEFAULT SYSDATE 
);
---------------------------------
DROP   TABLE SCORE;
-- 성적 --------------------------
CREATE TABLE SCORE
(
    SCID     NUMBER(6, 0)
   ,SUBJECT  VARCHAR2(30)
   ,SCORE    NUMBER(3)      CHECK(SCORE BETWEEN 0 AND 100)
   ,MEMID    NUMBER(6, 0)
   ,CONSTRAINT SCID_PK
       PRIMARY KEY ( SCID, SUBJECT )
   ,CONSTRAINT MEMID_FK
       FOREIGN KEY ( MEMID )
       REFERENCES MEMBERLIST2 ( MEMID )
);

---------------------
모든 데이터 삭제  -- 구조는 남기고 DATA 만 삭제
TRUNCATE  TABLE  MEMBERLIST2; -- 속도가 빠름
DELETE    TABLE  MEMBERLIST2; -- 속도가 느림
---------------------
데이터 추가 : ROW 가 추가
INSERT INTO MEMBERLIST2 (MEMID, NAME, USERID, PASSWORD, EMAIL, REGDATE )
VALUES                 ( 1, '김일', 'KIM1', '1234', 'KIM1', SYSDATE  );
INSERT INTO MEMBERLIST2 
VALUES                 ( 2, '김이', 'KIM2', '1234', 'KIM2', SYSDATE  );
INSERT INTO MEMBERLIST2 (MEMID, NAME, USERID, PASSWORD, EMAIL, REGDATE )
VALUES                 ( 3, '김삼', 'KIM3', '1234', 'KIM3', SYSDATE  );
INSERT INTO MEMBERLIST2 (MEMID, NAME, USERID, PASSWORD, EMAIL, REGDATE )
VALUES                 ( 4, '김사', 'KIM4', '1234', 'KIM4', SYSDATE  );
INSERT INTO MEMBERLIST2 (MEMID, NAME, USERID, PASSWORD, EMAIL, REGDATE )
VALUES                 ( 5, '김오', 'KIM5', '1234', 'KIM5', SYSDATE  );

COMMIT;

SELECT * FROM MEMBERLIST;

-- 잘못된 데이터입력 : 제약조건 위반 되는 데이터
INSERT INTO MEMBERLIST2 (MEMID, NAME, USERID, PASSWORD, EMAIL, REGDATE )
VALUES                 ( 1, '김일', 'KIM1', '1234', 'KIM1', SYSDATE
-- ORA-00001: 무결성 제약 조건(DBTEST1.SYS_C008536)에 위배됩니다

INSERT INTO MEMBERLIST2 (MEMID, NAME, USERID, PASSWORD, EMAIL, REGDATE )
VALUES                 ( 6, NULL, 'KIM1', '1234', 'KIM1', SYSDATE  );
-- SQL 오류: ORA-01400: NULL을 ("DBTEST1"."MEMBERLIST2"."NAME") 안에 삽입할 수 없습니다

INSERT INTO MEMBERLIST2 (MEMID, NAME, USERID, PASSWORD, EMAIL, REGDATE )
VALUES                 ( 7, '김칠', 'KIM5', '1234', 'KIM7', SYSDATE  );
-- ORA-00001: 무결성 제약 조건(DBTEST1.SYS_C008537)에 위배됩니다 : 중복 USERID

-- SCORES 데이터 입력
INSERT INTO SCORE ( SCID, SUBJECT, SCORE, MEMID) 
VALUES            ( 1,    '국어',  100,     1 );
INSERT INTO SCORE ( SCID, SUBJECT, SCORE, MEMID) 
VALUES            ( 2,    '국어',  80,      2 );
INSERT INTO SCORE ( SCID, SUBJECT, SCORE, MEMID) 
VALUES            ( 3,    '국어',   0,      4 );


-- 틀린 데이터 처리 : 입력X
INSERT INTO SCORE ( SCID, SUBJECT, SCORE, MEMID) 
VALUES            ( 1,    '국어',   100,   1 ); -- PRIMARY KEY
-- ORA-00001: 무결성 제약 조건(DBTEST1.SYS_C008542)에 위배됩니다 : SCID

INSERT INTO SCORE ( SCID, SUBJECT, SCORE, MEMID) 
VALUES            ( 5,    '국어',   1000,   3 ); 
-- SQL 오류: ORA-01438: 이 열에 대해 지정된 전체 자릿수보다 큰 값이 허용됩니다.

INSERT INTO SCORE ( SCID, SUBJECT, SCORE, MEMID) 
VALUES            ( 5,    '국어',   300,   3 );
-- ORA-02290: 체크 제약조건(DBTEST1.SYS_C008541)이 위배되었습니다

INSERT INTO SCORE ( SCID, SUBJECT, SCORE, MEMID) 
VALUES            ( 45,    '국어',   100,   6 ); -- INSERT 된면 안되는 데이터 학번 6번은 없다
-- ORA-02291: 무결성 제약조건(DBTEST1.MEMID_FK)이 위배되었습니다- 부모 키가 없습니다


-- 데이터베이스의 ERD 그리기
ERD : ENTITY(TABLE) RELATION(관계) DIAGRAM
[파일(File)] → [Data Modeler] → [임포트(Import)] → [데이터 딕셔너리(Data Dictionary)]를 클릭





































































