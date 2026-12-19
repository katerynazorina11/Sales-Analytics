CREATE VIEW `dataset.monthly_email_share_by_account` AS 
with account_email_sent as (
  select
    date_trunc(date_add(s.date, interval es.sent_date day), month) as sent_month,
    es.id_account as id_account,
    count(distinct es.id_message) as msg_cnt,
    min(date_add(s.date, interval es.sent_date day)) as first_sent_date,
    max(date_add(s.date, interval es.sent_date day)) as last_sent_date
   
  from `DA.email_sent` es
  join `DA.account_session` acs on es.id_account = acs.account_id
  join `DA.session` s on acs.ga_session_id = s.ga_session_id
  group by
    date_trunc(date_add(s.date, interval es.sent_date day), month),
    es.id_account
),
total_email_sent as (


  select
    date_trunc(date_add(s.date, interval es.sent_date day), month) as sent_month,
    count(distinct es.id_message) as msg_cnt_total
  from `DA.email_sent` es
  join `DA.account_session` acs on es.id_account = acs.account_id
  join `DA.session` s on acs.ga_session_id = s.ga_session_id
  group by
    date_trunc(date_add(s.date, interval es.sent_date day), month)
)


select
  a.sent_month,
  a.id_account,
  a.msg_cnt / t.msg_cnt_total * 100 as sent_msg_percent_from_this_month,
  a.first_sent_date,
  a.last_sent_date
from account_email_sent a
join total_email_sent t on a.sent_month = t.sent_month
order by 1 desc
