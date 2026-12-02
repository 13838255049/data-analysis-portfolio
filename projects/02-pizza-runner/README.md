# Pizza Runner 配送运营分析

该项目分析订单、骑手、配送时长、配料消耗和收入成本。核心工作是把带单位的脏字段转换成可计算的数值，并区分订单级与披萨明细粒度。

![骑手成功订单](visuals/c1-successful-orders.png)

## 数据范围

- 10 个订单
- 14 份披萨
- 4 名骑手
- 6 张经营表
- 方言：MySQL 8.0

## 数据清洗

- `exclusions`、`extras` 和 `cancellation` 中的空串与文本 `null` 统一为 NULL。
- 从 `distance` 提取公里数，从 `duration` 提取分钟数。
- 一对多关联时先按 `order_id` 去重，避免订单级指标重复计数。
- 将烤制配料的多值文本展开为披萨与配料明细。

## 核心结果

| 指标 | 结果 |
|---|---:|
| 成功送达 | 8 单 / 12 份 |
| 取消订单 | 2 单 |
| 全部订单商品收入 | 160 美元 |
| 成功送达收入 | 138 美元 |
| 骑手里程成本 | 43.56 美元 |
| 扣除里程成本后剩余 | 94.44 美元 |
| 配送量最高骑手 | Runner 1，4 个成功订单 |

订单 8 的 23.4 km / 15 min 对应 93.6 km/h，明显高于其他订单，应在运营看板中作为异常速度处理，而不是当作正常效率。

## 文件

- [SQL 查询目录](sql/)
- [数据与建表脚本](../../data/02-pizza-runner/schema_and_data.sql)
- [项目报告](reports/project-report.pdf)
- [骑手效率图](visuals/c1-successful-orders.png)
- [配料消耗图](visuals/c2-ingredient-consumption.png)

## 限制

订单样本很小，配送时长与距离不适合推导稳定服务水平；取消原因和评分字段不完整，无法进行完整的服务质量评分或因果分析。

