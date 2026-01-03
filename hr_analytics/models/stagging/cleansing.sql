select
    HIRE_DATE as hire_date,
    TERMINATION_DATE as termination_date
from 
    {{ source('employee', 'hr_analytics') }}
where 
    (HIRE_DATE is not null or TERMINATION_DATE is not null) and TERMINATION_DATE >= HIRE_DATE