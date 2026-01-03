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