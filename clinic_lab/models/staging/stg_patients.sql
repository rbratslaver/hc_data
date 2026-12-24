{{ config(materialized='table') }}
select distinct
patient_id,
synthea_city as city
from {{ source('clinic', 'patients') }}
where patient_id is not null and synthea_city is not null
limit 100;