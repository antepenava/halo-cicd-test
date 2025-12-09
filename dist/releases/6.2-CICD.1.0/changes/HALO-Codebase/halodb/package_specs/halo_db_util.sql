-- liquibase formatted sql
-- changeset HALODB:1764325191161 stripComments:false  logicalFilePath:HALO-Codebase\halodb\package_specs\halo_db_util.sql
-- sqlcl_snapshot src/database/halodb/package_specs/halo_db_util.sql:null:293cd793b45021d86eca2438fb581836a0a6e697:create

create or replace package halodb.halo_db_util as
/******************************************************************************
   NAME:       HALO_DB_UTIL
   PURPOSE:    Provides helper and utility functions for batch jobs etc.

   REVISIONS:
   Ver   Date        Author   Description
   ----  ----------  -------  ------------------------------------
   6.51  2025/11/17  lomaxd   BugFix: GREATEST_* and LEAST_* functions.
   6.5   2025/10/13  lomaxd   Added LEAST_*_IGNORE_NULL functions.
   6.4   2025/06/19  lomaxd   Added LONG_HASH.
   6.3   2025/05/22  lomaxd   Added ESCAPE_ORATEXT_WORDS.
   6.2   2025/05/02  lomaxd   Added TRUNCATE_AND_ANALYZE_TBLS.
   6.11  2025/02/10  lomaxd   Need separate parameter names in overloads for SGML Encode/Decode.
   6.1   2025/01/27  lomaxd   Added encode/decode functions.
   6.06  2024/12/16  lomaxd   Added GET_COLUMN_DEFAULT.
   6.05  2024/12/16  lomaxd   Added RENAME_OBJECT.
   6.04  2024/12/13  lomaxd   Made ENABLE_SEQUENCES_CACHE + DISABLE_SEQUENCES_CACHE overrides consistent.
   6.03  2024/11/29  lomaxd   Added REFRESH_MVS overload to swallow exceptions by default.
   6.02  2024/11/22  lomaxd   Added GET_TABLE_SIZE function.
   6.01  2024/11/22  lomaxd   Added move tablespace overload procedure.
   6.0   2024/11/18  lomaxd   Added move tablespace procedures.
   5.9   2024/11/17  lomaxd   Added KILL_OTHERS procedure.
   5.8   2024/11/15  lomaxd   Added disable scheduler into DO_BACKGROUND_JOB.
   5.7   2024/09/27  lomaxd   Added REFRESH_MV + REFRESH_MVS procedures.
   5.6   2024/06/27  lomaxd   Added GET_REMOTE_CLOB function.
   5.5   2024/06/27  lomaxd   Added CRLF function.
   5.4   2024/06/24  lomaxd   Improved TRIM_ELIPSIS + SUPERTRIM_ELIPSIS.
   5.3   2024/05/15  lomaxd   Added ESCAPE_SQL.
   5.2   2024/04/26  lomaxd   Added TO_TIMESTAMP_NO_TZ.
   5.1   2024/04/09  lomaxd   Added RECREATE_INDEX.
   5.0   2024/02/27  lomaxd   Added SLEEP.
   4.9   2024/02/18  lomaxd   Added DROP_INDEXES.
   4.8   2024/02/16  lomaxd   Added FIX_MULTIBYTE_CORRUPTION.
   4.7   2024/02/15  lomaxd   Added BASE64_ENCODE overloads.
   4.6   2024/02/06  lomaxd   Added PRETTIFY_JSON2.
   4.5   2024/01/31  lomaxd   AWS/RDS/Apex split package into APEX_DB_UTIL.
   4.4   2023/12/21  lomaxd   Added GET_TIMESTAMP.
   4.3   2023/12/11  lomaxd   HLP-7411: Added COUNT_OCCURRENCES + UNFORMAT_NUMBER.
   4.2   2023/12/04  lomaxd   Added Added DISABLE_SCHEDULED_JOBS.
   4.1   2023/11/27  lomaxd   Added DISABLE_SEQUENCES_CACHE (overload with name pattern parameter).
   4.0   2023/11/24  lomaxd   Added DROP_TBL_INDEXES with p_Comprising_Column.
   3.99  2023/11/23  lomaxd   Added GRANT_ALL.
   3.98  2023/10/21  lomaxd   Added TRIM_ELIPSIS + SUPERTRIM_ELIPSIS.
   3.971 2023/10/17  lomaxd   Added GREATEST_NUMBER_IGNORE_NULL + GREATEST_DATE_IGNORE_NULL + GREATEST_TIMESTAMP_IGNORE_NULL.
   3.97  2023/10/13  lomaxd   Added FIX_TBL_CNS_DISABLED_VALIDATED.
   3.96  2023/10/11  lomaxd   Added PAD_STR_TO_MULTIPLE.
   3.95  2023/10/10  lomaxd   Added CLOB_TO_BLOB, CLOB_TO_BLOB2, VARCHAR2_TO_BLOB, COMPRESS_BLOB, DECOMPRESS_BLOB, COMPRESS_CLOB, DECOMPRESS_CLOB, COMPRESS_VARCHAR2, DECOMPRESS_VARCHAR2
   3.94  2023/09/28  lomaxd   Added BACKUP_TBLS + BACKUP_TBL.
   3.93  2023/09/28  lomaxd   Added DROP_TBL_TRIGGERS + DROP_TBLS_TRIGGERS + DROP_TBLS_CONSTRAINTS.
   3.92  2023/09/12  lomaxd   Added GET_MY_SID + GET_MY_SERIAL functions.
   3.91  2023/09/12  lomaxd   Added overload for START_SCHEDULED_JOB.
   3.90  2023/09/12  lomaxd   Added overload for ANALYZE_TABLE to cover locked tables and Domain Indexes.
   3.89  2023/09/12  lomaxd   Added function CHECK_TBL_STATS_LOCKED
   3.88  2023/09/11  lomaxd   Added function PRETTIFY_JSON
   3.87  2023/08/17  lomaxd   Added procedures to detect how stale are table statistics; STATS_ACCURACY + ANALYZE_TABLE_IF_STALE.
   3.86  2023/08/15  lomaxd   Added EXEC_AUTONOMOUS_TRANSACTION with COMMIT.
   3.85  2023/07/29  lomaxd   Added NUMBER_TO_BOOLEAN + CHAR_TO_BOOLEAN.  Split ESCAPE_ORATEXT_CHARS into ESCAPE_ORATEXT_CHARS + ESCAPE_ORATEXT_CHARS2.
   3.84  2023/07/29  lomaxd   Added ORATEXT_SEARCH_TERM + REMOVE_DUP_DELIMITERS for Oracle Text searching.
   3.83  2023/07/29  lomaxd   Added TIMESTAMP_DIFF.  Renamed TIME_DIFF to DATE_DIFF.  Added FORMAT_TIMESTAMP.
   3.82  2023/07/18  lomaxd   Invented NVL3 + CLOB_APPEND_CLOB + CLOB_APPEND_VARCHAR2 which handles NULL.
   3.81  2023/07/16  lomaxd   Added LEFTSTR + RIGHTSTR + ESCAPE_ORATEXT_CHARS.
   3.80  2023/07/12  lomaxd   Added BOOLEAN_TO_CHAR + BOOLEAN_TO_NUMBER + CLEAN_STR_U.
   3.79  2023/07/04  lomaxd   Added overload for BUILD_HTML_TABLE, to limit number of rows.
   3.78  2023/07/03  lomaxd   Added GET_RENDER_TYPE
   3.77  2023/06/30  lomaxd   Added GET_ORACLE_COL_TYPE + BUILD_HTML_TABLE
   3.76  2023/06/22  lomaxd   Added parameter to ENABLE_TBL_CONSTRAINTS + ENABLE_TBLS_CONSTRAINTS to enable constraints without Validating.
   3.75  2023/06/03  lomaxd   Added DROP_TBL_CONSTRAINTS + DROP_TBL_INDEXES + DISABLE_TBL_TRIGGERS overloads to disable raising exception if table invalid.
   3.74  2023/05/30  lomaxd   Added COMPILE_INVALID_OBJECTS.
   3.73  2023/05/25  lomaxd   Reinstated essential hash functions.
   3.72  2023/05/25  lomaxd   Moved hash functions from here to HASH_UTIL pkg.
   3.71  2023/05/22  lomaxd   Added LOCK_TBLS_STATS + UNLOCK_TBLS_STATS.  Added DISABLE_TBL_MONITORING, DISABLE_TBLS_MONITORING and ENABLE_TBL_MONITORING, ENABLE_TBLS_MONITORING
   3.7   2023/05/18  lomaxd   Added EXEC_IN_BLOCKS_F + EXEC_IN_BLOCKS.  Also added STOP_ALL_SCHEDULER_JOBS, DISABLE_SCHEDULER, ENABLE_SCHEDULER, FIX_SCHEDULER, KILL_ALL_SESSIONS, GET_LOCK_COUNT and the NUCLEAR_OPTION.
   3.62  2023/05/09  lomaxd   Added DROP_TBLS_INDEXES with pattern.
   3.61  2023/05/05  lomaxd   Added REBUILD_UNUSABLE_TBLS_INDEXES with pattern.  Also added REFRESH_DOMAIN_INDEX, REFRESH_TBL_DOMAIN_INDEXES, REFRESH_TBLS_DOMAIN_INDEXES.  And OPTIMIZE_DOMAIN_INDEX, OPTIMIZE_TBL_DOMAIN_INDEXES, OPTIMIZE_TBLS_DOMAIN_INDEXES.
   3.6   2023/04/25  lomaxd   Added overloads for JOB_SCHEDULE.
   3.54  2023/04/18  lomaxd   Added TO_BASE_N_STRING + TO_BINARY_STRING.
   3.53  2023/04/17  lomaxd   Added SetBit + ClearBit.
   3.52  2023/04/17  lomaxd   Added GetBit.
   3.51  2023/04/15  lomaxd   Changed RND function to return float.
   3.5   2023/04/07  lomaxd   Added PI function!
   3.4   2023/04/06  lomaxd   Added extra JOB_SCHEDULE overload with AUTO_DROP.
   3.3   2023/04/05  lomaxd   Added extra FORMAT_NUMBER for automatic decimal places.  Added STOP_SCHEDULED_JOB with Force.
   3.2   2023/04/04  lomaxd   Added ENABLE_TBL_ROW_MOVEMENT + SHRINK_TBL.
   3.1   2023/04/01  lomaxd   Added Hash functions
   3.03  2023/03/28  lomaxd   Added TRUNCATE_AND_ANALYZE overloads
   3.02  2023/03/28  lomaxd   Added DISABLE_TBLS_CONSTRAINTS + ENABLE_TBLS_CONSTRAINTS by pattern
   3.01  2023/03/28  lomaxd   Added ANALYZE_TABLES by pattern
   3.0   2023/03/25  lomaxd   Added more index unusable/rebuild procs and table defragmentation
   2.9   2023/03/23  lomaxd   Added Magical Timeboxed Gather Stats job
   2.8   2023/01/27  lomaxd   Added OBFUSCATE, OBFUSCATE_CHR, OBFUSCATE_WORD functions
   2.7   2023/01/26  lomaxd   Added OBFUSCATE function
   2.6   2023/01/04  lomaxd   Added ALIGN_SEQUENCE_VAL
   2.5   2022/11/22  lomaxd   Added NVL2 PL/SQL version, fixed rogue VARCHAR types to VARCHAR2
   2.4   2022/11/22  lomaxd   Added SUPERTRIM (with specified outer character), ESCAPE_SGML_CHARS + SGML_TO_CHARS
   2.3   2022/10/13  lomaxd   Added Dynamic SQL scalar query functions
   2.2   2022/10/05  lomaxd   Added ESCAPE_REGEX_CHARS function
   2.1   2022/07/20  lomaxd   Added LIMIT_LENGTH function
   2.0   2022/06/23  lomaxd   Added DISABLE_TBL_TRIGGERS. ENABLE_TBL_TRIGGERS, ENABLE_SEQUENCE_CACHE, DISABLE_SEQUENCE_CACHE
   1.9   2022/05/29  lomaxd   Added SUPERTRIM_INSIDE, and Reg. Exps.
   1.8   2022/04/08  lomaxd   Added GET_FLAG_CODE + GET_FLAG_VALUE
   1.7   2020/06/01  lomaxd   Added MAKE_TBL_NOLOGGING + MAKE_TBL_LOGGING
   1.6   2019/09/01  lomaxd   Added Make INMEMORY procedures to put tables into memory
   1.5   2018/06/19  lomaxd   Added enable/disable scheduled jobs
   1.41  2018/05/28  lomaxd   Added SUPERTRIM!
   1.4   2017/09/15  lomaxd   Added function versions of EXEC_NO_ERR + EXEC_NO_ERR_COMMIT which return the number of rows affected
   1.3   2017/08/01  lomaxd   Added DEBUG_SESSION_PARALLEL_END for parallel debugging with Alex v2.0.
   1.2   2017/03/30  lomaxd   Corrected k_PARALLEL_DEGREE_ATTRIBUTE default value to 0 (DEFAULT).
   1.1   2017/02/24  lomaxd   Many functions added for 7.13.  Added Eval.
   1.0   2014/07/11  lomaxd   Created this package.
******************************************************************************/

   -- Temporary/DB building only
    k_disable_all_logging constant boolean := false;

   -- Scheduled job details
    k_job_name_gather_stats constant varchar2(50 char) := 'JOB_GATHER_STATS_TIMEBOXED';
    k_stale_stats_min_age_days constant number := 3;
    k_defrag_space_threshold_mb constant number := 500;
    k_quiet_hours_from constant number := 2130;
    k_quiet_hours_to constant number := 0500;
    k_stale_stats_analysis_percent constant number := 100;
    k_stale_stats_threshold constant number := 0.7;
    k_defrag_analysis_percent constant number := 100;
    k_do_timeboxed_tbl_analysis constant boolean := true;
    k_do_timeboxed_tbl_defrag constant boolean := false;

   -- TRUE/FALSE for SQL
    k_false constant boolean := false;
    k_true constant boolean := true;

   -- Yes/No values
    k_no constant integer := 0;
    k_yes constant integer := 1;
    k_na constant integer := 2;
    k_unknown constant integer := 3;

   -- Other rarely useful constants
    k_beginning_of_time constant date := to_date ( '-4712/01/01', 'syyyy/mm/dd' );

   -- Regular expressions for cleaning strings, etc.
    k_regexp_clean_str_search constant varchar2(200 char) := '['
                                                             || chr(1)
                                                             || '-'
                                                             || chr(32)
                                                             || chr(127)
                                                             || ']+';
    k_regexp_clean_str_search_ws constant varchar2(200 char) := '\s\s+';
    k_regexp_clean_str_search_trim constant varchar2(200 char) := '^\s*|\s*$';
    k_regexp_clean_str_replace constant varchar2(200 char) := ' ';

   -- Logging
    k_user_name constant varchar2(50 char) := 'HALODB';
    k_module_name constant varchar2(50 char) := 'General DB';
    k_package_name constant varchar2(50 char) := 'HALO_DB_UTIL';

   -- Scheduled job details              
    k_job_name constant varchar2(128 char) := 'JOB_HALO_DB_UTIL_SPECIAL';
    k_job_str constant varchar2(2000 char) := 'HALO_DB_UTIL.DO_SPECIAL;';
    k_using_amazon_rds constant boolean := true;   -- Set to true if you're poor and using Amazon RDS instead of a proper Oracle instance. 
    k_using_ee constant boolean := false;   -- Set to true if you're poor and using Amazon RDS instead of a proper Oracle instance. 
    k_flush_shared_pool constant boolean := false;  -- Should be FALSE for Test & Production - not been agreed yet
    k_tbl_stats_tmp_export constant varchar2(32 char) := 'TMP_TBL_STATS_EXPORT';
    k_tbl_stats_export constant varchar2(32 char) := 'TBL_STATS_EXPORT';
    k_parallel_degree_attribute constant number := 0;  -- 0 = DEGREE DEFAULT, 1 = NOPARALLEL, or put 2, 3, 4...
    k_parallel_instances_attribute constant number := 0;  -- 0 = DEGREE DEFAULT, 1 = NOPARALLEL, or put 2, 3, 4...  -- DEPRECATED (Old Oracle)
    k_parallel_degree_policy constant varchar2(32 char) := 'AUTO';
    k_parallel_degree_limit constant varchar2(32 char) := 'CPU';
    k_parallel_max_servers constant number := 4;
    k_parallel_servers_target constant number := 4;
   --k_STATS_ESTIMATION_PERCENT     CONSTANT NUMBER            := 70;
    k_stats_estimation_percent constant number := -1;  -- -1 = Use Auto Sample in 12c, or put percentage 1-100
    k_seq_cache_size constant number := 10000;
    k_oracle_feature_version constant number := 12;
    k_use_dba_view constant boolean := false;  -- Should be FALSE since we dont have access
    k_db_nls_characterset constant varchar2(100 char) := 'AL32UTF8';
    type typ_running_proc is record (
            type        varchar2(32 char),
            username    varchar2(32 char),
            object_name varchar2(32 char),
            status      varchar2(32 char),
            schemaname  varchar2(32 char),
            osuser      varchar2(200 char),
            machine     varchar2(200 char),
            program     varchar2(32 char)
    );
    type typ_email_address_array is
        table of varchar2(200) index by binary_integer;
    type typ_running_procs is
        table of typ_running_proc index by pls_integer;
    ex_stats_tbl_too_old exception;
    ex_invalid_tablename exception;
    ex_invalid_recipients exception;
   --EX_PARSER_CONTROL_FAIL         EXCEPTION;
    ex_constraint_error exception;
    ex_timeout exception;
    ex_embedded_error exception;
    ex_missing_parameters exception;
    pragma exception_init ( ex_stats_tbl_too_old, -20000 );
    pragma exception_init ( ex_invalid_tablename, -20001 );
    pragma exception_init ( ex_invalid_recipients, -20002 );
   --PRAGMA EXCEPTION_INIT(EX_PARSER_CONTROL_FAIL, -20003);
    pragma exception_init ( ex_constraint_error, -20004 );
    pragma exception_init ( ex_timeout, -20005 );
    pragma exception_init ( ex_embedded_error, -20006 );
    pragma exception_init ( ex_missing_parameters, -20007 );
    k_ex_stats_tbl_too_old constant number := -20000;
    k_ex_invalid_tablename constant number := -20001;
    k_ex_invalid_recipients constant number := -20002;
   --k_EX_PARSER_CONTROL_FAIL       CONSTANT NUMBER := -20003;
    k_ex_constraint_error constant number := -20004;
    k_ex_timeout constant number := -20005;
    k_ex_embedded_error constant number := -20006;
    k_ex_missing_parameters constant number := -20007;

   -- Email
    k_smtp_recipient_delimiter constant varchar2(5 char) := ',';
    function bool_false return boolean
        deterministic;

    function bool_true return boolean
        deterministic;

    procedure sleep (
        p_time_secs in number
    );

    function exec_no_err_f (
        p_modulename  in varchar2,
        p_packagename in varchar2,
        p_procname    in varchar2,
        p_cmd         in clob
    ) return number;

    function exec_no_err_as_system_f (
        p_modulename  in varchar2,
        p_packagename in varchar2,
        p_procname    in varchar2,
        p_cmd         in varchar2
    ) return number;

    function exec_no_err_commit_f (
        p_modulename  in varchar2,
        p_packagename in varchar2,
        p_procname    in varchar2,
        p_cmd         in clob
    ) return number;

    procedure exec_no_err (
        p_modulename  in varchar2,
        p_packagename in varchar2,
        p_procname    in varchar2,
        p_cmd         in clob
    );

    procedure exec_no_err_commit (
        p_modulename  in varchar2,
        p_packagename in varchar2,
        p_procname    in varchar2,
        p_cmd         in clob
    );

    procedure rename_object (
        p_oldname in varchar2,
        p_newname in varchar2
    );

    procedure exec_autonomous_transaction (
        p_modulename  in varchar2,
        p_packagename in varchar2,
        p_procname    in varchar2,
        p_cmd         in clob
    );

    function exec_in_blocks_f (
        p_sql          in varchar2,
        p_tablename    in varchar2,
        p_pk_column    in varchar2,
        p_where_clause in varchar2,
        p_blocksize    in number
    ) return number;

    procedure exec_in_blocks (
        p_sql          in varchar2,
        p_tablename    in varchar2,
        p_pk_column    in varchar2,
        p_where_clause in varchar2,
        p_blocksize    in number
    );

    procedure exec_parallel (
        p_sql        in varchar2,
        p_table_name in varchar2
    );

    function select_scalar_str_no_err_f (
        p_modulename  in varchar2,
        p_packagename in varchar2,
        p_procname    in varchar2,
        p_cmd         in clob
    ) return varchar2;

    function select_scalar_num_no_err_f (
        p_modulename  in varchar2,
        p_packagename in varchar2,
        p_procname    in varchar2,
        p_cmd         in clob
    ) return number;

    procedure lock_stats (
        p_tablename in varchar2
    );

    procedure lock_tbls_stats (
        p_pattern in varchar2
    );

    procedure unlock_stats (
        p_tablename in varchar2
    );

    procedure unlock_tbls_stats (
        p_pattern in varchar2
    );

    function check_tbl_stats_locked (
        p_tablename in varchar2
    ) return boolean;

    procedure disable_tbl_monitoring (
        p_tablename in varchar2
    );

    procedure disable_tbls_monitoring (
        p_pattern in varchar2
    );

    procedure enable_tbl_monitoring (
        p_tablename in varchar2
    );

    procedure enable_tbls_monitoring (
        p_pattern in varchar2
    );

    function stats_accuracy (
        p_tablename in varchar2
    ) return number;

    procedure analyze_table (
        p_tablename              in varchar2,
        p_estimate_percent       in number,
        p_analyze_locked         in boolean,
        p_analyze_domain_indexes in boolean
    );

    procedure analyze_table (
        p_tablename        in varchar2,
        p_estimate_percent in number
    );

    procedure analyze_table (
        p_tablename in varchar2
    );

    procedure analyze_table_if_stale (
        p_tablename in varchar2
    );

    procedure analyze_table_if_stale (
        p_tablename        in varchar2,
        p_estimate_percent in number
    );

    procedure analyze_all_tables;

    procedure analyze_tables (
        p_pattern in varchar2
    );

    procedure analyze_tables (
        p_pattern          in varchar2,
        p_estimate_percent in number
    );

    procedure analyze_index (
        p_indexname in varchar2
    );

    procedure analyze_index (
        p_indexname        in varchar2,
        p_estimate_percent in number
    );

    procedure gather_stats_for_stale;
   --PROCEDURE GATHER_STATS_FOR_DB;
   --PROCEDURE GATHER_STATS_FOR_SYSTEM;
    procedure list_stale_stats;

    procedure recreate_index (
        p_indexname in varchar2
    );

    procedure rebuild_index (
        p_indexname in varchar2
    );

    procedure rebuild_tbl_indexes (
        p_tablename in varchar2
    );

    procedure rebuild_all_indexes;

    procedure rebuild_unusable_indexes;

    procedure rebuild_unusable_tbl_indexes (
        p_tablename in varchar2
    );

    procedure rebuild_unusable_tbls_indexes (
        p_pattern in varchar2
    );

    procedure refresh_domain_index (
        p_indexname in varchar2
    );

    procedure refresh_tbl_domain_indexes (
        p_tablename in varchar2
    );

    procedure refresh_tbls_domain_indexes (
        p_pattern in varchar2
    );

    procedure refresh_mv (
        p_name in varchar2
    );

    procedure refresh_mvs (
        p_pattern      in varchar2,
        p_raise_errors in boolean
    );

    procedure refresh_mvs (
        p_pattern in varchar2
    );

    procedure optimize_domain_index (
        p_indexname in varchar2
    );

    procedure optimize_tbl_domain_indexes (
        p_tablename in varchar2
    );

    procedure optimize_tbls_domain_indexes (
        p_pattern in varchar2
    );

    procedure mark_tbl_indexes_unusable (
        p_tablename in varchar2
    );

    procedure mark_all_indexes_unusable;

    procedure fix_multibyte_corruption (
        p_table_pattern  in varchar2,
        p_column_pattern in varchar2
    );

    procedure defrag_tbl (
        p_tablename        in varchar2,
        p_estimate_percent in number
    );

    procedure defrag_tbl (
        p_tablename in varchar2
    );

    procedure enable_parallel;

    procedure force_parallel;

    procedure disable_parallel;

    procedure debug_session_parallel (
        p_action in varchar2
    );

    procedure debug_session_parallel_end;

    procedure performance_fixes_before (
        p_parallel in boolean
    );

    procedure performance_fixes_after (
        p_parallel in boolean
    );

    procedure truncate_and_drop_indx (
        p_tablename    in varchar2,
        p_drop_pk      in boolean,
        p_purge        in boolean default false,
        p_drop_storage in boolean default false
    );

    procedure truncate_and_analyze (
        p_tablename        in varchar2,
        p_purge            in boolean,
        p_drop_storage     in boolean,
        p_raise_exceptions in boolean
    );

    procedure truncate_and_analyze (
        p_tablename    in varchar2,
        p_purge        in boolean,
        p_drop_storage in boolean
    );

    procedure truncate_and_analyze (
        p_tablename in varchar2,
        p_purge     in boolean
    );

    procedure truncate_and_analyze (
        p_tablename in varchar2
    );

    procedure truncate_and_analyze_tbls (
        p_pattern          in varchar2,
        p_purge            in boolean,
        p_drop_storage     in boolean,
        p_raise_exceptions in boolean
    );

    procedure truncate_and_analyze_tbls (
        p_pattern      in varchar2,
        p_purge        in boolean,
        p_drop_storage in boolean
    );

    procedure truncate_and_analyze_tbls (
        p_pattern in varchar2,
        p_purge   in boolean
    );

    procedure truncate_and_analyze_tbls (
        p_pattern in varchar2
    );

    function get_table_size (
        p_tablename in varchar2
    ) return number;

    procedure move_tbl_lob_tablespace (
        p_table_name         in varchar2,
        p_col_name           in varchar2,
        p_new_lob_tablespace in varchar2
    );

    procedure move_tbl_lobs_tablespace (
        p_table_name         in varchar2,
        p_new_lob_tablespace in varchar2
    );

    procedure move_tbl_tablespace (
        p_table_name         in varchar2,
        p_new_tablespace     in varchar2,
        p_new_lob_tablespace in varchar2
    );

    procedure move_idx_tablespace (
        p_index_name     in varchar2,
        p_new_tablespace in varchar2
    );

    procedure move_tablespace (
        p_object_name    in varchar2,
        p_object_type    in varchar2,
        p_new_tablespace in varchar2
    );

    procedure move_objects_tablespace (
        p_pattern        in varchar2,
        p_old_tablespace in varchar2,
        p_new_tablespace in varchar2
    );

    procedure move_objects_tablespace (
        p_pattern        in varchar2,
        p_new_tablespace in varchar2
    );

    procedure truncate_nologging_tables;

    procedure check_nologging_tables;

    procedure debug_idx_cns_for_tbl (
        p_tablename in varchar2
    );

    function table_exists (
        p_tablename in varchar2
    ) return boolean;

    procedure drop_tbl_indexes (
        p_tablename         in varchar2,
        p_comprising_column in varchar2,
        p_drop_pk           in boolean,
        p_raise_errors      in boolean
    );

    procedure drop_tbl_indexes (
        p_tablename    in varchar2,
        p_drop_pk      in boolean,
        p_raise_errors in boolean
    );

    procedure drop_tbl_indexes (
        p_tablename in varchar2,
        p_drop_pk   in boolean
    );

    procedure drop_tbl_indexes (
        p_tablename in varchar2
    );

    procedure drop_tbls_indexes (
        p_pattern in varchar2,
        p_drop_pk in boolean
    );

    procedure drop_indexes (
        p_pattern in varchar2
    );

    procedure drop_tbl_indexes_for_col (
        p_tablename  in varchar2,
        p_columnname in varchar2
    );

    procedure drop_tbl_constraints (
        p_tablename    in varchar2,
        p_raise_errors in boolean
    );

    procedure drop_tbl_constraints (
        p_tablename in varchar2
    );

    procedure drop_tbls_constraints (
        p_pattern in varchar2
    );

    procedure drop_tbl_triggers (
        p_table        in varchar2,
        p_raise_errors in boolean
    );

    procedure drop_tbl_triggers (
        p_table in varchar2
    );

    procedure drop_tbls_triggers (
        p_pattern in varchar2
    );

    procedure drop_all_sequences;

    procedure drop_all_tables;

    procedure drop_tbls (
        p_pattern in varchar2
    );

    procedure drop_views (
        p_pattern in varchar2
    );

    procedure drop_all_grants_to_tables;

    procedure drop_all_grants_to_sequences;

    procedure drop_all_grants_to_user (
        p_user in varchar2
    );
   --FUNCTION RND RETURN INTEGER;
    function rnd return number;

    function is_number (
        p_string in varchar2
    ) return boolean
        deterministic
        result_cache;

    function get_number (
        p_string in varchar2
    ) return number
        deterministic
        result_cache;

    function count_occurrences (
        p_char   in varchar,
        p_string in varchar2
    ) return number
        deterministic
        result_cache;

    function unformat_number (
        p_string in varchar2
    ) return number
        deterministic
        result_cache;

    function supertrim (
        p_term in varchar2
    ) return varchar2
        deterministic;

    function supertrim_inside (
        p_term in varchar2
    ) return varchar2
        deterministic;

    function supertrim (
        p_term       in varchar2,
        p_outer_char in varchar2
    ) return varchar2
        deterministic;

    function trim_elipsis (
        p_input      in varchar2,
        p_max_length in number
    ) return varchar2
        deterministic;

    function supertrim_elipsis (
        p_input      in varchar2,
        p_max_length in number
    ) return varchar2
        deterministic;

    function clean_str (
        p_term in varchar2
    ) return varchar2
        deterministic;

    function clean_str_u (
        p_term in varchar2
    ) return varchar2
        deterministic;

    function leftstr (
        p_term  in varchar2,
        p_chars in number
    ) return varchar2
        deterministic;

    function rightstr (
        p_term  in varchar2,
        p_chars in number
    ) return varchar2
        deterministic;

    function pad_str_to_multiple (
        p_in_str   in varchar2,
        p_multiple in number,
        p_padchar  in varchar2
    ) return varchar2
        deterministic;

    function pad_str_to_multiple (
        p_in_str   in varchar2,
        p_multiple in number
    ) return varchar2
        deterministic;

    procedure drop_scheduled_job (
        p_job_name in varchar2
    );

    procedure drop_scheduled_job (
        p_job_name in varchar2,
        p_force    in boolean
    );

    procedure job_schedule_daily (
        p_job_name in varchar2
    );

    procedure job_schedule_hourly (
        p_job_name in varchar2
    );

    procedure job_schedule (
        p_job_name        in varchar2,
        p_job_action      in varchar2,
        p_job_type        in varchar2,
        p_auto_drop       in boolean,
        p_start_date      in timestamp,
        p_repeat_interval in varchar2
    );

    procedure job_schedule (
        p_job_name   in varchar2,
        p_job_action in varchar2,
        p_job_type   in varchar2,
        p_auto_drop  in boolean,
        p_start_date in timestamp
    );

    procedure job_schedule (
        p_job_name   in varchar2,
        p_job_action in varchar2,
        p_job_type   in varchar2,
        p_auto_drop  in boolean
    );

    procedure job_schedule (
        p_job_name   in varchar2,
        p_job_action in varchar2,
        p_job_type   in varchar2
    );

    procedure start_scheduled_job (
        p_job_name         in varchar2,
        p_raise_exceptions in boolean
    );

    procedure start_scheduled_job (
        p_job_name in varchar2
    );

    procedure stop_scheduled_job (
        p_job_name in varchar2,
        p_force    in boolean
    );

    procedure stop_scheduled_job (
        p_job_name in varchar2
    );

    procedure stop_all_scheduler_jobs;

    function get_my_sid return number;

    function get_my_serial return number;

    procedure kill_session_rds (
        p_sid    in number,
        p_serial in number
    );

    procedure kill_session_std (
        p_sid    in number,
        p_serial in number
    );

    procedure kill_session (
        p_sid    in number,
        p_serial in number
    );
   --PROCEDURE KILL_ALL_SESSIONS_RDS;
   --PROCEDURE KILL_ALL_SESSIONS_STD;
    procedure kill_all_sessions;

    function get_lock_count (
        p_object_name in varchar2
    ) return number;

    procedure kill_others (
        p_except_pattern in varchar2
    );

    procedure nuclear_option;

    procedure enable_scheduled_job (
        p_job_name in varchar2
    );

    procedure disable_scheduled_job (
        p_job_name in varchar2,
        p_force    in boolean
    );

    procedure disable_scheduled_job (
        p_job_name in varchar2
    );

    procedure disable_scheduled_jobs (
        p_pattern in varchar2,
        p_force   in boolean,
        p_except  in varchar2
    );

    procedure disable_scheduled_jobs (
        p_pattern in varchar2,
        p_force   in boolean
    );

    procedure disable_scheduled_jobs (
        p_pattern in varchar2
    );

    procedure backup_stats (
        p_tablename in varchar2
    );

    function saved_stats_exist (
        p_tablename in varchar2
    ) return boolean;

    procedure upgrade_stats_table (
        p_tablename in varchar2
    );

    procedure restore_stats (
        p_tablename in varchar2
    );

    procedure restore_stats_or_analyze (
        p_tablename in varchar2
    );

    procedure backup_tbl (
        p_tablename in varchar2
    );

    procedure backup_tbls (
        p_pattern in varchar2
    );

    procedure do_background_job (
        p_job_name          in varchar2,
        p_sql               in varchar2,
        p_disable_scheduler in number
    );

    procedure do_background_job (
        p_job_name in varchar2,
        p_sql      in varchar2
    );

    procedure do_background_job (
        p_sql in varchar2
    );

    function get_db_info return varchar2;

    procedure send_mail_multi (
        p_to          in typ_email_address_array,
        p_cc          in typ_email_address_array,
        p_bcc         in typ_email_address_array,
        p_from        in varchar2,
        p_subject     in varchar2,
        p_text_msg    in clob,
        p_attach_name in varchar2,
        p_attach_mime in varchar2,
        p_attach_clob in clob,
        p_smtp_host   in varchar2,
        p_smtp_port   in number,
        p_username    in varchar2,
        p_password    in varchar2,
        p_wallet_path in varchar2
    );

    procedure send_mail (
        p_to          in varchar2,
        p_cc          in varchar2,
        p_bcc         in varchar2,
        p_from        in varchar2,
        p_subject     in varchar2,
        p_text_msg    in clob,
        p_attach_name in varchar2,
        p_attach_mime in varchar2,
        p_attach_clob in clob,
        p_smtp_host   in varchar2,
        p_smtp_port   in number,
        p_username    in varchar2,
        p_password    in varchar2,
        p_wallet_path in varchar2
    );

    procedure send_mail (
        p_to          in varchar2,
        p_from        in varchar2,
        p_subject     in varchar2,
        p_text_msg    in clob,
        p_attach_name in varchar2,
        p_attach_mime in varchar2,
        p_attach_clob in clob,
        p_smtp_host   in varchar2,
        p_smtp_port   in number,
        p_username    in varchar2,
        p_password    in varchar2,
        p_wallet_path in varchar2
    );

    procedure disable_tbl_inbound_ref_constraints (
        p_table   in varchar2,
        p_cascade in boolean
    );

    procedure enable_tbl_inbound_ref_constraints (
        p_table in varchar2
    );

    procedure disable_all_constraints;

    procedure disable_tbl_constraints (
        p_table        in varchar2,
        p_cascade      in boolean,
        p_raise_errors in boolean
    );

    procedure disable_tbl_constraints (
        p_table   in varchar2,
        p_cascade in boolean
    );

    procedure disable_tbls_constraints (
        p_pattern in varchar2,
        p_cascade in boolean
    );

    procedure fix_tbl_cns_disabled_validated (
        p_pattern in varchar2
    );

    procedure disable_tbl_triggers (
        p_table        in varchar2,
        p_raise_errors in boolean
    );

    procedure disable_tbl_triggers (
        p_table in varchar2
    );

    procedure disable_tbls_triggers (
        p_pattern in varchar2
    );

    procedure disable_all_triggers;

    procedure enable_all_constraints;

    procedure enable_tbl_constraints (
        p_table        in varchar2,
        p_raise_errors in boolean,
        p_validate     in boolean
    );

    procedure enable_tbl_constraints (
        p_table        in varchar2,
        p_raise_errors in boolean
    );

    procedure enable_tbls_constraints (
        p_pattern      in varchar2,
        p_raise_errors in boolean,
        p_validate     in boolean
    );

    procedure enable_tbls_constraints (
        p_pattern      in varchar2,
        p_raise_errors in boolean
    );

    procedure enable_tbl_triggers (
        p_table in varchar2
    );

    procedure enable_tbls_triggers (
        p_table in varchar2
    );

    procedure enable_all_triggers;

    procedure enable_tbl_row_movement (
        p_tablename in varchar2
    );

    procedure shrink_tbl (
        p_tablename in varchar2
    );

    procedure enable_sequence_cache (
        p_sequence in varchar2
    );

    procedure disable_sequence_cache (
        p_sequence in varchar2
    );

    procedure enable_sequences_cache (
        p_seq_name_pattern in varchar2
    );

    procedure disable_sequences_cache (
        p_seq_name_pattern in varchar2
    );

    procedure enable_sequences_cache;

    procedure disable_sequences_cache;

    procedure fix_sequence (
        p_sequence_name in varchar2
    );

    procedure set_sequence_val (
        p_sequence_name in varchar2,
        p_new_value     in number
    );

    procedure set_sequence_val (
        p_sequence_owner in varchar2,
        p_sequence_name  in varchar2,
        p_new_value      in number
    );

    procedure disable_scheduler;

    procedure enable_scheduler;

    procedure restart_scheduler;

    procedure align_sequence_val (
        p_table_name    in varchar2,
        p_column_name   in varchar2,
        p_sequence_name in varchar2
    );

    procedure align_sequence_val (
        p_table_owner    in varchar2,
        p_table_name     in varchar2,
        p_column_name    in varchar2,
        p_sequence_owner in varchar2,
        p_sequence_name  in varchar2
    );

    procedure set_lock_timeout (
        p_wait_duration in number
    );

    function alpha (
        pinstr in varchar2
    ) return varchar2
        deterministic;

    function compare_strings_edit_distance (
        pstring1 in varchar2,
        pstring2 in varchar2
    ) return number
        deterministic;

    function compare_strings_get_similarity (
        pstring1 in clob,
        pstring2 in clob
    ) return number
        deterministic;

    function compare_strings (
        p_sr1string varchar2,
        p_sr2string varchar2
    ) return number
        deterministic;

    function cartaesian_similarity_index (
        p_sql1 in varchar2,
        p_sql2 in varchar2
    ) return number;

    function sorensen_similarity_index (
        p_sql1 in varchar2,
        p_sql2 in varchar2
    ) return number;

    function leftshift (
        pnumber   in number,
        pplaces   in number,
        pmaxwidth in number
    ) return number
        deterministic;

    function bitor (
        pnumber1 in number,
        pnumber2 in number
    ) return number
        deterministic;

    function bitxor (
        pnumber1 in number,
        pnumber2 in number
    ) return number
        deterministic;

    function getbit (
        p_number   in number,
        p_position in number
    ) return number
        deterministic;

    function clearbit (
        p_number   in number,
        p_position in number
    ) return number
        deterministic;

    function setbit (
        p_number   in number,
        p_position in number
    ) return number
        deterministic;

    function setbit (
        p_number   in number,
        p_position in number,
        p_value    in number
    ) return number
        deterministic;

    procedure dbms_print_clob (
        pclob in clob
    );

    function crc_str (
        pstring in varchar2
    ) return number
        deterministic;

    function crc_clob (
        pstring in clob
    ) return number
        deterministic;

    function firstword (
        strin in varchar2
    ) return varchar2
        deterministic;

    function lastword (
        strin in varchar2
    ) return varchar2
        deterministic;

    function soundex_trim (
        pin in varchar2
    ) return varchar2
        deterministic;

    function soundex_prefix (
        strin in varchar2
    ) return varchar2
        deterministic;

    function soundex2 (
        pin in varchar2
    ) return varchar2
        deterministic;

    function date_diff (
        date1 in date,
        date2 in date
    ) return date
        deterministic;

    function timestamp_diff (
        a timestamp,
        b timestamp
    ) return number
        deterministic;

    function format_timestamp (
        p_ts in timestamp
    ) return varchar2
        deterministic;

    function to_timestamp_no_tz (
        p_ts in timestamp
    ) return timestamp
        deterministic;

    procedure reset_tbl_degree (
        p_tablename in varchar2
    );

    procedure reset_idx_degree (
        p_indexname in varchar2
    );

    procedure reset_degrees_for_tbl (
        p_tablename in varchar2
    );

    procedure reset_degrees;

    function long_to_char (
        in_table_name  varchar2,
        in_column      varchar2,
        in_column_name varchar2,
        in_tab_name    varchar2
    ) return varchar2;

    function get_column_default (
        p_table_name  in varchar2,
        p_column_name in varchar2
    ) return varchar2;

    function get_search_condition (
        pv_table_name  varchar2,
        pv_column_name varchar2
    ) return varchar2;

    function long_to_clob_c (
        p_dbms_sql_cursor in integer,
        p_col_id          in integer
    ) return clob;

    function long_to_clob (
        p_tablename in varchar2,
        p_row_id    in varchar2,
        p_col_name  in varchar2
    ) return clob;

    procedure clob_append_clob (
        p_clob   in out nocopy clob,
        p_suffix in clob
    );

    procedure clob_append_varchar2 (
        p_clob   in out nocopy clob,
        p_suffix in varchar2
    );

    function list_active_procs (
        p_object_filter in varchar2
    ) return typ_running_procs;

    function list_active_sql return sys_refcursor;

    function get_active_explain_plan (
        p_sql_id in varchar2
    ) return clob;

    function get_sql (
        p_address    in varchar2,
        p_hash_value in varchar2
    ) return varchar2;

    function list_idx_for_tbl (
        p_tablename in varchar2
    ) return varchar2;

    function list_cns_for_tbl (
        p_tablename in varchar2
    ) return varchar2;

    procedure list_invalid_objects;

    procedure list_corrupted_tables;

    procedure fix_corrupted_tables;

    procedure compile_invalid_objects;

    procedure compile_all_objects;

    function strip_accented_chars (
        p_input in varchar2
    ) return varchar2;

    function get_column_list (
        p_tablename in varchar2
    ) return varchar2;

    function get_unix_date (
        p_date in date
    ) return number
        deterministic;

    function get_date_from_unix_date (
        p_unixdate in number
    ) return date
        deterministic;

    function get_timestamp (
        p_timestamp in varchar2
    ) return timestamp
        deterministic;

    procedure force_hard_parsing;

    function eval (
        p_expression in varchar2
    ) return number;

    procedure make_tbl_inmemory (
        p_tablename in varchar2
    );

    procedure make_tbl_notinmemory (
        p_tablename in varchar2
    );

    procedure make_tbl_parallel (
        p_modulename    in varchar2,
        p_packagename   in varchar2,
        p_procname      in varchar2,
        p_tablename     in varchar2,
        p_parallel_mode in boolean
    );

    procedure make_tbl_nologging (
        p_tablename in varchar2,
        p_cascade   in boolean
    );

    procedure make_tbl_logging (
        p_tablename in varchar2,
        p_cascade   in boolean
    );

    function pi return number
        deterministic;

    function format_number (
        p_val             in number,
        p_decimals        in number,
        p_trailing_zeroes in number
    ) return varchar2
        deterministic;

    function format_number (
        p_val      in number,
        p_decimals in number
    ) return varchar2
        deterministic;

    function format_number (
        p_val in number
    ) return varchar2
        deterministic;

    function strip_curlies (
        p_src in varchar2
    ) return varchar2;

    function xml_node_to_json (
        p_xmlnode in dbms_xmldom.domnode
    ) return varchar2;

    function xml_to_json (
        p_xmltypedoc in xmltype
    ) return varchar2;

    function get_clob_from_url (
        p_url varchar2
    ) return clob;

    function get_remote_clob (
        p_dblink     in varchar2,
        p_clob_col   in varchar2,
        p_pk_col     in varchar2,
        p_table_name in varchar2,
        p_pk         in number,
        p_pk_col2    in varchar2 default null,
        p_pk2        in number default null
    ) return clob;

    function get_remote_clob (
        p_dblink       in varchar2,
        p_clob_col     in varchar2,
        p_table_name   in varchar2,
        p_where_clause in varchar2
    ) return clob;

    function get_json_value (
        p_json     in varchar2,
        p_tag_name in varchar2
    ) return varchar2;

    function list_to_table (
        p_list in varchar2
    ) return generic_short_type;

    function get_flag_value (
        p_string in varchar2
    ) return integer
        deterministic;

    function get_flag_code (
        p_value in integer
    ) return varchar2
        deterministic;

    function boolean_to_char (
        p_value in boolean
    ) return varchar2
        deterministic;

    function boolean_to_number (
        p_value in boolean
    ) return number
        deterministic;

    function number_to_boolean (
        p_value in number
    ) return boolean
        deterministic;

    function char_to_boolean (
        p_value in varchar2
    ) return boolean
        deterministic;

    procedure print_query (
        p_sql in varchar2
    );

    function limit_length (
        p_value  in varchar2,
        p_length in number
    ) return varchar2
        deterministic;

    function limit_length (
        p_value  in clob,
        p_length in number
    ) return varchar2
        deterministic;

    function escape_regex_chars (
        p_expression in varchar2
    ) return varchar2
        deterministic;

    function escape_sgml_chars (
        p_expression in varchar2
    ) return varchar2
        deterministic;

    function escape_oratext_chars (
        p_expression     in varchar2,
        p_dontescapechar in varchar2
    ) return varchar2
        deterministic;  -- Escapes whole expression in curlies { }
    function escape_oratext_chars2 (
        p_expression     in varchar2,
        p_dontescapechar in varchar2
    ) return varchar2
        deterministic;  -- Escapes individual characters with backslash \
    function escape_oratext_words (
        p_input in varchar2
    ) return varchar2;

    function escape_sql (
        p_input in varchar2
    ) return varchar2;

    function clob_to_blob (
        p_in_clob in clob
    ) return blob;

    function clob_to_blob2 (
        p_in_clob in clob
    ) return blob;

    function varchar2_to_blob (
        p_in_str in varchar2
    ) return blob;

    function compress_blob (
        p_in_blob in blob
    ) return blob;

    function decompress_blob (
        p_in_blob in blob
    ) return blob;

    function compress_clob (
        p_in_clob in clob
    ) return blob;

    function decompress_clob (
        p_in_blob in blob
    ) return clob;

    function compress_varchar2 (
        p_in_str in varchar2
    ) return blob;

    function decompress_varchar2 (
        p_in_blob in blob
    ) return varchar2;

    function remove_dup_delimiters (
        p_term      in varchar2,
        p_delimiter in varchar2
    ) return varchar2
        deterministic;

    function oratext_search_term (
        p_term      in varchar2,
        p_delimiter in varchar2,
        p_mode      in number
    ) return varchar2
        deterministic;

    function oratext_search_term (
        p_term      in varchar2,
        p_delimiter in varchar2
    ) return varchar2
        deterministic;

    function sgml_to_chars (
        p_expression in varchar2
    ) return varchar2
        deterministic;

    function nvl2_str (
        p_expression      in varchar2,
        p_val_if_not_null in varchar2,
        p_val_if_null     in varchar2
    ) return varchar2
        deterministic;

    function nvl3_ps (
        p_expression         in varchar2,
        p_prefix_if_not_null in varchar2,
        p_suffix_if_not_null in varchar2
    ) return varchar2
        deterministic;

    function greatest_number_ignore_null (
        p_num1 in number,
        p_num2 in number,
        p_num3 in number default null,
        p_num4 in number default null
    ) return number;

    function greatest_date_ignore_null (
        p_date1 in date,
        p_date2 in date,
        p_date3 in date default null,
        p_date4 in date default null
    ) return date;

    function greatest_timestamp_ignore_null (
        p_ts1 in timestamp,
        p_ts2 in timestamp,
        p_ts3 in timestamp default null,
        p_ts4 in timestamp default null
    ) return timestamp;

    function least_number_ignore_null (
        p_num1 in number,
        p_num2 in number,
        p_num3 in number default null,
        p_num4 in number default null
    ) return number;

    function least_date_ignore_null (
        p_date1 in date,
        p_date2 in date,
        p_date3 in date default null,
        p_date4 in date default null
    ) return date;

    function least_timestamp_ignore_null (
        p_ts1 in timestamp,
        p_ts2 in timestamp,
        p_ts3 in timestamp default null,
        p_ts4 in timestamp default null
    ) return timestamp;

    function repeat_chr (
        p_str   in varchar2,
        p_times in number
    ) return varchar2
        deterministic;

    function crlf (
        p_use_spaces_instead in boolean,
        p_indent_spaces      in number
    ) return varchar2
        deterministic;

    function crlf (
        p_use_spaces_instead in boolean
    ) return varchar2
        deterministic;

    function obfuscate (
        p_input in varchar2
    ) return varchar2;

    function obfuscate_chr (
        p_input    in varchar2,
        p_chr_mask in varchar2,
        p_num_mask in varchar2
    ) return varchar2
        deterministic;

    function obfuscate_word (
        p_input   in varchar2,
        p_keyword in varchar2
    ) return varchar2
        deterministic;

   -- Hash functions (also in HASH_UTIL)
    function hash_sha256 (
        p_in in varchar2
    ) return raw
        deterministic;

    function short_hash (
        p_in in varchar2
    ) return varchar2
        deterministic;

    function long_hash (
        p_input clob
    ) return varchar2
        deterministic;

   -- Encode/Decode functions
    function base64 (
        p_in in raw
    ) return varchar2
        deterministic;

    function base64_encode (
        p_in_blob in blob
    ) return clob
        deterministic;

    function base64_encode (
        p_in_clob in blob
    ) return clob
        deterministic;

    function base64_encode (
        p_in_str in varchar2
    ) return varchar2
        deterministic;

    function base64_decode (
        p_in_clob clob
    ) return blob
        deterministic;

    function sgml_decode (
        p_input in varchar2
    ) return varchar2
        deterministic;

    function sgml_decode (
        p_input_clob in clob
    ) return clob
        deterministic;

    function sgml_encode (
        p_input in varchar2
    ) return varchar2
        deterministic;

    function sgml_encode (
        p_input_clob in clob
    ) return clob
        deterministic;

    function url_unescape (
        p_input in varchar2
    ) return varchar2
        deterministic;

    function url_escape (
        p_input in varchar2
    ) return varchar2
        deterministic;

   -- Timeboxed stats analysis
    procedure gather_stats_timeboxed;   -- Synchronous - must be public for job to invoke it
    procedure create_gather_stats_timeboxed_schedule;

    procedure gather_stats_timeboxed_schedule_start;

    procedure gather_stats_timeboxed_schedule_stop;

    procedure create_start_gather_stats_timeboxed_schedule;

    function to_base_n_string (
        p_num  in number,
        p_base in number
    ) return varchar2
        deterministic;

    function to_binary_string (
        p_num in number
    ) return varchar2
        deterministic;

    function get_oracle_col_type (
        p_num in number
    ) return varchar2
        deterministic;

    function get_render_type (
        p_type in varchar2
    ) return varchar2
        deterministic;

    function build_html_table (
        p_sql        in varchar2,
        p_limit_rows in number
    ) return clob;

    function build_html_table (
        p_sql in varchar2
    ) return clob;

    function prettify_json (
        p_msg in clob
    ) return clob;

    function prettify_json2 (
        p_clob in clob
    ) return clob;
   --PROCEDURE GRANT_ALL (p_Target_Schema IN VARCHAR2);
    procedure do_special;

    procedure do_special_background;

    procedure recompile_me;

end halo_db_util;
/

