-- liquibase formatted sql
-- changeset HALO:1764246450844 stripComments:false  logicalFilePath:HALO-Codebase\halo\package_specs\signal_management_inbound_apis.sql
-- sqlcl_snapshot src/database/halo/package_specs/signal_management_inbound_apis.sql:null:5d4c4be846b707cbda7dc2c5d57786d4f8efc30e:create

create or replace package halo.signal_management_inbound_apis as
/******************************************************************************
   NAME:       SIGNAL_MANAGEMENT_INBOUND_APIS
   PURPOSE:    Unknown

   REVISIONS:
   Ver   Date        Author   Description
   ----  ----------  -------  ------------------------------------
   1.0   2024/05/14  lomaxd   No version history.  Header added.  Code formatted.
******************************************************************************/

    function get_crs_mstr_id_for_src_sys_ref (
        p_source_system_ref varchar2,
        p_wf_id             integer
    ) return number;

    function gom_crs_data_insert_call (
        p_json_text in clob
    ) return varchar2;

end signal_management_inbound_apis;
/

