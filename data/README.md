# 数据与复现

## 目录

| 项目 | 数据文件 | 导入方式 |
|---|---|---|
| Danny's Diner | `01-dannys-diner/schema_and_data.sql` | 在 PostgreSQL 中执行建表与插入语句 |
| Pizza Runner | `02-pizza-runner/schema_and_data.sql` | 在 MySQL 8.0 中执行完整建库脚本 |
| Foodie-Fi | `03-foodie-fi/schema_and_data.sql` | 在 MySQL 8.0 中执行完整建库脚本 |
| 电商客户行为 | `04-ecommerce-customer-behavior/customer_shopping_behavior.csv` | 原始数据，在 Navicat 中导入 MySQL 表 `customer` |
| 电商客户行为（清洗版） | `04-ecommerce-customer-behavior/customer_clean.csv` | 已完成评分补全、年龄分组和购买频率映射 |

## 推荐运行顺序

1. 先执行项目对应的建表脚本。
2. 在 Navicat 中执行项目目录下的 SQL 查询。
3. 对关键总额、客户数和比例使用独立查询复算。
4. 电商项目可先运行 Notebook 生成 `age_group` 与 `purchase_frequency_days`，再导入数据库；也可直接使用清洗版 CSV 复核结果。

原始数据和上游项目来源见仓库根目录的 `THIRD_PARTY_NOTICES.md`。

