--the account registration date, as the earliest session date
with reg_date as (
  select
    a.id,
    min(s.date) as date
  from `DA.account` a
  join `DA.account_session` acs on a.id = acs.account_id
  join `DA.session` s on acs.ga_session_id = s.ga_session_id
  group by a.id
),


--data collection for accounts
acc_info as (
  select
    r.date,
    sp.country,
    a.send_interval,
    a.is_verified,
    a.is_unsubscribed,
    count(distinct a.id) as account_cnt,
    0 as sent_msg,
    0 as open_msg,
    0 as visit_msg


  from `DA.account` a
  join reg_date r on a.id = r.id
  join `DA.account_session` acs on a.id = acs.account_id
  join `DA.session_params` sp on acs.ga_session_id = sp.ga_session_id


  group by
    r.date,
    sp.country,
    a.send_interval,
    a.is_verified,
    a.is_unsubscribed
),


--data collection by emails
email_info as (
  select
    date_add(s.date, interval es.sent_date day) as date,
    sp.country,
    a.send_interval,
    a.is_verified,
    a.is_unsubscribed,
    0 as account_cnt,
    count(distinct es.id_message) as sent_msg,
    count(distinct eo.id_message) as open_msg,
    count(distinct ev.id_message) as visit_msg


  from `DA.account` a
  join reg_date r on a.id = r.id
  join `DA.account_session` acs on a.id = acs.account_id
  join `DA.session` s on acs.ga_session_id = s.ga_session_id
  join `DA.session_params` sp on acs.ga_session_id = sp.ga_session_id
  join `DA.email_sent` es on a.id = es.id_account
  left join `DA.email_open` eo on es.id_message = eo.id_message
  left join `DA.email_visit` ev on es.id_message = ev.id_message
 
  group by
    date,
    sp.country,
    a.send_interval,
    a.is_verified,
    a.is_unsubscribed
),


--data unification
union_data as (
select
  date,
  country,
  send_interval,
  is_verified,
  is_unsubscribed,
  sum(account_cnt) as account_cnt,
  sum(sent_msg) as sent_msg,
  sum(open_msg) as open_msg,
  sum(visit_msg) as visit_msg
from (
    select *
    from acc_info
    union all
    select *
    from email_info
)
group by
date,
  country,
  send_interval,
  is_verified,
  is_unsubscribed
),


--calculation of additional metrics based on key metrics
additional_count as (
  select *,
  sum(account_cnt) over(partition by country) as total_country_account_cnt,
  sum(sent_msg)    over(partition by country) as total_country_sent_cnt
  from union_data
),


--ranking by additional metrics
final_count as (
  select *,
  dense_rank() over(order by total_country_account_cnt desc) as rank_total_country_account_cnt,
  dense_rank() over(order by total_country_sent_cnt desc) as rank_total_country_sent_cnt


  from additional_count
)


--final query
select *
from final_count
where rank_total_country_account_cnt <= 10 
	 or rank_total_country_sent_cnt <= 10 
