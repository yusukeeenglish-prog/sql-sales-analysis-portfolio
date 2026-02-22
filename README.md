# EC Sales Data Analysis (SQL Portfolio )

使用環境
-Google BigQuery
-Standard SQL

プロジェクト概要：
データセット：架空のECサイトの売上データ
このポートフォリオでは、ECサイトの売上データを想定し、
以下の分析を実施しました。

01_customer_summary.sql
→ 顧客ごとの合計購入金額と購入回数を算出

02_customer_rank_analysis.sql
→ 顧客ごとの購入金額ランキングを作成（RANK関数使用）

03_daily_sales.sql
→ 日別売上の集計

04_monthly_product_sales.sql
→ 月別 × 商品別の売上分析

05_LTV_Analysis.sql
→顧客ごとのLTV

06_purchase_frequency_analysis.sql
→顧客ごとの平均購入間隔

使用技術：
- GROUP BY
- JOIN
- DATE関数
-ウィンドウ関数(RANK)
