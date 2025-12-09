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


-- sqlcl_snapshot {"hash":"707bd1d3b2225961140e1befb803ae6e6bf1026a","type":"PACKAGE_SPEC","name":"ICSR_DATA_CLEAN","schemaName":"HALODB","sxml":""}