create or replace package halo.pkg_mart_submission_per_line_import as
/******************************************************************************
    NAME:       PKG_MART_SUBMISSION_PER_LINE_IMPORT
    PURPOSE:    ETL Package for importing report data in Product table ICSR_SUBMISSION_PER_LINE
    AUTHOR:     Utkarsh
    Ver         Date        Author      Description
    ---------   ----------  ---------   ------------------------------------
    1.0         2024/09/05  UKS         Created this Package
    2.0         2025/07/15  Amit Kr.    HLP-13744: Performance Improvement: Added p_entity_id and p_fetch_size in proc_incr_load procedure
                                            Removed logging procedures proc_mart_activity_log & proc_mart_error_log
******************************************************************************/
    procedure proc_incr_load (
        p_entity_id  in number,
        p_fetch_size in number default 1
    );

end pkg_mart_submission_per_line_import;
/


-- sqlcl_snapshot {"hash":"57cd4871c4b655faff06f36fa28a543e80406e1b","type":"PACKAGE_SPEC","name":"PKG_MART_SUBMISSION_PER_LINE_IMPORT","schemaName":"HALO","sxml":""}