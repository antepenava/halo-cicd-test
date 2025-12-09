-- liquibase formatted sql
-- changeset HALO:1764246449813 stripComments:false  logicalFilePath:HALO-Codebase\halo\package_specs\pkg_mart_case_per_line_import_old_v1.sql
-- sqlcl_snapshot src/database/halo/package_specs/pkg_mart_case_per_line_import_old_v1.sql:null:b0868812c5f23308d214647c7b07e5dfb0442941:create

create or replace package halo.pkg_mart_case_per_line_import_old_v1 as
/******************************************************************************
   NAME:       PKG_MART_CASE_PER_LINE_IMPORT
   PURPOSE:    ETL Package for importing report data in Product table ICSR_CASE_PER_LINE
   AUTHOR:     Ritu
   Ver        Date        Author     Description
   ---------  ----------  ---------  ------------------------------------
   1.0        2024/08/08  RITU     1. Created this Package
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

end pkg_mart_case_per_line_import_old_v1;
/

