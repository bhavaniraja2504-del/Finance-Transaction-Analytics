Create Database Finance_Analytics_db;

USE Finance_Analytics_db;

Select * From Finance;

Select * From Customers;

Select 'Finance' as table_name,
Count (*) AS Total_records From Finance
UNION ALL
Select 'Customers',Count(*) From Customers;

EXEC SP_HELP Finance;

EXEC SP_HELP Customers;

Select transaction_id ,Count(*) As Duplicate_Count
From Finance
group by transaction_id
HAVING Count(*) > 1
order by Duplicate_Count DESC;


Select Count(*) As total ,transaction_status
from Finance
group by transaction_status
ORDER BY transaction_status

Select Count(*) As total ,channel
from Finance
group by channel
order by channel 



Select * From Finance;

with CTE AS
 (
 Select * , 
         Row_number() over
             (
             partition by transaction_id
             Order by transaction_id)
                 AS RN
 From Finance
 )

SELECT *
INTO Finance_clean
FROM CTE
WHERE RN = 1;

SELECT *
FROM Finance_clean;

exec sp_help Finance_clean;
----finding duplicate two methods
Select account_id, Count(*) as dupliactes
From Finance_clean
group by account_id
having Count(*) >1

SELECT *,
       ROW_NUMBER() OVER
       (
           PARTITION BY account_id
           ORDER BY (CASE WHEN fee_amount is not null then 0 else 1 end)
       ) AS RN
FROM Finance_clean; 

UPDATE Finance_clean SET transaction_type=trim(transaction_type)

Select * From Finance_clean;

UPDATE Finance_clean SET channel ='Mobile App' where channel ='M@bile App';

Select * From Finance_clean where channel ='M@bile App';

Update Finance_clean set merchant_category=trim(merchant_category),
currency=trim(currency),
transaction_status=trim(transaction_status),is_fraud=trim(is_fraud),
reference_no=trim(reference_no);


Select amount from Finance_clean where amount < 0;

Select fee_amount from Finance_clean where fee_amount < 0;

Select tax_amount from Finance_clean where tax_amount < 0;

Alter table Finance_clean add Amount_status varchar(50)

exec sp_help Finance_clean


Select * From Finance_clean

Update Finance_clean set Amount_status=case when amount<0 then 'Review' else 'valid' end


Select amount,Amount_status From Finance_clean where amount<0

Alter table Finance_clean add amount1 decimal(15,2)

update Finance_clean set amount1=amount

update Finance_clean set amount1=null where amount<0

Update Finance_clean set currency=upper(currency)

Select transaction_status, Count(*) As TS From Finance_Clean
Group By transaction_status

Select is_fraud from Finance_clean where is_fraud=null
Select risk_score from Finance_clean where risk_score=null
Select reference_no from Finance_clean where reference_no=null

------------Customer table-------

Select * From Customers;

with CTE AS
(
Select *, Row_number() over(partition by customer_id 
                            order by case when annual_income<0 then 1 else 0 end)
                            as rn
                            From Customers
                            )
Select * into Customers_clean from CTE where rn=1

Select * From Customers_clean

Exec sp_help Customers_clean

update Customers_clean set fisrt_name=trim(fisrt_name),
second_name=trim(second_name),gender=trim(gender),city=trim(city),
state=trim(state),occupation=trim(occupation)


Select city, Count(*) totalcity
from Customers_clean
group by city
order by city desc



Select state from Customers_clean
group by state
order by state desc

Select customer_segment from Customers_clean
group by customer_segment
order by customer_segment desc

Select annual_income from Customers_clean where annual_income <0





