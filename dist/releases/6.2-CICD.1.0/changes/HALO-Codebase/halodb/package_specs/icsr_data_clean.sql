-- liquibase formatted sql
-- changeset HALODB:1764246824528 stripComments:false  logicalFilePath:HALO-Codebase\halodb\package_specs\icsr_data_clean.sql
-- sqlcl_snapshot src/database/halodb/package_specs/icsr_data_clean.sql:null:707bd1d3b2225961140e1befb803ae6e6bf1026a:create

create or replace package halodb.icsr_data_clean as
/******************************************************************************
   NAME:       ICSR_DATA_CLEAN
   PURPOSE:    Cleanout ICSRs
   AUTHOR:     Jens Doanth

   Ver        Date        Author     Description
   ---------  ----------  ---------  ------------------------------------
   1.0        2022/02/07  JD         1. Created this package
******************************************************************************/

   -- Logging
    k_user_name constant varchar2(50 char) := 'HALODB';
    k_module_name constant varchar2(50 char) := 'ICSR';
    k_package_name constant varchar2(50 char) := 'ICSR_DATA_CLEAN';
    procedure truncate_all_bulk;

end icsr_data_clean;
/

