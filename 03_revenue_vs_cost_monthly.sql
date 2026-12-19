select
  year
  , month
  , sum(revenue) as revenue
  , sum(cost) as cost
from (
      select
          extract (year from date) as year
        , extract (month from date) as month
        , 0 as revenue
        , sum(cost) as cost
      from `DA.paid_search_cost`
      group by 1,2
      union all
      select
        extract (year from s.date) as year
        , extract (month from s.date) as month
        , sum(p.price) as revenue
        , 0 as cost
      from `DA.order` o
      join `DA.product` p on o.item_id = p.item_id
      join `DA.session` s on o.ga_session_id = s.ga_session_id
      group by 1, 2
      )
group by 1, 2
order by 1, 2
