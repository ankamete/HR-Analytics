with new_hire as (
      select 
            a.date_day as tanggal,
            count(b.hire_date) as num_new_hires,
            a.date_granularity as DIM
      from {{ source('date', 'dim_date') }} as a
      left join {{ ref('cleansing') }} as b on FORMAT_DATE('%Y%m', a.date_day) = FORMAT_DATE('%Y%m', b.hire_date)
      group by a.date_day, a.date_granularity
),
resignation as (
      select 
            a.date_day as tanggal,
            count(b.termination_date) as num_resign
      from {{ source('date', 'dim_date') }} as a
      left join {{ ref('cleansing') }} as b on FORMAT_DATE('%Y%m', a.date_day) = FORMAT_DATE('%Y%m', b.termination_date)
      group by a.date_day
),
bouncing_hire as (
      select 
            a.date_day as tanggal,
            count(b.hire_date) as bouncing_hire
      from {{ source('date', 'dim_date') }} as a
      left join {{ ref('cleansing') }} as b on FORMAT_DATE('%Y%m', a.date_day) = FORMAT_DATE('%Y%m', b.hire_date)
      where b.termination_date is not null and (FORMAT_DATE('%Y%m', b.hire_date) = FORMAT_DATE('%Y%m', b.termination_date))
      group by a.date_day
),
final as (
      select 
            a.tanggal,
            b.num_resign * -1 as num_resign,
            a.num_new_hires,
            a.num_new_hires - b.num_resign as net_change,
            coalesce(c.bouncing_hire,0) as bouncing_hire,
            a.DIM
      from new_hire as a
      left join resignation as b on a.tanggal = b.tanggal
      left join bouncing_hire as c on a.tanggal = c.tanggal
)

select 
      tanggal,
      num_resign,
      num_new_hires,
      net_change,
      bouncing_hire,
      sum(net_change) over(order by tanggal) as cum_change,
      DIM
    from final
