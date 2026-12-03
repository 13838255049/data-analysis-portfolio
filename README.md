# 数据分析作品集 | 闫鑫明

我使用 SQL、Python/Pandas、MySQL/Navicat 和 Power BI，把业务问题拆成可复核的数据分析流程。这个仓库收录四个案例，包含项目背景、数据口径、查询代码、分析结论、图表和原始报告。

![Power BI 客户行为仪表板](assets/customer-behavior-dashboard.png)

## 项目概览

| 项目 | 业务问题 | 主要工具 | 核心结果 |
|---|---|---|---|
| [电商客户消费行为](projects/04-ecommerce-customer-behavior/README.md) | 哪些客群和品类贡献收入？订阅是否代表更高平均消费？ | Python/Pandas、MySQL、Power BI | 3,900 名客户；销售额 233,081 美元；Clothing 贡献 44.7% |
| [Danny's Diner 餐厅分析](projects/01-dannys-diner/README.md) | 客户消费、频次、商品偏好和会员计划如何变化？ | PostgreSQL、窗口函数、Power BI 辅助可视化 | 总销售额 186 美元；Ramen 销量 8 份；客户 A 为 3 人样本内最高消费客户 |
| [Pizza Runner 配送运营](projects/02-pizza-runner/README.md) | 配送异常、骑手效率、配料成本和收入如何测算？ | MySQL 数据清洗、CTE、窗口函数 | 10 单、14 份披萨；成功送达 8 单；商品收入扣里程成本后剩余 94.44 美元 |
| [Foodie-Fi 订阅增长](projects/03-foodie-fi/README.md) | 客户如何从试用到付费、升级或流失？ | MySQL 事件建模、窗口函数、支付模型 | 1,000 名客户；事件期曾流失率 30.7%；年度升级平均等待 104.62 天 |

## 工具链

- **PyCharm**：组织 Python 分析脚本和 Notebook，完成数据读取、探索、缺失值处理、派生字段与结果复核。
- **Navicat + MySQL**：创建数据库、保存 SQL 查询、验证多表关联、窗口函数和经营指标。
- **Power BI**：连接清洗后的数据，搭建客户行为仪表板并导出 PDF 预览。

## 分析方法

1. 先明确业务问题和分析粒度，再决定查询与图表。
2. 检查重复键、缺失值、脏字段、时间覆盖和一对多关系。
3. 对关键指标记录口径，例如客户数按 `customer_id` 去重、收入按商品价格汇总。
4. 用独立查询或 Python 复算关键结果，避免只依赖单个图表。
5. 把结论写成可执行建议，同时列明数据限制。

## 仓库结构

```text
.
├── assets/                 # 首页和项目图表
├── data/                   # 公开数据与建库脚本
├── projects/               # 四个案例的说明、SQL、图表和报告
├── scripts/                # 结果复核脚本
├── index.html              # 静态作品集首页
└── THIRD_PARTY_NOTICES.md  # 数据与上游项目说明
```

## 重点文件

- [电商项目报告](projects/04-ecommerce-customer-behavior/reports/project-report.pdf)
- [Power BI 仪表板 PDF](projects/04-ecommerce-customer-behavior/powerbi/customer-behavior-dashboard.pdf)
- [Power BI 源文件](projects/04-ecommerce-customer-behavior/powerbi/customer-behavior-dashboard.pbix)
- [Python Notebook](projects/04-ecommerce-customer-behavior/notebooks/customer_behavior_analysis.ipynb)
- [Danny's Diner SQL](projects/01-dannys-diner/sql/queries-postgresql.sql)
- [Pizza Runner SQL](projects/02-pizza-runner/sql)
- [Foodie-Fi SQL](projects/03-foodie-fi/sql)

## 数据来源

Danny's Diner、Pizza Runner 和 Foodie-Fi 来自 [8 Week SQL Challenge](https://8weeksqlchallenge.com/)。电商项目基于 [Amlan Mohanty 的 MIT 开源项目](https://github.com/amlanmohanty1/customer-trends-data-analysis-SQL-Python-PowerBI) 的公开数据与技术流程，分析文档、指标复核、Navicat 查询和 Power BI 看板为本人整理和制作。

