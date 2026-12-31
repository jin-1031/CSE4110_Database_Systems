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
