--단순 질의
--1.  극장 테이블에서 극장 이름, 위치를 추출하시오
SELECT 극장이름, 위치 FROM 극장;
--2. 극장 테이블에서 위치가 '서울'인 극장의 극장이름을 조회하시오
SELECT 극장이름 FROM 극장 WHERE 위치 = '서울';
--3. 상영관 테이블에서 가격이 10000원 이상인 상영관의 극장번호, 상영관번호, 영화제목을 조회하시오
SELECT 극장번호, 상영관번호, 영화제목 FROM 상영관 WHERE 가격 >= 10000;
--4. 상영관 테이블에서 영화제목별 상영관 수를 조회하시오
SELECT 영화제목 COUNT(*) AS 상영관수 FROM 상영관 GROUP BY 영화제목;
--5. 예약 테이블에서 날짜가 '2024-01-01'인 모든 예약 정보를 조회하시오
SELECT * FROM 예약 WHERE 날짜 = TO_DATE('2024-01-01', 'YYYY-MM-DD');
--6 고객 테이블에서 주소별 고객 수를 조회하시오
SELECT 주소 COUNT(*) AS 고객수 FROM 고객 GROUP BY 주소;
--7.상영관 테이블에서 좌석수가 가장 많은 상영관의 극장번호와 상영관 번호를 조회하시오
SELECT 극장번호, 상영관번호 FROM 상영관 WHERE 좌석수 = (SELECT MAX(좌석수) FROM 상영관);
--8 예약 테이블에서 고객번호별 예약 횟수를 조회하시오
SELECT 고객번호, COUNT(*) AS 예약횟수 FROM 예약 GROUP BY 고객번호;
--9 상영관 테이블에서 극장번호별 평균 가격을 조회하시오
SELECT 극장번호, AVG(가격) AS 평균가격 FROM 상영관 GROUP BY 극장번호;
--10 고객 테이블에서 이름이 '김'으로 시작하는 고객의 이름과 주소를 조회하시오
SELECT 이름, 주소 FROM 고객 WHERE 이름 LIKE '김%';

--JOIN질의
--11 극장과 상영관 테이블을 조인하여 극장이름과 해당 극장의 영화제목을 조회하시오
SELECT t.극장이름, s.영화제목 FROM 극장 t JOIN 상영관 s ON t.극장번호 = s.극장번호;
--12 극장, 상영관, 예약 테이블을 조인하여 극장이름, 영화제목, 예약 날짜를 조회하시오
SELECT t.극장이름, s.영화제목, r.날짜 FROM 극장 t JOIN 상영관 s ON t.극장번호 = s.극장번호 JOIN 예약 r ON s.극장번호 = r.극장번호 AND s.상영관번호 = r.상영관번호;
--13.고객과 예약 테이블을 조인하여 고객이름과 해당 고객의 예약 날짜를 조회하시오
SELECT c.이름, r.날짜 FROM 고객 c JOIN 예약 r ON c.고객번호 = r.고객번호;
--14. 극장, 상영관, 예약, 고객 테이블을 모두 조인하여 극장이름, 영화제목, 고객이름, 좌석번호를 조회하시오.
SELECT t.극장이름, s.영화제목, c.이름 AS 고객이름, r.좌석번호 FROM 극장 t JOIN 상영관 s ON t.극장번호 = s.극장번호 JOIN 예약 r ON s.극장번호 = r.극장번호 AND s.상영번호 = r.상영관번호 JOIN 고객 c ON r.고객번호 = c.고객번호;
--15. 상영관과 예약 테이블을 조인하여 영화제목별 총 예약 수를 조회하시오.
SELECT s.영화제목, COUNT(*) AS 총예약수 FROM 상영관 s JOIN 예약 r ON s.극장번호 = r.극장번호 AND s.상영관번호 = r.상영관번호 GROUP BY s.영화제목;
--16. 극장과 상영관 테이블을 조인하여 위치가 '서울'인 극장에서 상영 중인 영화제목과 가격을 조회하시오.
SELECT S.영화제목, s.가격 FROM 극장 t JOIN 상영관 s ON t.극장번호 = s.극장번호 WHERE t.위치  = '서울';
--17. 고객과 예약 테이블을 LEFT JOIN하여 예약이 한 건도 없는 고객의 이름을 조회하시오.
SELECT c.이름 FROM 고객 c LEFT JOIN 예약 r ON c.고객번호 = r.고객번호 WHERE r.고객번호 IS NULL;
--18. 극장, 상영관, 예약 테이블을 조인하여 극장별 총 예약 수를 조회하시오.
SELECT t.극장이름, COUNT(*) AS 총예약수
FROM 극장 t JOIN 상영관 s ON t.극장번호 = s.극장번호 JOIN 예약 r ON s.극장번호 = r.극장번호 AND s.상영관번호 = r.상영관번호 GROUP BY t.극장이름;
--19. 상영관과 예약 테이블을 조인하여 가격이 15000원 이상인 상영관을 예약한 고객번호와 영화제목을 조회하시오.
SELECT r.고객번호, s.영화제목 FROM 상영관 s JOIN 예약 r ON s.극장번호 = r.극장번호 AND s.상영관번호 = r.상영관번호 WHERE s.가격 >= 15000;
--20. 극장, 상영관, 예약, 고객 테이블을 조인하여 고객별 총 예약 횟수와 이름을 조회하시오.
SELECT c.이름, COUNT(*) AS 총예약횟수 FROM 고객 c JOIN 예약 r ON c.고객번호 = r.고객번호 JOIN 상영관 s ON r.극장번호 = s.극장번호 AND r.상영관번호 = s.상영관번호 JOIN 극장 t ON s.극장번호 = t.극장번호 GROUP BY c.이름, c.고객번호;
--부속 질의
-- 21. 예약 테이블에서 가장 많은 예약이 발생한 극장번호를 조회하시오.
SELECT 극장번호 FROM 예약  GROUP BY 극장번호  HAVING COUNT(*) = (SELECT MAX(COUNT(*)) FROM 예약 GROUP BY 극장번호);
-- 22. 고객 테이블에서 예약 테이블에 예약 기록이 있는 고객의 이름과 주소를 조회하시오. (IN 사용)
SELECT 이름, 주소 FROM 고객 WHERE 고객번호 IN (SELECT 고객번호 FROM 예약);
-- 23. 극장 테이블에서 상영관이 3개 이상 등록된 극장의 극장이름을 조회하시오.
SELECT 극장이름 FROM 극장 WHERE 극장번호 IN (SELECT 극장번호 FROM 상영관 GROUP BY 극장번호 HAVING COUNT(*) >= 3);
-- 24. 상영관 테이블에서 전체 상영관 평균 가격보다 비싼 상영관의 영화제목과 가격을 조회하시오.
SELECT 영화제목, 가격 FROM 상영관 WHERE 가격 > (SELECT AVG(가격) FROM 상영관);
-- 25. 고객 테이블에서 예약 테이블에 예약 기록이 전혀 없는 고객의 이름을 조회하시오. (NOT IN 사용)
SELECT 이름 FROM 고객 WHERE 고객번호 NOT IN (SELECT 고객번호 FROM 예약);
-- 26. 극장 테이블에서 예약 테이블에 예약된 적이 없는 극장의 극장이름을 조회하시오.
SELECT 극장이름 FROM 극장 WHERE 극장번호 NOT IN (SELECT 극장번호 FROM 예약);
-- 27. 예약 테이블에서 예약 횟수가 전체 고객 평균 예약 횟수보다 많은 고객번호를 조회하시오.
SELECT 고객번호 FROM 예약 GROUP BY 고객번호 HAVING COUNT(*) > (SELECT AVG(예약건수)FROM (SELECT COUNT(*) AS 예약건수 FROM 예약 GROUP BY 고객번호));
-- 28. 상영관 테이블에서 좌석수가 가장 적은 상영관이 속한 극장의 극장이름을 조회하시오.
SELECT 극장이름 FROM 극장 WHERE 극장번호 IN (SELECT 극장번호 FROM 상영관 WHERE 좌석수 = (SELECT MIN(좌석수) FROM 상영관));\
-- 29. 예약 테이블에서 '2024-01-01'에 예약이 발생한 상영관의 영화제목을 조회하시오.
SELECT 영화제목 FROM 상영관 WHERE (극장번호, 상영관번호) IN (SELECT 극장번호, 상영관번호 FROM 예약 WHERE 날짜 = TO_DATE('2024-01-01', 'YYYY-MM-DD'));
-- 30. 고객 테이블에서 두 번 이상 예약한 고객의 이름을 조회하시오.
SELECT 이름 FROM 고객 WHERE 고객번호 IN (SELECT 고객번호 FROM 예약 GROUP BY 고객번호 HAVING COUNT(*) >= 2);
--상관부속질의
-- 31. 고객 테이블에서 예약 테이블에 본인 고객번호로 예약 기록이 존재하는 고객의 이름을 조회하시오. (EXISTS 사용)
SELECT 이름 FROM 고객 c WHERE EXISTS (SELECT 1 FROM 예약 r WHERE c.고객번호 = r.고객번호);
-- 32. 상영관 테이블에서 같은 극장 내 상영관들의 평균 가격보다 비싼 상영관의 영화제목과 가격을 조회하시오.
SELECT 영화제목, 가격 FROM 상영관 s1 WHERE 가격 > (SELECT AVG(가격) FROM 상영관 s2 WHERE s1.극장번호 = s2.극장번호);
-- 33. 극장 테이블에서 해당 극장에 예약된 건수가 5건 이상인 극장의 극장이름을 조회하시오.
SELECT 극장이름 FROM 극장 t WHERE (SELECT COUNT(*) FROM 예약 r WHERE t.극장번호 = r.극장번호) >= 5;
-- 34. 고객 테이블에서 예약 테이블에 본인 고객번호로 예약한 좌석번호가 'A1'인 기록이 존재하는 고객의 이름을 조회하시오.
SELECT 이름 FROM 고객 c WHERE EXISTS (SELECT 1 FROM 예약 r WHERE c.고객번호 = r.고객번호 AND r.좌석번호 = 1);
-- 35. 상영관 테이블에서 해당 상영관에 예약된 기록이 하나도 없는 상영관의 영화제목을 조회하시오. (NOT EXISTS 사용)
SELECT 영화제목 FROM 상영관 s WHERE NOT EXISTS (SELECT 1 FROM 예약 r WHERE s.극장번호 = r.극장번호 AND s.상영관번호 = r.상영관번호);
-- 36. 예약 테이블에서 같은 고객이 동일 날짜에 두 건 이상 예약한 고객번호와 날짜를 조회하시오.
SELECT 고객번호, 날짜 FROM 예약 r1 WHERE (SELECT COUNT(*) FROM 예약 r2 WHERE r1.고객번호 = r2.고객번호 AND r1.날짜 = r2.날짜) >= 2 GROUP BY 고객번호, 날짜;
-- 37. 극장 테이블에서 소속된 모든 상영관의 가격이 10000원 이상인 극장의 극장이름을 조회하시오. (NOT EXISTS 활용)
SELECT 극장이름 FROM 극장 t WHERE NOT EXISTS (SELECT 1 FROM 상영관 s WHERE t.극장번호 = s.극장번호 AND s.가격 < 10000) AND EXISTS (SELECT 1 FROM 상영관 s WHERE t.극장번호 = s.극장번호);
-- 38. 고객 테이블에서 예약 테이블에 서로 다른 극장에 2곳 이상 예약한 고객의 이름을 조회하시오.
SELECT 이름 FROM 고객 c WHERE (SELECT COUNT(DISTINCT 극장번호) FROM 예약 r WHERE c.고객번호 = r.고객번호) >= 2;
-- 39. 상영관 테이블에서 같은 극장 내에서 좌석수가 가장 많은 상영관의 영화제목을 조회하시오.
SELECT 영화제목 FROM 상영관 s1 WHERE 좌석수 = (SELECT MAX(좌석수) FROM 상영관 s2 WHERE s1.극장번호 = s2.극장번호);
-- 40. 고객 테이블에서 가장 최근 날짜에 예약한 고객의 이름을 조회하시오.
SELECT 이름 FROM 고객 c WHERE EXISTS (SELECT 1 FROM 예약 r WHERE c.고객번호 = r.고객번호 AND r.날짜 = (SELECT MAX(날짜) FROM 예약));