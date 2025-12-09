-- liquibase formatted sql
-- changeset HALODB:1764325192512 stripComments:false  logicalFilePath:HALO-Codebase\halodb\procedures\gom_refresh_mat_views.sql
-- sqlcl_snapshot src/database/halodb/procedures/gom_refresh_mat_views.sql:null:62f284fb52c81889614a9cd08932552cc85da1fe:create

create or replace procedure halodb.gom_refresh_mat_views is 
------------------------------------------------ 
-- Purpose:           Refresh materialized views (this procedure must be called from a database job to perform regular refresh of materialized views) 
-- Input/Output:      N/A 
-- Version:            1.0, 2018-12-13 
-- Changes:            1.0, Created (PSP) 
-- Changes:            2.0, HALO 2.2 Fixed typo in Refresh of HELP Texts (additional blank space) Change request: CS-SERVICE 22119 
--                     2.1, 2022-11-11 HALO 4 - psp, Legacy cleanup (removed obsolete WHOM_AND_WHEN materialized view (no longer used - instead a dedicated page 5011 use a normal view)) 
--                     2.2, 2022-11-22 HALO 4 - removed QPPV view (no longer used by Novo Nordisk)
--                     3.0, 2023-11-20 HALO 5 - moved to HALODB schema
------------------------------------------------  
begin 
    --GOM_SET_SESSION_TZ();

    -- Refresh submissions view
    dbms_mview.refresh('MT_VIEW_SUBMISSIONS');
    halo_db_logger.write_log(null, 'HALODB', null, 'GOM_REFRESH_MAT_VIEWS', halo_db_logger.k_ll_info,
                             'MT_VIEW_SUBMISSIONS materialized view refreshed');

    -- Refresh materialized view for KPI data (Country KPI dashboard) 
    dbms_mview.refresh('GOM_KPI_DATA');
    halo_db_logger.write_log(null, 'HALODB', null, 'GOM_REFRESH_MAT_VIEWS', halo_db_logger.k_ll_info,
                             'GOM_KPI_DATA materialized view refreshed');

    -- Refresh materialized view for KPI data - Task level (Country KPI dashboard) 
    dbms_mview.refresh('GOM_KPI_DATA_TASKS');
    halo_db_logger.write_log(null, 'HALODB', null, 'GOM_REFRESH_MAT_VIEWS', halo_db_logger.k_ll_info,
                             'GOM_KPI_DATA_TASKS materialized view refreshed');

    -- Refresh materialized view for KPI data (Country KPI dashboard) 
    dbms_mview.refresh('GOM_KPI_WEEKLY_PROCESS_MAT');
    halo_db_logger.write_log(null, 'HALODB', null, 'GOM_REFRESH_MAT_VIEWS', halo_db_logger.k_ll_info,
                             'GOM_KPI_WEEKLY_PROCESS_MAT materialized view refreshed');

    -- Refresh materialized view for KPI data (Org KPI dashboard) 
    dbms_mview.refresh('GOM_KPI_DATA_ORG');
    halo_db_logger.write_log(null, 'HALODB', null, 'GOM_REFRESH_MAT_VIEWS', halo_db_logger.k_ll_info,
                             'GOM_KPI_DATA_ORG materialized view refreshed');

    -- Refresh materialized view for KPI data - Task level (Org KPI dashboard) 
    dbms_mview.refresh('GOM_KPI_DATA_TASKS_ORG');
    halo_db_logger.write_log(null, 'HALODB', null, 'GOM_REFRESH_MAT_VIEWS', halo_db_logger.k_ll_info,
                             'GOM_KPI_DATA_TASKS_ORG materialized view refreshed');
    
    -- Refresh materialized view for GOM_PROCESS_MASTER
    dbms_mview.refresh('MV_GOM_PROCESS_MASTER');
    halo_db_logger.write_log(null, 'HALODB', null, 'GOM_REFRESH_MAT_VIEWS', halo_db_logger.k_ll_info,
                             'MV_GOM_PROCESS_MASTER materialized view refreshed');

/*    
    if to_char(current_timestamp, 'HH24') = '01' then
      DBMS_MVIEW.REFRESH('MAT_VIEW_PAGE_27_ICSR_REQUIREMENTS');
      GOM_WRITE_LOG('INFO: MAT_VIEW_PAGE_27_ICSR_REQUIREMENTS materialized view refreshed');
    end if;
*/
end;
/

