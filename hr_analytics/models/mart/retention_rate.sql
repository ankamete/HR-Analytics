with headcount_change as (
    select 
        tanggal,
        num_resign,
        num_new_hires,
        net_change,
        bouncing_hire,
        cum_change,
        case when lag(cum_change) over(order by tanggal) is null then 0
             else lag(cum_change) over(order by tanggal) 
        end as prev_cum_change,
        DIM
    from {{ ref('metric_calculation') }}
),
retention_calc as (
    select 
        tanggal,
        prev_cum_change,
        prev_cum_change + num_resign as retaining,
        DIM
    from headcount_change
)
select 
    tanggal,
    prev_cum_change,
    retaining,
    case when prev_cum_change = 0 then 0
         else round((retaining / prev_cum_change),6)
    end as retention_rate,
    DIM
from retention_calc