create or replace package halodb.auditing_ddl as
/******************************************************************************
   NAME:       AUDITING_DDL
   PURPOSE:

   REVISIONS:
   Ver        Date        Author           Description
   ---------  ----------  -----------      ------------------------------------
   1.0        2025/04/08  lomaxd           1. Created this package body.   
******************************************************************************/

   -- Other
    k_user_name constant varchar2(128 char) := 'HALODB';
    k_module_name constant varchar2(128 char) := 'Auditing';
    k_package_name constant varchar2(128 char) := 'AUDITING_DDL';

   -- Preferences
    k_trg_compact_lines constant boolean := true;
    function generate_trg_ddl (
        p_owner     in varchar2,
        p_tablename in varchar2
    ) return clob;

    function generate_trg_ddl return clob;

    procedure create_audit_triggers;

end auditing_ddl;
/


-- sqlcl_snapshot {"hash":"b2c40d9e54c4dee455bb3719c671513b92557054","type":"PACKAGE_SPEC","name":"AUDITING_DDL","schemaName":"HALODB","sxml":""}