-- liquibase formatted sql
-- changeset HALODB:1764325191260 stripComments:false  logicalFilePath:HALO-Codebase\halodb\package_specs\halodb_db_logrotate.sql
-- sqlcl_snapshot src/database/halodb/package_specs/halodb_db_logrotate.sql:null:2e493f630177bc18d89ec909117d084829f8aadc:create

create or replace package halodb.halodb_db_logrotate as
/******************************************************************************
   NAME:       HALODB_DB_LOGROTATE
   PURPOSE:    I am the real logger.  I rotate the log tables.

   REVISIONS:
   Ver        Date        Author           Description
   ---------  ----------  -----------      ------------------------------------
   1.0        2025/08/01  lomaxd           1. Created this package body.   
******************************************************************************/

   -- IMPORTANT: These constants must be aligned with HALODB_DB_LOGROTATE packages in other schemas (HALO).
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
    k_keep_debug_days constant number := 7;
    k_keep_info_days constant number := 14;
    k_keep_warn_days constant number := 14;
    k_keep_error_days constant number := 30;
    k_only_outside_hours constant boolean := false;
    k_working_hours_from constant number := 07;
    k_working_hours_to constant number := 18;
    k_max_log_text_length constant number := 4000;

   -- Table and partition names
    k_table_name constant varchar2(60 char) := 'HALODB_DB_LOG_TBL';
    k_partition_prefix constant varchar2(60 char) := 'HALODB_DB_LOG_P_';
    k_partition_name_default constant varchar2(60 char) := '99991231';
    k_synonym_name constant varchar2(60 char) := 'HALODB_DB_LOG_SYN';
    k_view_base_name constant varchar2(60 char) := 'VW_HALODB_DB_LOG';

   -- Other
    k_user_name constant varchar2(128 char) := 'HALODB';
    k_module_name constant varchar2(128 char) := 'Logging';
    k_package_name constant varchar2(128 char) := 'HALODB_DB_LOGROTATE';

   -- Scheduled job details
    k_job_name constant varchar2(50 char) := 'SCHEDULE_JOB_DB_LOG_CLEAN';
    k_job_str constant varchar2(2000 char) := 'HALODB_DB_LOGROTATE.CLEAN;';
    procedure recompile_me;

    procedure test;

    procedure rebuild_invalid_indexes;

    procedure drop_invalid_indexes;

    procedure drop_indexes_and_constraints;

    procedure create_indexes_and_constraints (
        p_table_name in varchar2
    );

    procedure truncate_all;

    procedure job_schedule;

    procedure clean;

    procedure clean_background;

end halodb_db_logrotate;
/

