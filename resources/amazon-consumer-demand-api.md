# Amazon Consumer Demand Endpoints (10)

**Amazon Domains**: 1=US, 2=UK, 3=DE, 4=FR, 6=CA, 7=JP, 8=ES, 9=IT, 10=MX, 11=AE, 12=AU, 13=BR, 14=SA

**Endpoints in this file**: ConsumerDemandMarketSearch, ConsumerDemandSearch, ConsumerDemandProductRequest, UnmetDemandRequest, UnmetDemandSearchFromName, UnmetDemandTrend, UnmetDemandKeywords, UnmetDemandReviewInsights, UnmetDemandReturnReasons, UnmetDemandTopProducts

> Live verification 2026-12-18: all 10 endpoints returned `Code=0` with real data on `--domain 1` (US). The whole family is **US-only** — a domain-2 probe returned `Code=401 The requested API is not available`. Always pass `--domain 1`.
> For common reference, see [`_common.md`](./_common.md): CLI call template, Domain table, error codes, response structure, rate limits & concurrency. This document covers only parameters and fields unique to the Amazon consumer-demand endpoints.

---

## Table of Contents

- [1. Consumer demand](#1-consumer-demand)
  - [1.1 Consumer demand market search (ConsumerDemandMarketSearch)](#11-consumer-demand-market-search-consumerdemandmarketsearch)
  - [1.2 Consumer demand search (ConsumerDemandSearch)](#12-consumer-demand-search-consumerdemandsearch)
  - [1.3 Top products under a consumer demand (ConsumerDemandProductRequest)](#13-top-products-under-a-consumer-demand-consumerdemandproductrequest)
- [2. Unmet demand](#2-unmet-demand)
  - [2.1 Unmet demand filter (UnmetDemandRequest)](#21-unmet-demand-filter-unmetdemandrequest)
  - [2.2 Unmet demand name search (UnmetDemandSearchFromName)](#22-unmet-demand-name-search-unmetdemandsearchfromname)
  - [2.3 Unmet demand monthly trend (UnmetDemandTrend)](#23-unmet-demand-monthly-trend-unmetdemandtrend)
  - [2.4 Unmet demand keywords (UnmetDemandKeywords)](#24-unmet-demand-keywords-unmetdemandkeywords)
  - [2.5 Unmet demand review insights (UnmetDemandReviewInsights)](#25-unmet-demand-review-insights-unmetdemandreviewinsights)
  - [2.6 Unmet demand return reasons (UnmetDemandReturnReasons)](#26-unmet-demand-return-reasons-unmetdemandreturnreasons)
  - [2.7 Unmet demand top products (UnmetDemandTopProducts)](#27-unmet-demand-top-products-unmetdemandtopproducts)

---

## 1. Consumer demand

Consumer-demand endpoints describe **demand-side markets** (what shoppers are looking for) rather than product-side categories. A demand carries a `DemandId` used by all follow-up endpoints in this file.

### 1.1 Consumer demand market search (ConsumerDemandMarketSearch)

- **Endpoint description**: Filter consumer-demand markets by multi-dimensional metrics; returns the demand and its market indicators (demand-side market discovery).
- **Credits consumed**: 25
- **Supported domains**: 1(us) — US only
- **Request parameters**: All parameters are optional. Every metric accepts a `<ResponseField>Min` / `<ResponseField>Max` pair (PascalCase response-field name + `Min`/`Max` — verified live 2026-12-18: `SearchVolume90Min` shrank the result set from 100 rows to 3; `AverageProductSaleCount360Min` filtered out rows below the threshold).
  | Parameter | Type | Required | Description |
  |------|------|------|------|
  | NodeId | String | No | Category NodeId — restricts to this category and its sub-categories; empty = cross-category |
  | SearchVolume90Min / SearchVolume90Max | Integer | No | 90-day search volume range (verified live) |
  | AverageProductSaleCount360Min / AverageProductSaleCount360Max | Integer | No | Average product sales volume in recent 360 days (verified live: Min) |
  | AverageProductSaleAmount360Min / AverageProductSaleAmount360Max | Number | No | Average product sales amount in recent 360 days (USD) |
  | AdvertisingProductRatioMin / AdvertisingProductRatioMax | Number | No | Advertising product ratio (0–100 %) |
  | Top100AveragePriceMin / Top100AveragePriceMax | Number | No | Average price of Top100 products (USD) |
  | AverageSearchConversionRateMin / AverageSearchConversionRateMax | Number | No | Average search conversion rate (0–100 %) |
  | PageIndex | Integer | No | Page index (starts at 1; live: `PageIndex=2` returned a distinct page from page 1) |
  | AmzSite | String | No | Amazon site (US only for this family) |
  > Other filter pairs follow the same `<ResponseField>Min/Max` naming: `SearchVolumeGrowthRate90Min/Max`, `Top100ProductCountMin/Max`, `Top5ProductClickShare90Min/Max`, `Top20ProductClickShare90Min/Max`, `Top100BrandCountMin/Max`, `Top5BrandClickShareMin/Max`, `Top20BrandClickShareMin/Max`, `Top100AverageRatingsCountMin/Max`, `Top100AverageStarMin/Max`, `Top3ProductClickShareMin/Max`, `Top3ProductSaleShareMin/Max`, `ThreeMonthNewProductCountMin/Max`, `ThreeMonthNewProductListingMonthlySaleCountMin/Max`, `ThreeMonthNewProductListingMonthlySaleAmountMin/Max`, `ThreeMonthNewProductAveragePriceMin/Max`, `ThreeMonthNewProductAverageRatingsCountMin/Max`, `ThreeMonthNewProductAverageStarMin/Max`, `Top5KeywordSearchConversionRateMin/Max`, `Top10KeywordSearchConversionRateMin/Max`, `Top20KeywordSearchConversionRateMin/Max`, `MonopolyTop3ProductSaleShareMin/Max`, `MonopolyTop3BrandSaleShareMin/Max`, `MonopolyTop3SellerSaleShareMin/Max`.
- **Usage example**:
  ```bash
  # All filters optional
  sorftime api ConsumerDemandMarketSearch '{}' --domain 1

  # Filter: 90-day search volume >= 50,000,000, page 1
  sorftime api ConsumerDemandMarketSearch '{"SearchVolume90Min": 50000000, "PageIndex": 1}' --domain 1
  ```
- **Response data**: `Data` is directly an array of demand-market objects (no `Items` wrapper):
  - `DemandId`: Demand ID (UUID) — pass to the follow-up endpoints in this file.
  - `Name`: Demand name (e.g. `stress cube`).
  - `PeakSeason`: Peak season (e.g. `3月` / `均衡`).
  - `AverageProductSaleCount360` / `AverageProductSaleAmount360`: Average product sales volume/amount over 360 days.
  - `SearchVolume90` / `SearchVolumeGrowthRate90`: 90-day search volume and growth rate (%).
  - `AdvertisingProductRatio`: Share of advertising products (0–100 %).
  - `Top100ProductCount`: Number of Top100 products.
  - `Top5ProductClickShare90` / `Top20ProductClickShare90`: Top5 / Top20 product click share.
  - `Top100AveragePrice` / `Top100BrandCount` / `Top5BrandClickShare` / `Top20BrandClickShare`: Top100 price and brand concentration indicators.
  - `Top100AverageRatingsCount` / `Top100AverageStar` / `Top100EarliestListingDate` / `Top100LatestListingDate`: Top100 quality and listing-age indicators.
  - `Top3ProductClickShare` / `Top3ProductSaleShare`: Top3 concentration shares.
  - `ThreeMonthNewProduct*`: New-product (≤3 months) count / listing sales volume / sales amount / average price / review count / star rating.
  - `AverageSearchConversionRate`, `Top5KeywordSearchConversionRate`, `Top10KeywordSearchConversionRate`, `Top20KeywordSearchConversionRate`: conversion indicators.
  - `MonopolyTop3ProductSaleShare`, `MonopolyTop3BrandSaleShare`, `MonopolyTop3SellerSaleShare`: Top3 monopoly shares.

### 1.2 Consumer demand search (ConsumerDemandSearch)

- **Endpoint description**: Query Amazon consumer demands by category NodeId, ASIN or keyword; returns a consumer-demand list (locate the demand market from a known clue).
- **Credits consumed**: 10
- **Supported domains**: 1(us) — US only
- **Request parameters**:
  | Parameter | Type | Required | Description |
  |------|------|------|------|
  | QueryType | Integer | Yes | Query type: 1 = by NodeId, 2 = by ASIN, 3 = by keyword |
  | Name | String | Yes | Query value: for QueryType=1 / 2, a comma-separated list of up to 10 NodeIds / ASINs; for QueryType=3, an English keyword |
  | PageIndex | Integer | No | Page number, default 1 |
  | AmzSite | String | No | Amazon site (US only for this family) |
- **Usage example**:
  ```bash
  sorftime api ConsumerDemandSearch '{"QueryType": 3, "Name": "yoga mat"}' --domain 1
  ```
- **Response data**: `Data` is directly an array of demand-market objects with the same shape as `ConsumerDemandMarketSearch` (live: 100 rows returned for a keyword query).

### 1.3 Top products under a consumer demand (ConsumerDemandProductRequest)

- **Endpoint description**: Query the product list with the highest click volume under a specified consumer demand (who is capturing this demand, price and competition landscape).
- **Credits consumed**: 25
- **Supported domains**: 1(us) — US only
- **Request parameters**:
  | Parameter | Type | Required | Description |
  |------|------|------|------|
  | DemandId | String | Yes | Consumer demand ID from `ConsumerDemandMarketSearch` or `ConsumerDemandSearch` |
  | PageIndex | Integer | No | Page number, default 1 |
  | AmzSite | String | No | Amazon site (US only for this family) |
- **Usage example**:
  ```bash
  sorftime api ConsumerDemandProductRequest '{"DemandId": "dfecfecfa9701de73a08867d7bcd3bc0"}' --domain 1
  ```
- **Response data**: `Data` is directly an array of product objects (live: 52 rows):
  - `ASIN` / `Title` / `Photo` (array of image URLs) / `Brand`
  - `ListingMonthlySaleCount` / `ListingMonthlySaleAmount` / `Price` / `Profit` / `FBAFee`
  - `ClickCount90` / `ClickShare90`: 90-day click volume and click share (%)
  - `OnlineDate` / `FulfillmentType` / `StoreName` / `SellerCount`
  - `Ratings` / `RatingsCount` / `MonthlyRatingRate` / `MonthlyGoodRatingRate`

---

## 2. Unmet demand

Unmet-demand endpoints cover **unmet consumer demand** (needs shoppers express but products do not satisfy). A `DemandId` from the list endpoints is required by the detail endpoints.

### 2.1 Unmet demand filter (UnmetDemandRequest)

- **Endpoint description**: Query unmet consumer demands. With `NodeId`, returns all demands under that category; without `NodeId`, cross-category search. Supports filtering by search volume, growth rate, purchase and session metrics.
- **Credits consumed**: 25
- **Supported domains**: 1(us) — US only
- **Request parameters**:
  | Parameter | Type | Required | Description |
  |------|------|------|------|
  | NodeId | String | No | Category NodeId (optional; without it the search is cross-category) |
  | SearchVolumeMin / SearchVolumeMax | Integer | No | Monthly search volume range |
  | SearchVolumeGrowthRateMin / SearchVolumeGrowthRateMax | Number | No | Monthly search volume growth rate range (%) |
  | ClickGrowthRateMin / ClickGrowthRateMax | Number | No | Click growth rate range (%) |
  | PurchaseCountMin / PurchaseCountMax | Integer | No | Monthly purchase count range |
  | PurchaseRateMin / PurchaseRateMax | Number | No | Purchase rate range (%) |
  | SessionClickCountMin / SessionClickCountMax | Integer | No | Session click count range |
  | SessionClickRateMin / SessionClickRateMax | Number | No | Session click rate range (%) |
  | SessionPurchaseClickCountMin / SessionPurchaseClickCountMax | Integer | No | Session purchase click count range |
  | SessionPurchaseRateMin / SessionPurchaseRateMax | Number | No | Session purchase rate range (%) |
  | SessionSearchConversionRateMin / SessionSearchConversionRateMax | Number | No | Session search conversion rate range (%) |
  | PageIndex | Integer | No | Page index, default 1 (20 items per page) |
  | AmzSite | String | No | Amazon site (US only for this family) |
  > Filter names follow the response-field names + `Min`/`Max` (PascalCase; `SearchVolumeMin` verified live 2026-12-18: the call succeeded and returned filtered rows). Live 2026-12-18: bare `{}` succeeds (TotalCount ≈ 86,975); `{"SearchVolumeMin": 500000, "PageIndex": 1}` accepted. A probe with `NodeId` 172282 / 3977011 returned `Code=11 No data available` — use a valid leaf NodeId from `CategoryTree` / `CategorySearchFromName`.
- **Usage example**:
  ```bash
  sorftime api UnmetDemandRequest '{}' --domain 1
  sorftime api UnmetDemandRequest '{"SearchVolumeMin": 500000, "PageIndex": 1}' --domain 1
  ```
- **Response data**: `Data` = `{TotalCount, TotalPage, Items[]}`. Each item:
  - `DemandId` / `DemandName` / `KeywordCount`
  - `SearchVolume` / `SearchVolumeGrowthRate` / `ImpressionCount` / `ClickCount` / `ClickGrowthRate` / `ClickRate`
  - `PurchaseCount` / `PurchaseRate` / `SearchConversionRate`
  - `SessionSearchVolume*` / `SessionClickCount` / `SessionClickRate` / `SessionPurchaseClickCount` / `SessionPurchaseRate` / `SessionSearchConversionRate`
  - `Top100ClickCount` / `Top100SearchClickRate` / `Top100MonthlySalesVolume` / `Top100AveragePrice` / `Top100AverageRating` / `Top100AverageReviewCount`

### 2.2 Unmet demand name search (UnmetDemandSearchFromName)

- **Endpoint description**: Fuzzy-search unmet consumer demand by demand name; returns the same structure as `UnmetDemandRequest`.
- **Credits consumed**: 25
- **Supported domains**: 1(us) — US only
- **Request parameters**:
  | Parameter | Type | Required | Description |
  |------|------|------|------|
  | DemandName | String | Yes | Demand name for fuzzy matching (e.g. `ps5 controller`) |
  | PageIndex | Integer | No | Page index, default 1 |
  | AmzSite | String | No | Amazon site (US only for this family) |
- **Usage example**:
  ```bash
  sorftime api UnmetDemandSearchFromName '{"DemandName": "ps5 controller"}' --domain 1
  ```
- **Response data**: Same `{TotalCount, TotalPage, Items[]}` shape as `UnmetDemandRequest`.

### 2.3 Unmet demand monthly trend (UnmetDemandTrend)

- **Endpoint description**: Monthly trend of a selected metric for an unmet demand; returns up to two years of monthly values (one metric per call).
- **Credits consumed**: 25
- **Supported domains**: 1(us) — US only
- **Request parameters**:
  | Parameter | Type | Required | Description |
  |------|------|------|------|
  | DemandId | String | Yes | `DemandId` from an unmet-demand list |
  | TrendIndex | Integer | Yes | Metric: 0=search volume, 1=search conversion rate, 2=avg sales, 3=avg price, 4=top5 avg price, 5=product count, 6=product count 80% click, 7=new product count, 8=top5 click share, 9=top20 click share, 10=top5 brand share, 11=top20 brand share, 12=seller/vendor count, 13=brand count, 14=avg rating |
  | AmzSite | String | No | Amazon site (US only for this family) |
- **Usage example**:
  ```bash
  sorftime api UnmetDemandTrend '{"DemandId": "017ae687f3d0a9b98b1dda7bc5bbec30", "TrendIndex": 0}' --domain 1
  ```
- **Response data**: `Data` is a **flat array of alternating `[yyyymmdd, value]` pairs** (month-end date, metric value), e.g. `[20241231, 3215033, 20250131, 1773685, ...]` — 23 monthly points (2024-12 → 2026-10) observed live on 2026-12-18.

### 2.4 Unmet demand keywords (UnmetDemandKeywords)

- **Endpoint description**: Related keywords and metrics for an unmet consumer demand (for title, bullet points and ad layout).
- **Credits consumed**: 25
- **Supported domains**: 1(us) — US only
- **Request parameters**:
  | Parameter | Type | Required | Description |
  |------|------|------|------|
  | DemandId | String | Yes | `DemandId` from an unmet-demand list |
  | PageIndex | Integer | No | Page index, default 1 (20 items per page) |
  | AmzSite | String | No | Amazon site (US only for this family) |
- **Usage example**:
  ```bash
  sorftime api UnmetDemandKeywords '{"DemandId": "017ae687f3d0a9b98b1dda7bc5bbec30"}' --domain 1
  ```
- **Response data**: `Data` = `{TotalCount, TotalPage, Items[]}`. Each item:
  - `Keyword` / `SearchVolume` / `SearchRank` / `SearchVolumeGrowthRate`
  - `ClickCount` / `ClickShare` / `ClickGrowthRate` / `SearchClickRate`
  - `PurchaseCount` / `PurchaseRate`
  - `PeakSeason` / `CpcExactBid` / `CompetitorCount`
  - `SessionSearchVolume*` / `SessionSearchClickCount` / `SessionSearchClickRate` / `SessionSearchPurchaseClickCount` / `SessionSearchPurchaseRate` / `SessionSearchConversionRate`

### 2.5 Unmet demand review insights (UnmetDemandReviewInsights)

- **Endpoint description**: Buyer review insights for an unmet demand — themes, mention percentage, summaries and a six-month trend, split by sentiment.
- **Credits consumed**: 25
- **Supported domains**: 1(us) — US only
- **Request parameters**:
  | Parameter | Type | Required | Description |
  |------|------|------|------|
  | DemandId | String | Yes | `DemandId` from an unmet-demand list |
  | Sentiment | Integer | No | 1 = positive, 2 = negative (official description marks it required; live 2026-12-18: omitting it also returned `Code=0` — pass it explicitly to select the side) |
  | AmzSite | String | No | Amazon site (US only for this family) |
- **Usage example**:
  ```bash
  sorftime api UnmetDemandReviewInsights '{"DemandId": "017ae687f3d0a9b98b1dda7bc5bbec30", "Sentiment": 2}' --domain 1
  ```
- **Response data**: `Data` is an array of theme objects:
  - `Theme`: theme name (e.g. `Durability`)
  - `MentionPercent`: mention percentage (%)
  - `Top25ProductPercentTrend` / `AllProductPercentTrend`: flat arrays of alternating `[yyyymm, percent]` pairs (6 months)
  - `SubThemes`: array of `{SubTheme, MentionPercent, Summary}` (representative buyer quotes in `Summary`)

### 2.6 Unmet demand return reasons (UnmetDemandReturnReasons)

- **Endpoint description**: Return-reason analysis for an unmet demand — based on the last 6 statistical months, returns return-reason themes, mention rate and theme trend.
- **Credits consumed**: 20
- **Supported domains**: 1(us) — US only
- **Request parameters**:
  | Parameter | Type | Required | Description |
  |------|------|------|------|
  | DemandId | String | Yes | `DemandId` from an unmet-demand list |
  | AmzSite | String | No | Amazon site (US only for this family) |
- **Usage example**:
  ```bash
  sorftime api UnmetDemandReturnReasons '{"DemandId": "017ae687f3d0a9b98b1dda7bc5bbec30"}' --domain 1
  ```
- **Response data**: `Data` is an array of theme objects: `Theme`, `MentionPercent`, `AllProductPercentTrend` (flat `[yyyymm, percent]` pairs). Live: 10 themes returned.

### 2.7 Unmet demand top products (UnmetDemandTopProducts)

- **Endpoint description**: Top 100 products by click count under an unmet demand in the last 90 days.
- **Credits consumed**: 25
- **Supported domains**: 1(us) — US only
- **Request parameters**:
  | Parameter | Type | Required | Description |
  |------|------|------|------|
  | DemandId | String | Yes | `DemandId` from an unmet-demand list |
  | PageIndex | Integer | No | Page index, default 1 (20 items per page, max 5 pages) |
  | AmzSite | String | No | Amazon site (US only for this family) |
- **Usage example**:
  ```bash
  sorftime api UnmetDemandTopProducts '{"DemandId": "017ae687f3d0a9b98b1dda7bc5bbec30"}' --domain 1
  ```
- **Response data**: `Data` is an array of product objects (live: 99 rows):
  - `ASIN` / `ProductName` / `Photo` / `Brand`
  - `ClickCount` / `SearchClickShare`
  - `MonthlySalesVolume` / `MonthlySalesAmount` / `ActualPrice` / `Profit` / `FbaFee`
  - `PublishDate` / `ShippingType` / `SellerName` / `FollowCount`
  - `Rating` / `ReviewCount` / `MonthlyReviewRate` / `MonthlyPositiveRate`
