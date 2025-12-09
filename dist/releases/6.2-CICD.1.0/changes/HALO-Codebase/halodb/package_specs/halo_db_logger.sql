-- liquibase formatted sql
-- changeset HALODB:1764325190129 stripComments:false  logicalFilePath:HALO-Codebase\halodb\package_specs\halo_db_logger.sql
-- sqlcl_snapshot src/database/halodb/package_specs/halo_db_logger.sql:null:9333af6e3b3ed24922eb3f9e1e827b96e402e8be:create

create or replace package halodb.halo_db_logger as
/******************************************************************************
   NAME:       HALO_DB_LOGGER OLTP branch
   AUTHOR:     David Lomax
   PURPOSE:    Write logging calls to the HALO Common log, from the HALODB Schema.
               Keep synchronised with the copy in HALO.

   REVISIONS:
   Ver        Date        Author           Description
   ---------  ----------  -----------      ------------------------------------
   3.0        2025/08/01  lomaxd           9. HLP-14614: Split out log rotation.  This pkg should be same as the HALO one now.
   1.7        2024/02/26  lomaxd           8. Added k_VIEW_BASE_NAME.
   1.6        2023/12/28  lomaxd           7. Added K_MAX_LOG_TEXT_LENGTH to avoid crashing due to text too long
   1.5        2023/12/20  lomaxd           6. HLP-7521: Fix cause of hanging - revert config lookup for System Log Level - use constant it's safer and faster.
   1.4        2023/10/03  lomaxd           5. ProHalo version.
   1.3        2023/09/12  lomaxd           4. Renamed K_LOG_LEVEL to K_DEFAULT_LOG_LEVEL.
   1.2        2023/04/25  lomaxd           3. Made JOB_SCHEDULE public.
   1.1        2023/04/20  lomaxd           2. Added trace level.   
   1.0        2021/08/16  lomaxd           1. Created this package body.   
******************************************************************************/

   -- IMPORTANT: These constants must be aligned with HALO_DB_LOGGER packages in other schemas (HALO).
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
    k_user_name constant varchar2(128 char) := 'HALODB';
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

