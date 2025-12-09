-- liquibase formatted sql
-- changeset HALODB:1764246825167 stripComments:false  logicalFilePath:HALO-Codebase\halodb\package_specs\mir_data_clean.sql
-- sqlcl_snapshot src/database/halodb/package_specs/mir_data_clean.sql:null:579e617ec868c7241c358d35e0f89aa4a729d042:create

create or replace package halodb.mir_data_clean as
/******************************************************************************
   NAME:       MIR_DATA_CLEAN
   PURPOSE:    Cleanout Device Cases (MIR, FSCA, PSR, SAE, Trend)
   AUTHOR:     Jens Doanth

   Ver        Date        Author     Description
   ---------  ----------  ---------  ------------------------------------
   1.0        2022/02/07  JD         1. Created this package
******************************************************************************/

   -- Logging
    k_user_name constant varchar2(50 char) := 'HALODB';
    k_module_name constant varchar2(50 char) := 'MIR';
    k_package_name constant varchar2(50 char) := 'MIR_DATA_CLEAN';
    procedure truncate_all_bulk;

end mir_data_clean;
/

