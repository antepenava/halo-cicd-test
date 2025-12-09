-- liquibase formatted sql
-- changeset HALO:1764246449594 stripComments:false  logicalFilePath:HALO-Codebase\halo\package_specs\pkg_mart_activities_per_line_import.sql
-- sqlcl_snapshot src/database/halo/package_specs/pkg_mart_activities_per_line_import.sql:null:bc917b32648a498133d7fd26b4c5a549a51b2a54:create

create or replace package halo.pkg_mart_activities_per_line_import as
/******************************************************************************
    NAME:       PKG_MART_ACTIVITIES_PER_LINE_IMPORT
    PURPOSE:    ETL Package for importing report data in Product table ICSR_ACTIVITES_PER_LINE
    AUTHOR:     Ritu
    Ver         Date        Author      Description
    ---------   ----------  ---------   ------------------------------------
    1.0         2024/09/18  RITU        Created this Package
    2.0         2025/07/15  Amit Kr.    HLP-13744: Performance Improvement: Added p_entity_id and p_fetch_size in proc_incr_load procedure
                                            Removed logging procedures proc_mart_activity_log & proc_mart_error_log
******************************************************************************/
    procedure proc_incr_load (
        p_entity_id  in number,
        p_fetch_size in number default 1
    );

end pkg_mart_activities_per_line_import;
/

