-- liquibase formatted sql
-- changeset HALODB:1764246822166 stripComments:false  logicalFilePath:HALO-Codebase\halodb\package_specs\ddl_util.sql
-- sqlcl_snapshot src/database/halodb/package_specs/ddl_util.sql:null:0397bc435f9f47f22c9a0781fed958bf4ca79ac6:create

create or replace package halodb.ddl_util as
/******************************************************************************
   NAME:       DDL_UTIL
   PURPOSE:    Helps track tables, sequences, constraints, indexes.

   REVISIONS:
   Ver   Date        Author   Description
   ----  ----------  -------  ------------------------------------
   2.2   2025/04/08  lomaxd   10. Moved UPDATE_TABLE from HALO_DB_LOGGER to here (UPDATE_LOG_TBL_METADATA) to eliminate dependency on this package.
   2.1   2024/12/19  lomaxd   9. Moved GET_DATA_DEFAULT to HALO_DB_UTIL.
   2.0   2024/12/09  lomaxd   8. Added GET_DATA_DEFAULT.
   1.9   2024/12/09  lomaxd   7. Added DETECT_PARENT_KEYS.
   1.8   2024/12/08  lomaxd   6. Added delete log trigger generation.
   1.7   2024/10/22  lomaxd   8. Added GENERATE_RECORD_INSERT.
   1.6   2024/09/24  lomaxd   7. Added Generate and compile ETL views.
   1.5   2024/09/04  lomaxd   6. Gather list of pages (New DETECT_PAGES).
   1.4   2024/07/03  lomaxd   5. Added view generation.
   1.3   2023/10/03  lomaxd   4. ProHalo version.
   1.2   2023/08/11  lomaxd   3. Added MOVE_INDEXES_SCHEMA, FIXUP_LAST_MODIFIED_DATE.
   1.1   2023/05/30  lomaxd   2. Added DO_REPORT, MOVE_INDEX_SCHEMA, COMPILE_INVALID_OBJECTS, ENABLE_ALL_CONSTRAINTS, ENABLE_ALL_TRIGGERS, FIXUP
   1.0   2023/03/25  lomaxd   1. Created this package.
******************************************************************************/

   -- Logging
    k_user_name constant varchar2(50 char) := 'HALODB';
    k_module_name constant varchar2(50 char) := 'CORE';
    k_package_name constant varchar2(50 char) := 'DDL_UTIL';

   -- Email
    k_email_sender constant varchar2(50 char) := 'support@insife.com';   -- Do not use alarms@insife.com 
    k_email_sender_alarm constant varchar2(50 char) := 'alarms@insife.com';   -- For security alerts only
   --k_EMAIL_RECIPIENT              CONSTANT VARCHAR2 (50 CHAR) := 'David.Lomax@insife.com';
    k_email_recipient constant varchar2(50 char) := 'db-support-group@insife.com';

   -- Special
    k_has_apex constant boolean := true;
    k_is_multitenant constant boolean := true;
    k_user_name_interface_etl constant varchar2(50 char) := 'INTERFACE_DATAMART';

   -- Helpers
    function escape_sql (
        p_input in varchar2
    ) return varchar2;

    procedure move_index_schema (
        p_index_name in varchar2,
        p_old_owner  in varchar2,
        p_new_owner  in varchar2
    );

    procedure move_indexes_schema (
        p_old_owner in varchar2,
        p_new_owner in varchar2
    );

    procedure compile_invalid_objects;

    procedure enable_all_constraints;

    procedure enable_all_triggers;

    procedure fixup_last_modified_date;

    procedure fixup;

    procedure capture;

    procedure update_log_tbl_metadata;

    procedure do_report;

    procedure copy_indexes (
        p_index_from_schema in varchar2,
        p_table_from_schema in varchar2,
        p_index_to_schema   in varchar2,
        p_table_to_schema   in varchar2,
        p_table_pattern     in varchar2
    );

    function get_ddl (
        p_type   in varchar2,
        p_schema in varchar2,
        p_name   in varchar2
    ) return clob;

    function get_remote_ddl (
        p_type   in varchar2,
        p_schema in varchar2,
        p_name   in varchar2,
        p_dblink in varchar2
    ) return clob;

    procedure pull_tables (
        p_schema in varchar2,
        p_name   in varchar2,
        p_dblink in varchar2
    );

    procedure pull_views (
        p_schema in varchar2,
        p_name   in varchar2,
        p_dblink in varchar2
    );

    procedure detect_tbls_cols;

    procedure detect_sequences;

    procedure detect_pks;

    procedure detect_parent_keys;

    procedure detect_main_page;

    procedure detect_pages;

    function generate_delete_log_trg (
        p_table_owner in varchar2,
        p_table       in varchar2
    ) return clob;

    function generate_delete_log_trgs (
        p_table_owner in varchar2,
        p_pattern     in varchar2
    ) return clob;

    function generate_view (
        p_table_owner in varchar2,
        p_syn_owner   in varchar2,
        p_table       in varchar2
    ) return clob;

    function generate_views (
        p_table_owner in varchar2,
        p_syn_owner   in varchar2,
        p_pattern     in varchar2
    ) return clob;

    function generate_etl_delete_log_inserts (
        p_table_owner in varchar2
    ) return clob;

    function generate_etl_view (
        p_table_owner in varchar2,
        p_table       in varchar2
    ) return clob;

    function generate_etl_views (
        p_table_owner in varchar2,
        p_pattern     in varchar2
    ) return clob;

    procedure generate_etl_views_and_compile (
        p_table_owner in varchar2,
        p_pattern     in varchar2
    );

    function generate_record_insert (
        p_table_owner in varchar2,
        p_table_name  in varchar2,
        p_rowid       in varchar2,
        p_pk_seq_name in varchar2
    ) return clob;

    function generate_table_inserts (
        p_table_owner     in varchar2,
        p_table_name      in varchar2,
        p_where_clause    in varchar2,
        p_order_by_clause in varchar2,
        p_pk_seq_name     in varchar2
    ) return clob;

    procedure export_trg (
        p_pattern in varchar2
    );

    procedure export_mt_views (
        p_pattern in varchar2
    );

    procedure export_etl_views (
        p_pattern in varchar2
    );

end ddl_util;
/

