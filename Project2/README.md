# Project 2. 자동차 데이터베이스 논리 설계 및 구현

[Project 1의 ERD](../Project1/erd.png)를 바탕으로 9개 개체와 3개 관계를 각각 테이블로 구성하였다. 나머지 6개 관계는 모델, 차량, 부품, 판매 거래 테이블의 외래 키로 표현하였다.

## 논리 스키마

![논리 스키마](docs/logical_schema.png)

## 함수 종속과 BCNF

각 릴레이션에서 결정자가 나머지 속성을 유일하게 결정하는지 확인하였다. 이름과 주소의 중복을 허용하고, 부품 하나는 최대 한 차량에 장착되며 차량 한 대의 입고와 판매를 각각 한 번까지 기록한다고 가정하였다.

| 릴레이션 | 결정자 | 종속 속성 |
| --- | --- | --- |
| brand | brand_id | name |
| model | model_id | name, year, base_price, body_style, brand_id |
| manufacturing_plant | plant_id | name, location, plant_type |
| vehicle | VIN | manufacturing_date, current_status, color, engine_type, transmission_type, model_id, plant_id |
| supplier_plant | supplier_plant_id | name, location, contact_information |
| supplier_part | supplier_part_id | part_type, production_date, supplier_plant_id |
| install | supplier_part_id | VIN |
| dealer | dealer_id | name, address, contact_information |
| inventory | VIN | dealer_id, arrival_date |
| customer | customer_id | name, address, phone, gender, annual_income |
| sales_transaction | sales_id | date, payment_method, sale_price, customer_id, dealer_id |
| involves | VIN 또는 sales_id | 각 키가 상대 키를 결정 |

위 함수 종속에서 모든 결정자가 후보 키이므로 12개 릴레이션은 BCNF를 만족한다. 예를 들어 한 차량에 여러 부품을 장착할 수 있으므로 install에서 VIN만으로는 부품을 식별할 수 없다. 반면 involves에서는 차량과 거래가 일대일로 대응하므로 VIN을 기본 키로, sales_id를 UNIQUE NOT NULL로 지정하였다.

## 물리 스키마

![MySQL 테이블 정의와 외래 키](docs/physical_schema.svg)

[테이블 정의](database/schema.sql)에서 VIN은 VARCHAR(17), 가격과 연 소득은 DECIMAL(12, 2), 생산일과 입고일 및 판매일은 DATE로 지정하였다. 화살표는 외래 키가 참조하는 열을 가리킨다.

## 조회 기능

[조회 프로그램](src/main.cpp)은 메뉴 번호에 따라 SQL을 실행한다. 공급 공장명, 생산 기간, 차체 유형은 준비된 문장에 매개변수로 전달한다.

| 메뉴 | 조회 기준 |
| --- | --- |
| 1 | 2023년 6월 1일 이후 브랜드별 매출, 평균 판매가, 판매 대수를 연도별, 월별, 연도와 월을 구분한 주 번호별로 집계하고 성별과 소득 구간별로도 구분 |
| 2 | 지정한 공장과 생산 기간에 해당하는 부품을 장착한 차량의 VIN, 구매자, 부품 생산일, 공급 공장 |
| 3 | 총매출 상위 2개 브랜드 |
| 4 | 판매 대수 상위 2개 브랜드 |
| 5 | 입력한 차체 유형의 월별 판매 대수. 연도가 달라도 같은 달은 합산 |
| 6 | 입고 대리점별로 판매일에서 입고일을 뺀 일수의 평균 |
| 7 | 납품한 부품이 장착된 모델의 종류가 가장 많은 공급 공장 한 곳 |

## 실행 방법

MySQL 서버와 클라이언트 개발 파일, C++17 컴파일러가 필요하다. 아래 명령은 mysql_config를 사용할 수 있는 Bash 환경에서 Project2 디렉터리를 기준으로 작성하였다.

1. 로컬 MySQL 서버에 빈 automobile_company 데이터베이스를 준비한다. 테이블 생성 및 데이터 입력 권한이 있는 계정으로 두 스크립트를 순서대로 한 번씩 실행한다.

```bash
read -rp 'MySQL user: ' DB_USER
export DB_USER
mysql -h 127.0.0.1 -u "$DB_USER" -p < database/schema.sql
mysql -h 127.0.0.1 -u "$DB_USER" -p < database/sample_data.sql
```

2. 프로그램을 빌드하고 접속 비밀번호를 입력한다. 접속 주소는 127.0.0.1, 포트는 3306이다.

```bash
g++ -std=c++17 $(mysql_config --cflags) src/main.cpp -o automobile $(mysql_config --libs)
read -rsp 'MySQL password: ' DB_PASSWORD
echo
DB_PASSWORD="$DB_PASSWORD" ./automobile
unset DB_PASSWORD
```

3. 메뉴 2에서 `Getrag Transmission Plant`, `2020-01-01`, `2030-01-01`을 차례대로 입력하면 차량 3대가 조회된다. 메뉴 5에서는 `SUV`를 입력할 수 있다. 종료 번호는 0이다.

## 예제 데이터 점검

[예제 데이터](database/sample_data.sql)에 차량과 판매 거래가 각각 30건 있고 두 테이블을 연결하는 involves에는 28건이 있다. 외래 키는 존재하지 않는 차량이나 거래의 참조를 막지만 모든 거래에 차량이 연결되었는지까지 보장하지 않는다. 따라서 브랜드별 판매 대수 합계는 28대이다.

```bash
mysql -h 127.0.0.1 -u "$DB_USER" -p < database/check_data.sql
```

[점검 SQL](database/check_data.sql)의 결과는 다음과 같다. 항목 간 중복이 있으며, 입고와 판매 사이의 대리점 이동 이력은 기록하지 않는다.

| 점검 항목 | 건수 |
| --- | ---: |
| 거래가 연결되지 않은 판매 완료 차량 | 2 |
| 차량이 연결되지 않은 거래 | 2 |
| 입고일이 생산일보다 빠르거나 판매일이 입고일보다 빠른 차량 | 3 |
| 입고 대리점과 판매 대리점이 다른 차량 | 4 |

판매일이 입고일보다 빠른 행은 음수로 집계되므로 메뉴 6의 평균 보유 기간을 해석할 때 주의가 필요하다. 위 결과는 MySQL 날짜 함수를 SQLite에서 대체하여 대조한 값이다.
