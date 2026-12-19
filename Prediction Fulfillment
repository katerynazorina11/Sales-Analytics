select
  day,
  sum(day_revenue) over(order by day) as cumulative_revenue,
  sum(day_predict) over(order by day) as cumulative_predict,


  sum(day_revenue) over(order by day) / sum(day_predict) over(order by day)*100 as percent_cumulative_revenue_predict
from(
  select
    day,
    sum(day_revenue) as day_revenue,
    sum(day_predict) as day_predict
  from(
      select
        date_trunc(s.date, day) as day,
        sum(price) as day_revenue,
        0 as day_predict
      from `DA.order` o
      join `DA.product` p on o.item_id = p.item_id
      join `DA.session` s on o.ga_session_id = s.ga_session_id
      group by date_trunc(s.date, day)
      UNION ALL
      select
        date_trunc(r.date, day) as day,
        0 as day_revenue,
        sum(r.predict) as day_predict
      from `DA.revenue_predict` r
      group by date_trunc(r.date, day)
   ) as day_sum
    group  by day)
    as day_sum2
