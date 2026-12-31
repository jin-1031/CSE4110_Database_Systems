USE automobile_company;

-- 판매 상태이지만 거래가 연결되지 않은 차량
SELECT v.VIN
FROM vehicle v LEFT JOIN involves i ON v.VIN = i.VIN
WHERE v.current_status = 'Sold' AND i.VIN IS NULL;

-- 차량이 연결되지 않은 거래
SELECT s.sales_id
FROM sales_transaction s LEFT JOIN involves i ON s.sales_id = i.sales_id
WHERE i.sales_id IS NULL;

-- 생산일, 입고일, 판매일의 순서 확인
SELECT v.VIN, v.manufacturing_date, inv.arrival_date, s.date
FROM vehicle v JOIN inventory inv ON v.VIN = inv.VIN
LEFT JOIN involves i ON v.VIN = i.VIN
LEFT JOIN sales_transaction s ON s.sales_id = i.sales_id
WHERE inv.arrival_date < v.manufacturing_date OR s.date < inv.arrival_date;

-- 입고 대리점과 판매 대리점 비교
SELECT inv.VIN, inv.dealer_id AS receiving_dealer, s.dealer_id AS selling_dealer
FROM inventory inv JOIN involves i ON inv.VIN = i.VIN
JOIN sales_transaction s ON s.sales_id = i.sales_id
WHERE inv.dealer_id <> s.dealer_id;

-- 거래가 있는 차량의 판매 상태와 입고 기록
SELECT i.VIN, v.current_status, inv.arrival_date
FROM involves i JOIN vehicle v ON v.VIN = i.VIN
LEFT JOIN inventory inv ON inv.VIN = i.VIN
WHERE v.current_status <> 'Sold' OR inv.VIN IS NULL;

-- 차량 조립 이후에 생산된 부품
SELECT v.VIN, p.supplier_part_id, p.production_date, v.manufacturing_date
FROM install a JOIN supplier_part p ON p.supplier_part_id = a.supplier_part_id
JOIN vehicle v ON a.VIN = v.VIN
WHERE p.production_date > v.manufacturing_date;

-- 예제에서 전기차용 배터리를 장착한 차량의 동력원
SELECT v.VIN, v.engine_type, p.part_type
FROM install a JOIN supplier_part p ON p.supplier_part_id = a.supplier_part_id
JOIN vehicle v ON a.VIN = v.VIN
WHERE p.part_type = 'EV Battery Module' AND v.engine_type <> 'Electric';

-- 예제의 판매 완료 차량, 입고, 거래, 차량과 거래 연결 건수
SELECT (SELECT COUNT(*) FROM vehicle WHERE current_status = 'Sold') AS sold,
       (SELECT COUNT(*) FROM inventory) AS received,
       (SELECT COUNT(*) FROM sales_transaction) AS sales,
       (SELECT COUNT(*) FROM involves) AS matched;
