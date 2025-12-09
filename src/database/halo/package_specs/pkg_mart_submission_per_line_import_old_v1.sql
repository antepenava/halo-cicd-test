create or replace package halo.pkg_mart_submission_per_line_import_old_v1 as
/******************************************************************************
   NAME:       PKG_SUBMISSION_PER_LINE
   PURPOSE:    ETL Package for importing report data in Product table ICSR_SUBMISSION_PER_LINE
   AUTHOR:     Utkarsh
   Ver        Date        Author     Description
   ---------  ----------  ---------  ------------------------------------
   1.0        2024/09/5  UKS     1. Created this Package
******************************************************************************/
    procedure proc_incr_load;
--    PROCEDURE PROC_INIT_LOAD;
    procedure proc_mart_activity_log (
        acty_desc varchar2,
        entity_id number
    );

    procedure proc_mart_error_log (
        er_desc   varchar2,
        er_obj    varchar2,
        entity_id number
    );

end pkg_mart_submission_per_line_import_old_v1;
/


-- sqlcl_snapshot {"hash":"b31611fee214f5cfefa65f34844aa4fb78bded6f","type":"PACKAGE_SPEC","name":"PKG_MART_SUBMISSION_PER_LINE_IMPORT_OLD_V1","schemaName":"HALO","sxml":""}