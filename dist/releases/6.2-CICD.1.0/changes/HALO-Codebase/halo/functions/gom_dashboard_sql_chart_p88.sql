-- liquibase formatted sql
-- changeset HALO:1764243457105 stripComments:false  logicalFilePath:HALO-Codebase\halo\functions\gom_dashboard_sql_chart_p88.sql
-- sqlcl_snapshot src/database/halo/functions/gom_dashboard_sql_chart_p88.sql:null:cafc4b73e3e019aeacad7bd725851e3090f9e6a1:create

create or replace function halo.gom_dashboard_sql_chart_p88 (
    coreprocess in number,
    workflow    in number
) return varchar2 is 
------------------------------------------------ 
-- Purpose:            Returns the SQL for Dashboard Line Charts on Drill-down page (Page 88) 
-- Input/Output:        
    -- coreprocess:    Parameter to be added in the SQL 
    -- workflow:       Parameter to be added in the SQL 
-- Version:            1.0, 2018-02-03 
-- Changes:            1.0, Created (PSP) 
--                     2.0, 03-APR-2020 PSP: Updated with new territory filters (multiple territories per record) (HALO 2.2) 
------------------------------------------------ 
    sqltext varchar2(20000);
begin
    sqltext := 'SELECT 
    labels, 
    series, 
    round(SUM(RECORD_COUNT),0) RECORD_COUNT 
FROM 
( SELECT 
    all_labels.labels   labels, 
    ''Completed late'' series, 
    0 RECORD_COUNT 
FROM 
    ( 
        SELECT 
            ( TO_CHAR(CURRENT_DATE - (7 * level),''YYYY-WW'') ) labels, 
            level 
        FROM 
            dual 
        CONNECT BY 
            level <= 100 
    ) all_labels 
UNION ALL 
SELECT 
    all_labels.labels   labels, 
    ''Completed as expected'' series, 
    0 RECORD_COUNT 
FROM 
    ( 
        SELECT 
            ( TO_CHAR(CURRENT_DATE - (7 * level),''YYYY-WW'') ) labels, 
            level 
        FROM 
            dual 
        CONNECT BY 
            level <= 100 
    ) all_labels 
UNION ALL 
SELECT 
    all_labels.labels   labels, 
    ''Completed after route back'' series, 
    0 RECORD_COUNT 
FROM 
    ( 
        SELECT 
            ( TO_CHAR(CURRENT_DATE - (7 * level),''YYYY-WW'') ) labels, 
            level 
        FROM 
            dual 
        CONNECT BY 
            level <= 100 
    ) all_labels 
UNION ALL 
SELECT 
    label   labels, 
    serie   series, 
    RECORD_COUNT 
FROM 
    gom_kpi_weekly_process_mat 
WHERE 
    (territory_id = v(''P88_TERRITORY'') 
      OR v(''P88_TERRITORY'') IS NULL ) 
    AND ( product_id = v(''P88_PRODUCT'') 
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
    AND GOM_CHECK_ACCESS_ON_ATTRIBUTES (p_orgentity_id => orgentity_id, p_study_id => study_id, p_territory_id => territory_id, p_product_id => product_id) = 1 
    AND GOM_PROCESS_TERRITORY_ACCESS(process_id, territory_id, UPPER(v(''APP_USER''))) = 1 
    ) 
WHERE labels <= TO_CHAR(TO_DATE(v(''P88_TO''),''yyyy-mm-dd ''),''yyyy-ww'') 
      AND labels >= TO_CHAR(TO_DATE(v(''P88_FROM''),''yyyy-mm-dd''),''yyyy-ww'') 
GROUP by series, labels';

    return sqltext;
end;
/

