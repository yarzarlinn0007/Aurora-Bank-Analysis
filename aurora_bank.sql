show databases;
create database aurora_bank;
use aurora_bank;

-- checking data

show tables;
select count(*) from users_data;
select count(*) from cards_data;
select count(*) from mcc_codes;
select count(*) from transactions_data;
 
 -- Data Cleaning
 -- Check & Remove Duplicate data
        
with duplicate_cte as
	(select * , 
		row_number() over(
			partition by id , current_age , retirement_age , birth_year ,
            birth_month , gender , address , latitude , longitude , per_capita_income ,
            yearly_income , total_debt , credit_score , num_credit_cards
		) as row_num
	from users_data)
select * from duplicate_cte
where row_num > 1;


select * from cards_data;

alter table cards_data 
	drop column MyUnknownColumn;
    
with duplicate_cte as
	(select * ,
		row_number() over(
			partition by id , client_id , card_brand , card_type , card_number ,
            expires , cvv , has_chip , num_cards_issued , credit_limit , acct_open_date ,
            year_pin_last_changed ) as row_num
	from cards_data )
select * from duplicate_cte
where row_num > 1;
    
    
select * from transactions_data;

with duplicate_cte as
	(select * , 
		row_number() over(
			partition by id , 'date' , client_id , card_id , amount , use_chip , merchant_id , 
            merchant_city , mcc ) as row_num
	from transactions_data )
select * from duplicate_cte
where row_num > 1;
 
 
select * from mcc_codes;

with duplicate_cte as 
	(select * ,
		row_number() over(
			partition by mcc_id , 'Description'
            ) as row_num
	from mcc_codes )
select * from duplicate_cte
where row_num > 1;

select * from transactions_data;

select distinct merchant_city , trim(merchant_city)
from transactions_data
order by 1;

update transactions_data 
set merchant_city = "Alexander"
where merchant_city like "Alexander%";


update users_data
set address = trim(address) ; -- update address value 



