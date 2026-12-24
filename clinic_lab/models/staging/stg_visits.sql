{{ config(materialized='table') }}
select e.encounter_id, p.patient_id, p.city
from {{ source('clinic', 'encounters') }} e
join {{ ref('stg_patients') }} p
on e.patient_id = p.patient_id
and e.synthea_city = p.city