-- liquibase formatted sql
-- changeset HALO:1764246449303 stripComments:false  logicalFilePath:HALO-Codebase\halo\package_specs\mq_import_json.sql
-- sqlcl_snapshot src/database/halo/package_specs/mq_import_json.sql:null:b1bf5bfbffe8a134289accc77ef652f15d74ba2e:create

create or replace package halo.mq_import_json as
/******************************************************************************
   NAME:       MQ_IMPORT_JSON
   PURPOSE:    To import MQ JSON data to HALO
   AUTHOR:     ARYAN GOEL

   Ver        Date        Author     Description
   ---------  ----------  ---------  ------------------------------------
   1.0        2024/07/22  AG(ARYAN)  1. Created this package
******************************************************************************/

   -- Logging
    k_user_name constant varchar2(50 char) := 'HALO';
    k_module_name constant varchar2(50 char) := 'MQ';
    k_package_name constant varchar2(50 char) := 'MQ_IMPORT_JSON';
    k_save_msg_clobs constant number := 1;
    procedure mq_data_insert (
        p_json_text     clob,
        v_json_response out clob
    );

end mq_import_json;
/

