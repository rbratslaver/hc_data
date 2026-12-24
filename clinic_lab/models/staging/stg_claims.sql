{{ config(materialized='table') }}
select c.claim_id, p.patient_id, p.city
from {{ source('clinic', 'claims') }} c
join {{ ref('stg_patients') }} p
on c.patient_id = p.patient_id
and c.synthea_city = p.city