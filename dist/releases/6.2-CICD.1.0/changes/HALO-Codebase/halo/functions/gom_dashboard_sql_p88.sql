-- liquibase formatted sql
-- changeset HALO:1764243457246 stripComments:false  logicalFilePath:HALO-Codebase\halo\functions\gom_dashboard_sql_p88.sql
-- sqlcl_snapshot src/database/halo/functions/gom_dashboard_sql_p88.sql:null:dd3c7de8fb5ca5d193b00acca533ed7f40991961:create

create or replace function halo.gom_dashboard_sql_p88 (
    coreprocess in number,
    workflow    in number
) return varchar2 is 
------------------------------------------------ 
-- Purpose:            Returns the SQL for Dashboard Pie charts on Drill-down page (Page 88) 
-- Input/Output:        
    -- status:         Parameter to be added in the SQL 
    -- routedback:     Parameter to be added in the SQL 
    -- late:           Parameter to be added in the SQL 
    -- coreprocess:    Parameter to be added in the SQL 
    -- workflow:       Parameter to be added in the SQL 
-- Version:            1.0, 2018-02-03 
-- Changes:            1.0, Created (PSP) 
------------------------------------------------ 
    sqltext varchar2(20000);
begin
    sqltext := 'SELECT serie, sum(record_count) from ( 
SELECT ''Completed as expected'' serie, 0 record_count,  TO_CHAR(TO_DATE(v(''P88_TO''),''yyyy-mm-dd ''),''yyyy-ww'') label from dual 
union all 
SELECT ''Completed after route back'' serie, 0 record_count,  TO_CHAR(TO_DATE(v(''P88_TO''),''yyyy-mm-dd ''),''yyyy-ww'') label from dual 
union all 
SELECT ''Completed late'' serie, 0 record_count,  TO_CHAR(TO_DATE(v(''P88_TO''),''yyyy-mm-dd ''),''yyyy-ww'') label from dual 
union all 
SELECT 
    serie, 
    record_count, 
    label 
FROM 
    gom_kpi_weekly_process_mat 
WHERE 
   (territory_id = v(''P88_TERRITORY'') 
     OR v(''P88_TERRITORY'') IS NULL ) 
    AND  
    ( product_id = v(''P88_PRODUCT'') 
          OR v(''P88_PRODUCT'') IS NULL ) 
    AND ( study_id = v(''P88_STUDY'') 
          OR v(''P88_STUDY'') IS NULL ) 
    AND ( orgentity_id = v(''P88_ORGENTITY'') 
          OR v(''P88_ORGENTITY'') IS NULL ) 
    AND ( v(''P88_REGION'') = region_id 
         OR v(''P88_REGION'') IS NULL ) 
    AND ('
               || nvl(workflow, 0)
               || ' = wf_id or '
               || nvl(workflow, 0)
               || ' = 0) 
    AND ('
               || nvl(coreprocess, 0)
               || ' = process_id or '
               || nvl(coreprocess, 0)
               || ' = 0) 
    AND GOM_CHECK_ACCESS_ON_ATTRIBUTES (p_orgentity_id => orgentity_id, p_study_id => study_id, p_product_id => product_id) = 1 
    AND GOM_PROCESS_TERRITORY_ACCESS(process_id, territory_id, UPPER(v(''APP_USER''))) = 1 
    ) 
    WHERE label <= TO_CHAR(TO_DATE(v(''P88_TO''),''yyyy-mm-dd ''),''yyyy-ww'') 
    AND label >= TO_CHAR(TO_DATE(v(''P88_FROM''),''yyyy-mm-dd''),''yyyy-ww'') 
GROUP by serie';

    return sqltext;
end;
/

