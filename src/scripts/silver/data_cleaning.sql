insert into silver.crm_cust_info(cst_id, cst_key, cst_firstname, cst_lastname, cst_material_status, cst_gndr,
                                 cst_create_date)
select cst_id,
       cst_key,
       trim(cst_firstname) as cst_firstname,
       trim(cst_lastname)  as cst_firstname,
       case
           when upper(trim(cst_material_status)) = 'S' then 'Single'
           when upper(trim(cst_material_status)) = 'M' then 'Married'
           else 'n/a'
           end                cst_marital_status,
       case
           when upper(trim(cst_gndr)) = 'F' then 'Female'
           when upper(trim(cst_gndr)) = 'M' then 'Male'
           else
               'n/a'
           end                cst_gndr,
       cst_create_date
from (select *,
             row_number() over ( partition by cst_id order by cst_create_date desc) as flag_last
      from bronze.crm_cust_info) t
where t.flag_last = 1;



select prd_id,
       prd_key,
       replace(substring(prd_key, 1, 5), '-', '_') as cat_id,
       substring(prd_key, 7, len(prd_key))         as prd_key,
       prd_nm,
       prd_cost,
       isnull(prd_cost, 0)                         as prd_cost,
       prd_line,
       case upper(trim(prd_line))
           when 'M' then 'Mountain'
           when 'R' then 'Road'
           when 'S' then 'Other Sales'
           when 'T' then 'Touring'
           else 'n/a'
           end                                     as prd_line,
       prd_start_dt,
       prd_end_dt
from bronze.crm_prd_info