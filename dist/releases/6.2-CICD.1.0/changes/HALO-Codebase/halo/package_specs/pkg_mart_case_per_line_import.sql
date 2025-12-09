-- liquibase formatted sql
-- changeset HALO:1764246449740 stripComments:false  logicalFilePath:HALO-Codebase\halo\package_specs\pkg_mart_case_per_line_import.sql
-- sqlcl_snapshot src/database/halo/package_specs/pkg_mart_case_per_line_import.sql:null:7aba2e58097371f1c4ba9bd7b9dcf58cb1b9c5c3:create

create or replace package halo.pkg_mart_case_per_line_import as
/******************************************************************************
    NAME:       PKG_MART_CASE_PER_LINE_IMPORT
    PURPOSE:    ETL Package for importing report data in Product table ICSR_CASE_PER_LINE
    AUTHOR:     Ritu
    Ver         Date        Author      Description
    ---------   ----------   ---------  ------------------------------------
    1.0         2024/08/08  RITU        Created this Package
    2.0         2025/07/15  UKS         HLP-13744: Performance Improvement: Added p_entity_id and p_fetch_size in proc_incr_load procedure
    3.0         2025/07/16  Amit Kr.    HLP-13744: Performance Improvement: Removed logging procedures proc_mart_activity_log & proc_mart_error_log
******************************************************************************/

    procedure proc_incr_load (
        p_entity_id  in number,
        p_fetch_size in number default 1
    );

end pkg_mart_case_per_line_import;
/

