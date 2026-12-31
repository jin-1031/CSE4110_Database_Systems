#include <cstdio>
#include <cstdlib>
#include <limits>
#include <mysql.h>
#include <iostream>
#include <string>
#include <vector>

using namespace std;

// 구조체 선언
struct MyTimeUnit {
    string label;
    string selectFields;
    string groupByFields;
    string orderByFields;
};

// MySQL 연결 생성 함수
MYSQL* connectMySQL() {
    const char* user = getenv("DB_USER");
    const char* password = getenv("DB_PASSWORD");
    if (!user || !*user || !password) {
        cerr << "Set DB_USER and DB_PASSWORD before connecting." << endl;
        return nullptr;
    }
    MYSQL* conn = mysql_init(NULL);
    if (conn == NULL) {
        cout << "MySQL initialization failed." << endl;
        return NULL;
    }

    mysql_options(conn, MYSQL_SET_CHARSET_NAME, "utf8mb4");

    if (!mysql_real_connect(conn, "127.0.0.1", user, password, "automobile_company", 3306, NULL, 0)) {
        cout << "Database connection failed: " << mysql_error(conn) << endl;
        mysql_close(conn);
        return NULL;
    }
    return conn;
}

// MySQL 연결 해제 및 메모리 정리 함수
void disconnectMySQL(MYSQL* conn) {
    if (conn) {
        mysql_close(conn);
    }
}

// 1. Sales Trends
void executeSalesTrendsQuery() {
    MYSQL* conn = connectMySQL(); if (!conn) return;

    MyTimeUnit units[3] = {
        { "YEARLY", "YEAR(s.date)", "YEAR(s.date)", "YEAR(s.date) DESC" },
        { "MONTHLY", "YEAR(s.date), MONTH(s.date)", "YEAR(s.date), MONTH(s.date)", "YEAR(s.date) DESC, MONTH(s.date) DESC" },
        { "WEEKLY", "YEAR(s.date), MONTH(s.date), WEEK(s.date)", "YEAR(s.date), MONTH(s.date), WEEK(s.date)", "YEAR(s.date) DESC, MONTH(s.date) DESC, WEEK(s.date) DESC" }
    };

    for (int i = 0; i < 3; i++) {
        cout << "\n==============================================================================" << endl;
        cout << " [BASE REPORT 1-" << (i + 1) << "] BRAND " << units[i].label << " SALES TRENDS" << endl;
        cout << "==============================================================================" << endl;

        string q = "SELECT b.name, " + units[i].selectFields + ", SUM(s.sale_price), AVG(s.sale_price), COUNT(v.VIN) "
                   "FROM sales_transaction s "
                   "JOIN involves i ON s.sales_id = i.sales_id "
                   "JOIN vehicle v ON i.VIN = v.VIN "
                   "JOIN model m ON v.model_id = m.model_id "
                   "JOIN brand b ON m.brand_id = b.brand_id "
                   "WHERE s.date >= '2023-06-01' "
                   "GROUP BY b.brand_id, b.name, " + units[i].groupByFields +
                   " ORDER BY b.name ASC, " + units[i].orderByFields + ";";

        if (mysql_query(conn, q.c_str()) != 0) {
            cerr << mysql_error(conn) << endl;
        } else {
            MYSQL_RES* res = mysql_store_result(conn);
            if (res) {
                if (i == 0) cout << "Brand        | Year | Total Revenue | Avg Sale Price | UnitsSold" << endl;
                if (i == 1) cout << "Brand        | Year | Month | Total Revenue | Avg Sale Price | UnitsSold" << endl;
                if (i == 2) cout << "Brand        | Year | Month | Week | Total Revenue | Avg Sale Price | UnitsSold" << endl;
                cout << "------------------------------------------------------------------------------" << endl;

                MYSQL_ROW row;
                while ((row = mysql_fetch_row(res))) {
                    if (i == 0) printf("%-12s | %s | %-13s | %-14s | %s\n", row[0], row[1], row[2], row[3], row[4]);
                    else if (i == 1) printf("%-12s | %s | %02d    | %-13s | %-14s | %s\n", row[0], row[1], atoi(row[2]), row[3], row[4], row[5]);
                    else if (i == 2) printf("%-12s | %s | %02d    | %02d   | %-13s | %-14s | %s\n", row[0], row[1], atoi(row[2]), atoi(row[3]), row[4], row[5], row[6]);
                }
                mysql_free_result(res);
            }
        }
    }

    for (int i = 0; i < 3; i++) {
        cout << "\n======================================================================================" << endl;
        cout << " [GENDER DEMOGRAPHIC REPORT 2-" << (i + 1) << "] BRAND " << units[i].label << " TRENDS (BY GENDER)" << endl;
        cout << "======================================================================================" << endl;

        string q = "SELECT b.name, " + units[i].selectFields + ", c.gender, SUM(s.sale_price), AVG(s.sale_price), COUNT(v.VIN) "
                   "FROM sales_transaction s "
                   "JOIN involves i ON s.sales_id = i.sales_id "
                   "JOIN vehicle v ON i.VIN = v.VIN "
                   "JOIN model m ON v.model_id = m.model_id "
                   "JOIN brand b ON m.brand_id = b.brand_id "
                   "JOIN customer c ON s.customer_id = c.customer_id "
                   "WHERE s.date >= '2023-06-01' "
                   "GROUP BY b.brand_id, b.name, " + units[i].groupByFields + ", c.gender "
                   "ORDER BY b.name ASC, " + units[i].orderByFields + ", c.gender ASC;";

        if (mysql_query(conn, q.c_str()) != 0) {
            cerr << mysql_error(conn) << endl;
        } else {
            MYSQL_RES* res = mysql_store_result(conn);
            if (res) {
                if (i == 0) cout << "Brand        | Year | Gender | Total Revenue | Avg Sale Price | UnitsSold" << endl;
                if (i == 1) cout << "Brand        | Year | Month | Gender | Total Revenue | Avg Sale Price | UnitsSold" << endl;
                if (i == 2) cout << "Brand        | Year | Month | Week | Gender | Total Revenue | Avg Sale Price | UnitsSold" << endl;
                cout << "--------------------------------------------------------------------------------------" << endl;

                MYSQL_ROW row;
                while ((row = mysql_fetch_row(res))) {
                    if (i == 0) printf("%-12s | %s | %-6s | %-13s | %-14s | %s\n", row[0], row[1], row[2], row[3], row[4], row[5]);
                    else if (i == 1) printf("%-12s | %s | %02d    | %-6s | %-13s | %-14s | %s\n", row[0], row[1], atoi(row[2]), row[3], row[4], row[5], row[6]);
                    else if (i == 2) printf("%-12s | %s | %02d    | %02d   | %-6s | %-13s | %-14s | %s\n", row[0], row[1], atoi(row[2]), atoi(row[3]), row[4], row[5], row[6], row[7]);
                }
                mysql_free_result(res);
            }
        }
    }

    for (int i = 0; i < 3; i++) {
        cout << "\n===========================================================================================" << endl;
        cout << " [INCOME DEMOGRAPHIC REPORT 3-" << (i + 1) << "] BRAND " << units[i].label << " TRENDS (BY INCOME RANGE)" << endl;
        cout << "===========================================================================================" << endl;

        string q = "SELECT b.name, " + units[i].selectFields + ", "
                   "       CASE WHEN c.annual_income < 50000 THEN 'Under 50K' "
                   "            WHEN c.annual_income BETWEEN 50000 AND 150000 THEN '50K-150K' "
                   "            ELSE 'Over 150K' END AS IncomeRange, "
                   "       SUM(s.sale_price), AVG(s.sale_price), COUNT(v.VIN) "
                   "FROM sales_transaction s "
                   "JOIN involves i ON s.sales_id = i.sales_id "
                   "JOIN vehicle v ON i.VIN = v.VIN "
                   "JOIN model m ON v.model_id = m.model_id "
                   "JOIN brand b ON m.brand_id = b.brand_id "
                   "JOIN customer c ON s.customer_id = c.customer_id "
                   "WHERE s.date >= '2023-06-01' "
                   "GROUP BY b.brand_id, b.name, " + units[i].groupByFields + ", IncomeRange "
                   "ORDER BY b.name ASC, " + units[i].orderByFields + ", IncomeRange ASC;";

        if (mysql_query(conn, q.c_str()) != 0) {
            cerr << mysql_error(conn) << endl;
        } else {
            MYSQL_RES* res = mysql_store_result(conn);
            if (res) {
                if (i == 0) cout << "Brand        | Year | IncomeRange | Total Revenue | Avg Sale Price | UnitsSold" << endl;
                if (i == 1) cout << "Brand        | Year | Month | IncomeRange | Total Revenue | Avg Sale Price | UnitsSold" << endl;
                if (i == 2) cout << "Brand        | Year | Month | Week | IncomeRange | Total Revenue | Avg Sale Price | UnitsSold" << endl;
                cout << "-------------------------------------------------------------------------------------------" << endl;

                MYSQL_ROW row;
                while ((row = mysql_fetch_row(res))) {
                    if (i == 0) printf("%-12s | %s | %-11s | %-13s | %-14s | %s\n", row[0], row[1], row[2], row[3], row[4], row[5]);
                    else if (i == 1) printf("%-12s | %s | %02d    | %-11s | %-13s | %-14s | %s\n", row[0], row[1], atoi(row[2]), row[3], row[4], row[5], row[6]);
                    else if (i == 2) printf("%-12s | %s | %02d    | %02d   | %-11s | %-13s | %-14s | %s\n", row[0], row[1], atoi(row[2]), atoi(row[3]), row[4], row[5], row[6], row[7]);
                }
                mysql_free_result(res);
            }
        }
    }
    disconnectMySQL(conn);
    cout << "\n===========================================================================================" << endl;
}

// 공급 공장과 차체 유형 검색에 사용하는 매개변수 바인딩
void runSearch(MYSQL_STMT* stmt, const string& sql, vector<string> params, int columns) {
    vector<MYSQL_BIND> inputs(params.size());
    for (size_t i = 0; i < params.size(); i++) {
        inputs[i].buffer_type = MYSQL_TYPE_STRING;
        inputs[i].buffer = params[i].data();
        inputs[i].buffer_length = params[i].size();
    }

    char values[4][201] = {};
    unsigned long lengths[4] = {};
    MYSQL_BIND outputs[4] = {};
    for (int i = 0; i < columns; i++) {
        outputs[i].buffer_type = MYSQL_TYPE_STRING;
        outputs[i].buffer = values[i];
        outputs[i].buffer_length = sizeof(values[i]);
        outputs[i].length = &lengths[i];
    }
    if (mysql_stmt_prepare(stmt, sql.c_str(), sql.size()) ||
        mysql_stmt_bind_param(stmt, inputs.data()) || mysql_stmt_execute(stmt) ||
        mysql_stmt_bind_result(stmt, outputs)) {
        cerr << mysql_stmt_error(stmt) << endl;
        return;
    }
    cout << (columns == 4 ? "VIN | Customer Name | Production Date | Supplier Plant" : "Month | Units Sold") << endl;
    int rows = 0;
    int status;
    while ((status = mysql_stmt_fetch(stmt)) == 0) {
        for (int i = 0; i < columns; i++) {
            if (i) cout << " | ";
            cout.write(values[i], lengths[i]);
        }
        cout << '\n';
        rows++;
    }
    if (status != MYSQL_NO_DATA) cerr << mysql_stmt_error(stmt) << endl;
    else if (!rows) cout << "No data found." << endl;
}

// 2. Defective Part Tracking
void executeDefectivePartTrackingQuery() {
    cout << "\n--- 2. Defective Part Tracking (Dynamic Search) ---" << endl;

    cin.clear();
    cin.ignore(numeric_limits<streamsize>::max(), '\n');

    string param_supplier;
    string param_start;
    string param_end;

    cout << ">> Enter Supplier Plant Name: ";
    getline(cin, param_supplier);

    cout << ">> Enter Start Date (YYYY-MM-DD): ";
    getline(cin, param_start);

    cout << ">> Enter End Date (YYYY-MM-DD): ";
    getline(cin, param_end);

    MYSQL* conn = connectMySQL(); if (!conn) return;
    MYSQL_STMT* stmt = mysql_stmt_init(conn);
    if (!stmt) { disconnectMySQL(conn); return; }

    string query = "SELECT v.VIN, c.name, sp.production_date, spl.name "
                   "FROM supplier_part sp "
                   "JOIN supplier_plant spl ON sp.supplier_plant_id = spl.supplier_plant_id "
                   "JOIN install inst ON sp.supplier_part_id = inst.supplier_part_id "
                   "JOIN vehicle v ON inst.VIN = v.VIN "
                   "JOIN involves inv ON v.VIN = inv.VIN "
                   "JOIN sales_transaction s ON inv.sales_id = s.sales_id "
                   "JOIN customer c ON s.customer_id = c.customer_id "
                   "WHERE spl.name = ? AND sp.production_date BETWEEN ? AND ?;";

    runSearch(stmt, query, {param_supplier, param_start, param_end}, 4);
    mysql_stmt_close(stmt);
    disconnectMySQL(conn);
}

// 3 & 4번 쿼리: Top Brands 집계
void executeTopBrandsQuery(bool byRevenue) {
    if (byRevenue) cout << "\n--- 3. Top 2 Brands by Revenue ---" << endl;
    else cout << "\n--- 4. Top 2 Brands by Unit Sales ---" << endl;
    MYSQL* conn = connectMySQL(); if (!conn) return;

    string queryStr = byRevenue ?
        "SELECT b.name, SUM(s.sale_price) AS Perf "
        "FROM sales_transaction s "
        "JOIN involves i ON s.sales_id = i.sales_id "
        "JOIN vehicle v ON i.VIN = v.VIN "
        "JOIN model m ON v.model_id = m.model_id "
        "JOIN brand b ON m.brand_id = b.brand_id GROUP BY b.brand_id, b.name ORDER BY Perf DESC, b.brand_id LIMIT 2;" :

        "SELECT b.name, COUNT(v.VIN) AS Perf FROM sales_transaction s "
        "JOIN involves i ON s.sales_id = i.sales_id "
        "JOIN vehicle v ON i.VIN = v.VIN "
        "JOIN model m ON m.model_id = v.model_id "
        "JOIN brand b ON b.brand_id = m.brand_id GROUP BY b.brand_id, b.name ORDER BY Perf DESC, b.brand_id LIMIT 2;";

    if (mysql_query(conn, queryStr.c_str()) != 0) {
        cerr << mysql_error(conn) << endl;
    } else {
        MYSQL_RES* res = mysql_store_result(conn);
        if (res) {
            cout << "Rank | Brand Name | Value" << endl;
            cout << "---------------------------" << endl;
            MYSQL_ROW row; int rank = 1;
            while ((row = mysql_fetch_row(res))) {
                printf("No.%d | %-12s | %s\n", rank++, row[0], row[1]);
            }
            mysql_free_result(res);
        }
    }
    disconnectMySQL(conn);
}

// 5, 6, 7
void executeAdvancedQueries(int type) {
    MYSQL* conn = connectMySQL(); if (!conn) return;
    string queryStr = "";
    string input_body_style = "";

    if (type == 5) {
        cout << "\n--- 5. Seasonal Sales Patterns ---" << endl;

        cin.clear();
        cin.ignore(numeric_limits<streamsize>::max(), '\n');

        cout << ">> Enter Vehicle Body Style: ";
        getline(cin, input_body_style);

        queryStr = "SELECT MONTH(s.date), COUNT(*) "
                   "FROM sales_transaction s "
                   "JOIN involves i ON s.sales_id = i.sales_id "
                   "JOIN vehicle v ON i.VIN = v.VIN "
                   "JOIN model m ON v.model_id = m.model_id "
                   "WHERE m.body_style = ? "
                   "GROUP BY MONTH(s.date) "
                   "ORDER BY COUNT(*) DESC, MONTH(s.date);";
        MYSQL_STMT* stmt = mysql_stmt_init(conn);
        if (stmt) {
            runSearch(stmt, queryStr, {input_body_style}, 2);
            mysql_stmt_close(stmt);
        }
        disconnectMySQL(conn);
        return;

    } else if (type == 6) {
        cout << "\n--- 6. Dealer Inventory Efficiency ---" << endl;
        queryStr = "SELECT d.name, AVG(DATEDIFF(s.date, inv.arrival_date)) "
                   "FROM inventory inv "
                   "JOIN vehicle v ON inv.VIN = v.VIN "
                   "JOIN involves i ON v.VIN = i.VIN "
                   "JOIN sales_transaction s ON i.sales_id = s.sales_id "
                   "JOIN dealer d ON inv.dealer_id = d.dealer_id GROUP BY d.dealer_id, d.name ORDER BY AVG(DATEDIFF(s.date, inv.arrival_date)) DESC;";
    } else if (type == 7) {
        cout << "\n--- 7. Supplier Coverage ---" << endl;
        queryStr = "SELECT spl.name, COUNT(DISTINCT m.model_id) "
                   "FROM supplier_plant spl "
                   "JOIN supplier_part sp ON spl.supplier_plant_id = sp.supplier_plant_id "
                   "JOIN install inst ON sp.supplier_part_id = inst.supplier_part_id "
                   "JOIN vehicle v ON inst.VIN = v.VIN "
                   "JOIN model m ON v.model_id = m.model_id GROUP BY spl.supplier_plant_id, spl.name ORDER BY COUNT(DISTINCT m.model_id) DESC, spl.supplier_plant_id LIMIT 1;";
    }

    if (mysql_query(conn, queryStr.c_str()) != 0) {
        cerr << mysql_error(conn) << endl;
    } else {
        MYSQL_RES* res = mysql_store_result(conn);
        if (res) {
            MYSQL_ROW row;
            while ((row = mysql_fetch_row(res))) {
                if (type == 6) printf("Dealer: %-30s | Avg Retention: %s Days\n", row[0], row[1]);
                if (type == 7) printf("Top Supplier: %-30s | Covered Models: %s\n", row[0], row[1]);
            }
            mysql_free_result(res);
        }
    }
    disconnectMySQL(conn);
}

int main() {
    while (true) {
        cout << "\n=============================================" << endl;
        cout << "   Automobile DB Application System (2026)   " << endl;
        cout << "=============================================" << endl;
        cout << "1. Sales Trends" << endl;
        cout << "2. Defective Part Tracking" << endl;
        cout << "3. Top 2 Brands by Revenue" << endl;
        cout << "4. Top 2 Brands by Unit Sales" << endl;
        cout << "5. Seasonal Sales Patterns" << endl;
        cout << "6. Dealer Inventory Efficiency" << endl;
        cout << "7. Supplier Coverage" << endl;
        cout << "0. Exit" << endl;
        cout << "=============================================" << endl;
        cout << "Enter your choice: ";
        int choice;
        if (!(cin >> choice) || choice == 0) break;

        switch (choice) {
            case 1: executeSalesTrendsQuery(); break;
            case 2: executeDefectivePartTrackingQuery(); break;
            case 3: executeTopBrandsQuery(true); break;
            case 4: executeTopBrandsQuery(false); break;
            case 5: case 6: case 7: executeAdvancedQueries(choice); break;
            default: cout << "Please enter a valid menu number." << endl;
        }
    }
    return 0;
}
