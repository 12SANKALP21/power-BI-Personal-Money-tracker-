-- drop table if exists college_expense;
-- create table if not exists college_expense(
-- Dates date,
-- day varchar(20),
-- s_expense numeric(10,2),
-- T_expense numeric(10,2),
-- Total_Expense numeric(10,2)
-- )

-- drop table if exists mastersheet ;
-- create table if not exists Mastersheet(
-- dates date,
-- amount numeric(10,2),
-- Out_from varchar(100),
-- get_to varchar(100)
-- );

select * from college_expense ;
select * from mastersheet;

--1
drop view if exists S_expense ;
create view S_expense AS 
select sum(S_Expense) as SAN_Expense from college_expense ;

--2
drop view if exists T_expense ;
create view T_expense AS 
select sum(T_Expense) as TAN_Expense from college_expense ;

-- 3
drop view if exists AVG_T_expense ;
create view AVG_T_expense AS 
select avg(T_Expense) as AVG_TAN_Expense from college_expense ;
-- 4
drop view if exists AVG_S_expense ;
create view AVG_S_expense AS 
select avg(S_Expense) as AVG_SAN_Expense from college_expense ;

-- 5
drop view if exists Total_expense ;
create view Toal_expense AS 
select sum(total_Expense) as Total_Expense from college_expense ;

-- 6
drop view if exists AVG_Total_expense ;
create view AVG_Total_expense AS 
select avg(Total_Expense) as AVG_Toatal_Expense from college_expense ;

-- 7
drop view if exists Count_college_days;
create view Count_college_days as 
select count(dates) as Count_college_days from college_expense ;

-- 8
drop view if exists Highest_Total_expense_day;
create view Highest_Total_expense_day as
select total_expense from college_expense 
order by total_expense desc limit 1 ;

-- 9
drop view if exists Highest_T_expense_day;
create view Highest_T_expense_day as
select t_expense from college_expense 
order by t_expense desc limit 1 ;

-- 10
drop view if exists Highest_S_expense_day;
create view Highest_S_expense_day as
select s_expense from college_expense 
order by s_expense desc limit 1 ;


-- 11
drop view if exists Saving_Wallet_Ballance;
create view Saving_Wallet_Ballance as
select 4800+sum(case when get_to='Saving Wallet' then amount 
when out_from='Saving Wallet' then -amount else 0 end) as Saving_Wallet_Ballance
from mastersheet ;

-- 12
drop view if exists Daily_Wallet_use;
create view Daily_Wallet_Use as
select sum(case when get_to='Daily Wallet' then amount 
when out_from='Daily Wallet' then -amount else 0 end) as My_expense
from mastersheet ;

-- 13
drop view if exists My_Investment ;
create view  My_Investment as
select 1200+sum(case when get_to='Investment' then amount 
when out_from='Investment' then -amount else 0 end) as My_Investment
from mastersheet ;

-- 14
drop view if exists Total_Savings;
create view Total_Savings as
select sw.Saving_Wallet_Ballance +mi.My_Investment as Total_Savings
from Saving_Wallet_Ballance sw cross join My_Investment mi;

-- 15
drop view if exists Extra;
create view Extra as
select sum(case when out_from='Extra' then amount else 0 end ) as Extra from mastersheet ;

-- 16
drop view if exists Income;
create view Income as
select sum(case when out_from='Income' then amount else 0 end ) as Income from mastersheet ;

-- 17
drop view if exists Total_Income;
create view Total_Income as 
select E.Extra + I.Income as Total_Income from Extra E cross join Income I;

-- 18
create or Replace view Who_spent_more as 
SELECT
CASE
    WHEN SUM(s_expense) > SUM(t_expense) THEN 'San'
    WHEN SUM(s_expense) < SUM(t_expense) THEN 'Tan'
    ELSE 'Equal'
END AS name,
ABS(SUM(s_expense) - SUM(t_expense)) AS diff
FROM college_expense;

select* from extra;
select* from income;
