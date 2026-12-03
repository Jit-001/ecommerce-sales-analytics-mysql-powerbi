#### DAX Measures used in this E-commerce Sales & Customer Analytics Dashboard



###### \-- KPIs



* *Net Sales = sum(fact\_orders\[NetSales])*



* *Gross Sales = sum(fact\_orders\[GrossSales])*



* *Total Customers = DISTINCTCOUNT(fact\_orders\[CustomerKey])*



* *Total Orders = DISTINCTCOUNT(fact\_orders\[OrderId])*



* *Units Sold = sum(fact\_orders\[Quantity])*



* *Total Discount = sum(fact\_orders\[DiscountAmount])*



* *AOV = DIVIDE(\[Net Sales], \[Total Orders])*





###### \-- Sales Analysis Over Time



* *YTD Sales = TOTALYTD(\[Net Sales], dim\_date\[FullDate])*



* *QTD Sales = TOTALQTD(\[Net Sales], dim\_date\[FullDate])*



* *MTD Sales = TOTALMTD(\[Net Sales], dim\_date\[FullDate])*



* *Previous Month Sales = CALCULATE(*

&#x20;   *\[Net Sales],*

&#x20;   *DATEADD(*

&#x20;       *dim\_date\[FullDate],*

&#x20;       *-1,*

&#x20;       *MONTH*

&#x20;   *)*

*)*



* *MoM % Growth = DIVIDE(*

&#x20;   *\[Net Sales] - \[Previous Month Sales],*

&#x20;   *\[Previous Month Sales],*

&#x20;   *0*

*)*





###### \-- Dynamic Title



* *Title\_Category = SELECTEDVALUE(dim\_product\[Category], "All Category")*



* *Title\_Region = SELECTEDVALUE(dim\_geography\[Region], "All Regions")*





###### \-- Payment Method usages contribution



* *Payment Method Usage % =* 

&#x20;   *VAR \_OverAllCustomers = CALCULATE(\[Total Customers], REMOVEFILTERS(dim\_payment\[PaymentMethod]))*

&#x20;   *RETURN*

&#x20;   *DIVIDE(\[Total Customers], \_OverAllCustomers)*





###### \-- Region contribution



* *Region Contribution % =* 

&#x20;   *VAR \_OverAllSales = CALCULATE(\[Net Sales], REMOVEFILTERS(dim\_geography\[Region]))*

&#x20;   *RETURN*

&#x20;   *DIVIDE(\[Net Sales], \_OverAllSales)*





###### \-- Product Rank by Sales



* *Product\_Rank\_By\_Sales =* 

&#x20;   *RANKX(*

&#x20;       *ALL(dim\_product\[SKU]),*

&#x20;       *\[Net Sales],*

&#x20;       *,*

&#x20;       *DESC,*

&#x20;       *Dense*

&#x20;   *)*

