create Database DM;
rename  table digital_marketing_campaign_dataset to Mkt;
select * from mkt;

#1 Total number of customers
select * from mkt;
select  count(customerID) as Total_customer from mkt;

#2 Unique campaign channels
select * from mkt;
select distinct count(campaignchannel) as Unique_Campaign, CampaignChannel from mkt
group by campaignchannel;

#3 Customers with conversion=1
select * from mkt;
select count(conversion) as Total_Conversion from mkt
where conversion=1
group by Conversion;

#4 Customer with conversion=0
select count(conversion) as Total_Conversion from mkt
where conversion=0
group by Conversion;

#5 Top 10 customer by AdSpend
select * from mkt;
select customerid , Adspend from mkt 
order by adspend desc
limit 10;

#6 Customer by Gender 
select * from mkt;
select Gender, count(gender) from mkt
group by gender; 

#7 Total conversions by CampaignChannel
select * from mkt;
select campaignchannel, count(conversion) as Total_conversion from mkt
where conversion=1
group by campaignchannel;

#8 Total Non conversion
select campaignchannel, count(conversion) as Total_conversion from mkt
where conversion=0
group by campaignchannel;

#9 Average Adspend by CampaignType
select * from mkt;
select Campaigntype, avg(adspend) as avg_adspend from mkt
group by campaigntype;

#10 Conversion rate by gender 
select Gender, concat(round(sum(conversionrate) * 100 / count(gender), 2),'%') as CR from mkt
group by gender;

#11 Click throught rate by gender 
select * from mkt;
select Gender, concat(round(sum(clickthroughrate) * 100/ count(gender), 2),"%") as CTR from mkt
group by gender;

# Top 5 channels with highest conversions 
select * from mkt;
select Campaignchannel, count(conversion)as Conversion from mkt
group by campaignchannel 
order by  campaignchannel desc;

# Customers with High Engagement
select * from mkt;
select CustomerID, Websitevisits, timeonsite from mkt
where websitevisits>45 and timeonsite>10
order by customerid desc;


# Average Income of converted vs non-converted users
Select 
case 
when conversion=1 then "Converted"
else "Non-Converted"
end as Customer_type,
round(Avg(income),2) as Avg_Income, count(conversion) as Conversion
from mkt
group by conversion;


# Correlation Indicatior
select * from mkt;

Select 
case 
when conversion=1 then  'Converted'
when conversion=0 then 'Non-Converted'
else 'Nothing'
end as customer_type, 
emailclicks, count(conversion) from mkt
group by emailclicks, conversion
order by customer_type, emailclicks desc;

# Group Customers by age 
select * from mkt;
select 
Age_group,
count(age_group) as Total
from (
select 
case 
when age between 18 and 30 then 'Adult'
when age between 31 and 50 then 'Senior'
else 'Old'
end as Age_Group
from mkt) total
group by age_group;

# Conversion rate by CampaignChannel
select * from mkt;
select campaignchannel,  concat(round(sum(conversion)/ count(*)*100 ,2),'%') as Conversion_Rate from mkt
group by campaignchannel;

# Rank Campaign Channel
select * from mkt;
select Campaignchannel, count(campaignchannel),
rank() over(order by count(campaignchannel)) from mkt
group by campaignchannel;


# Rank CampaignChannel by Performance
SELECT 
    CampaignChannel,
    COUNT(campaignchannel) AS total_count,
    RANK() OVER (ORDER BY COUNT(campaignchannel) DESC) AS rank_num
FROM mkt
GROUP BY CampaignChannel;

# Find top performing customers
with Customers as
(
select customerID, adspend, conversion, clickThroughRate from mkt
order by adspend desc
limit 5
)
select customerID, adspend, clickthroughrate,
rank() over(order by adspend desc)  as Rnk from customers;

# High Income customers
select * from mkt;
select Distinct Customerid, Income, conversion from mkt
where conversion=1
order by income desc;

# CTE: High Performing Campaigns
select * from mkt;
WITH CampaignPerformance AS (
    SELECT 
        CampaignChannel,
        concat(ROUND(SUM(Conversion) * 100/ COUNT(campaignchannel), 2),'%') AS Conversion_Rate
    FROM mkt
    GROUP BY CampaignChannel
)
SELECT *
FROM CampaignPerformance
ORDER BY Conversion_Rate DESC
LIMIT 3;

# Find drop-off Users
# High visits but no conversion
select * from mkt;
select  websitevisits, count(conversion) as No_Conversion, conversion from mkt
where conversion=0
group by WebsiteVisits, conversion
order by WebsiteVisits desc;


select * from mkt;
# Highest Campaign_Channel
with High_Spend as
(
select Campaignchannel,
 round(sum(adspend),2) as Ads_Spend
 from mkt
group by CampaignChannel
)
select 
campaignchannel, ads_spend,
rank () over(order by ads_Spend desc)  as rnk from high_Spend;














