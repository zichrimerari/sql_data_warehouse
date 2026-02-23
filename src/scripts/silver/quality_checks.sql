--check for unwanted spaces

select cst_firstname
from bronze.crm_cust_info
where cst_firstname != trim(cst_firstname);

select cst_lastname
from bronze.crm_cust_info
where cst_lastname != trim(cst_lastname);

select cst_lastname
from silver.crm_cust_info
where cst_lastname != trim(cst_lastname);

select cst_gndr
from bronze.crm_cust_info
where cst_gndr != trim(cst_gndr);

--data standardization & consistency

select distinct cst_gndr
from bronze.crm_cust_info;

select distinct cst_gndr
from silver.crm_cust_info;

select *
from silver.crm_cust_info;
--check for nulls or duplicates in primary key

select cst_id,
       count(*)
from bronze.crm_cust_info
group by cst_id
having count(*) > 1
    or cst_id is null;


/*
 PRODUCT TABLE
 */

-- check for unwanted spaces

select prd_nm
from bronze.crm_prd_info
where prd_nm != trim(prd_nm)

-- check for nulls or negative numbers
select prd_cost
from bronze.crm_prd_info
where prd_cost < 0
   or prd_cost is null;

-- data standardization and  consistency
select distinct prd_line
from bronze.crm_prd_info;

-- check for invalid date orders
select *
from bronze.crm_prd_info
where prd_end_dt < prd_start_dt;

select prd_id,
       prd_nm,
       prd_start_dt,
       prd_end_dt,
       lead(prd_start_dt) over (partition by prd_key order by prd_start_dt) - 1 as prd_end_dt_test
from bronze.crm_prd_info
where prd_key in ('AC-HE-HL-U509-R', 'AC-HE-HL-U509')

/*
 SALES TABLE
 */
-- check for invalid dates
select nullif(sls_order_dt, 0) sls_order_dt
from bronze.crm_sales_details;

select sls_order_dt
from bronze.crm_sales_details
where sls_order_dt is null;
