## Day 1 · Setup + business questions

**Did**
- Created GitHub, Kaggle and LinkedIn accounts
- Set up Excel; downloaded "Sample - Superstore" from Kaggle (version with Order Date, ~9,994 rows)
- Created the `learning-log` repo
- Explored the columns and wrote 3 business questions

**Lessons**
- A business question leads to a decision, not just a number
- Formula: "Which [group] has the highest/lowest [metric], and what should we do about it?"
- Every question needs a dimension (State, Region, Category, date) and a metric (Sales, Profit, Discount)
- Check the column exists before asking: Quantity is units ordered (demand), not supply
- One row = one product line within an order
- Asking the right questions - 
A business question is one a manager would ask to make a decision, and that your data can actually answer. It’s not “what’s in the data?” but “what should we do?”
- A good one has three parts:

A decision behind it: someone could act on the answer (cut, invest, change a price, fix a process).
Specific: it names what to measure and how to slice it.
Answerable with your columns: if the data doesn’t have it, it’s not a question for this dataset.
A simple formula to start with: “Which [group] has the highest/lowest [metric], and what should we do about it?”

**Final questions (basis for project B1)**
1. Which product sub-categories lose money overall, and is heavy discounting the cause? Should we cap discounts on them?
2. Which states generate high sales but negative profit, and what's driving the losses there?
3. Which months are consistently strongest and weakest for sales and profit, and how should we plan around that?

## Day 2 · Formulas

**Did**
- Relative (A1), absolute ($A$1) and mixed ($A1, A$1) references; F4 to toggle (Cmd + T on Mac)
- SUMIFS, AVERAGEIFS, COUNTIFS on Superstore
- SUMIF vs SUMIFS: different argument order → default to SUMIFS
- Built a region table: Sales, Profit, Margin, Avg Discount, Loss-Making Lines, Share
- Completed 15 formula exercises

**Lessons**
- Bug found: unlocked ranges slid down when dragged, so South and West totals were wrong
  with no error shown → lock data ranges with $
- Put criteria in a cell (T2) instead of typing text, then drag
- Compare rates, not raw counts, when groups differ in size
- Say "consistent with", not "caused by"
- Sanity-check every number: sales can't be negative; you can't add percentages
- Overall margin = SUM(profit) ÷ SUM(sales), not the average of row margins
- Check both direction and size when comparing groups (per line vs margin)
- Label columns precisely ("Order Lines", not "Total Profits")

**Finding: regions**
| Region | Sales | Profit | Margin | Avg Discount | Loss-Making Lines |
|---|---|---|---|---|---|
| Central | $501,240 | $39,706 | 7.9% | 24.0% | 31.9% |
| East | $678,781 | $91,523 | 13.5% | 14.5% | 19.4% |
| South | $391,722 | $46,749 | 11.9% | 14.7% | 16.0% |
| West | $725,458 | $108,418 | 14.9% | 10.9% | 9.9% |

**Other findings (exercises)**
- Total: $2,297,201 sales, $286,397 profit, 12.5% margin
- Lines with discount > 30% lost $125,007
- Biggest single loss: −$6,600 on a 3D printer sold at 70% off
- Central Furniture: $163,797 sales, −$2,871 profit (−1.8% margin)
- Office Supplies margin 17.0%; 33.7% of Furniture lines lose money
- Home Office is the most efficient segment (14.0% margin vs 11.5% Consumer)

## Day 3 · Lookups, logic, dates and text

**Did**
- IF, nested IF, IFERROR
- New columns: Profit Margin, Profit Status (Loss/Profit), Margin Band (Loss/Low/Healthy)
- XLOOKUP with a target-margin table per region + "Not found" fallback
- VLOOKUP version of the same lookup; check column → 0 mismatches
- INDEX/MATCH: the older way to look left
- Dates: YEAR, MONTH, TEXT(date, "mmm"); Days to Ship = Ship Date − Order Date
- Text: MID to pull the year out of Order IDs

**Lessons**
- Boundary bug: `>10%` put exactly 10% in the wrong band → test edge values; use `<` from low to high
- XLOOKUP beats VLOOKUP: looks left, no hard-coded column number, exact match by default
- Always use FALSE in VLOOKUP unless you want approximate match
- MID returns text ("2016"), YEAR returns a number (2016) → wrap in VALUE() to compare
- Debug a formula by testing it in pieces
- ISNUMBER confirms dates are real dates (watch US vs Indian date formats)

**Findings**
- “Central Furniture: $163,797 sales, −$2,871 profit (−1.8% margin).”
- Deep discounts (above 30%) lost $125K, against $286K total profit.
- Central has the highest discounts (24%) and the lowest margin (7.9%).
- Furniture is the weak category: 1 in 3 lines loses money, and Central Furniture runs at −1.8%

**Checks**
- Loss rows = 1,871, matches Day 2 regional counts (741 + 553 + 259 + 318)
- Below + Met target = 9,994 (every row classified)
- Order ID year vs Order Year → 0 mismatches
- Average Days to Ship ≈ 4 days



## Day 4 · Data cleaning

**Did**
- Worked on a copy (`clean` sheet), never the original
- Duplicates: 5,009 unique orders across 9,994 rows (~2 lines per order); repeated Order IDs are normal
- Removed 1 exact duplicate row (all fields identical except Row ID), treated as a double entry
- Blanks: COUNTBLANK per column → 0 in every column
- Data types: ISNUMBER on Sales, Quantity, Discount, Profit → 9,993 / 9,993 real numbers
- Hidden spaces: LEN vs TRIM check → 0
- Built a Discount Band column with VLOOKUP approximate match (sorted lookup table)

**Lessons**
- A duplicate depends on what one row represents
- Hard-coded ranges break when rows change → use Excel Tables (Ctrl + T)
- Know what a passing check should return (9,993, not 0)
- Missing values can hide as "N/A", "-", or 0
- Document every cleaning decision

**Finding**
| Band | Lines | Profit | Margin |
|---|---|---|---|
| 0% | 4,798 | $320,988 | 29.5% |
| 1–20% | 3,803 | $100,785 | 11.9% |
| 21–40% | 459 | −$35,805 | −15.3% |
| Over 40% | 933 | −$99,559 | −77.4% |

Discounts above 20% lose money. Lines over 40% off are 9% of orders but lost ~$100K.
Capping discounts at 20% could protect up to ~$135K (assumes customers still buy).

## Day 5 · Pivot tables, charts and slicers

**Did**
- Turned the clean data into an Excel Table (Ctrl + T) and built pivots from it
- Rebuilt the region table as a pivot: Sum of Sales/Profit, Count of Order ID, Average Discount
- Checked against Day 2: only East changed (the removed duplicate was an East order)
- Built a Category × Region pivot (two dimensions at once)
- Calculated margins next to the pivot (Excel for the web has no calculated fields)
- Made two finding-style charts: margin by discount band, and margin by category × region
- Added slicers for Order Year and Region

**Lessons**
- Never put a row-level margin column in pivot Values: summing or averaging it is wrong
- Two-dimensional views reveal what one-dimension tables hide
- Chart titles state the finding, not the topic
- Bar charts with negative values: set axis label position to Low
- Horizontal bars list from the bottom up: use "Categories in reverse order"
- When data labels show every value, remove the axis and add a subtitle saying what the numbers are
- Colour only what the title is about; mute the rest
- When a tool can't format something, reshape the data (Profit/Loss helper columns)
- Keep charts in the same file as their data, or they become external links
- Slicers filter pivots, not SUMIFS formulas

**Findings: margin by category × region**
| Category | Central | East | South | West | Total |
|---|---|---|---|---|---|
| Furniture | −1.8% | 1.5% | 5.8% | 4.6% | 2.5% |
| Office Supplies | 5.3% | 20.0% | 15.9% | 23.8% | 17.0% |
| Technology | 19.8% | 17.9% | 13.4% | 17.6% | 17.4% |
| All | 7.9% | 13.5% | 11.9% | 14.9% | 12.5% |

- Furniture is under 10% margin in every region; it loses money only in Central (East is next at 1.5%)
- Central trails on two of three categories: Office Supplies earns 5.3% there vs 16–24% elsewhere
- Central Furniture lost money in all four years: −$1,105 (2014), −$231 (2015), −$254 (2016), −$1,281 (2017) = −$2,871
- Consistent but small (~1% of total profit); deep discounts (−$135K) are the bigger problem

## Day 6 · Build B1 (dashboard + GitHub)

**Did**
- Answered all three Day 1 business questions with evidence
- Picked three headline numbers (context, problem, proof) and built a one-page Excel dashboard
- Published B1 to its own repo: README, Dashboard.png, .xlsx
  → https://github.com/swethaamreddy/superstore-profit-analysis

**Findings**
- Q1, sub-categories: Tables (−$17.7K) and Bookcases (−$3.5K) are profitable at ≤20% off
  (11.1%, 8.8% margins) but run −34.1% and −38.9% above it; 176 of 319 Tables lines are discounted >20%
- Q1, Supplies: discounts are low (7.7%); the loss comes from letter openers. None of the 10 products
  makes money (−$2.1K, 2 products = 83%); the rest of Supplies earns +$0.9K
- Q2, states: Texas, Ohio, Pennsylvania, Illinois, North Carolina lose $78K combined, average 28–39% discount,
  never sell at full price; ≤20% lines are profitable in all five; Over 40% lines alone lost $72.4K
- Q3, months: Sep, Nov, Dec peak every year; Feb is slowest but best margin (17.2%);
  Nov's 10.1% margin comes from a few >40% discount orders (3D printer at 70% off: −$6.6K)
- Headline: ≤20% off → 21.8% margin; >20% off → −37.3%; >20% lost $135K vs $286K total profit

**Lessons**
- Test a hypothesis and look for where it breaks (Supplies didn't fit the discount story)
- Materiality: report what changes a decision, note what doesn't, never drop it silently
- An average can look normal while extremes do the damage (November)
- Removing outliers: same rule for every group, or remove only the clear extreme
- Before a number goes on a headline card, check that the parts add up to the whole (−44.2% → −37.3%)
- A recommendation = action + scope + impact + caveat/next step
- Dashboard: headline cards linked to calculation cells, red only for losses, everything aligned
- README.md needs the .md extension to render; image links are case-sensitive

## Day 8 · SQL setup + SELECT / WHERE

**Did**
- Prepared an export copy of the clean sheet: snake_case headers, dates as yyyy-mm-dd
- Installed DB Browser for SQLite; created `superstore.db`; imported the CSV as table `orders`
- First queries: SELECT *, LIMIT, COUNT(*), choosing columns, WHERE, AND

**Data checks (reconciling the database with Excel)**
- COUNT(*) returned 9,994, not 9,993 → cause: a blank row imported from the CSV → deleted it
- Excel row numbers vs data rows: last row 9,995 = 9,994 data rows + 1 header
- typeof() showed discount and profit stored as TEXT (Excel exported $, %, brackets)
  → set columns to General in Excel, re-exported, dropped and re-imported the table
- Final: 9,993 rows, East = 2,847, numeric columns stored as real

**Queries and results**
| Question | Result | Check |
|---|---|---|
| Loss-making lines (profit < 0) | 1,870 | Predicted: 1,871 − the removed loss-making duplicate |
| Lines with no discount | 4,798 | Matches Day 4 band table |
| Central lines with discount > 20% | 643 | |
| Furniture lines that lose money | 713 | ~1 in 3, matches Excel |
| Texas lines that lose money | 486 | Matches exercise #11 |
| Lines discounted 70% or more | 718 | Below the 933 "Over 40%" lines; many binders; includes the 3D printer |

**Lessons**
- Click Write Changes after anything that changes data (DELETE, DROP, import) → like a transaction commit
- typeof() shows how SQLite stored each value; text "numbers" break comparisons and SUMs silently
- Fix data problems at the source (the export), not downstream
- Text values in single quotes ('West'), numbers without quotes (0.2)
- GROUP BY makes piles of matching rows; HAVING filters piles after grouping (WHERE filters rows before)
- Fewer GROUP BY columns → bigger piles → same or more "duplicates", including false ones
- Predict a result before running the query; check it against numbers you already trust

## Day 9 · Sorting and filtering (ORDER BY, DISTINCT, LIKE, IN, BETWEEN)

**Did**
- ORDER BY (ASC/DESC, multiple columns) + LIMIT for top-N lists
- DISTINCT and COUNT(DISTINCT …)
- LIKE with % wildcards (case-insensitive in SQLite; PostgreSQL uses ILIKE)
- IN as a shortcut for many ORs; BETWEEN for inclusive ranges (numbers and yyyy-mm-dd dates)
- 12 practice problems

**Results**
| Question | Result | Check |
|---|---|---|
| Distinct regions / customers / orders / sub-categories | 4 / 793 / 5,009 / 17 | Orders match Day 4 |
| Letter opener lines (LIKE) | 48 | Matches Day 6 pivot |
| Lines in West or East (IN) | 6,050 | 3,203 + 2,847 |
| Loss lines in the 5 problem states (IN) | 1,295 | |
| Discount between 21% and 40% (BETWEEN) | 459 | Matches Day 4 band table |
| Biggest loss overall | 3D printer, −$6,600 | Matches Day 2 |

**Findings**
- 5 worst losses in 2017: 2 printers and 3 binding machines, all at 50–80% off
  (Cubify 3D printer −$3,840, Lexmark laser printer −$3,400, Ibico, Fellowes, GBC binding systems)
  → deep discounts do the most damage on high-price products
- "chair" in the product name (700 lines) ≠ Chairs sub-category (616 lines):
  LIKE caught 126 non-chair lines AND missed 42 real chairs; the net difference (84) hid both errors

**Lessons**
- AND is evaluated before OR → always use brackets when mixing them
- Confirm a prediction by checking the result, don't just state it
- LIKE patterns can over-match and under-match at once; filter on a category column when one exists
- A net difference can hide two opposite errors → count both sides
- Check that a dividing line means something ("70–80%" was arbitrary; >20% came from the data)
- Format results for presentation: ROUND(profit, 0), not −3839.9904

## Day 10 · Aggregates + GROUP BY

**Did**
- Aggregates: COUNT, SUM, AVG, MIN, MAX
- GROUP BY one and two columns (= pivot tables in SQL)
- Aliases (AS), ROUND, ORDER BY on aggregated columns
- Recreated my Excel region table, category × region grid and sub-category ranking in SQL

**Results**
| Region | Order lines | Sales | Profit | Avg discount | Margin |
|---|---|---|---|---|---|
| West | 3,203 | $725,458 | $108,418 | 10.9% | 14.9% |
| East | 2,847 | $678,500 | $91,535 | 14.5% | 13.5% |
| South | 1,620 | $391,722 | $46,749 | 14.7% | 11.9% |
| Central | 2,323 | $501,240 | $39,706 | 24.0% | 7.9% |

- Matches Excel; East reflects the removed duplicate (−1 line, −$281 sales, +$12 profit)
- Central Furniture margin: −1.8% ✓
- Worst sub-categories by profit: Tables, Bookcases, Supplies ✓
- Loss-making lines in East: 552 (predicted: the removed duplicate was a loss line)
- Top 5 states by sales: California, New York, Texas, Washington, Pennsylvania
  → Texas (−$25.7K) and Pennsylvania (−$15.6K) lose money despite high sales;
    Washington sells less than Texas but earns $33K
- Segment average discount: Consumer 15.8%, Corporate 15.8%, Home Office 14.7%
  → Consumer and Corporate have identical discounts but different margins (11.5% vs 13.0%),
    so average discount doesn't explain the segment gap

**Lessons**
- Every SELECT column must be in GROUP BY or inside an aggregate
- Margin = SUM(profit) / SUM(sales), never AVG(profit / sales)
- Integer division trap in SQLite: use 1.0 * COUNT(…) / COUNT(*)
- Send results with queries: the answer is what a manager needs
- Equal averages can hide different extremes → check shares above a threshold (next: CASE)
- Use precise terms: segment ≠ category

  ## Day 11 · HAVING + CASE WHEN

**Did**
- HAVING to filter groups (WHERE filters rows before grouping, HAVING filters groups after)
- CASE WHEN to build discount bands in SQL
- Conditional aggregation: counting and sharing rows that meet a condition, per group
- 7 practice problems

**Query order (how SQL runs it)**
FROM → WHERE → GROUP BY → HAVING → SELECT → ORDER BY → LIMIT

**Results**
| Discount band | Order lines | Loss lines | Loss share | Margin |
|---|---|---|---|---|
| 0% | 4,798 | 0 | 0% | 29.5% |
| 1–20% | 3,803 | 523 | 13.8% | 11.9% |
| 21–40% | 459 | 414 | 90.2% | −15.3% |
| Over 40% | 933 | 933 | 100% | −77.4% |

- Matches Day 4; loss lines total 1,870 = Day 8 ✓
- ≤20% vs >20% margin: 21.8% vs −37.3% = dashboard card ✓
- Sub-categories with negative profit: Tables, Bookcases, Supplies ✓
- States with sales > $100K and negative profit: Texas, Pennsylvania ✓
- Loss share by region matches Day 2 (East unchanged at 19.4% after cleaning)
- Share of lines discounted > 20% by segment: 13.3%–14.2% → too close to explain the segment margin gap
- 88 customers placed 10+ orders; the maximum is 17 orders (37 order lines)

**Finding**
- No full-price order line ever lost money; every line discounted over 40% did

**Lessons**
- CASE stops at the first true condition → order low to high with <=
- Always write ELSE (or use it to catch bad data: ELSE 'CHECK')
- SUM(CASE … THEN 1 ELSE 0 END) and COUNT(CASE … THEN 1 END) both count rows;
  COUNT(CASE … ELSE 0 END) counts every row (0 is not NULL)
- SQLite: SUM(condition), AVG(condition); PostgreSQL: SUM((condition)::int) or COUNT(*) FILTER (WHERE …)
- AVG skips NULLs; COUNT(*) counts all rows, COUNT(column) only non-NULL
  → decide whether NULL means "unknown" or "zero" (COALESCE makes it visible)
- Without ORDER BY, SQL promises no order; ORDER BY can use aggregates like MIN(discount)
- Aliases in HAVING work in SQLite/MySQL but not PostgreSQL → repeat the full expression
- Name columns for what they count: COUNT(*) = order lines, COUNT(DISTINCT order_id) = orders

## Day 12 · NULLs + dates
- Learned IS NULL (never = NULL), COALESCE for defaults and fallback columns, NULLIF to turn '' into NULL; CSV blanks can arrive as '' not NULL
- Dates in SQLite: strftime('%Y' / '%m' / '%Y-%m'), julianday() for days between dates (PostgreSQL: EXTRACT, DATE_TRUNC)
- Results: lines per year 1,992 / 2,102 / 2,587 / 3,312 (= 9,993); sales $484K / $471K / $609K / $733K (= $2,296,920);
  growth — / −2.8% / +29.5% / +20.4%; avg days to ship 3.96 (Same Day 0.04, First 2.18, Second 3.24, Standard 5.01)
- Findings: "Same Day" orders don't always ship the same day; 2015 had more lines but less sales → average sale per line fell
- Mistakes: grouped by order_date (one group per day) instead of year-month; grouped by year-month (48 rows) when the question
  needed month number (12 rows) → GROUP BY level must match the question; first-year growth is unknown (NULL), not 0


  ## Day 13 · SQL practice day
- 12 mixed problems on Superstore (all of Days 8–12), each with a prediction or sanity check
- Results: top customer profit 8,981 (matches Excel); 18 customers never got a discount; 492 products sold in all 4 regions;
  avg order value by segment 449 / 466 / 472; worst month Jan 2015 (−3,281), best Dec 2016 (+17,885);
  biggest city loss Philadelphia (−13,838); only Standard Class takes >5 days (1,824 lines);
  11 customers placed their first order in 2017
- Findings: 24 Same Day lines (4.4%) didn't ship the same day; 26.3% of Furniture sales come from >20% discounts
  (Office Supplies 5.5%, Technology 15.3%); loss share by ship mode is similar (15.8–19.6%), so ship mode isn't a driver;
  sub-categories above the company's average discount: Appliances, Binders, Bookcases, Chairs, Copiers, Machines, Tables
- Repeat mistakes: GROUP BY order_date (one group per day) instead of the month expression; summed profit when the question
  asked for % of sales; ROUND inside HAVING (0.155 rounds to 0.2 and passes a 0.156 threshold)
- Rules: group by exactly the label you show; underline the measure first; round for display, never in a comparison;
  name aliases for what they hold (order_month, deep_disc_sales_pct); single quotes for text ('Same Day')

  ##Day 14
  -Practice Problems

  ## Day 15 · JOINs (Olist)
- Loaded 9 Olist tables into one `olist.db`; counts: orders 99,441, order_items 112,650, customers 99,441, reviews 99,224
- Learned INNER vs LEFT JOIN, aliases, keys and relationships: orders↔customers 1:1 (customer_id), orders↔items 1:many,
  orders↔reviews not truly 1:1 (768 orders with no review, 547 with 2+); LEFT JOIN + IS NULL (or NOT EXISTS) finds missing matches
- Results: SP has ~42% of orders and the top revenue (~5.9M BRL); 96,096 real customers, only 2,997 buy again (3.1% repeat rate);
  775 orders have no items (113,425 = 112,650 + 775); 8.1% of delivered orders arrive late
- Key finding (B2): late orders average 2.57 stars vs 4.29 on time, a 1.7-star drop
- Mistakes: GROUP BY a right-table column after LEFT JOIN (NULLs became one fake group: 548 vs 547); unsummed column in SELECT
  (revenue showed one random item); ELSE 0 inside AVG (late score 0.2); swapped customer_id vs customer_unique_id meaning;
  fan-out: joining items before reviews weights multi-item orders more (4.03 vs 4.09)

  ## Day 16 · Multi-table joins + self joins (Olist)
- Chained 3–4 tables (order_items → products → category translation; orders + customers + items + sellers);
  checked row counts after each join; kept later joins LEFT once a chain uses LEFT JOIN
- Results: top categories by revenue: health_beauty 1.26M, watches_gifts 1.21M, bed_bath_table 1.04M BRL;
  610 products (1,603 items, ~180K BRL, ~1.3% of item revenue) have no category; items JOIN products = LEFT JOIN = 112,650
  (every product_id exists and is unique); SP sellers bring in 10.2M BRL vs 5.9M from SP customers
- Findings (B2): late rate highest in far states (CE 15.3%, BA 14.0%, RJ 13.5%), lowest in SP 5.9% and PR 5.0%;
  64% of items cross state lines and are late 9.0% of the time vs 6.0% same-state; 2,466 seller pairs share a zip code
- Self join: two aliases + a.id < b.id gives each pair once; alternatives: LAG/LEAD for previous rows, window aggregates
  for row vs group, GROUP BY + HAVING for duplicates; self join is for pairs or two related rows side by side
- Mistakes: compared zip codes when the question said state (underline the dimension too); COALESCE fallback taken
  from the right table of a LEFT JOIN (use the left table); explained "count unchanged" wrongly (it means no orphans
  and a one-to-one lookup); two runs disagreed (0 vs 610), so rerun both exactly before trusting either

  ## Day 17 · Subqueries
- Learned single-value subqueries in WHERE / HAVING / SELECT, IN lists, NOT EXISTS, and derived tables in FROM
- Results: Superstore sub-categories above the company's average discount (no hard-coded 0.156): Binders 0.372 … Copiers 0.162;
  32 Olist categories above the average item price (check sample sizes: pcs avg 1,098); 29,100 of 98,666 orders (~29.5%) are above
  the average order value → skewed distribution (a few big orders pull the mean up; report the median too); 0 products never ordered
- Findings (B2): national late rate 8.1%; Ceará 15.3% (~2×), SP 5.9%, PR 5.0%; bigger orders score slightly lower (4.00 vs 4.15),
  about 10× smaller than the late-delivery effect (1.7 stars); review_id isn't unique: one review can cover several orders,
  so orders ↔ reviews is many-to-many (the key is review_id + order_id)
- Mistakes: hard-coded the national rate (10.18) and forgot the delivered filter; AVG in the outer SELECT collapsed all orders to one row;
  HAVING without GROUP BY instead of WHERE; took an average from a table that didn't have the column; joined reviews before summing
  (fan-out doubled totals); WHERE removed the group I wanted to compare; used an alias outside its subquery; no GROUP BY for the label
- Rules: aggregate first, then join; to compare groups, label with CASE and GROUP BY (don't filter); per-order = GROUP BY order_id,
  then average those totals (not AVG over items); never assume an *_id column is unique; NULL reviews stay out of AVG, but report the count
