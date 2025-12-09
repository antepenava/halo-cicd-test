-- liquibase formatted sql
-- changeset HALO:1764246440537 stripComments:false  logicalFilePath:HALO-Codebase\halo\package_specs\halo_db_logger.sql
-- sqlcl_snapshot src/database/halo/package_specs/halo_db_logger.sql:null:4d8ae2c58f95611b2ef8dde9b488bd559670917c:create

create or replace package halo.halo_db_logger as
/******************************************************************************
   NAME:       HALO_DB_LOGGER OLTP branch
   AUTHOR:     David Lomax
   PURPOSE:    Write logging calls to the HALO Common log, from the HALO Schema.
               Keep synchronised with the copy in HALODB.

   REVISIONS:
   Ver        Date        Author           Description
   ---------  ----------  -----------      ------------------------------------
   3.0        2025/08/01  lomaxd           4. HLP-14614: Split out log rotation.  This pkg should be same as the HALODB one now.
   2.2        2023/12/28  lomaxd           3. Added K_MAX_LOG_TEXT_LENGTH to avoid crashing due to text too long
   2.1        2023/12/20  lomaxd           2. HLP-7521: Fix cause of hanging - revert config lookup for System Log Level - use constant it's safer and faster.
   2.0        2023/10/03  lomaxd           1. ProHalo cut-down version.
******************************************************************************/

   -- IMPORTANT: These constants must be aligned with HALO_DB_LOGGER packages in other schemas (HALODB).
    k_ll_trace constant number := 0;
    k_ll_debug constant number := 1;
    k_ll_info constant number := 2;
    k_ll_warn constant number := 3;
    k_ll_error constant number := 4;

   -- Defaults (these apply to the user-passed parameters when writing the log)
    k_default_module_name constant varchar2(60 char) := 'Unspecified';
    k_default_package_name constant varchar2(60 char) := 'Unspecified';
    k_default_procedure_name constant varchar2(60 char) := 'Unspecified';
    k_default_log_level constant number := k_ll_debug;   -- Level to use if the caller doesnt specify

   -- Config
    k_system_log_level constant number := k_ll_debug;
    k_dbms_output constant boolean := true;
    k_max_log_text_length constant number := 4000;

   -- Other
    k_user_name constant varchar2(128 char) := 'HALO';
    k_module_name constant varchar2(128 char) := 'Logging';
    k_package_name constant varchar2(128 char) := 'HALO_DB_LOGGER';
    procedure recompile_me;

    procedure test;

    procedure write_log (
        p_modulename    in varchar2,
        p_username      in varchar2,
        p_packagename   in varchar2,
        p_procedurename in varchar2,
        p_loglevel      in number,
        p_text          in varchar2
    );

end halo_db_logger;
/

