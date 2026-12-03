# 电商客户消费行为分析

该项目分析 3,900 名零售客户在品类、性别、年龄、订阅、折扣与复购上的差异。流程覆盖 Python 数据清洗、MySQL 业务查询和 Power BI 仪表板交付。

![Power BI 客户行为仪表板](../../assets/customer-behavior-dashboard.png)

## 业务问题

- 哪些品类和客群贡献主要收入？
- 订阅客户的平均消费是否更高？
- 什么样的折扣和复购行为值得进一步运营？
- 如何把单表客户快照转换成能被业务快速筛选的仪表板？

## 数据与口径

- 数据源：`customer_shopping_behavior.csv`
- 原始规模：3,900 行、18 个字段
- 客户粒度：每个 `Customer ID` 一行，无重复
- 总销售额：`Purchase Amount (USD)` 求和，为 233,081 美元
- 平均客户消费：59.76 美元；每位客户一行，不等同于订单级客单价
- 缺失评分：37 条；描述统计使用可用评分
- `age_group`：基于 Age 的四分位分箱派生字段

## 工作流

1. 在 **PyCharm** 中读取 CSV，检查字段、统计分布、重复 ID 与缺失值。
2. 对 Review Rating 按品类中位数补全；统一字段命名。
3. 通过 `pd.qcut` 生成年龄组，将购买频率映射为天数。
4. 在 **Navicat / MySQL** 中执行 `q1.sql` 至 `q10.sql`，覆盖性别、订阅、客群、TOP 商品和年龄收入。
5. 在 **Power BI** 中连接清洗数据，制作客户数、平均客户消费、评分、订阅构成、品类收入和年龄收入视图。
6. 导出 Power BI PDF，并核对 KPI、分类合计和筛选结果。

## 核心发现

| 维度 | 结果 | 业务解释 |
|---|---:|---|
| 总销售额 | 233,081 美元 | 3,900 名客户的平均消费为 59.76 美元 |
| 最大品类 | Clothing | 104,264 美元，占总收入 44.7% |
| 第二品类 | Accessories | 74,200 美元，占 31.8% |
| 性别结构 | Male 67.7% / Female 32.3% | 男性是当前收入主体，女性可作为第二增长客群 |
| 订阅与非订阅平均消费 | 59.49 / 59.87 美元 | 两组平均消费差异仅 0.38 美元，订阅本身不能代表更高消费 |
| 高频非订阅客户 | 2,518 人 | 仍有较大的订阅转化空间 |

## Power BI 交付

- [仪表板 PDF](powerbi/customer-behavior-dashboard.pdf)
- [PBIX 源文件](powerbi/customer-behavior-dashboard.pbix)
- [首页截图](../../assets/customer-behavior-dashboard.png)

仪表板顶部展示客户数、平均消费和平均评分；左侧筛选订阅、性别、品类和配送方式；主体展示订阅构成、品类收入、品类销量和年龄组收入。

## 可复现文件

- [Python Notebook](notebooks/customer_behavior_analysis.ipynb)
- [MySQL 查询](sql/)
- [原始 CSV](../../data/04-ecommerce-customer-behavior/customer_shopping_behavior.csv)
- [建表脚本](../../data/04-ecommerce-customer-behavior/schema.sql)
- [项目报告](reports/project-report.pdf)

## 数据限制

这份数据是客户级快照，没有订单时间序列、成本、退货和下一年度消费。因此可以分析客户画像、收入结构和客群差异，但不能直接计算 CLV、净收入或促销 ROI。

