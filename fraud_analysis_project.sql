CREATE DATABASE fraud_analysis;


CREATE TABLE fraud_transactions (
    transaction_id INT,
    customer_id INT,
    merchant_id INT,
    amount DOUBLE,
    transaction_time TEXT,
    is_fraudulent INT,
    card_type TEXT,
    location TEXT,
    purchase_category TEXT,
    customer_age INT,
    transaction_description TEXT,
    PRIMARY KEY (transaction_id)
);
SELECT COUNT(*) AS total_records
FROM fraud_transactions;

SELECT is_fraudulent,
       COUNT(*) AS total_transactions
FROM fraud_transactions
GROUP BY is_fraudulent;

select MAX(amount) as highest_transcation
FROM fraud_transactions;

select avg(amount) as avg_transaction_amount 
from fraud_transactions;

select min(amount) as lowest_transaction 
from fraud_transactions;

select sum(amount) as total_transaction
from fraud_transactions;

select * from fraud_transactions where is_fraudulent= 1;

select count(*) from fraud_transactions 
where is_fraudulent=1;

SELECT SUM(amount) AS total_amount_fraudulent
FROM fraud_transactions
WHERE is_fraudulent = 1;

select card_type, count(*) as total_transaction 
from fraud_transactions
group by card_type;

SELECT card_type,
       SUM(amount) AS total_amount
FROM fraud_transactions
GROUP BY card_type
ORDER BY total_amount DESC
LIMIT 1;

SELECT location,
       COUNT(*) AS fraud_count
FROM fraud_transactions
WHERE is_fraudulent = 1
GROUP BY location
ORDER BY fraud_count DESC
LIMIT 1;

select purchase_category,
       COUNT(*) AS total_fraud_transaction 
from fraud_transactions
WHERE  is_fraudulent = 1
GROUP BY purchase_category
ORDER BY total_fraud_transaction DESC
LIMIT 1;

select avg(amount) as avg_amount
from fraud_transactions
where is_fraudulent = 1;

SELECT transaction_id,
       amount
FROM fraud_transactions
WHERE is_fraudulent = 1
ORDER BY amount DESC
LIMIT 5;

select card_type,
       count(*)  as fraud_count
from fraud_transactions
where is_fraudulent = 1
group by card_type
order by fraud_count desc
limit 1;  

select card_type,
avg(amount) as avg_amount
from fraud_transactions
group by card_type;

select card_type,
       count(*) as total_transaction
from fraud_transactions
group by card_type
having count(*) > 200;       

select transaction_id,
       amount, 
       case 
       when amount > 5000 then 'High Risk'
       when amount between 2000 and 5000 then 'Medium Risk'
       else 'Low Risk'
       end as risk_level
from fraud_transactions;       

select transaction_id,
       is_fraudulent,
       case 
       when is_fraudulent= 1 then 'Fraud'
       else 'Legit'
       end as fraud_status
from fraud_transactions; 

select * from fraud_transactions
where amount >
(
     select avg(amount)
     from fraud_transactions
);

select * from fraud_transactions
where amount=
(
   select max(amount)
   from fraud_transactions
);   
        
select customer_id,
       sum(amount) as total_amount
 from fraud_transactions
 group by customer_id
 having sum(amount) > 
 (
   select avg(customer_total)
   from
   (
   select customer_id,
          sum(amount) as customer_total
    from fraud_transactions
    group by customer_id
    ) as temp
);

select transaction_id,
	   card_type, 
       amount
from fraud_transactions f1
where amount >
(
   select avg(amount) 
   from fraud_transactions f2
   where f1. card_type = f2. card_type
);   

create view fraud_case as 
select * 
from fraud_transactions
where is_fraudulent = 1;
select * from fraud_case;

select transaction_id,
       amount,
       rank() 
       over(order by amount desc) as rank_no
from fraud_transactions; 

SELECT transaction_id,
       customer_id,
       amount,
       ROW_NUMBER() OVER (
           PARTITION BY customer_id 
           ORDER BY amount DESC
       ) AS row_num
FROM fraud_transactions;       

SELECT transaction_id, 
       customer_id,
       SUM(amount) OVER (
           PARTITION BY customer_id 
           ORDER BY transaction_id
       ) AS running_total
FROM fraud_transactions;



