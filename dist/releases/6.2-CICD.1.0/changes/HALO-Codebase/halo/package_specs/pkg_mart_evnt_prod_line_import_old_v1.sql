-- liquibase formatted sql
-- changeset HALO:1764246449970 stripComments:false  logicalFilePath:HALO-Codebase\halo\package_specs\pkg_mart_evnt_prod_line_import_old_v1.sql
-- sqlcl_snapshot src/database/halo/package_specs/pkg_mart_evnt_prod_line_import_old_v1.sql:null:94f5b195f46a8e58f02d7a566a2e8d3dd82fa6f8:create

create or replace package halo.pkg_mart_evnt_prod_line_import_old_v1 as
/******************************************************************************
   NAME:       PKG_MART_EVNT_PROD_LINE_IMPORT
   PURPOSE:    ETL Package for importing report data in Product table ICSR_EVENT_PRODUCT_LINE
   AUTHOR:     Utkarsh
   Ver        Date        Author     Description
   ---------  ----------  ---------  ------------------------------------
   1.0        2024/07/16  UKS     1. Created this Package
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

end pkg_mart_evnt_prod_line_import_old_v1;
/

