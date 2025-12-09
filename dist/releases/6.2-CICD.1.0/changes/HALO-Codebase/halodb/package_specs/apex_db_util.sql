-- liquibase formatted sql
-- changeset HALODB:1764325189342 stripComments:false  logicalFilePath:HALO-Codebase\halodb\package_specs\apex_db_util.sql
-- sqlcl_snapshot src/database/halodb/package_specs/apex_db_util.sql:null:5b203dec145b1c5a31e83ae4533a5ef75d44e148:create

create or replace package halodb.apex_db_util as
/******************************************************************************
   NAME:       APEX_DB_UTIL
   PURPOSE:    Provides helper and utility functions, specific to using AWS/RDS/Apex

   REVISIONS:
   Ver   Date        Author   Description
   ----  ----------  -------  ------------------------------------
   1.0   2024/01/30  lomaxd   Created this package.
******************************************************************************/

   -- Package logging
    k_user_name constant varchar2(50 char) := 'HALODB';
    k_module_name constant varchar2(50 char) := 'General';
    k_package_name constant varchar2(50 char) := 'APEX_DB_UTIL';

   -- Temporary/DB building only
    k_disable_all_logging constant boolean := false;

   --EX_STATS_TBL_TOO_OLD           EXCEPTION;
   --EX_INVALID_TABLENAME           EXCEPTION;
   --EX_INVALID_RECIPIENTS          EXCEPTION;
   --EX_PARSER_CONTROL_FAIL         EXCEPTION;
   --EX_CONSTRAINT_ERROR            EXCEPTION;
   --EX_TIMEOUT                     EXCEPTION;
   --EX_EMBEDDED_ERROR              EXCEPTION;
    ex_missing_parameters exception;
   
   --PRAGMA EXCEPTION_INIT(EX_STATS_TBL_TOO_OLD, -20000);
   --PRAGMA EXCEPTION_INIT(EX_INVALID_TABLENAME, -20001);
   --PRAGMA EXCEPTION_INIT(EX_INVALID_RECIPIENTS, -20002);
   --PRAGMA EXCEPTION_INIT(EX_PARSER_CONTROL_FAIL, -20003);
   --PRAGMA EXCEPTION_INIT(EX_CONSTRAINT_ERROR, -20004);
   --PRAGMA EXCEPTION_INIT(EX_TIMEOUT, -20005);
   --PRAGMA EXCEPTION_INIT(EX_EMBEDDED_ERROR, -20006);
    pragma exception_init ( ex_missing_parameters, -20007 );
   
   --k_EX_STATS_TBL_TOO_OLD         CONSTANT NUMBER := -20000;
   --k_EX_INVALID_TABLENAME         CONSTANT NUMBER := -20001;
   --k_EX_INVALID_RECIPIENTS        CONSTANT NUMBER := -20002;
   --k_EX_PARSER_CONTROL_FAIL       CONSTANT NUMBER := -20003;
   --k_EX_CONSTRAINT_ERROR          CONSTANT NUMBER := -20004;
   --k_EX_TIMEOUT                   CONSTANT NUMBER := -20005;
   --k_EX_EMBEDDED_ERROR            CONSTANT NUMBER := -20006;
    k_ex_missing_parameters constant number := -20007;
    procedure disable_scheduler;

    procedure enable_scheduler;

    function get_clob_from_url (
        p_url varchar2
    ) return clob;

    procedure kill_session (
        p_sid    in number,
        p_serial in number
    );

    procedure kill_all_sessions;

    procedure unlock_page (
        p_num in number
    );

    procedure recompile_me;

end apex_db_util;
/

