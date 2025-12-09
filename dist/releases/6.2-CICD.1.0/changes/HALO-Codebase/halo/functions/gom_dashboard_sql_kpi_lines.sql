-- liquibase formatted sql
-- changeset HALO:1764243457181 stripComments:false  logicalFilePath:HALO-Codebase\halo\functions\gom_dashboard_sql_kpi_lines.sql
-- sqlcl_snapshot src/database/halo/functions/gom_dashboard_sql_kpi_lines.sql:null:26236776dc304e83dd6924e8d942641bfe114724:create

create or replace function halo.gom_dashboard_sql_kpi_lines (
    workflow in number,
    task     in number
) return varchar2 is 
------------------------------------------------ 
-- Purpose:            Returns the SQL for Dashboard Chart KPI lines 
-- Input/Output:        
    -- workflow:       Parameter to be added in the SQL 
    -- task:           Parameter to be added in the SQL 
-- Version:            1.0, 2018-02-03 
-- Changes:            1.0, Created (PSP) 
------------------------------------------------ 
    sqltext  varchar2(20000);
    kpi_high number;
    kpi_low  number;
begin 
    -- Default KPI's 
    kpi_high := 100;
    kpi_low := 100; 
    -- Get configured KPIs 
    begin
        select
            nvl(gt.wf_task_kpi_low,
                nvl(gom_wf.wf_kpi_low, 0)),
            nvl(gt.wf_task_kpi_high,
                nvl(gom_wf.wf_kpi_high, 0))
        into
            kpi_low,
            kpi_high
        from
            gom_wf
            left join gom_wf_tasks gt on gt.wf_id = gom_wf.wf_id
                                         and gt.wf_task_id = task
        where
            gom_wf.wf_id = workflow;

    exception
        when no_data_found then
            null; -- No KPIs 
    end;

    sqltext := 'select labels, series, round(sum(value),0) value from 
( 
SELECT All_Labels.Labels Labels, 
  ''KPI High'' series, 
  '
               || kpi_high
               || ' value 
FROM 
  (SELECT (TO_CHAR(add_months(CURRENT_DATE, LEVEL*(-1)+1),''YYYY-MM'')) labels, 
    LEVEL 
  FROM dual 
    CONNECT BY LEVEL <= 13 
  ) all_labels 
UNION 
SELECT all_labels.labels labels, 
  ''KPI Low'' series, 
  '
               || kpi_low
               || ' value 
FROM 
  (SELECT (TO_CHAR(add_months(CURRENT_DATE, LEVEL*(-1)+1),''YYYY-MM'')) labels, 
    LEVEL 
  FROM dual 
    CONNECT BY LEVEL <= 13 
  ) all_labels 
) 
group by series, labels';
    return sqltext;
end;
/

