# Project 2. 자동차 제조 및 판매 데이터베이스 논리 설계 및 구현

## 논리 스키마

[Project 1의 ERD](../Project1/erd.png)에 나타난 9개 개체를 각각 하나의 릴레이션으로 변환하였다. 부품 장착(`install`), 대리점 입고(`inventory`), 차량과 판매 거래의 대응(`involves`)은 별도 릴레이션으로 구성하였다. 나머지 6개 관계는 외래 키로 표현하였다. 예를 들어 `vehicle`의 `model_id`와 `plant_id`는 각각 차량의 모델과 조립 공장을 가리킨다.

![논리 스키마](docs/logical_schema.png)

## 함수 종속과 BCNF

이름과 주소는 중복될 수 있으므로 식별자로 사용하지 않았다. 부품 하나는 최대 한 대의 차량에 장착되며, 차량별로 입고와 판매를 각각 한 번만 기록하는 것으로 가정하였다.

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
| involves | VIN | sales_id |
| involves | sales_id | VIN |

`install`에서는 부품 번호로 장착 차량을 식별할 수 있다. 한 차량에는 여러 부품이 장착되므로 VIN만으로는 부품을 특정할 수 없다. 따라서 `supplier_part_id`를 기본 키로 지정하였다.

`involves`에서는 차대번호와 거래 번호가 각각 후보 키이다. VIN을 기본 키로 지정하고 `sales_id`에 `UNIQUE NOT NULL` 제약을 두어 같은 거래에 차량이 두 대 이상 연결되지 않도록 하였다.

위 가정에서 12개 릴레이션의 비자명한 함수 종속은 모두 결정자가 슈퍼 키이므로 BCNF를 만족한다.

## 물리 스키마

[MySQL 테이블 정의](database/schema.sql)에서 차대번호는 `VARCHAR(17)`, 가격과 연 소득은 `DECIMAL(12, 2)`, 생산일과 입고일, 판매일은 `DATE`로 지정하였다. 그림의 화살표는 외래 키가 참조하는 열을 가리킨다.

![MySQL 테이블 정의와 외래 키](docs/physical_schema.svg)

## 조회 결과와 검증 범위

[C++ 조회 프로그램](src/main.cpp)은 MySQL C API를 사용한다. 메뉴 2와 5에서는 사용자가 입력한 공급 공장명, 부품 생산 기간, 차체 유형을 SQL 매개변수로 전달한다.

[예제 데이터](database/sample_data.sql)에는 차량 30대의 입고 및 판매 기록과 부품 10개의 장착 이력이 포함되어 있다. 각 차량은 입고된 대리점에서 판매된 것으로 설정하였다.

| 메뉴 | 조회 기준 | 예제 결과 |
| --- | --- | --- |
| 1 | 2023년 6월 1일부터 브랜드별 매출, 평균 판매가, 판매 대수를 연도별, 월별, 주별로 집계 | 전체 판매 30대, 총매출 2,214,000 |
| 2 | Getrag Transmission Plant에서 2020-01-01부터 2030-01-01까지 생산한 부품의 장착 차량과 구매자 | 차량 3대, 구매자 3명 |
| 3 | 총매출 상위 2개 브랜드 | Mercedes-Benz 517,000, Porsche 473,000 |
| 4 | 판매 대수 상위 2개 브랜드 | Hyundai와 BMW 각 6대 |
| 5 | 차체 유형별 월간 판매 대수. 연도가 달라도 같은 달은 합산 | 컨버터블 판매량은 7월에 5대로 가장 많았다. |
| 6 | 대리점별 입고일부터 판매일까지의 평균 보유 일수 | 8개 대리점 중 Gwangju Motors가 4일로 가장 짧고 Incheon Auto Square가 135.25일로 가장 길었다. |
| 7 | 부품을 납품한 모델 수가 가장 많은 공급 공장 | Getrag Transmission Plant 3종 |

메뉴 1은 전체 고객, 성별, 소득 구간별로 각각 세 가지 기간 단위를 적용한다. 9개 집계에서 판매 대수와 매출의 합계가 모두 판매 거래 원장과 일치하였다. 주별 집계에는 연도, 월, 주 번호를 함께 사용하므로 두 달에 걸친 주는 월별로 나뉜다.

7개 메뉴의 SQL 15개는 SQLite에서 실행하였으며 MySQL 날짜 함수는 사용자 정의 함수로 대체하였다. 검증 범위는 예제 데이터의 정합성과 조회 결과이다. MySQL 서버 접속과 C API 연동은 검증하지 않았다.

## 실행 방법

MySQL 서버와 클라이언트 개발 파일, C++17 컴파일러가 필요하다. 다음 명령은 `mysql_config`를 사용할 수 있는 Bash 환경에서 `Project2` 디렉터리를 기준으로 실행한다.

### 데이터베이스 생성 및 점검

로컬 MySQL 서버에서 데이터베이스와 테이블을 생성할 수 있는 계정을 사용한다. `schema.sql`은 `automobile_company` 데이터베이스와 테이블을 생성한다. 예제 데이터는 빈 테이블에 한 번만 입력한다.

```bash
read -rp 'MySQL user: ' DB_USER
export DB_USER
mysql -h 127.0.0.1 -u "$DB_USER" -p < database/schema.sql
mysql -h 127.0.0.1 -u "$DB_USER" -p < database/sample_data.sql
mysql -h 127.0.0.1 -u "$DB_USER" -p < database/check_data.sql
```

[정합성 점검 SQL](database/check_data.sql)은 거래 연결 누락, 입고 기록과 판매 상태, 생산부터 판매까지의 날짜 순서, 대리점 일치 여부, 부품 생산일, 전기차용 배터리와 차량 동력원의 일치 여부를 확인한다. 예제 데이터에서는 7개 항목 모두 위반 행이 없었다. 마지막 조회문의 판매 완료 차량 수, 입고 건수, 판매 건수, 차량과 거래의 연결 건수는 각각 30이다.

### 빌드 및 실행

프로그램은 `127.0.0.1:3306`에 접속하며 계정과 비밀번호는 환경 변수에서 읽는다.

```bash
g++ -std=c++17 $(mysql_config --cflags) src/main.cpp -o automobile $(mysql_config --libs)
read -rsp 'MySQL password: ' DB_PASSWORD
echo
DB_PASSWORD="$DB_PASSWORD" ./automobile
unset DB_PASSWORD
```

메뉴 2에서 `Getrag Transmission Plant`, `2020-01-01`, `2030-01-01`을 차례로 입력하면 위 표의 부품 추적 결과를 확인할 수 있다. 메뉴 5의 컨버터블 조회에는 `Convertible`을 입력한다. 프로그램은 메뉴 0으로 종료한다.
