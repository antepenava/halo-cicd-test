-- liquibase formatted sql
-- changeset HALODB:1764325043395 stripComments:false  logicalFilePath:HALO-Codebase\halodb\package_bodies\halo_db_util.sql
-- sqlcl_snapshot src/database/halodb/package_bodies/halo_db_util.sql:null:7707ab7ab60ecbd2cd408fca07c32c4f5c977b8c:create

create or replace 
PACKAGE BODY HALODB.HALO_DB_UTIL AS
/******************************************************************************
   NAME:       HALO_DB_UTIL
   PURPOSE:    Provides helper and utility functions for batch jobs etc.

   Required Grants:
      GRANT EXECUTE ON SYS.DBMS_LOCK TO HALODB;
      GRANT EXECUTE ON CTXSYS.CTX_DDL TO HALODB;
      GRANT EXECUTE ON RDSADMIN.RDSADMIN_UTIL TO HALODB;

   REVISIONS:
   Ver   Date        Author   Description
   ----  ----------  -------  ------------------------------------
   5.01  2025/11/17  lomaxd   BugFix: GREATEST_* and LEAST_* functions.
   5.0   2025/10/13  lomaxd   Added LEAST_*_IGNORE_NULL functions.
   4.9   2025/05/22  lomaxd   Added ESCAPE_ORATEXT_WORDS.
   4.8   2025/05/02  lomaxd   Added TRUNCATE_AND_ANALYZE_TBLS.
   4.71  2025/02/10  lomaxd   Need separate parameter names in overloads for SGML Encode/Decode.
   4.7   2025/01/27  lomaxd   Added encode/decode functions.
   4.69  2024/12/16  lomaxd   Added GET_COLUMN_DEFAULT.
   4.68  2024/12/16  lomaxd   Added RENAME_OBJECT.
   4.67  2024/12/13  lomaxd   Escape LIKE clauses.
   4.66  2024/12/13  lomaxd   Made ENABLE_SEQUENCES_CACHE + DISABLE_SEQUENCES_CACHE overrides consistent.
   4.65  2024/11/29  lomaxd   Added REFRESH_MVS overload to swallow exceptions by default.
   4.64  2024/11/22  lomaxd   Added GET_TABLE_SIZE function.
   4.63  2024/11/22  lomaxd   Added move tablespace overload procedure.
   4.62  2024/11/20  lomaxd   Fix FORMAT_NUMBER decimals + zeroes parameter was unused in new version.
   4.61  2024/11/19  lomaxd   Drop Indexes with force.
   4.6   2024/11/18  lomaxd   Added move tablespace procedures.
   4.5   2024/11/17  lomaxd   Added KILL_OTHERS procedure.
   4.4   2024/11/15  lomaxd   Added disable scheduler into DO_BACKGROUND_JOB.
   4.3   2024/09/27  lomaxd   Added REFRESH_MV + REFRESH_MVS procedures.
   4.2   2024/06/27  lomaxd   Added GET_REMOTE_CLOB function.
   4.1   2024/06/27  lomaxd   Added CRLF function.
   4.0   2024/06/24  lomaxd   Improved TRIM_ELIPSIS + SUPERTRIM_ELIPSIS.
   3.9   2024/05/15  lomaxd   Added ESCAPE_SQL.
   3.8   2024/04/26  lomaxd   Added TO_TIMESTAMP_NO_TZ.
   3.7   2024/04/09  lomaxd   Added RECREATE_INDEX.
   3.61  2024/03/19  lomaxd   Added TRIGGER to type of invald objects to compile.
   3.6   2024/03/17  lomaxd   Added fix invalid synonyms.
   3.5   2024/02/27  lomaxd   Added SLEEP.
   3.41  2024/02/20  lomaxd   Added condition for RDS on enable/disable Scheduler to avoid warning.
   3.4   2024/02/18  lomaxd   Added DROP_INDEXES.
   3.3   2024/02/16  lomaxd   Added FIX_MULTIBYTE_CORRUPTION.
   3.2   2024/02/15  lomaxd   Added BASE64_ENCODE overloads.
   3.1   2024/02/08  lomaxd   Upsized string vars to 32767.  Fixed TIMESTAMP_DIFF.
   3.0   2024/02/06  lomaxd   Improved date format matching in GET_TIMESTAMP.  Added PRETTIFY_JSON2.
   2.9   2024/01/31  lomaxd   AWS/RDS/Apex split package into APEX_DB_UTIL.  (Changed GET_CLOB_FROM_URL to use native Oracle functions).
   2.8   2024/01/30  lomaxd   Added native HTTP Get function GET_CLOB_FROM_URL (replace Apex version).
   2.7   2024/01/11  lomaxd   Improved GET_TIMESTAMP significantly.
   2.6   2023/12/28  lomaxd   Upsized VARCHAR2 to 32767 in string processing functions.
   2.5   2023/12/21  lomaxd   Added GET_TIMESTAMP.
   2.41  2023/12/19  lomaxd   GRANT_ALL Needed quotes around object names.  Call RDSADMIN.RDSADMIN_UTIL.KILL directly rather than from DSQL.
   2.4   2023/12/11  lomaxd   HLP-7411: Added COUNT_OCCURRENCES + UNFORMAT_NUMBER.  HLP-7424: Preserve the sign of number formatted.
   2.3   2023/12/04  lomaxd   Added DISABLE_SCHEDULED_JOBS.
   2.11  2023/12/04  lomaxd   Fixed invokation issues with CTX_DDL.
   2.1   2023/11/27  lomaxd   Added DISABLE_SEQUENCES_CACHE (overload with name pattern parameter).
   2.0   2023/11/24  lomaxd   Added DROP_TBL_INDEXES with p_Comprising_Column.
   1.94  2023/11/23  lomaxd   Fix HTML Email boundary issue.
   1.93  2023/11/23  lomaxd   Added GRANT_ALL.
   1.92  2023/10/21  lomaxd   Added TRIM_ELIPSIS + SUPERTRIM_ELIPSIS.
   1.911 2023/10/17  lomaxd   Added GREATEST_NUMBER_IGNORE_NULL + GREATEST_DATE_IGNORE_NULL + GREATEST_TIMESTAMP_IGNORE_NULL.
   1.91  2023/10/13  lomaxd   Added FIX_TBL_CNS_DISABLED_VALIDATED.
   1.90  2023/10/11  lomaxd   Added PAD_STR_TO_MULTIPLE.
   1.89  2023/10/10  lomaxd   Added CLOB_TO_BLOB, CLOB_TO_BLOB2, VARCHAR2_TO_BLOB, COMPRESS_BLOB, DECOMPRESS_BLOB, COMPRESS_CLOB, DECOMPRESS_CLOB, COMPRESS_VARCHAR2, DECOMPRESS_VARCHAR2
   1.88  2023/09/28  lomaxd   Added BACKUP_TBLS + BACKUP_TBL.
   1.87  2023/09/28  lomaxd   Added DROP_TBL_TRIGGERS + DROP_TBLS_TRIGGERS + DROP_TBLS_CONSTRAINTS
   1.86  2023/09/20  lomaxd   Improved COMPILE_INVALID_OBJECTS.  Always recompile Spec and Body of Packages.  Also call their RECOMPILE_ME procedure.
   1.85  2023/09/12  lomaxd   Modified DROP_SCHEDULED_JOB + DISABLE_SCHEDULED_JOB so that they try first without force, then with force.
   1.84  2023/09/12  lomaxd   Added GET_MY_SID + GET_MY_SERIAL functions.
   1.83  2023/09/12  lomaxd   Added overload for START_SCHEDULED_JOB.
   1.82  2023/09/12  lomaxd   Added overload for ANALYZE_TABLE to cover locked tables and Domain Indexes.
   1.81  2023/09/11  lomaxd   Added function PRETTIFY_JSON
   1.80  2023/08/17  lomaxd   Added procedures to detect how stale are table statistics; STATS_ACCURACY + ANALYZE_TABLE_IF_STALE.
   1.79  2023/08/15  lomaxd   Added EXEC_AUTONOMOUS_TRANSACTION with COMMIT.
   1.78  2023/07/29  lomaxd   Added NUMBER_TO_BOOLEAN + CHAR_TO_BOOLEAN.  Split ESCAPE_ORATEXT_CHARS2 into ESCAPE_ORATEXT_CHARS + ESCAPE_ORATEXT_CHARS2.
   1.76  2023/07/29  lomaxd   Added ORATEXT_SEARCH_TERM + REMOVE_DUP_DELIMITERS for Oracle Text searching.
   1.75  2023/07/29  lomaxd   Added TIMESTAMP_DIFF.  Renamed TIME_DIFF to DATE_DIFF.  Added FORMAT_TIMESTAMP.
   1.74  2023/07/18  lomaxd   Invented NVL3 + CLOB_APPEND_CLOB + CLOB_APPEND_VARCHAR2 which handles NULL.
   1.73  2023/07/16  lomaxd   Added LEFTSTR + RIGHTSTR + ESCAPE_ORATEXT_CHARS.
   1.72  2023/07/12  lomaxd   Added BOOLEAN_TO_CHAR + BOOLEAN_TO_NUMBER + CLEAN_STR_U.
   1.71  2023/07/04  lomaxd   Added overload for BUILD_HTML_TABLE, to limit number of rows.
   1.70  2023/07/03  lomaxd   Added GET_RENDER_TYPE.
   1.69  2023/06/30  lomaxd   Added GET_ORACLE_COL_TYPE + BUILD_HTML_TABLE.
   1.68  2023/06/30  lomaxd   Tweaked UNLOCK_TBLS_STATS to only see tables with locked stats.
   1.67  2023/06/22  lomaxd   Added parameter to ENABLE_TBL_CONSTRAINTS + ENABLE_TBLS_CONSTRAINTS to enable constraints without Validating.
   1.66  2023/06/03  lomaxd   Added DROP_TBL_CONSTRAINTS + DROP_TBL_INDEXES + DISABLE_TBL_TRIGGERS overloads to disable raising exception if table invalid.
   1.65  2023/05/30  lomaxd   Added COMPILE_INVALID_OBJECTS.  Changed ENABLE_TBL_CONSTRAINTS to also process ENABLED NOT VALIDATED constraints.
   1.64  2023/05/30  lomaxd   Dont reenable Trace.  Added ENABLE_ALL_CONSTRAINTS in PERFORMANCE_FIXES_BEFORE.
   1.63  2023/05/25  lomaxd   Reinstated essential hash functions.
   1.62  2023/05/25  lomaxd   Moved hash functions from here to HASH_UTIL pkg.
   1.61  2023/05/22  lomaxd   Added LOCK_TBLS_STATS + UNLOCK_TBLS_STATS.  Added DISABLE_TBL_MONITORING, DISABLE_TBLS_MONITORING and ENABLE_TBL_MONITORING, ENABLE_TBLS_MONITORING
   1.60  2023/05/18  lomaxd   Added EXEC_IN_BLOCKS_F + EXEC_IN_BLOCKS.  Also added STOP_ALL_SCHEDULER_JOBS, DISABLE_SCHEDULER, ENABLE_SCHEDULER, FIX_SCHEDULER, KILL_ALL_SESSIONS, GET_LOCK_COUNT and the NUCLEAR_OPTION.
   1.59  2023/05/17  lomaxd   Bugfix: CTX_DDL calls need to be enclosed in BEGIN-END blocks for execute immediate.
   1.58  2023/05/05  lomaxd   Added REBUILD_UNUSABLE_TBLS_INDEXES with pattern.  Also added REFRESH_DOMAIN_INDEX, REFRESH_TBL_DOMAIN_INDEXES, REFRESH_TBLS_DOMAIN_INDEXES.  And OPTIMIZE_DOMAIN_INDEX, OPTIMIZE_TBL_DOMAIN_INDEXES, OPTIMIZE_TBLS_DOMAIN_INDEXES.
   1.57  2023/04/28  lomaxd   Fix recursive loop bug with JOB_SCHEDULE.
   1.56  2023/04/25  lomaxd   Added overloads for JOB_SCHEDULE.
   1.55  2023/04/20  lomaxd   Allow rebuild of unusable Domain indexes (tested working) - but retain the $ exclusion filter for system ones.
   1.54  2023/04/19  lomaxd   Reduced dbms output
   1.53  2023/04/18  lomaxd   Added TO_BASE_N_STRING + TO_BINARY_STRING.
   1.52  2023/04/17  lomaxd   Added GetBit.
   1.51  2023/04/17  lomaxd   Tweaked Mime type and encoding for SEND_MAIL_MULTI.
   1.50  2023/04/15  lomaxd   Changed RND function to return float.
   1.49  2023/04/07  lomaxd   Fixed FORMAT_NUMBER properly, and added PI function.
   1.48  2023/04/06  lomaxd   Added extra JOB_SCHEDULE overload with AUTO_DROP.
   1.47  2023/04/05  lomaxd   Added extra FORMAT_NUMBER for automatic decimal places.  Added STOP_SCHEDULED_JOB with Force.
   1.46  2023/04/04  lomaxd   Added ENABLE_TBL_ROW_MOVEMENT + SHRINK_TBL, and incorporated shrink operation into DEFRAG.
   1.45  2023/04/01  lomaxd   Added Hash functions
   1.44  2023/03/28  lomaxd   Added TRUNCATE_AND_ANALYZE overloads
   1.43  2023/03/28  lomaxd   Added DISABLE_TBLS_CONSTRAINTS + ENABLE_TBLS_CONSTRAINTS by pattern
   1.42  2023/03/28  lomaxd   Added ANALYZE_TABLES by pattern
   1.41  2023/03/27  lomaxd   Bugfix for rebuild of unusable indexes online (oracle feature not implemented)
   1.4   2023/03/25  lomaxd   Added more index unusable/rebuild procs and table defragmentation
   1.31  2023/03/23  lomaxd   Added Magical Timeboxed Gather Stats job
   1.30  2023/01/27  lomaxd   Added OBFUSCATE, OBFUSCATE_CHR, OBFUSCATE_WORD functions.
   1.29  2023/01/26  lomaxd   Added OBFUSCATE function.
   1.28  2023/01/12  lomaxd   Removed all unnecessary COMMITs
   1.27  2023/01/04  lomaxd   Added ALIGN_SEQUENCE_VAL
   1.26  2022/11/22  lomaxd   Added NVL2 PL/SQL version, fixed rogue VARCHAR types to VARCHAR2.
   1.25  2022/11/22  lomaxd   Added Added SUPERTRIM (with specified outer character), ESCAPE_SGML_CHARS + SGML_TO_CHARS
   1.24  2022/10/13  lomaxd   Added Dynamic SQL scalar query functions
   1.23  2022/10/11  lomaxd   Fixed DBMS_PRINT_CLOB overflow bug
   1.22  2022/10/05  lomaxd   Added ESCAPE_REGEX_CHARS function
   1.21  2022/07/20  lomaxd   Added LIMIT_LENGTH function
   1.20  2022/06/23  lomaxd   Added DISABLE_TBL_TRIGGERS. ENABLE_TBL_TRIGGERS, ENABLE_SEQUENCE_CACHE, DISABLE_SEQUENCE_CACHE
   1.19  2022/05/29  lomaxd   Added SUPERTRIM_INSIDE, and Reg. Exps.
   1.18  2022/04/08  lomaxd   Added GET_FLAG_CODE + GET_FLAG_VALUE
   1.17  2020/09/14  lomaxd   Fixed NO_PARALLEL hints
   1.16  2020/07/01  lomaxd   Added FORMAT_NUMBER function
   1.15  2020/06/25  lomaxd   Added elevation functions.  Added trace disable/enable.
   1.14  2020/06/04  lomaxd   Fix wrong Sent time, by simply omitting it
   1.13  2020/06/01  lomaxd   Added MAKE_TBL_NOLOGGING + MAKE_TBL_LOGGING
   1.12  2019/10/29  lomaxd   Set tables PARALLEL so that indexes are built in Parallel
   1.11  2019/09/01  lomaxd   Added Make INMEMORY procedures to put tables into memory
   1.10  2019/02/11  lomaxd   Timezone switch - convert sysdate to current_timestamp
   1.09  2019/02/01  lomaxd   Removed parallel issue
   1.08  2018/06/19  lomaxd   Added enable/disable scheduled jobs
   1.71  2018/05/28  lomaxd   Added SUPERTRIM!
   1.07  2017/09/15  lomaxd   Added function versions of EXEC_NO_ERR + EXEC_NO_ERR_COMMIT which return the number of rows affected
   1.06  2017/08/01  lomaxd   Added parallel degree policy/limit/servers/target to DEBUG_SESSION_PARALLEL.
                              Added DEBUG_SESSION_PARALLEL_END for parallel debugging with Alex v2.0.
   1.05  2017/07/27  lomaxd   Added parameter p_Raise_Exception to ENABLE_TBL_CONSTRAINTS
                     lomaxd   Fixed LIST_ACTIVE_PROCS and GET_SQL to look across the (global) Cluster
                     lomaxd   Added DBMS_PRINT_CLOB, CRC_CLOB
                     lomaxd   Don't drop PK when dropping Indexes
   1.03  2017/06/16  lomaxd   Added DEBUG_SESSION_PARALLEL procedure.
   1.02  2017/04/06  lomaxd   Enable table constraints now runs in parallel
   1.01  2017/02/24  lomaxd   Many functions added for 7.13.
   1.00  2014/07/11  lomaxd   Created this package body
******************************************************************************/

   -- Write any log with Module, Package and Procedure names (PRIVATE)
   PROCEDURE WRITE_LOG (p_ModuleName IN VARCHAR2, p_PackageName IN VARCHAR2, p_Procname IN VARCHAR2, p_LogLevel IN NUMBER, p_LogText VARCHAR2) IS
   BEGIN
      IF k_DISABLE_ALL_LOGGING THEN
         IF p_LogLevel >= 4 THEN
            dbms_output.put_line ('Module: ' || p_ModuleName || ', Package: ' || p_PackageName || ', Procedure: ' || p_Procname || ', Level: ' || to_char(p_LogLevel) || ', Text: ' || p_LogText);
         END IF;
      ELSE
         HALO_DB_LOGGER.WRITE_LOG (p_ModuleName, k_USER_NAME, p_PackageName, p_Procname, p_LogLevel, p_LogText);
      END IF;
   END WRITE_LOG;

   -- Write any log with Package and Procedure names (PRIVATE)
   PROCEDURE WRITE_LOG (p_PackageName IN VARCHAR2, p_Procname IN VARCHAR2, p_LogLevel IN NUMBER, p_LogText VARCHAR2) IS
   BEGIN
      WRITE_LOG (k_MODULE_NAME, p_PackageName, p_Procname, p_LogLevel, p_LogText);
   END WRITE_LOG;

   -- Write any log with Procedure names (PRIVATE)
   PROCEDURE WRITE_LOG (p_Procname IN VARCHAR2, p_LogLevel IN NUMBER, p_LogText VARCHAR2) IS
   BEGIN
      WRITE_LOG (k_MODULE_NAME, k_PACKAGE_NAME, p_Procname, p_LogLevel, p_LogText);
   END WRITE_LOG;
   
   -- *********
   
   PROCEDURE LOG_ERROR (p_Procname IN VARCHAR2, p_LogText VARCHAR2) IS
   BEGIN
      WRITE_LOG (p_Procname, HALO_DB_LOGGER.K_LL_ERROR, p_LogText);
   END LOG_ERROR;

   PROCEDURE LOG_WARN (p_Procname IN VARCHAR2, p_LogText VARCHAR2) IS
   BEGIN
      WRITE_LOG (p_Procname, HALO_DB_LOGGER.K_LL_WARN, p_LogText);
   END LOG_WARN;

   PROCEDURE LOG_INFO (p_Procname IN VARCHAR2, p_LogText VARCHAR2) IS
   BEGIN
      WRITE_LOG (p_Procname, HALO_DB_LOGGER.K_LL_INFO, p_LogText);
   END LOG_INFO;

   PROCEDURE LOG_DEBUG (p_Procname IN VARCHAR2, p_LogText VARCHAR2) IS
   BEGIN
      WRITE_LOG (p_Procname, HALO_DB_LOGGER.K_LL_DEBUG, p_LogText);
   END LOG_DEBUG;   

   -- *********

   FUNCTION BOOL_FALSE RETURN BOOLEAN DETERMINISTIC IS
   BEGIN
      RETURN FALSE;
   END BOOL_FALSE;

   FUNCTION BOOL_TRUE RETURN BOOLEAN DETERMINISTIC IS
   BEGIN
      RETURN TRUE;
   END BOOL_TRUE;
   
   -- *********
   
--   FUNCTION EXEC_NO_ERR_F (p_ModuleName IN VARCHAR2, p_PackageName IN VARCHAR2, p_Procname IN VARCHAR2, p_Cmd IN VARCHAR2) RETURN NUMBER IS
--
--   v_err_msg  VARCHAR2(32767 CHAR);
--   v_Cmd      VARCHAR2(32767 CHAR);
--   v_result   NUMBER;
--
--   BEGIN
--      -- Initialize
--      v_Cmd := TRIM(p_Cmd);
--
--      -- Remove trailing semi-colon for EXECUTE IMMEDIATE
--      IF substr(v_Cmd, length(v_Cmd), 1) = ';' THEN
--         v_Cmd := TRIM(substr(v_Cmd, 1, length(v_Cmd)-1));
--      END IF;
--
--      -- Run command
--      WRITE_LOG (p_ModuleName, p_PackageName, p_Procname, HALO_DB_LOGGER.K_LL_DEBUG, 'Running command: "' || substr(v_Cmd, 1, 2000-20) || '"');
--      EXECUTE IMMEDIATE(v_Cmd);
--      v_result := SQL%ROWCOUNT;
--      RETURN v_result;
--
--   EXCEPTION
--      WHEN OTHERS THEN
--         v_err_msg := SQLERRM || CHR(13) || CHR(10) || DBMS_UTILITY.FORMAT_ERROR_BACKTRACE;
--         WRITE_LOG (p_ModuleName, p_PackageName, p_Procname, HALO_DB_LOGGER.K_LL_WARN, 'Error executing "' || v_Cmd || '" error suppressed: ' || v_err_msg);
--         RETURN v_result;
--   END;
   
   FUNCTION IS_RESERVED (p_Word IN VARCHAR2) RETURN BOOLEAN IS
      v_Word     VARCHAR2(2000 CHAR) := UPPER(TRIM(p_Word));
      v_Result   BOOLEAN := FALSE;
   BEGIN
      v_Result := CASE WHEN v_Word IN
      (
         'ABORT', 'ACCEPT', 'ACCESS', 'ADD', 'ADMIN', 'AFTER', 'ALL', 'ALLOCATE', 'ALTER', 'ANALYZE', 'AND', 'ANY', 'ARCHIVE',
         'ARCHIVELOG', 'ARRAY', 'ARRAYLEN', 'AS', 'ASC', 'ASSERT', 'ASSIGN', 'AT', 'AUDIT', 'AUTHORIZATION', 'AVG',
         'BACKUP', 'BASE_TABLE', 'BECOME', 'BEFORE', 'BEGIN', 'BETWEEN', 'BINARY_INTEGER', 'BLOCK', 'BODY', 'BOOLEAN', 'BY',
         'CACHE', 'CANCEL', 'CASCADE', 'CASE', 'CHANGE', 'CHAR', 'CHAR_BASE', 'CHARACTER', 'CHECK', 'CHECKPOINT', 'CLOSE', 'CLUSTER', 'CLUSTERS', 'COBOL', 'COLAUTH', 'COLUMN', 'COLUMNS', 'COMMENT',
         'COMMIT', 'COMPILE', 'COMPRESS', 'CONNECT', 'CONSTANT', 'CONSTRAINT', 'CONSTRAINTS', 'CONTENTS', 'CONTINUE', 'CONTROLFILE', 'COUNT', 'CRASH', 'CREATE', 'CURRENT', 'CURRVAL', 'CURSOR', 'CYCLE',
         'DATA_BASE', 'DATABASE', 'DATAFILE', 'DATE', 'DBA', 'DEBUGOFF', 'DEBUGON', 'DEC', 'DECIMAL', 'DECLARE', 'DEFAULT', 'DEFINITION',
         'DELAY', 'DELETE', 'DELTA', 'DESC', 'DIGITS', 'DISABLE', 'DISMOUNT', 'DISPOSE', 'DISTINCT', 'DO', 'DOUBLE', 'DROP', 'DUMP',
         'EACH', 'ELSE', 'ELSIF', 'ENABLE', 'END', 'ENTRY', 'ESCAPE', 'EVENTS', 'EXCEPT', 'EXCEPTION', 'EXCEPTION_INIT', 'EXCEPTIONS', 'EXCLUSIVE', 'EXEC', 'EXECUTE', 'EXISTS',
         'EXIT', 'EXPLAIN', 'EXTENT', 'EXTERNALLY',
         'FALSE', 'FETCH', 'FILE', 'FLOAT', 'FLUSH', 'FOR', 'FORCE', 'FOREIGN', 'FORM', 'FORTRAN', 'FOUND', 'FREELIST', 'FREELISTS', 'FROM', 'FUNCTION',
         'GENERIC', 'GO', 'GOTO', 'GRANT', 'GROUP', 'GROUPS',
         'HAVING',
         'IDENTIFIED', 'IF', 'IMMEDIATE', 'IN', 'INCLUDING', 'INCREMENT', 'INDEX', 'INDEXES', 'INDICATOR', 'INITIAL', 'INITRANS', 'INSERT', 'INSTANCE', 'INT', 'INTEGER', 'INTERSECT', 'INTO', 'IS',
         'KEY',
         'LANGUAGE', 'LAYER', 'LEVEL', 'LIKE', 'LIMITED', 'LINK', 'LISTS', 'LOCK', 'LOGFILE', 'LONG', 'LOOP',
         'MANAGE', 'MANUAL', 'MAX', 'MAXDATAFILES', 'MAXEXTENTS', 'MAXINSTANCES', 'MAXLOGFILES', 'MAXLOGHISTORY', 'MAXLOGMEMBERS', 'MAXTRANS', 'MAXVALUE', 'MIN', 'MINEXTENTS',
         'MINUS', 'MINVALUE', 'MLSLABEL', 'MOD', 'MODE', 'MODIFY', 'MODULE', 'MOUNT',
         'NATURAL', 'NEW', 'NEXT', 'NEXTVAL', 'NOARCHIVELOG', 'NOAUDIT', 'NOCACHE', 'NOCOMPRESS', 'NOCYCLE', 'NOMAXVALUE', 'NOMINVALUE',
         'NONE', 'NOORDER', 'NORESETLOGS', 'NORMAL', 'NOSORT', 'NOT', 'NOTFOUND', 'NOWAIT', 'NULL', 'NUMBER', 'NUMBER_BASE', 'NUMERIC',
         'OF', 'OFF', 'OFFLINE', 'OLD', 'ON', 'ONLINE', 'ONLY', 'OPEN', 'OPTIMAL', 'OPTION', 'OR', 'ORDER', 'OTHERS', 'OUT', 'OWN',
         'PACKAGE', 'PARALLEL', 'PARTITION', 'PCTFREE', 'PCTINCREASE', 'PCTUSED', 'PLAN', 'PLI', 'POSITIVE', 'PRAGMA',
         'PRECISION', 'PRIMARY', 'PRIOR', 'PRIVATE', 'PRIVILEGES', 'PROCEDURE', 'PROFILE', 'PUBLIC',
         'QUOTA',
         'RAISE', 'RANGE', 'RAW', 'READ', 'REAL', 'RECORD', 'RECOVER', 'REFERENCES', 'REFERENCING', 'RELEASE', 'REMR', 'RENAME', 'RESETLOGS', 'RESOURCE', 'RESTRICTED', 'RETURN',
         'REUSE', 'REVERSE', 'REVOKE', 'ROLE', 'ROLES', 'ROLLBACK', 'ROW', 'ROWID', 'ROWLABEL', 'ROWNUM', 'ROWS', 'ROWTYPE', 'RUN',
         'SAVEPOINT', 'SCHEMA', 'SCN', 'SECTION', 'SEGMENT', 'SELECT', 'SEPARATE', 'SEQUENCE', 'SESSION', 'SET', 'SHARE', 'SHARED', 'SIZE', 'SMALLINT', 'SNAPSHOT', 'SOME', 'SORT',
         'SPACE', 'SQL', 'SQLBUF', 'SQLCODE', 'SQLERRM', 'SQLERROR', 'SQLSTATE', 'START', 'STATEMENT', 'STATEMENT_ID', 'STATISTICS', 'STDDEV', 'STOP', 'STORAGE', 'SUBTYPE',
         'SUCCESSFUL', 'SUM', 'SWITCH', 'SYNONYM', 'SYSDATE', 'SYSTEM',
         'TABAUTH', 'TABLE', 'TABLES', 'TABLESPACE', 'TASK', 'TEMPORARY', 'TERMINATE', 'THEN', 'THREAD', 'TIME', 'TO', 'TRACING', 'TRANSACTION', 'TRIGGER', 'TRIGGERS', 'TRUE', 'TRUNCATE', 'TYPE',
         'UID', 'UNDER', 'UNION', 'UNIQUE', 'UNLIMITED', 'UNTIL', 'UPDATE', 'USE', 'USER', 'USING',
         'VALIDATE', 'VALUES', 'VARCHAR', 'VARCHAR2', 'VARIANCE', 'VIEW', 'VIEWS',
         'WHEN', 'WHENEVER', 'WHERE', 'WHILE', 'WITH', 'WORK', 'WRITE',
         'XOR'
      )
      THEN TRUE
      END;

      RETURN v_Result;

   END IS_RESERVED;

   PROCEDURE SLEEP (p_Time_Secs IN NUMBER) IS
   BEGIN
      -- Requires Grant: GRANT EXECUTE ON SYS.DBMS_LOCK TO HALODB;   
      --dbms_lock.sleep(p_Time_Secs);
      dbms_session.sleep(p_Time_Secs);   -- From Oracle 19
   END SLEEP;

   FUNCTION EXEC_NO_ERR_F (p_ModuleName IN VARCHAR2, p_PackageName IN VARCHAR2, p_Procname IN VARCHAR2, p_Cmd IN CLOB) RETURN NUMBER IS
      v_err_msg  CLOB;
      v_Cmd      CLOB;
      v_result   NUMBER;
   BEGIN
      -- Initialize
      v_Cmd := TRIM(p_Cmd);

      -- Remove trailing semi-colon for EXECUTE IMMEDIATE
      IF substr(v_Cmd, length(v_Cmd), 1) = ';' THEN
         v_Cmd := TRIM(substr(v_Cmd, 1, length(v_Cmd)-1));
      END IF;

      -- Run command
      WRITE_LOG (p_ModuleName, p_PackageName, p_Procname, HALO_DB_LOGGER.K_LL_DEBUG, 'Running command: "' || substr(v_Cmd, 1, 4000-20) || '"');
      EXECUTE IMMEDIATE (v_Cmd);
      v_result := SQL%ROWCOUNT;
      RETURN v_result;

   EXCEPTION
      WHEN OTHERS THEN
         v_err_msg := SQLERRM || CHR(13) || CHR(10) || DBMS_UTILITY.FORMAT_ERROR_BACKTRACE;
         IF v_err_msg LIKE 'cannot CREATE UNIQUE INDEX; duplicate keys found' ESCAPE '\' THEN
            WRITE_LOG (p_ModuleName, p_PackageName, p_Procname, HALO_DB_LOGGER.K_LL_ERROR, 'Error executing "' || substr(v_Cmd, 1, 4000-(50+LEAST(length(v_err_msg), 2000))) || '" significant error suppressed: ' || substr(v_err_msg, 1, 2000));
         ELSE
            WRITE_LOG (p_ModuleName, p_PackageName, p_Procname, HALO_DB_LOGGER.K_LL_WARN, 'Error executing "' || substr(v_Cmd, 1, 4000-(50+LEAST(length(v_err_msg), 2000))) || '" error suppressed: ' || substr(v_err_msg, 1, 2000));
         END IF;
         RETURN -1;
   END EXEC_NO_ERR_F;

   FUNCTION EXEC_NO_ERR_AS_SYSTEM_F (p_ModuleName IN VARCHAR2, p_PackageName IN VARCHAR2, p_Procname IN VARCHAR2, p_Cmd IN VARCHAR2) RETURN NUMBER IS
      v_return NUMBER;
   BEGIN
      IF k_USER_NAME = 'SYSTEM' THEN
         RETURN EXEC_NO_ERR_F (p_ModuleName, p_PackageName, p_Procname, p_Cmd);
      ELSE
         -- Elevate
         BEGIN
            -- Avoid grant missing error for schemas which dont have permission to call SYSTEM, or in case this is revoked in future
            EXECUTE IMMEDIATE 'BEGIN :0 := SYSTEM.HALO_DB_UTIL.EXEC_NO_ERR_AS_SYSTEM_F (:1, :2, :3, :4); END;'
            USING IN OUT v_return, p_ModuleName, p_PackageName, p_Procname, p_Cmd;
            RETURN v_return;
            --RETURN SYSTEM.HALO_DB_UTIL.EXEC_NO_ERR_AS_SYSTEM_F (p_ModuleName, p_PackageName, p_Procname, p_Cmd);
         EXCEPTION
            WHEN OTHERS THEN
               WRITE_LOG (p_ModuleName, p_PackageName, p_Procname, HALO_DB_LOGGER.K_LL_WARN, 'Error elevating for command: "' || p_Cmd || '" error suppressed: ' || SQLERRM || CHR(13) || CHR(10) || DBMS_UTILITY.FORMAT_ERROR_BACKTRACE);
               RETURN -1;
         END;
      END IF;
   END EXEC_NO_ERR_AS_SYSTEM_F;

   FUNCTION EXEC_NO_ERR_COMMIT_F (p_ModuleName IN VARCHAR2, p_PackageName IN VARCHAR2, p_Procname IN VARCHAR2, p_Cmd IN CLOB) RETURN NUMBER IS
      v_result   NUMBER;
   BEGIN
      v_result := EXEC_NO_ERR_F (p_ModuleName, p_PackageName, p_Procname, p_Cmd);
      COMMIT;
      RETURN v_result;
   END EXEC_NO_ERR_COMMIT_F;

   PROCEDURE EXEC_NO_ERR (p_ModuleName IN VARCHAR2, p_PackageName IN VARCHAR2, p_Procname IN VARCHAR2, p_Cmd IN CLOB) IS
      v_result   NUMBER;
   BEGIN
      v_result := EXEC_NO_ERR_F (p_ModuleName, p_PackageName, p_Procname, p_Cmd);
   END EXEC_NO_ERR;

   PROCEDURE EXEC_NO_ERR_AS_SYSTEM (p_ModuleName IN VARCHAR2, p_PackageName IN VARCHAR2, p_Procname IN VARCHAR2, p_Cmd IN VARCHAR2) IS
      v_result   NUMBER;
   BEGIN
      v_result := EXEC_NO_ERR_AS_SYSTEM_F (p_ModuleName, p_PackageName, p_Procname, p_Cmd);
   END EXEC_NO_ERR_AS_SYSTEM;

   PROCEDURE EXEC_NO_ERR_COMMIT (p_ModuleName IN VARCHAR2, p_PackageName IN VARCHAR2, p_Procname IN VARCHAR2, p_Cmd IN CLOB) IS
      v_result   NUMBER;
   BEGIN
      v_result := EXEC_NO_ERR_COMMIT_F (p_ModuleName, p_PackageName, p_Procname, p_Cmd);
   END EXEC_NO_ERR_COMMIT;

   PROCEDURE RENAME_OBJECT (p_OldName IN VARCHAR2, p_NewName IN VARCHAR2) IS
   BEGIN
      EXEC_NO_ERR (p_ModuleName => k_MODULE_NAME, p_PackageName => k_PACKAGE_NAME, p_Procname => 'RENAME_OBJECT', p_Cmd => 'RENAME "' || p_OldName || '" TO "' || p_NewName || '";');
   END RENAME_OBJECT;
 
   -- Autonomous transaction so it can be committed
   PROCEDURE EXEC_AUTONOMOUS_TRANSACTION (p_ModuleName IN VARCHAR2, p_PackageName IN VARCHAR2, p_Procname IN VARCHAR2, p_Cmd IN CLOB) IS
      PRAGMA AUTONOMOUS_TRANSACTION;
      v_Cmd   CLOB;
   BEGIN
      -- Initialize
      v_Cmd := TRIM(p_Cmd);

      -- Execute and Commit
      EXECUTE IMMEDIATE (v_Cmd);
      COMMIT;
   EXCEPTION
      WHEN OTHERS THEN
         --LOG_ERROR ('EXEC_AUTONOMOUS_TRANSACTION', 'Unhandled exception: ' || SQLERRM || CHR (13) || CHR (10) || DBMS_UTILITY.FORMAT_ERROR_BACKTRACE());
         WRITE_LOG (p_ModuleName, p_PackageName, p_Procname, HALO_DB_LOGGER.K_LL_ERROR, 'Error executing "' || substr(v_Cmd, 1, 4000-(50+LEAST(length(SQLERRM || CHR (13) || CHR (10) || DBMS_UTILITY.FORMAT_ERROR_BACKTRACE()), 4000))) || '" error suppressed: ' || SQLERRM || CHR(13) || CHR(10) || DBMS_UTILITY.FORMAT_ERROR_BACKTRACE);
   END EXEC_AUTONOMOUS_TRANSACTION;
   
   FUNCTION EXEC_IN_BLOCKS_F (p_SQL IN VARCHAR2, p_Tablename IN VARCHAR2, p_PK_Column IN VARCHAR2, p_Where_Clause IN VARCHAR2, p_Blocksize IN NUMBER) RETURN NUMBER IS
      v_start_ts          TIMESTAMP := CURRENT_TIMESTAMP;
      v_timeout_ts        TIMESTAMP := v_start_ts + 1/24;
      v_cmd               VARCHAR2(2000 CHAR);
      v_iteration         NUMBER := 0;
      v_total             NUMBER := 0;
      v_pk_min            NUMBER := 0;
      v_pk_max            NUMBER := 0;
      v_current           NUMBER := 0;
      v_row_count         NUMBER := 0;
      v_row_count_cumul   NUMBER := 0;
   BEGIN
      -- Get Min point and Max point
      v_cmd := 'SELECT /*+ NO_CPU_COSTING */ MIN(' || to_char(p_PK_Column) || '), MAX(' || to_char(p_PK_Column) || '), COUNT(1) FROM ' || p_Tablename || ' TGT WHERE ' || p_Where_Clause;   -- INTO :v_pk_min, :v_pk_max, :v_total 
      WRITE_LOG (k_MODULE_NAME, k_PACKAGE_NAME, 'EXEC_IN_BLOCKS_F', HALO_DB_LOGGER.K_LL_DEBUG, 'Getting PK Min and Max; Running command: "' || v_cmd || '"');
      EXECUTE IMMEDIATE v_cmd INTO v_pk_min, v_pk_max, v_total;
      IF v_total > 0 THEN
         WRITE_LOG (k_MODULE_NAME, k_PACKAGE_NAME, 'EXEC_IN_BLOCKS_F', HALO_DB_LOGGER.K_LL_INFO, 'Starting loop to run query in blocks.  Min=' || to_char(v_pk_min) || ', Max=' || to_char(v_pk_max) || ', Count=' || FORMAT_NUMBER(v_total) || '...');
         v_current := v_pk_min;
         LOOP

            --UPDATE /*+ NO_CPU_COSTING NO_TRIGGER */ HALODB.GOM_E2BR3_G_K TGT
            --SET    TGT.MAP_REPORTED_TERM_ID = NULL
            --WHERE  TGT.MAP_REPORTED_TERM_ID IS NOT NULL
            --AND    TGT.ID BETWEEN 1000000 AND 1100000
            v_iteration := v_iteration + 1;
            v_cmd := p_SQL || ' AND ' || p_PK_Column || ' BETWEEN ' || to_char(v_current) || ' AND ' || to_char(v_current + NVL(p_Blocksize, 1000)) || ' AND ROWNUM <= ' || to_char(p_Blocksize);
            WRITE_LOG (k_MODULE_NAME, k_PACKAGE_NAME, 'EXEC_IN_BLOCKS_F', HALO_DB_LOGGER.K_LL_DEBUG, 'In loop, Iteration #' || FORMAT_NUMBER(v_iteration) || ' Running command: "' || v_cmd || '"');
            EXECUTE IMMEDIATE v_cmd;
            v_row_count := SQL%ROWCOUNT;
            COMMIT;
            IF v_row_count > 0 THEN
               WRITE_LOG (k_MODULE_NAME, k_PACKAGE_NAME, 'EXEC_IN_BLOCKS_F', HALO_DB_LOGGER.K_LL_DEBUG, 'This block seemed to work; ' || FORMAT_NUMBER(v_row_count) || ' records affected!');
            ELSE
               WRITE_LOG (k_MODULE_NAME, k_PACKAGE_NAME, 'EXEC_IN_BLOCKS_F', HALO_DB_LOGGER.K_LL_WARN, 'This block didn''t seem to work; ' || FORMAT_NUMBER(v_row_count) || ' records affected!');
            END IF;
            v_row_count_cumul := v_row_count_cumul + v_row_count;
            v_current := v_current + NVL(p_Blocksize, 1000);
            WRITE_LOG (k_MODULE_NAME, k_PACKAGE_NAME, 'EXEC_IN_BLOCKS_F', HALO_DB_LOGGER.K_LL_DEBUG, 'Block completed.  ' || FORMAT_NUMBER(v_row_count_cumul) || ' / ' || FORMAT_NUMBER(v_total) || ' records completed!');
            EXIT WHEN v_current > v_pk_max;

            -- Timeout check
            IF CURRENT_TIMESTAMP > v_timeout_ts THEN
               RAISE_APPLICATION_ERROR (k_EX_TIMEOUT, 'EXEC_IN_BLOCKS has been running for longer than the timeout period.  Operation partially committed.  ' || FORMAT_NUMBER(v_row_count_cumul) || ' / ' || FORMAT_NUMBER(v_total) || ' records processed. ' || FORMAT_NUMBER(v_total-v_row_count_cumul) || ' records not processed.');            
            END IF;

         END LOOP;
      ELSE
         WRITE_LOG (k_MODULE_NAME, k_PACKAGE_NAME, 'EXEC_IN_BLOCKS_F', HALO_DB_LOGGER.K_LL_INFO, 'No records match the WHERE clause; nothing to do!');
      END IF;

      RETURN v_row_count_cumul;
   EXCEPTION
      WHEN OTHERS THEN
         WRITE_LOG ('EXEC_IN_BLOCKS_F', HALO_DB_LOGGER.K_LL_ERROR, 'Unhandled exception: ' || SQLERRM || CHR(13) || CHR(10) || DBMS_UTILITY.FORMAT_ERROR_BACKTRACE);
         RAISE;
   END EXEC_IN_BLOCKS_F;

   PROCEDURE EXEC_IN_BLOCKS (p_SQL IN VARCHAR2, p_Tablename IN VARCHAR2, p_PK_Column IN VARCHAR2, p_Where_Clause IN VARCHAR2, p_Blocksize IN NUMBER) IS
      v_rows_affected   NUMBER;
   BEGIN
      v_rows_affected := EXEC_IN_BLOCKS_F (p_SQL => p_SQL, p_Tablename => p_Tablename, p_PK_Column => p_PK_Column, p_Where_Clause => p_Where_Clause, p_Blocksize => p_Blocksize);
   END EXEC_IN_BLOCKS;

   -- Poor mans parallel!
   -- SQL must include 'UPDATE t SET col = expr WHERE rowid BETWEEN :start_id AND :end_id';
   PROCEDURE EXEC_PARALLEL (p_SQL IN VARCHAR2, p_Table_Name IN VARCHAR2) IS
      l_task_name   user_parallel_execute_tasks.task_name%TYPE;
      l_sql_stmt    user_parallel_execute_tasks.sql_stmt%TYPE;
   BEGIN
      --l_task_name := 'px_update';
      l_task_name := 'PX_SLAVE_' || TO_CHAR(CURRENT_TIMESTAMP, 'RRRR_MM_DD_HH24_MI_SS');
      --l_sql_stmt := 'UPDATE t SET col = expr WHERE rowid BETWEEN :start_id AND :end_id';

      WRITE_LOG ('EXEC_PARALLEL', HALO_DB_LOGGER.K_LL_DEBUG, 'The parallel slave job ' || l_task_name || ' is about to be created...');

      -- Check the SQL includes the required ROWID range expression needed by dbms_parallel_execute
      l_sql_stmt := TRIM(p_SQL);
      IF INSTR(UPPER(l_sql_stmt), 'ROWID BETWEEN :START_ID AND :END_ID') = 0 THEN
         RAISE_APPLICATION_ERROR (k_EX_MISSING_PARAMETERS, 'Parallel execution using dbms_parallel_execute requires a predicate "WHERE rowid BETWEEN :start_id AND :end_id" to be included in your SQL!');
      END IF;

      -- Create the task
      dbms_parallel_execute.create_task (task_name => l_task_name);
      WRITE_LOG ('EXEC_PARALLEL', HALO_DB_LOGGER.K_LL_DEBUG, 'The parallel slave job ' || l_task_name || ' has been created.');

      -- Define chunks
      dbms_parallel_execute.create_chunks_by_rowid
      (
         task_name   => l_task_name,
         table_owner => k_USER_NAME,
         table_name  => p_Table_Name,
         by_row      => FALSE,
         chunk_size  => 128
      );
      WRITE_LOG ('EXEC_PARALLEL', HALO_DB_LOGGER.K_LL_DEBUG, 'The parallel slave job ' || l_task_name || ' has been chunked.');

      -- Execute / start threads
      dbms_parallel_execute.run_task
      (
         task_name      => l_task_name,
         sql_stmt       => l_sql_stmt,
         language_flag  => dbms_sql.native,
         parallel_level => k_PARALLEL_SERVERS_TARGET
      );
      WRITE_LOG ('EXEC_PARALLEL', HALO_DB_LOGGER.K_LL_DEBUG, 'The parallel slave job ' || l_task_name || ' has been executed.');

      -- Wait until all threads complete
      WHILE
      (
         dbms_parallel_execute.task_status (task_name => l_task_name) NOT IN
         (
            dbms_parallel_execute.chunking_failed,
            dbms_parallel_execute.finished,
            dbms_parallel_execute.finished_with_error,
            dbms_parallel_execute.crashed
         )
      )
      LOOP
         -- Requires Grant: GRANT EXECUTE ON SYS.DBMS_LOCK TO HALODB;
         dbms_lock.sleep(1);
      END LOOP;
      WRITE_LOG ('EXEC_PARALLEL', HALO_DB_LOGGER.K_LL_DEBUG, 'The parallel slave job ' || l_task_name || ' has finished.');

      -- Check status
      CASE dbms_parallel_execute.task_status (task_name => l_task_name)
         WHEN dbms_parallel_execute.chunking_failed THEN
            --dbms_output.put_line('chunking_failed');
            RAISE_APPLICATION_ERROR (k_EX_EMBEDDED_ERROR, 'The parallel slave job ' || l_task_name || ' chunking failed!');
         WHEN dbms_parallel_execute.finished THEN
            --dbms_output.put_line('finished');
            WRITE_LOG ('EXEC_PARALLEL', HALO_DB_LOGGER.K_LL_INFO, 'The parallel slave job ' || l_task_name || ' completed successfully!');
         WHEN dbms_parallel_execute.finished_with_error THEN
            --dbms_output.put_line('finished_with_error');
            RAISE_APPLICATION_ERROR (k_EX_EMBEDDED_ERROR, 'The parallel slave job ' || l_task_name || ' finished with errors!');
         WHEN
            dbms_parallel_execute.crashed THEN
            --dbms_output.put_line('crashed');
            RAISE_APPLICATION_ERROR (k_EX_EMBEDDED_ERROR, 'The parallel slave job ' || l_task_name || ' run under dbms_parallel_execute has crashed!');
      END CASE;

      -- Drop the task
      dbms_parallel_execute.drop_task (task_name => l_task_name);
      WRITE_LOG ('EXEC_PARALLEL', HALO_DB_LOGGER.K_LL_DEBUG, 'The parallel slave job ' || l_task_name || ' has been dropped normally.');

   EXCEPTION
      WHEN OTHERS THEN
         WRITE_LOG ('EXEC_PARALLEL', HALO_DB_LOGGER.K_LL_ERROR, 'Unhandled exception: ' || SQLERRM || CHR(13) || CHR(10) || DBMS_UTILITY.FORMAT_ERROR_BACKTRACE);
         dbms_parallel_execute.drop_task (task_name => l_task_name);
         WRITE_LOG ('EXEC_PARALLEL', HALO_DB_LOGGER.K_LL_DEBUG, 'The parallel slave job ' || l_task_name || ' has been dropped following an exception.');
         RAISE;
   END EXEC_PARALLEL;

   FUNCTION SELECT_SCALAR_STR_NO_ERR_F (p_ModuleName IN VARCHAR2, p_PackageName IN VARCHAR2, p_Procname IN VARCHAR2, p_Cmd IN CLOB) RETURN VARCHAR2 IS
      v_err_msg  CLOB;
      v_Cmd      CLOB;
      v_result   VARCHAR2(2000 CHAR);
   BEGIN
      -- Initialize
      v_Cmd := TRIM(p_Cmd);

      -- Remove trailing semi-colon for EXECUTE IMMEDIATE
      IF substr(v_Cmd, length(v_Cmd), 1) = ';' THEN
         v_Cmd := TRIM(substr(v_Cmd, 1, length(v_Cmd)-1));
      END IF;

      -- Run command
      WRITE_LOG (p_ModuleName => p_ModuleName, p_PackageName => p_PackageName, p_Procname => p_Procname, p_LogLevel => HALO_DB_LOGGER.K_LL_DEBUG, p_LogText => 'Running command: "' || substr(v_Cmd, 1, 2000-20) || '"');
      EXECUTE IMMEDIATE (v_Cmd) INTO v_result;

      RETURN v_result;

   EXCEPTION
      WHEN OTHERS THEN
         v_err_msg := SQLERRM || CHR(13) || CHR(10) || DBMS_UTILITY.FORMAT_ERROR_BACKTRACE;
         WRITE_LOG (p_ModuleName => p_ModuleName, p_PackageName => p_PackageName, p_Procname => p_Procname, p_LogLevel => HALO_DB_LOGGER.K_LL_WARN, p_LogText => 'Error executing "' || substr(v_Cmd, 1, 800) || '" error suppressed: ' || substr(v_err_msg, 1, 800));
         RETURN NULL;
   END SELECT_SCALAR_STR_NO_ERR_F;
   
   FUNCTION SELECT_SCALAR_NUM_NO_ERR_F (p_ModuleName IN VARCHAR2, p_PackageName IN VARCHAR2, p_Procname IN VARCHAR2, p_Cmd IN CLOB) RETURN NUMBER IS
      v_err_msg  CLOB;
      v_Cmd      CLOB;
      v_result   NUMBER;
   BEGIN
      -- Initialize
      v_Cmd := TRIM(p_Cmd);

      -- Remove trailing semi-colon for EXECUTE IMMEDIATE
      IF substr(v_Cmd, length(v_Cmd), 1) = ';' THEN
         v_Cmd := TRIM(substr(v_Cmd, 1, length(v_Cmd)-1));
      END IF;

      -- Run command
      WRITE_LOG (p_ModuleName => p_ModuleName, p_PackageName => p_PackageName, p_Procname => p_Procname, p_LogLevel => HALO_DB_LOGGER.K_LL_DEBUG, p_LogText => 'Running command: "' || substr(v_Cmd, 1, 2000-20) || '"');
      EXECUTE IMMEDIATE (v_Cmd) INTO v_result;

      RETURN v_result;

   EXCEPTION
      WHEN OTHERS THEN
         v_err_msg := SQLERRM || CHR(13) || CHR(10) || DBMS_UTILITY.FORMAT_ERROR_BACKTRACE;
         WRITE_LOG (p_ModuleName, p_PackageName, p_Procname, HALO_DB_LOGGER.K_LL_WARN, 'Error executing "' || substr(v_Cmd, 1, 800) || '" error suppressed: ' || substr(v_err_msg, 1, 800));
         RETURN NULL;
   END SELECT_SCALAR_NUM_NO_ERR_F;

   PROCEDURE LOCK_STATS (p_Tablename IN VARCHAR2) IS
   BEGIN
      -- Check the table exists - throw an exception if it doesnt
      IF NOT TABLE_EXISTS(p_Tablename) THEN
         RAISE EX_INVALID_TABLENAME;
      END IF;

      WRITE_LOG ('LOCK_STATS', HALO_DB_LOGGER.K_LL_DEBUG, 'Locking stats for table: ' || k_USER_NAME || '.' || p_Tablename);
      DBMS_STATS.LOCK_TABLE_STATS (k_USER_NAME, p_Tablename);
   EXCEPTION
      WHEN OTHERS THEN
         WRITE_LOG ('LOCK_STATS', HALO_DB_LOGGER.K_LL_ERROR, 'Unhandled exception: ' || SQLERRM || CHR(13) || CHR(10) || DBMS_UTILITY.FORMAT_ERROR_BACKTRACE);
   END LOCK_STATS;

   PROCEDURE LOCK_TBLS_STATS (p_Pattern IN VARCHAR2) IS
   BEGIN
      FOR c_tbl IN
      (
         SELECT /*+ NO_STATEMENT_QUEUING NO_CPU_COSTING NO_PARALLEL */ T.TABLE_NAME
         FROM   USER_TABLES T
         WHERE  T.TABLE_NAME <> 'schema_version'
         AND    UPPER(T.TABLE_NAME) LIKE UPPER(p_Pattern) ESCAPE '\'
      )
      LOOP
         LOCK_STATS (c_tbl.TABLE_NAME);
      END LOOP;
   END LOCK_TBLS_STATS;

   PROCEDURE UNLOCK_STATS (p_Tablename IN VARCHAR2) IS
   BEGIN
      -- Check the table exists - throw an exception if it doesnt
      IF NOT TABLE_EXISTS(p_Tablename) THEN
         RAISE EX_INVALID_TABLENAME;
      END IF;

      WRITE_LOG ('UNLOCK_STATS', HALO_DB_LOGGER.K_LL_DEBUG, 'Unlocking stats for table: ' || k_USER_NAME || '.' || p_Tablename);
      DBMS_STATS.UNLOCK_TABLE_STATS (k_USER_NAME, p_Tablename);
   EXCEPTION
      WHEN OTHERS THEN
         WRITE_LOG ('UNLOCK_STATS', HALO_DB_LOGGER.K_LL_ERROR, 'Unhandled exception: ' || SQLERRM || CHR(13) || CHR(10) || DBMS_UTILITY.FORMAT_ERROR_BACKTRACE);
   END UNLOCK_STATS;

   PROCEDURE UNLOCK_TBLS_STATS (p_Pattern IN VARCHAR2) IS
   BEGIN
      FOR c_tbl IN
      (
         SELECT /*+ NO_STATEMENT_QUEUING NO_CPU_COSTING NO_PARALLEL */ T.TABLE_NAME
         FROM   USER_TABLES T
         WHERE  T.TABLE_NAME <> 'schema_version'
         AND    UPPER(T.TABLE_NAME) LIKE UPPER(p_Pattern) ESCAPE '\'
         AND EXISTS
         (
            SELECT 1
            FROM   USER_TAB_STATISTICS S
            WHERE  S.STATTYPE_LOCKED IS NOT NULL
            AND    S.TABLE_NAME = T.TABLE_NAME
         )
      )
      LOOP
         UNLOCK_STATS (p_Tablename => c_tbl.TABLE_NAME);
      END LOOP;
   END UNLOCK_TBLS_STATS;

   FUNCTION CHECK_TBL_STATS_LOCKED (p_Tablename IN VARCHAR2) RETURN BOOLEAN IS
      v_count   NUMBER;
   BEGIN

      SELECT COUNT(1)
      INTO   v_count
      FROM   ALL_TAB_STATISTICS
      WHERE  TABLE_NAME = p_Tablename
      AND    STATTYPE_LOCKED IS NOT NULL;

      RETURN (v_count > 0);
   END CHECK_TBL_STATS_LOCKED;

   PROCEDURE DISABLE_TBL_MONITORING (p_Tablename IN VARCHAR2) IS
   BEGIN
      -- Check the table exists - throw an exception if it doesnt
      IF NOT TABLE_EXISTS(p_Tablename) THEN
         RAISE EX_INVALID_TABLENAME;
      END IF;

      WRITE_LOG ('DISABLE_TBL_MONITORING', HALO_DB_LOGGER.K_LL_DEBUG, 'Locking stats for table: ' || k_USER_NAME || '.' || p_Tablename);
      EXECUTE IMMEDIATE ('ALTER TABLE ' || p_Tablename || ' NOMONITORING');
   EXCEPTION
      WHEN OTHERS THEN
         WRITE_LOG ('DISABLE_TBL_MONITORING', HALO_DB_LOGGER.K_LL_ERROR, 'Unhandled exception: ' || SQLERRM || CHR(13) || CHR(10) || DBMS_UTILITY.FORMAT_ERROR_BACKTRACE);
   END DISABLE_TBL_MONITORING;

   PROCEDURE DISABLE_TBLS_MONITORING (p_Pattern IN VARCHAR2) IS
   BEGIN
      FOR c_tbl IN
      (
         SELECT /*+ NO_STATEMENT_QUEUING NO_CPU_COSTING NO_PARALLEL */ T.TABLE_NAME
         FROM   USER_TABLES T
         WHERE  T.TABLE_NAME <> 'schema_version'
         AND    UPPER(T.TABLE_NAME) LIKE UPPER(p_Pattern) ESCAPE '\'
         AND    T.MONITORING = 'YES'
      )
      LOOP
         DISABLE_TBL_MONITORING (c_tbl.TABLE_NAME);
      END LOOP;
   END DISABLE_TBLS_MONITORING;

   PROCEDURE ENABLE_TBL_MONITORING (p_Tablename IN VARCHAR2) IS
   BEGIN
      -- Check the table exists - throw an exception if it doesnt
      IF NOT TABLE_EXISTS(p_Tablename) THEN
         RAISE EX_INVALID_TABLENAME;
      END IF;

      WRITE_LOG ('ENABLE_TBL_MONITORING', HALO_DB_LOGGER.K_LL_DEBUG, 'Locking stats for table: ' || k_USER_NAME || '.' || p_Tablename);
      EXECUTE IMMEDIATE ('ALTER TABLE ' || p_Tablename || ' MONITORING');
   EXCEPTION
      WHEN OTHERS THEN
         WRITE_LOG ('ENABLE_TBL_MONITORING', HALO_DB_LOGGER.K_LL_ERROR, 'Unhandled exception: ' || SQLERRM || CHR(13) || CHR(10) || DBMS_UTILITY.FORMAT_ERROR_BACKTRACE);
   END ENABLE_TBL_MONITORING;

   PROCEDURE ENABLE_TBLS_MONITORING (p_Pattern IN VARCHAR2) IS
   BEGIN
      FOR c_tbl IN
      (
         SELECT /*+ NO_STATEMENT_QUEUING NO_CPU_COSTING NO_PARALLEL */ T.TABLE_NAME
         FROM   USER_TABLES T
         WHERE  T.TABLE_NAME <> 'schema_version'
         AND    UPPER(T.TABLE_NAME) LIKE UPPER(p_Pattern) ESCAPE '\'
         AND    T.MONITORING <> 'YES'
      )
      LOOP
         ENABLE_TBL_MONITORING (c_tbl.TABLE_NAME);
      END LOOP;
   END ENABLE_TBLS_MONITORING;

   FUNCTION STATS_ACCURACY (p_Tablename IN VARCHAR2) RETURN NUMBER IS
      v_Stats_Stale       VARCHAR2(100 CHAR);
      v_Stats_Num_Rows    NUMBER;
      v_Stats_Blocks      NUMBER;

      v_Actual_Num_Rows   NUMBER;
      v_Actual_Blocks     NUMBER;

      v_Result            NUMBER;
   BEGIN

      -- Get stats captured already
      WRITE_LOG ('STATS_ACCURACY', HALO_DB_LOGGER.K_LL_DEBUG, 'Fetching Oracle Stats DBA_TAB_STATISTICS, for table: ' || k_USER_NAME || '.' || p_Tablename || '...');
      SELECT UPPER(TRIM(STALE_STATS)), NUM_ROWS, ALL_TAB_STATISTICS.BLOCKS - ALL_TAB_STATISTICS.EMPTY_BLOCKS AS OCCUPIED_BLOCKS
      INTO   v_Stats_Stale, v_Stats_Num_Rows, v_Stats_Blocks
      FROM   ALL_TAB_STATISTICS
      WHERE  OWNER = k_USER_NAME
      AND    TABLE_NAME = p_Tablename;
      WRITE_LOG ('STATS_ACCURACY', HALO_DB_LOGGER.K_LL_DEBUG, 'Fetching Oracle Stats DBA_TAB_STATISTICS, for table: ' || k_USER_NAME || '.' || p_Tablename || '...   ...done!  STALE_STATS=' || v_Stats_Stale || ';  Existing Stats are based on number of rows: ' || FORMAT_NUMBER(v_Stats_Num_Rows) || '  and number of blocks: ' || FORMAT_NUMBER(v_Stats_Num_Rows));

      -- Get actual number of rows and blocks.
      -- Verify the number of rows in a table;  You can verify this value against DBA_TAB_STATISTICS.NUM_ROWS
      -- This query should return the number of "occupied blocks" in a table, so it should be very close to DBA_TAB_STATISTICS.BLOCKS - DBA_TAB_STATISTICS.EMPTY_BLOCKS
      WRITE_LOG ('STATS_ACCURACY', HALO_DB_LOGGER.K_LL_DEBUG, 'Counting tables/blocks for Stats Accuracy calculation on table: ' || k_USER_NAME || '.' || p_Tablename || '...');
      EXECUTE IMMEDIATE ('SELECT COUNT(*), COUNT(DISTINCT SUBSTR(ROWID, 7, 9)) FROM "' || k_USER_NAME || '"."' || p_Tablename || '"')
      INTO   v_Actual_Num_Rows, v_Actual_Blocks;
      WRITE_LOG ('STATS_ACCURACY', HALO_DB_LOGGER.K_LL_DEBUG, 'Counting tables/blocks for Stats Accuracy calculation on table: ' || k_USER_NAME || '.' || p_Tablename || '...   ...done!  Actual number of rows: ' || FORMAT_NUMBER(v_Actual_Num_Rows) || '  Actual number of blocks: ' || FORMAT_NUMBER(v_Actual_Blocks));

      -- Avoid zero
      IF NVL(v_Stats_Num_Rows, 0) = 0  THEN v_Stats_Num_Rows := -1;    END IF;
      IF NVL(v_Actual_Num_Rows, 0) = 0 THEN v_Actual_Num_Rows := -1;   END IF;
      IF NVL(v_Stats_Blocks, 0) = 0    THEN v_Stats_Blocks := -1;      END IF;
      IF NVL(v_Actual_Blocks, 0) = 0   THEN v_Actual_Blocks := -1;     END IF;

      -- Calculate accuracy
      v_result := (LEAST(v_Stats_Num_Rows, v_Actual_Num_Rows) * LEAST(v_Stats_Blocks, v_Actual_Blocks)) / (GREATEST(v_Stats_Num_Rows, v_Actual_Num_Rows) * GREATEST(v_Stats_Blocks, v_Actual_Blocks));
      WRITE_LOG ('STATS_ACCURACY', HALO_DB_LOGGER.K_LL_INFO, 'Stats Accuracy for table: ' || k_USER_NAME || '.' || p_Tablename || ' is ' || TRIM(to_char(v_result*100, '90.0')) || '%');

      -- Return a positive similarity
      RETURN ABS(v_result);

   EXCEPTION
      WHEN OTHERS THEN
         WRITE_LOG ('STATS_ACCURACY', HALO_DB_LOGGER.K_LL_ERROR, 'Unhandled exception: ' || SQLERRM || CHR(13) || CHR(10) || DBMS_UTILITY.FORMAT_ERROR_BACKTRACE);
         RETURN NULL;
   END STATS_ACCURACY;

   PROCEDURE ANALYZE_TABLE (p_Tablename IN VARCHAR2, p_Estimate_Percent IN NUMBER, p_Analyze_Locked IN BOOLEAN, p_Analyze_Domain_Indexes IN BOOLEAN) IS
      v_stats_locked   BOOLEAN;
   BEGIN
      -- Check the table exists - throw an exception if it doesnt
      IF NOT TABLE_EXISTS(p_Tablename) THEN
         RAISE EX_INVALID_TABLENAME;
      END IF;

      -- Are stats locked?
      v_stats_locked := NVL(CHECK_TBL_STATS_LOCKED (p_Tablename => p_Tablename), TRUE);
      IF (v_stats_locked AND p_Analyze_Locked) OR (NOT v_stats_locked) THEN

         -- Unlock stats
         UNLOCK_STATS (p_Tablename => p_Tablename);

         -- Use Custom sampling?
         IF NVL(p_Estimate_Percent, 0) > 0 THEN
            -- User-specified level
            WRITE_LOG ('ANALYZE_TABLE', HALO_DB_LOGGER.K_LL_DEBUG, 'Analyzing table: ' || k_USER_NAME || '.' || p_Tablename || ' with estimate percent ' || p_Estimate_Percent);
            --EXECUTE IMMEDIATE('ANALYZE TABLE ' || p_Tablename || ' COMPUTE STATISTICS');
            --DBMS_STATS.GATHER_TABLE_STATS (OWNNAME IN VARCHAR2, TABNAME IN VARCHAR2, PARTNAME IN VARCHAR2, ESTIMATE_PERCENT IN NUMBER, BLOCK_SAMPLE IN BOOLEAN, METHOD_OPT IN VARCHAR2, DEGREE IN NUMBER, GRANULARITY IN VARCHAR2, CASCADE IN BOOLEAN, STATTAB IN VARCHAR2, STATID IN VARCHAR2, STATOWN IN VARCHAR2, NO_INVALIDATE IN BOOLEAN, STATTYPE IN VARCHAR2, FORCE IN BOOLEAN, CONTEXT IN DBMS_STATS.CCONTEXT
            DBMS_STATS.GATHER_TABLE_STATS (OWNNAME=>k_USER_NAME, TABNAME=>p_Tablename, DEGREE=>k_PARALLEL_SERVERS_TARGET, ESTIMATE_PERCENT=>p_Estimate_Percent, CASCADE=>TRUE);
         ELSE
            -- Auto-sampling
            WRITE_LOG ('ANALYZE_TABLE', HALO_DB_LOGGER.K_LL_DEBUG, 'Analyzing Table: ' || k_USER_NAME || '.' || p_Tablename || ' with automatic sampling');
            DBMS_STATS.GATHER_TABLE_STATS (OWNNAME=>k_USER_NAME, TABNAME=>p_Tablename, DEGREE=>DBMS_STATS.AUTO_DEGREE, ESTIMATE_PERCENT=>DBMS_STATS.AUTO_SAMPLE_SIZE, CASCADE=>TRUE);
         END IF;

         -- Analyze Domain Indexes on table
         IF p_Analyze_Domain_Indexes THEN
            WRITE_LOG ('ANALYZE_TABLE', HALO_DB_LOGGER.K_LL_DEBUG, 'Analyzing Domain Indexes for table: ' || k_USER_NAME || '.' || p_Tablename);
            REFRESH_TBL_DOMAIN_INDEXES (p_TableName => p_Tablename);
            OPTIMIZE_TBL_DOMAIN_INDEXES (p_TableName => p_Tablename);
         END IF;

         -- Relock stats?
         IF v_stats_locked THEN
            WRITE_LOG ('ANALYZE_TABLE', HALO_DB_LOGGER.K_LL_DEBUG, 'Relocking stats for table: ' || k_USER_NAME || '.' || p_Tablename);
            LOCK_STATS (p_Tablename => p_Tablename);
         END IF;

      ELSE
         WRITE_LOG ('ANALYZE_TABLE', HALO_DB_LOGGER.K_LL_WARN, 'Warning: NOT Analyzing table: ' || k_USER_NAME || '.' || p_Tablename || ' because its statistics are locked!');
      END IF;

   EXCEPTION
      WHEN EX_INVALID_TABLENAME THEN
         WRITE_LOG ('ANALYZE_TABLE', HALO_DB_LOGGER.K_LL_ERROR, 'Error: NOT Analyzing table: ' || k_USER_NAME || '.' || p_Tablename || ' because the table does not exist');
      WHEN OTHERS THEN
         WRITE_LOG ('ANALYZE_TABLE', HALO_DB_LOGGER.K_LL_ERROR, 'Unhandled exception: ' || SQLERRM || CHR(13) || CHR(10) || DBMS_UTILITY.FORMAT_ERROR_BACKTRACE);
   END ANALYZE_TABLE;

   -- Wrapper
   PROCEDURE ANALYZE_TABLE (p_Tablename IN VARCHAR2, p_Estimate_Percent IN NUMBER) IS
   BEGIN
      ANALYZE_TABLE (p_Tablename => p_Tablename, p_Estimate_Percent => p_Estimate_Percent, p_Analyze_Locked => FALSE, p_Analyze_Domain_Indexes => TRUE);
   END ANALYZE_TABLE;

   -- Wrapper
   PROCEDURE ANALYZE_TABLE (p_Tablename IN VARCHAR2) IS
   BEGIN
      ANALYZE_TABLE (p_Tablename, k_STATS_ESTIMATION_PERCENT);
   END ANALYZE_TABLE;

   PROCEDURE ANALYZE_TABLE_IF_STALE (p_Tablename IN VARCHAR2, p_Estimate_Percent IN NUMBER) IS
      v_accuracy   NUMBER;
   BEGIN
      v_accuracy := STATS_ACCURACY (p_Tablename => p_Tablename);
      WRITE_LOG ('ANALYZE_TABLE_IF_STALE', HALO_DB_LOGGER.K_LL_DEBUG, 'Checked stats for table: ' || k_USER_NAME || '.' || p_Tablename || ', and the stats accuracy is ' || to_char(v_accuracy*100, '90.0') || '%');
      IF v_accuracy < k_STALE_STATS_THRESHOLD THEN
         WRITE_LOG ('ANALYZE_TABLE_IF_STALE', HALO_DB_LOGGER.K_LL_INFO, 'Calling ANALYZE_TABLE for table: ' || k_USER_NAME || '.' || p_Tablename || ', because the stats accuracy is lower than the defined threshold (' || TRIM(to_char(v_accuracy*100, '90.0')) || '% / ' || TRIM(to_char(k_STALE_STATS_THRESHOLD*100, '90.0')) || '%)');
         ANALYZE_TABLE (p_Tablename, p_Estimate_Percent);
      ELSE
         WRITE_LOG ('ANALYZE_TABLE_IF_STALE', HALO_DB_LOGGER.K_LL_INFO, 'NOT Calling ANALYZE_TABLE for table: ' || k_USER_NAME || '.' || p_Tablename || ', because the stats accuracy is at least the defined threshold (' || TRIM(to_char(v_accuracy*100, '90.0')) || '% / ' || TRIM(to_char(k_STALE_STATS_THRESHOLD*100, '90.0')) || '%)');
      END IF;
   EXCEPTION
      WHEN OTHERS THEN
         WRITE_LOG ('ANALYZE_TABLE_IF_STALE', HALO_DB_LOGGER.K_LL_ERROR, 'Error analyzing table "' || p_Tablename || '".  Unhandled exception: ' || SQLERRM || CHR(13) || CHR(10) || DBMS_UTILITY.FORMAT_ERROR_BACKTRACE);
   END ANALYZE_TABLE_IF_STALE;

   -- Wrapper
   PROCEDURE ANALYZE_TABLE_IF_STALE (p_Tablename IN VARCHAR2) IS
   BEGIN
      ANALYZE_TABLE_IF_STALE (p_Tablename => p_Tablename, p_Estimate_Percent => k_STATS_ESTIMATION_PERCENT);
   END ANALYZE_TABLE_IF_STALE;

   PROCEDURE ANALYZE_ALL_TABLES IS
   BEGIN
      FOR c_tbl IN
      (
         SELECT /*+ NO_STATEMENT_QUEUING NO_CPU_COSTING NO_PARALLEL */ T.TABLE_NAME
         FROM   USER_TABLES T
         WHERE  T.TABLE_NAME <> 'schema_version'
         ORDER BY TABLE_NAME
      )
      LOOP
         BEGIN
            ANALYZE_TABLE (c_tbl.TABLE_NAME);
         END;
      END LOOP;
   END ANALYZE_ALL_TABLES;

   PROCEDURE ANALYZE_TABLES (p_Pattern IN VARCHAR2, p_Estimate_Percent IN NUMBER) IS
   BEGIN
      FOR c_tbl IN
      (
         SELECT /*+ NO_STATEMENT_QUEUING NO_CPU_COSTING NO_PARALLEL */ T.TABLE_NAME
         FROM   USER_TABLES T
         WHERE  T.TABLE_NAME <> 'schema_version'
         AND    UPPER(T.TABLE_NAME) LIKE UPPER(p_Pattern) ESCAPE '\'
      )
      LOOP
         ANALYZE_TABLE (c_tbl.TABLE_NAME, p_Estimate_Percent);
      END LOOP;
   END ANALYZE_TABLES;

   PROCEDURE ANALYZE_TABLES (p_Pattern IN VARCHAR2) IS
   BEGIN
      ANALYZE_TABLES (p_Pattern => p_Pattern, p_Estimate_Percent => NULL);
   END ANALYZE_TABLES;

   PROCEDURE ANALYZE_INDEX (p_Indexname IN VARCHAR2, p_Estimate_Percent IN NUMBER) IS
   BEGIN
      IF p_Estimate_Percent > 0 THEN
         WRITE_LOG ('ANALYZE_INDEX', HALO_DB_LOGGER.K_LL_INFO, 'Analyzing Index: ' || k_USER_NAME || '.' || p_Indexname || ' with estimate percent ' || p_Estimate_Percent);
         --EXECUTE IMMEDIATE('ANALYZE INDEX ' || p_Indexname || ' COMPUTE STATISTICS');
         --DBMS_STATS.GATHER_INDEX_STATS (OWNNAME IN VARCHAR2, INDNAME IN VARCHAR2, PARTNAME IN VARCHAR2, ESTIMATE_PERCENT IN NUMBER, STATTAB IN VARCHAR2, STATID IN VARCHAR2, STATOWN IN VARCHAR2, DEGREE IN NUMBER, GRANULARITY IN VARCHAR2, NO_INVALIDATE IN BOOLEAN, STATTYPE IN VARCHAR2, FORCE IN BOOLEAN
         DBMS_STATS.GATHER_INDEX_STATS (OWNNAME=>k_USER_NAME, INDNAME=>p_Indexname, DEGREE=>k_PARALLEL_SERVERS_TARGET, ESTIMATE_PERCENT=>p_Estimate_Percent);
      ELSE
         WRITE_LOG ('ANALYZE_INDEX', HALO_DB_LOGGER.K_LL_INFO, 'Analyzing Index: ' || k_USER_NAME || '.' || p_Indexname || ' with automatic sampling');
         DBMS_STATS.GATHER_INDEX_STATS (OWNNAME=>k_USER_NAME, INDNAME=>p_Indexname, DEGREE=>DBMS_STATS.AUTO_DEGREE, ESTIMATE_PERCENT=>DBMS_STATS.AUTO_SAMPLE_SIZE);
      END IF;
   EXCEPTION
      WHEN OTHERS THEN
         WRITE_LOG ('ANALYZE_INDEX', HALO_DB_LOGGER.K_LL_ERROR, 'Unhandled exception: ' || SQLERRM || CHR(13) || CHR(10) || DBMS_UTILITY.FORMAT_ERROR_BACKTRACE);
   END ANALYZE_INDEX;

   PROCEDURE ANALYZE_INDEX (p_Indexname IN VARCHAR2) IS
   BEGIN
      ANALYZE_INDEX (p_Indexname, k_STATS_ESTIMATION_PERCENT);
   EXCEPTION
      WHEN OTHERS THEN
         WRITE_LOG ('ANALYZE_INDEX', HALO_DB_LOGGER.K_LL_ERROR, 'Unhandled exception: ' || SQLERRM || CHR(13) || CHR(10) || DBMS_UTILITY.FORMAT_ERROR_BACKTRACE);
   END ANALYZE_INDEX;

--   PROCEDURE GATHER_STATS_FOR_STALE IS
--
--   BEGIN
--      WRITE_LOG ('GATHER_STATS_STALE', 'BEGIN Gathering stats for stale objects in schema ''' || k_USER_NAME || ''' automatically...');
--      --dbms_stats.gather_schema_stats(OWNNAME IN VARCHAR2, ESTIMATE_PERCENT IN NUMBER, BLOCK_SAMPLE IN BOOLEAN, METHOD_OPT IN VARCHAR2, DEGREE IN NUMBER, GRANULARITY IN VARCHAR2, CASCADE IN BOOLEAN, STATTAB IN VARCHAR2, STATID IN VARCHAR2, OPTIONS IN VARCHAR2, OBJLIST OUT OBJECTTAB, STATOWN IN VARCHAR2, NO_INVALIDATE IN BOOLEAN, GATHER_TEMP IN BOOLEAN, GATHER_FIXED IN BOOLEAN, STATTYPE IN VARCHAR2, FORCE IN BOOLEAN, OBJ_FILTER_LIST IN OBJECTTAB)
--      dbms_stats.gather_schema_stats(OWNNAME=>k_USER_NAME, OPTIONS=>'gather stale', DEGREE=>k_PARALLEL_DEGREE, ESTIMATE_PERCENT=>k_STATS_ESTIMATION_PERCENT, CASCADE=>TRUE);
--
--      WRITE_LOG ('GATHER_STATS_STALE', 'END');
--   EXCEPTION
--      WHEN OTHERS THEN
--         WRITE_LOG ('GATHER_STATS_STALE', 'Unhandled exception: ' || SQLERRM || CHR(13) || CHR(10) || DBMS_UTILITY.FORMAT_ERROR_BACKTRACE);
--   END;

   PROCEDURE GATHER_STATS_FOR_STALE IS
      TYPE t_tables IS TABLE OF VARCHAR2(32 CHAR);
      v_tables t_tables;
      ObjList dbms_stats.ObjectTab;
      v_str   VARCHAR2(32767 CHAR);

      FUNCTION exists_in_col (p_Tablename IN VARCHAR2, p_Collection IN t_tables) RETURN BOOLEAN IS
         v_result BOOLEAN;
      BEGIN
         v_result := FALSE;
         FOR i in p_Collection.FIRST..p_Collection.LAST
         LOOP
            IF UPPER(TRIM(p_Collection(i))) = UPPER(TRIM(p_Tablename)) THEN
               v_result := TRUE;
               EXIT;
            END IF;
         END LOOP;
         RETURN v_result;
      END;

   BEGIN
      WRITE_LOG ('GATHER_STATS_FOR_STALE', HALO_DB_LOGGER.K_LL_DEBUG, 'Enumerating stale objects in schema ' || k_USER_NAME || ' automatically...');
      dbms_stats.gather_database_stats(OBJLIST=>ObjList, OPTIONS=>'LIST STALE');
      FOR i in ObjList.FIRST..ObjList.LAST
      LOOP
         IF ObjList(i).ObjName = k_USER_NAME THEN
            BEGIN
               IF NOT exists_in_col(ObjList(i).ObjName, v_tables) THEN
                  v_tables.EXTEND;
                  v_tables(v_tables.LAST) := (ObjList(i).ObjName);
                  v_str := ObjList(i).ObjName || '.' || ObjList(i).ObjName || ' ' || ObjList(i).ObjType || ' ' || ObjList(i).partname;
                  -- Add exclusions in here for this schema
                  IF ((UPPER(ObjList(i).ObjName) NOT LIKE 'ZZ%' ESCAPE '\') AND (UPPER(ObjList(i).ObjName) NOT LIKE 'HALO\_DB\_LOG%' ESCAPE '\')) THEN
                     WRITE_LOG ('GATHER_STATS_FOR_STALE', HALO_DB_LOGGER.K_LL_DEBUG, 'Gathering stats for stale object: ' || v_str);
                     ANALYZE_TABLE (ObjList(i).ObjName);
                  ELSE
                     WRITE_LOG ('GATHER_STATS_FOR_STALE', HALO_DB_LOGGER.K_LL_DEBUG, 'Skipping gathering stats for stale object: ' || v_str);
                  END IF;
               ELSE
                  WRITE_LOG ('GATHER_STATS_FOR_STALE', HALO_DB_LOGGER.K_LL_DEBUG, 'Skipping gathering stats for ALREADY PROCESSED stale object: ' || v_str);
               END IF;
            EXCEPTION
               WHEN OTHERS THEN
                  WRITE_LOG ('GATHER_STATS_FOR_STALE', HALO_DB_LOGGER.K_LL_ERROR, 'Unable to gather stats for stale object (' || v_str || '), Exception occurred: ' || SQLERRM || CHR(13) || CHR(10) || DBMS_UTILITY.FORMAT_ERROR_BACKTRACE);
            END;
         END IF;
      END LOOP;
   END GATHER_STATS_FOR_STALE;

   PROCEDURE GATHER_STATS_FOR_DB IS
   BEGIN
      WRITE_LOG ('GATHER_STATS_FOR_DB', HALO_DB_LOGGER.K_LL_INFO, 'Gathering stats for all objects in database automatically...');
      --dbms_stats.gather_database_stats(DEGREE=>k_PARALLEL_SERVERS_TARGET, ESTIMATE_PERCENT=>k_STATS_ESTIMATION_PERCENT, CASCADE=>TRUE);
      dbms_stats.gather_database_stats(DEGREE=>DBMS_STATS.AUTO_DEGREE, ESTIMATE_PERCENT=>DBMS_STATS.AUTO_SAMPLE_SIZE, CASCADE=>TRUE);
   EXCEPTION
      WHEN OTHERS THEN
         WRITE_LOG ('GATHER_STATS_FOR_DB', HALO_DB_LOGGER.K_LL_ERROR, 'Unhandled exception: ' || SQLERRM || CHR(13) || CHR(10) || DBMS_UTILITY.FORMAT_ERROR_BACKTRACE);
   END GATHER_STATS_FOR_DB;

   PROCEDURE GATHER_STATS_FOR_SYSTEM IS
   BEGIN
      WRITE_LOG ('GATHER_STATS_FOR_SYSTEM', HALO_DB_LOGGER.K_LL_INFO, 'Gathering dictionary stats...');
      DBMS_STATS.gather_dictionary_stats;
      WRITE_LOG ('GATHER_STATS_FOR_SYSTEM', HALO_DB_LOGGER.K_LL_INFO, 'Gathering system stats...');
      DBMS_STATS.gather_system_stats;
   EXCEPTION
      WHEN OTHERS THEN
         WRITE_LOG ('GATHER_STATS_FOR_SYSTEM', HALO_DB_LOGGER.K_LL_ERROR, 'Unhandled exception: ' || SQLERRM || CHR(13) || CHR(10) || DBMS_UTILITY.FORMAT_ERROR_BACKTRACE);
   END GATHER_STATS_FOR_SYSTEM;

   PROCEDURE LIST_STALE_STATS IS
      ObjList dbms_stats.ObjectTab;
      v_str   VARCHAR2(32767 CHAR);
   BEGIN
      WRITE_LOG ('LIST_STALE_STATS', HALO_DB_LOGGER.K_LL_DEBUG, 'Listing stale objects in schema: ' || k_USER_NAME || '...');
      dbms_stats.gather_database_stats(objlist=>ObjList, options=>'LIST STALE');
      FOR i in ObjList.FIRST..ObjList.LAST
      LOOP
         IF ObjList(i).ownname = k_USER_NAME THEN
            v_str := ObjList(i).ownname || '.' || ObjList(i).ObjName || ' ' || ObjList(i).ObjType || ' ' || ObjList(i).partname;
            WRITE_LOG ('LIST_STALE_STATS', HALO_DB_LOGGER.K_LL_INFO, 'Stale object: ' || v_str);
         END IF;
      END LOOP;
   END LIST_STALE_STATS;

   PROCEDURE RECREATE_INDEX (p_IndexName IN VARCHAR2) IS
      v_ddl   CLOB;
   BEGIN
      WRITE_LOG ('RECREATE_INDEX', HALO_DB_LOGGER.K_LL_DEBUG, 'Recreating Index: ' || k_USER_NAME || '.' || p_IndexName || '...');

      v_ddl := dbms_metadata.get_ddl
            (
               object_type => 'INDEX',
               name => p_IndexName,
               schema => k_USER_NAME
            );
      WRITE_LOG ('RECREATE_INDEX', HALO_DB_LOGGER.K_LL_DEBUG, 'Rebuilding Index: ' || k_USER_NAME || '.' || p_IndexName || ', extracted DDL: ' || v_ddl);

      -- Strip supplementary ALTER INDEX statements
      v_ddl := TRIM(REGEXP_REPLACE(v_ddl, 'ALTER INDEX.*', ''));
      WRITE_LOG ('RECREATE_INDEX', HALO_DB_LOGGER.K_LL_DEBUG, 'Rebuilding Index: ' || k_USER_NAME || '.' || p_IndexName || ', extracted DDL cleaned: ' || v_ddl);

      -- Drop Index
      WRITE_LOG ('RECREATE_INDEX', HALO_DB_LOGGER.K_LL_DEBUG, 'Dropping Index: ' || k_USER_NAME || '.' || p_IndexName || ' in advance of recreation...' || v_ddl);
      EXECUTE IMMEDIATE ('DROP INDEX ' || k_USER_NAME || '.' || p_IndexName);

      -- Recreate Index
      WRITE_LOG ('RECREATE_INDEX', HALO_DB_LOGGER.K_LL_DEBUG, 'Recreating Index: ' || k_USER_NAME || '.' || p_IndexName || '...' || v_ddl);
      EXECUTE IMMEDIATE (v_ddl);

   EXCEPTION
      WHEN OTHERS THEN
         WRITE_LOG ('RECREATE_INDEX', HALO_DB_LOGGER.K_LL_ERROR, 'Unhandled exception: ' || SQLERRM || CHR(13) || CHR(10) || DBMS_UTILITY.FORMAT_ERROR_BACKTRACE);
         WRITE_LOG ('RECREATE_INDEX', HALO_DB_LOGGER.K_LL_ERROR, 'Could not recreate Index.  INDEX LOST!  Definition: ' || v_ddl);
         RAISE;
   END RECREATE_INDEX;

   PROCEDURE REBUILD_INDEX (p_IndexName IN VARCHAR2) IS
   BEGIN
      WRITE_LOG ('REBUILD_INDEX', HALO_DB_LOGGER.K_LL_DEBUG, 'Rebuilding Index: ' || k_USER_NAME || '.' || p_IndexName || '...');
      BEGIN
         EXECUTE IMMEDIATE ('ALTER INDEX ' || k_USER_NAME || '.' || p_IndexName || ' REBUILD ONLINE PARALLEL ' || k_PARALLEL_SERVERS_TARGET); 
      EXCEPTION
         WHEN OTHERS THEN
            WRITE_LOG ('REBUILD_INDEX', HALO_DB_LOGGER.K_LL_WARN, 'Error rebuilding Index: ' || k_USER_NAME || '.' || p_IndexName || ', Code: ' || TO_CHAR(SQLCODE) || ' Message: ' || SQLERRM);
            IF SQLCODE = -439 THEN
               -- Maybe ONLINE feature not implemented
               WRITE_LOG ('REBUILD_INDEX', HALO_DB_LOGGER.K_LL_DEBUG, 'Rebuilding Index: ' || k_USER_NAME || '.' || p_IndexName || ' with no ONLINE feature mitigation...');
               BEGIN
                  EXECUTE IMMEDIATE ('ALTER INDEX ' || k_USER_NAME || '.' || p_IndexName || ' REBUILD PARALLEL ' || k_PARALLEL_SERVERS_TARGET);
               EXCEPTION
                  WHEN OTHERS THEN
                     IF SQLCODE = -14415 THEN
                        -- ORA-14415: index in partially dropped state, submit DROP INDEX
                        WRITE_LOG ('REBUILD_INDEX', HALO_DB_LOGGER.K_LL_DEBUG, 'Rebuilding Index: ' || k_USER_NAME || '.' || p_IndexName || ' with drop/recreate mitigation for "ORA-14415: index in partially dropped state, submit DROP INDEX"...');
                        RECREATE_INDEX (p_IndexName => p_IndexName);
                     ELSE
                        WRITE_LOG ('REBUILD_INDEX', HALO_DB_LOGGER.K_LL_ERROR, 'Unhandled exception: ' || SQLERRM || CHR(13) || CHR(10) || DBMS_UTILITY.FORMAT_ERROR_BACKTRACE);
                        RAISE;
                     END IF;
               END;
            ELSIF SQLCODE = -14415 THEN
               -- ORA-14415: index in partially dropped state, submit DROP INDEX
               WRITE_LOG ('REBUILD_INDEX', HALO_DB_LOGGER.K_LL_DEBUG, 'Rebuilding Index: ' || k_USER_NAME || '.' || p_IndexName || ' with drop/recreate mitigation for "ORA-14415: index in partially dropped state, submit DROP INDEX"...');
               RECREATE_INDEX (p_IndexName => p_IndexName);
            ELSE
               WRITE_LOG ('REBUILD_INDEX', HALO_DB_LOGGER.K_LL_ERROR, 'Unhandled exception: ' || SQLERRM || CHR(13) || CHR(10) || DBMS_UTILITY.FORMAT_ERROR_BACKTRACE);
               RAISE;
            END IF;
      END;
   END REBUILD_INDEX;

   PROCEDURE REBUILD_UNUSABLE_INDEXES IS
   BEGIN
      WRITE_LOG ('REBUILD_UNUSABLE_INDEXES', HALO_DB_LOGGER.K_LL_INFO, 'Enumerating unusable Indexes in schema: ' || k_USER_NAME || ', and rebuilding...');

      FOR c_idx IN
      (
         SELECT /*+ NO_STATEMENT_QUEUING NO_CPU_COSTING NO_PARALLEL */ A.INDEX_NAME
         FROM   USER_INDEXES A
         WHERE  ((TRIM(A.STATUS) = 'UNUSABLE') OR (NVL(TRIM(A.DOMIDX_OPSTATUS), 'OK') IN ('FAILED', 'UNUSABLE')))
         AND    A.INDEX_NAME NOT LIKE '%$%' ESCAPE '\'
         AND    A.TABLE_NAME NOT LIKE '%$%' ESCAPE '\'
      )
      LOOP
         REBUILD_INDEX (c_idx.INDEX_NAME);
      END LOOP;

      WRITE_LOG ('REBUILD_UNUSABLE_INDEXES', HALO_DB_LOGGER.K_LL_INFO, 'Finished rebuilding unusable Indexes in schema: ' || k_USER_NAME);
   END REBUILD_UNUSABLE_INDEXES;

   PROCEDURE REBUILD_UNUSABLE_TBL_INDEXES (p_TableName IN VARCHAR2) IS
      v_count NUMBER;
   BEGIN
      WRITE_LOG ('REBUILD_UNUSABLE_TBL_INDEXES', HALO_DB_LOGGER.K_LL_INFO, 'Enumerating unusable Indexes for table: ' || p_TableName || ', and rebuilding...');

      v_count := 0;
      FOR c_idx IN
      (
         SELECT /*+ NO_STATEMENT_QUEUING NO_CPU_COSTING NO_PARALLEL */ INDEX_NAME
         FROM   USER_INDEXES A
         WHERE  UPPER(A.TABLE_NAME) = UPPER(p_TableName)
         AND    ((TRIM(A.STATUS) = 'UNUSABLE') OR (NVL(TRIM(A.DOMIDX_OPSTATUS), 'OK') IN ('FAILED', 'UNUSABLE')))
         AND    A.INDEX_NAME NOT LIKE '%$%' ESCAPE '\'
         AND    A.TABLE_NAME NOT LIKE '%$%' ESCAPE '\'
      )
      LOOP
         REBUILD_INDEX (c_idx.INDEX_NAME);
         v_count := v_count + 1;
      END LOOP;

      WRITE_LOG ('REBUILD_UNUSABLE_TBL_INDEXES', HALO_DB_LOGGER.K_LL_INFO, 'Finished rebuilding ' || v_count || ' unusable Indexes for table: ' || p_TableName);
   END REBUILD_UNUSABLE_TBL_INDEXES;

   PROCEDURE REBUILD_UNUSABLE_TBLS_INDEXES (p_Pattern IN VARCHAR2) IS
      v_count NUMBER;
   BEGIN
      WRITE_LOG ('REBUILD_UNUSABLE_TBLS_INDEXES', HALO_DB_LOGGER.K_LL_INFO, 'Enumerating unusable Indexes for table pattern: ' || p_Pattern || ', and rebuilding...');

      v_count := 0;
      FOR c_idx IN
      (
         SELECT /*+ NO_STATEMENT_QUEUING NO_CPU_COSTING NO_PARALLEL */ INDEX_NAME
         FROM   USER_INDEXES A
         WHERE  UPPER(A.TABLE_NAME) LIKE UPPER(p_Pattern) ESCAPE '\'
         AND    ((TRIM(A.STATUS) = 'UNUSABLE') OR (NVL(TRIM(A.DOMIDX_OPSTATUS), 'OK') IN ('FAILED', 'UNUSABLE')))
         AND    A.INDEX_NAME NOT LIKE '%$%' ESCAPE '\'
         AND    A.TABLE_NAME NOT LIKE '%$%' ESCAPE '\'
      )
      LOOP
         REBUILD_INDEX (c_idx.INDEX_NAME);
         v_count := v_count + 1;
      END LOOP;

      WRITE_LOG ('REBUILD_UNUSABLE_TBLS_INDEXES', HALO_DB_LOGGER.K_LL_INFO, 'Finished rebuilding ' || v_count || ' unusable Indexes for table pattern: ' || p_Pattern);
   END REBUILD_UNUSABLE_TBLS_INDEXES;

   -- This commits implicitly
   PROCEDURE REFRESH_DOMAIN_INDEX (p_IndexName IN VARCHAR2) IS
   BEGIN
      WRITE_LOG ('REFRESH_DOMAIN_INDEX', HALO_DB_LOGGER.K_LL_DEBUG, 'Refresh/Sync domain Index: ' || p_IndexName || '...');
      -- Requires grant:  GRANT EXECUTE ON CTXSYS.CTX_DDL TO HALODB;
      CTX_DDL.SYNC_INDEX(p_IndexName);   -- Works but requires grant!
      --EXEC_NO_ERR (k_MODULE_NAME, k_PACKAGE_NAME, 'REFRESH_DOMAIN_INDEX', 'BEGIN CTX_DDL.SYNC_INDEX(''' || p_IndexName || '''); END;;');   -- Does not work
      --EXECUTE IMMEDIATE ('BEGIN CTX_DDL.SYNC_INDEX(''' || p_IndexName || '''); END;');   -- Does not work
      WRITE_LOG ('REFRESH_DOMAIN_INDEX', HALO_DB_LOGGER.K_LL_INFO, 'Finished refreshing domain Index: ' || p_IndexName);
   EXCEPTION
      WHEN OTHERS THEN
         WRITE_LOG ('REFRESH_DOMAIN_INDEX', HALO_DB_LOGGER.K_LL_ERROR, 'Error refreshing domain Index "' || p_IndexName || '" error suppressed: ' || SQLERRM || CHR(13) || CHR(10) || DBMS_UTILITY.FORMAT_ERROR_BACKTRACE);
   END REFRESH_DOMAIN_INDEX;

   PROCEDURE REFRESH_TBL_DOMAIN_INDEXES (p_TableName IN VARCHAR2) IS
      v_count NUMBER;
   BEGIN
      WRITE_LOG ('REFRESH_TBL_DOMAIN_INDEXES', HALO_DB_LOGGER.K_LL_INFO, 'Enumerating domain Indexes to refresh for table: ' || p_TableName || '...');

      v_count := 0;
      FOR c_idx IN
      (
         SELECT /*+ NO_STATEMENT_QUEUING NO_CPU_COSTING NO_PARALLEL */ INDEX_NAME
         FROM   USER_INDEXES A
         WHERE  UPPER(A.TABLE_NAME) = UPPER(p_TableName)
         AND    A.INDEX_TYPE = 'DOMAIN'
         AND    A.INDEX_NAME NOT LIKE '%$%' ESCAPE '\'
         AND    A.TABLE_NAME NOT LIKE '%$%' ESCAPE '\'
      )
      LOOP
         REFRESH_DOMAIN_INDEX (p_IndexName => c_idx.INDEX_NAME);
         v_count := v_count + 1;
      END LOOP;

      WRITE_LOG ('REFRESH_TBL_DOMAIN_INDEXES', HALO_DB_LOGGER.K_LL_INFO, 'Finished refreshing ' || v_count || ' domain Indexes for table: ' || p_TableName);
   END REFRESH_TBL_DOMAIN_INDEXES;

   PROCEDURE REFRESH_TBLS_DOMAIN_INDEXES (p_Pattern IN VARCHAR2) IS
      v_count NUMBER;
   BEGIN
      WRITE_LOG ('REFRESH_TBLS_DOMAIN_INDEXES', HALO_DB_LOGGER.K_LL_INFO, 'Enumerating domain Indexes to refresh for table pattern: ' || p_Pattern || '...');

      v_count := 0;
      FOR c_idx IN
      (
         SELECT /*+ NO_STATEMENT_QUEUING NO_CPU_COSTING NO_PARALLEL */ INDEX_NAME
         FROM   USER_INDEXES A
         WHERE  UPPER(A.TABLE_NAME) LIKE UPPER(p_Pattern) ESCAPE '\'
         AND    A.INDEX_TYPE = 'DOMAIN'
         AND    A.INDEX_NAME NOT LIKE '%$%' ESCAPE '\'
         AND    A.TABLE_NAME NOT LIKE '%$%' ESCAPE '\'
      )
      LOOP
         REFRESH_DOMAIN_INDEX (p_IndexName => c_idx.INDEX_NAME);
         v_count := v_count + 1;
      END LOOP;

      WRITE_LOG ('REFRESH_TBLS_DOMAIN_INDEXES', HALO_DB_LOGGER.K_LL_INFO, 'Finished refreshing ' || v_count || ' domain Indexes for table pattern: ' || p_Pattern);
   END REFRESH_TBLS_DOMAIN_INDEXES;

   PROCEDURE REFRESH_MV (p_Name IN VARCHAR2) IS
   BEGIN
      DBMS_MVIEW.REFRESH (p_Name);
   END REFRESH_MV;

   PROCEDURE REFRESH_MVS (p_Pattern IN VARCHAR2, p_Raise_Errors IN BOOLEAN) IS
   BEGIN
      FOR c_mvs IN
      (
         SELECT MVIEW_NAME
         FROM   USER_MVIEWS
         WHERE  OWNER = k_USER_NAME
         AND    MVIEW_NAME LIKE p_Pattern ESCAPE '\'
      )
      LOOP
         REFRESH_MV (c_mvs.MVIEW_NAME);
      END LOOP;
   EXCEPTION
      WHEN OTHERS THEN
         -- Log Error
         LOG_ERROR ('REFRESH_MVS', 'Unhandled exception: ' || SQLERRM || CHR (13) || CHR (10) || DBMS_UTILITY.FORMAT_ERROR_BACKTRACE());
         IF p_Raise_Errors THEN
            RAISE;
         END IF;
   END REFRESH_MVS;

   PROCEDURE REFRESH_MVS (p_Pattern IN VARCHAR2) IS
   BEGIN
      REFRESH_MVS (p_Pattern => p_Pattern, p_Raise_Errors => FALSE); 
   END REFRESH_MVS;

   -- This commits implicitly
   PROCEDURE OPTIMIZE_DOMAIN_INDEX (p_IndexName IN VARCHAR2) IS

   BEGIN
      WRITE_LOG ('OPTIMIZE_DOMAIN_INDEX', HALO_DB_LOGGER.K_LL_DEBUG, 'Optimize/Sync domain Index: ' || p_IndexName || '...');
      -- Requires grant:  GRANT EXECUTE ON CTXSYS.CTX_DDL TO HALODB;
      CTX_DDL.OPTIMIZE_INDEX(p_IndexName,'FULL');   -- Works but requires grant!
      --EXEC_NO_ERR (k_MODULE_NAME, k_PACKAGE_NAME, 'OPTIMIZE_DOMAIN_INDEX', 'BEGIN CTX_DDL.OPTIMIZE_INDEX(''' || p_IndexName || ''', ''FULL''); END;;');   -- Does not work
      --EXECUTE IMMEDIATE ('BEGIN CTX_DDL.OPTIMIZE_INDEX(''' || p_IndexName || ''', ''FULL''); END;');   -- Does not work
      WRITE_LOG ('OPTIMIZE_DOMAIN_INDEX', HALO_DB_LOGGER.K_LL_INFO, 'Finished Optimizing domain Index: ' || p_IndexName);
   EXCEPTION
      WHEN OTHERS THEN
         WRITE_LOG ('OPTIMIZE_DOMAIN_INDEX', HALO_DB_LOGGER.K_LL_ERROR, 'Error Optimizing domain Index "' || p_IndexName || '" error suppressed: ' || SQLERRM || CHR(13) || CHR(10) || DBMS_UTILITY.FORMAT_ERROR_BACKTRACE);
   END OPTIMIZE_DOMAIN_INDEX;

   PROCEDURE OPTIMIZE_TBL_DOMAIN_INDEXES (p_TableName IN VARCHAR2) IS
      v_count NUMBER;
   BEGIN
      WRITE_LOG ('OPTIMIZE_TBL_DOMAIN_INDEXES', HALO_DB_LOGGER.K_LL_INFO, 'Enumerating domain Indexes to Optimize for table: ' || p_TableName || '...');

      v_count := 0;
      FOR c_idx IN
      (
         SELECT /*+ NO_STATEMENT_QUEUING NO_CPU_COSTING NO_PARALLEL */ INDEX_NAME
         FROM   USER_INDEXES A
         WHERE  UPPER(A.TABLE_NAME) = UPPER(p_TableName)
         AND    A.INDEX_TYPE = 'DOMAIN'
         AND    A.INDEX_NAME NOT LIKE '%$%' ESCAPE '\'
         AND    A.TABLE_NAME NOT LIKE '%$%' ESCAPE '\'
      )
      LOOP
         OPTIMIZE_DOMAIN_INDEX (p_IndexName => c_idx.INDEX_NAME);
         v_count := v_count + 1;
      END LOOP;

      WRITE_LOG ('OPTIMIZE_TBL_DOMAIN_INDEXES', HALO_DB_LOGGER.K_LL_INFO, 'Finished Optimizing ' || v_count || ' domain Indexes for table: ' || p_TableName);
   END OPTIMIZE_TBL_DOMAIN_INDEXES;

   PROCEDURE OPTIMIZE_TBLS_DOMAIN_INDEXES (p_Pattern IN VARCHAR2) IS
      v_count NUMBER;
   BEGIN
      WRITE_LOG ('OPTIMIZE_TBLS_DOMAIN_INDEXES', HALO_DB_LOGGER.K_LL_INFO, 'Enumerating domain Indexes to Optimize for table pattern: ' || p_Pattern || '...');

      v_count := 0;
      FOR c_idx IN
      (
         SELECT /*+ NO_STATEMENT_QUEUING NO_CPU_COSTING NO_PARALLEL */ INDEX_NAME
         FROM   USER_INDEXES A
         WHERE  UPPER(A.TABLE_NAME) LIKE UPPER(p_Pattern) ESCAPE '\'
         AND    A.INDEX_TYPE = 'DOMAIN'
         AND    A.INDEX_NAME NOT LIKE '%$%' ESCAPE '\'
         AND    A.TABLE_NAME NOT LIKE '%$%' ESCAPE '\'
      )
      LOOP
         OPTIMIZE_DOMAIN_INDEX (p_IndexName => c_idx.INDEX_NAME);
         v_count := v_count + 1;
      END LOOP;

      WRITE_LOG ('OPTIMIZE_TBLS_DOMAIN_INDEXES', HALO_DB_LOGGER.K_LL_INFO, 'Finished Optimizing ' || v_count || ' domain Indexes for table pattern: ' || p_Pattern);
   END OPTIMIZE_TBLS_DOMAIN_INDEXES;

   PROCEDURE REBUILD_TBL_INDEXES (p_TableName IN VARCHAR2) IS
      v_count NUMBER;
   BEGIN
      WRITE_LOG ('REBUILD_TBL_INDEXES', HALO_DB_LOGGER.K_LL_INFO, 'Enumerating all Indexes for table: ' || p_TableName || ', and rebuilding...');

      v_count := 0;
      FOR c_idx IN
      (
         SELECT /*+ NO_STATEMENT_QUEUING NO_CPU_COSTING NO_PARALLEL */ A.INDEX_NAME
         FROM   USER_INDEXES A
         WHERE  UPPER(A.TABLE_NAME) = UPPER(p_TableName)
         AND    A.INDEX_NAME NOT LIKE '%$%' ESCAPE '\'
      )
      LOOP
         WRITE_LOG ('REBUILD_TBL_INDEXES', HALO_DB_LOGGER.K_LL_DEBUG, 'Rebuilding Index: ' || k_USER_NAME || '.' || c_idx.INDEX_NAME);
         REBUILD_INDEX (c_idx.INDEX_NAME);
         v_count := v_count + 1;
      END LOOP;

      WRITE_LOG ('REBUILD_TBL_INDEXES', HALO_DB_LOGGER.K_LL_INFO, 'Finished rebuilding ' || v_count || ' unusable Indexes for table: ' || p_TableName);
   END REBUILD_TBL_INDEXES;

   PROCEDURE REBUILD_ALL_INDEXES IS
   BEGIN
      WRITE_LOG ('REBUILD_ALL_INDEXES', HALO_DB_LOGGER.K_LL_INFO, 'Enumerating unusable Indexes in schema: ' || k_USER_NAME || ', and rebuilding...');

      FOR c_tbl IN
      (
         SELECT /*+ NO_STATEMENT_QUEUING NO_CPU_COSTING NO_PARALLEL */ DISTINCT A.TABLE_NAME
         FROM   USER_INDEXES A
         WHERE  A.INDEX_NAME NOT LIKE '%$%' ESCAPE '\'
         AND    A.TABLE_NAME NOT LIKE '%$%' ESCAPE '\'
      )
      LOOP
         REBUILD_TBL_INDEXES (c_tbl.TABLE_NAME);
      END LOOP;

      WRITE_LOG ('REBUILD_ALL_INDEXES', HALO_DB_LOGGER.K_LL_INFO, 'Finished rebuilding unusable Indexes in schema: ' || k_USER_NAME);
   END REBUILD_ALL_INDEXES;

   PROCEDURE MARK_ALL_INDEXES_UNUSABLE IS
   BEGIN
      WRITE_LOG ('MARK_ALL_INDEXES_UNUSABLE', HALO_DB_LOGGER.K_LL_INFO, 'Enumerating usable Indexes in schema: ' || k_USER_NAME || ', and marking as UNUSABLE...');

      FOR c_tbl IN
      (
         SELECT /*+ NO_STATEMENT_QUEUING NO_CPU_COSTING NO_PARALLEL */ DISTINCT A.TABLE_NAME
         FROM   USER_INDEXES A
         WHERE  TRIM(A.STATUS) <> 'UNUSABLE'
         AND    A.INDEX_NAME NOT LIKE '%$%' ESCAPE '\'
         AND    A.TABLE_NAME NOT LIKE '%$%' ESCAPE '\'
      )
      LOOP
         MARK_TBL_INDEXES_UNUSABLE (c_tbl.TABLE_NAME);
      END LOOP;

      WRITE_LOG ('MARK_ALL_INDEXES_UNUSABLE', HALO_DB_LOGGER.K_LL_INFO, 'Finished marking all Indexes as UNUSABLE in schema: ' || k_USER_NAME);
   END MARK_ALL_INDEXES_UNUSABLE;

   PROCEDURE MARK_TBL_INDEXES_UNUSABLE (p_TableName IN VARCHAR2) IS
      v_count NUMBER;
   BEGIN
      WRITE_LOG ('MARK_TBL_INDEXES_UNUSABLE', HALO_DB_LOGGER.K_LL_INFO, 'Enumerating usable Indexes in schema: ' || k_USER_NAME || ', and marking as UNUSABLE...');

      v_count := 0;
      FOR c_idx IN
      (
         SELECT /*+ NO_STATEMENT_QUEUING NO_CPU_COSTING NO_PARALLEL */ INDEX_NAME
         FROM   USER_INDEXES A
         WHERE  TRIM(A.STATUS) <> 'UNUSABLE'
         AND    UPPER(A.TABLE_NAME) = UPPER(p_TableName)
         AND    A.INDEX_NAME NOT LIKE '%$%' ESCAPE '\'
         AND    A.TABLE_NAME NOT LIKE '%$%' ESCAPE '\'
      )
      LOOP
         WRITE_LOG ('MARK_TBL_INDEXES_UNUSABLE', HALO_DB_LOGGER.K_LL_DEBUG, 'Marking Index UNUSABLE: ' || k_USER_NAME || '.' || c_idx.INDEX_NAME);
         EXEC_NO_ERR (k_MODULE_NAME, k_PACKAGE_NAME, 'MARK_TBL_INDEXES_UNUSABLE', 'ALTER INDEX ' || k_USER_NAME || '.' || c_idx.INDEX_NAME || ' UNUSABLE');
         v_count := v_count + 1;
      END LOOP;

      WRITE_LOG ('MARK_TBL_INDEXES_UNUSABLE', HALO_DB_LOGGER.K_LL_INFO, 'Finished marking ' || v_count || ' Indexes as UNUSABLE in schema: ' || k_USER_NAME);
   END MARK_TBL_INDEXES_UNUSABLE;

   PROCEDURE FIX_MULTIBYTE_CORRUPTION (p_Table_Pattern IN VARCHAR2, p_Column_Pattern IN VARCHAR2) IS
      v_Table_Pattern    VARCHAR2(2000 CHAR) := UPPER(TRIM(p_Table_Pattern));
      v_Column_Pattern   VARCHAR2(2000 CHAR) := UPPER(TRIM(p_Column_Pattern));
   BEGIN
      FOR c_col IN
      (
         SELECT /*+ NOPARALLEL */ C.TABLE_NAME, C.COLUMN_NAME
         FROM   USER_TAB_COLS C
         WHERE  C.TABLE_NAME LIKE v_Table_Pattern ESCAPE '\'
         AND    C.TABLE_NAME NOT IN ('TOAD_PLAN_TABLE')
         AND    C.TABLE_NAME NOT LIKE '%$%' ESCAPE '\'
         AND    C.COLUMN_NAME LIKE v_Column_Pattern ESCAPE '\'
         AND    C.IDENTITY_COLUMN = 'NO'
         AND    C.VIRTUAL_COLUMN = 'NO'
         AND    C.DATA_TYPE LIKE '%CHAR%' ESCAPE '\'
         ORDER BY 1, 2
      )
      LOOP
         EXEC_NO_ERR_COMMIT (k_MODULE_NAME, k_PACKAGE_NAME, 'FIX_MULTIBYTE_CORRUPTION', 'UPDATE ' || c_col.TABLE_NAME || ' TGT SET TGT.' || c_col.COLUMN_NAME || ' = CONVERT(TGT.' || c_col.COLUMN_NAME || ', ''' || k_DB_NLS_CHARACTERSET || ''', ''' || k_DB_NLS_CHARACTERSET || ''');');
      END LOOP;
   END FIX_MULTIBYTE_CORRUPTION;

   PROCEDURE ENABLE_PARALLEL IS
   BEGIN
      -- Enable parallel
      WRITE_LOG ('ENABLE_PARALLEL', HALO_DB_LOGGER.K_LL_DEBUG, '*** PARALLEL ENABLED ***');
      EXEC_NO_ERR (k_MODULE_NAME, k_PACKAGE_NAME, 'ENABLE_PARALLEL', 'ALTER SESSION ENABLE PARALLEL QUERY');
      EXEC_NO_ERR (k_MODULE_NAME, k_PACKAGE_NAME, 'ENABLE_PARALLEL', 'ALTER SESSION ENABLE PARALLEL DML');
      EXEC_NO_ERR (k_MODULE_NAME, k_PACKAGE_NAME, 'ENABLE_PARALLEL', 'ALTER SESSION ENABLE PARALLEL DDL');

   EXCEPTION
      WHEN OTHERS THEN
         WRITE_LOG ('ENABLE_PARALLEL', HALO_DB_LOGGER.K_LL_ERROR, 'Unhandled exception: ' || SQLERRM || CHR(13) || CHR(10) || DBMS_UTILITY.FORMAT_ERROR_BACKTRACE);
         RAISE;
   END ENABLE_PARALLEL;

   PROCEDURE FORCE_PARALLEL IS
   BEGIN
      -- Now force it
      WRITE_LOG ('FORCE_PARALLEL', HALO_DB_LOGGER.K_LL_DEBUG, '*** PARALLEL FORCED ***');
      EXEC_NO_ERR (k_MODULE_NAME, k_PACKAGE_NAME, 'FORCE_PARALLEL', 'ALTER SESSION FORCE PARALLEL QUERY'); --v1.9
      EXEC_NO_ERR (k_MODULE_NAME, k_PACKAGE_NAME, 'FORCE_PARALLEL', 'ALTER SESSION FORCE PARALLEL DML');   --v1.9
      EXEC_NO_ERR (k_MODULE_NAME, k_PACKAGE_NAME, 'FORCE_PARALLEL', 'ALTER SESSION FORCE PARALLEL DDL');   --v1.9
      EXEC_NO_ERR (k_MODULE_NAME, k_PACKAGE_NAME, 'FORCE_PARALLEL', 'ALTER SESSION SET PARALLEL_DEGREE_POLICY=' || k_PARALLEL_DEGREE_POLICY);

      -- DL: Experiment - Set limit to 24
      EXEC_NO_ERR (k_MODULE_NAME, k_PACKAGE_NAME, 'FORCE_PARALLEL', 'ALTER SYSTEM SET PARALLEL_DEGREE_LIMIT = ' || k_PARALLEL_DEGREE_LIMIT);
      EXEC_NO_ERR (k_MODULE_NAME, k_PACKAGE_NAME, 'FORCE_PARALLEL', 'ALTER SYSTEM SET PARALLEL_MAX_SERVERS = ' || to_char(k_PARALLEL_MAX_SERVERS));
      EXEC_NO_ERR (k_MODULE_NAME, k_PACKAGE_NAME, 'FORCE_PARALLEL', 'ALTER SYSTEM SET PARALLEL_SERVERS_TARGET = ' || to_char(k_PARALLEL_SERVERS_TARGET));

   EXCEPTION
      WHEN OTHERS THEN
         WRITE_LOG ('FORCE_PARALLEL', HALO_DB_LOGGER.K_LL_ERROR, 'Unhandled exception: ' || SQLERRM || CHR(13) || CHR(10) || DBMS_UTILITY.FORMAT_ERROR_BACKTRACE);
         RAISE;
   END FORCE_PARALLEL;

   PROCEDURE DISABLE_PARALLEL IS
   BEGIN
      WRITE_LOG ('DISABLE_PARALLEL', HALO_DB_LOGGER.K_LL_DEBUG, '*** PARALLEL DISABLED ***');
      -- DL: Don't put COMMITs in here, in case it is called by the parser
      EXEC_NO_ERR (k_MODULE_NAME, k_PACKAGE_NAME, 'DISABLE_PARALLEL', 'ALTER SESSION DISABLE PARALLEL QUERY');
      EXEC_NO_ERR (k_MODULE_NAME, k_PACKAGE_NAME, 'DISABLE_PARALLEL', 'ALTER SESSION DISABLE PARALLEL DML');
      EXEC_NO_ERR (k_MODULE_NAME, k_PACKAGE_NAME, 'DISABLE_PARALLEL', 'ALTER SESSION DISABLE PARALLEL DDL');
   EXCEPTION
      WHEN OTHERS THEN
         WRITE_LOG ('DISABLE_PARALLEL', HALO_DB_LOGGER.K_LL_ERROR, 'Unhandled exception: ' || SQLERRM || CHR(13) || CHR(10) || DBMS_UTILITY.FORMAT_ERROR_BACKTRACE);
         RAISE;
   END DISABLE_PARALLEL;

   PROCEDURE DISABLE_TRACE IS
   BEGIN
      EXEC_NO_ERR_AS_SYSTEM (k_MODULE_NAME, k_PACKAGE_NAME, 'DISABLE_TRACE', 'ALTER SYSTEM SET TRACE_ENABLED=FALSE');
   EXCEPTION
      WHEN OTHERS THEN
         WRITE_LOG ('DISABLE_TRACE', HALO_DB_LOGGER.K_LL_ERROR, 'Unhandled exception: ' || SQLERRM || CHR(13) || CHR(10) || DBMS_UTILITY.FORMAT_ERROR_BACKTRACE);
         RAISE;
   END DISABLE_TRACE;
   
   PROCEDURE ENABLE_TRACE IS
   BEGIN
      EXEC_NO_ERR_AS_SYSTEM (k_MODULE_NAME, k_PACKAGE_NAME, 'DISABLE_TRACE', 'ALTER SYSTEM SET TRACE_ENABLED=TRUE');
   EXCEPTION
      WHEN OTHERS THEN
         WRITE_LOG ('ENABLE_TRACE', HALO_DB_LOGGER.K_LL_ERROR, 'Unhandled exception: ' || SQLERRM || CHR(13) || CHR(10) || DBMS_UTILITY.FORMAT_ERROR_BACKTRACE);
         RAISE;
   END ENABLE_TRACE;   

   PROCEDURE DEBUG_SESSION_PARALLEL (p_Action IN VARCHAR2) IS

      v_cnt_pdml_enabled          NUMBER;
      v_cnt_pdml_status           NUMBER;
      v_cnt_pq_status             NUMBER;
      v_cnt_all                   NUMBER;
      v_result_str                VARCHAR2 (2000 CHAR);

      v_parallel_degree_policy    VARCHAR2 (32 CHAR);
      v_parallel_degree_limit     VARCHAR2 (32 CHAR);
      v_parallel_max_servers      VARCHAR2 (32 CHAR);
      v_parallel_servers_target   VARCHAR2 (32 CHAR);

   BEGIN
      -- Get parameters from GV$SESSION:  PDML_ENABLED, PDML_STATUS, PQ_STATUS
      BEGIN
         EXECUTE IMMEDIATE
         (
            'SELECT COALESCE(SUM(CASE WHEN S.PDML_ENABLED = ''YES'' THEN 1 ELSE 0 END), 0) CNT_PDML_ENABLED, ' ||
            '       COALESCE(SUM(CASE S.PDML_STATUS WHEN ''ENABLED'' THEN 1 WHEN ''FORCED'' THEN 1 ELSE 0 END), 0) CNT_PDML_STATUS, ' ||
            '       COALESCE(SUM(CASE S.PQ_STATUS WHEN ''ENABLED'' THEN 1 WHEN ''FORCED'' THEN 1 ELSE 0 END), 0) CNT_PQ_STATUS, ' ||
            '       COUNT(1) CNT_ALL ' ||
            'FROM   GV$SESSION S ' ||
            --'FROM   SYS.GV_$SESSION S ' ||
            'WHERE  SCHEMANAME = ''' || k_USER_NAME || ''' ' ||
            'AND    STATUS = ''ACTIVE'' ' ||
            'AND    ACTION = ''' || p_Action || ''' '
         )
         INTO v_cnt_pdml_enabled, v_cnt_pdml_status, v_cnt_pq_status, v_cnt_all;
         v_result_str := 'Session parallel status:  PDML Enabled=' || to_char(v_cnt_pdml_enabled) || ', PDML Status=' || to_char(v_cnt_pdml_status) || ', PQ Status=' || to_char(v_cnt_pq_status) || ' of ' || to_char(v_cnt_all);
         --DBMS_OUTPUT.PUT_LINE (v_result_str);
         WRITE_LOG ('DEBUG_SESSION_PARALLEL', HALO_DB_LOGGER.K_LL_DEBUG, v_result_str);
      EXCEPTION
         WHEN OTHERS THEN
            IF SQLCODE = -1031 THEN
               WRITE_LOG ('DEBUG_SESSION_PARALLEL', HALO_DB_LOGGER.K_LL_WARN, 'Unable to determine session parallel status, Insufficient privileges for GV$SESSION.');
            ELSE
               WRITE_LOG ('DEBUG_SESSION_PARALLEL', HALO_DB_LOGGER.K_LL_WARN, 'Unable to determine session parallel status, exception: ' || SQLERRM || CHR(13) || CHR(10) || DBMS_UTILITY.FORMAT_ERROR_BACKTRACE);
            END IF;
      END;

      -- Get parameters from GV$PARAMETER:  PARALLEL_DEGREE_POLICY
      BEGIN
         EXECUTE IMMEDIATE ('SELECT VALUE FROM GV$PARAMETER WHERE UPPER(NAME) = ''PARALLEL_DEGREE_POLICY''') INTO v_parallel_degree_policy;
         --EXECUTE IMMEDIATE ('SELECT VALUE FROM SYS.GV_$PARAMETER WHERE UPPER(NAME) = ''PARALLEL_DEGREE_POLICY''') INTO v_parallel_degree_policy;
         --DBMS_OUTPUT.PUT_LINE ('PARALLEL_DEGREE_POLICY=' || v_parallel_degree_policy);
         WRITE_LOG ('DEBUG_SESSION_PARALLEL', HALO_DB_LOGGER.K_LL_DEBUG, 'PARALLEL_DEGREE_POLICY=' || v_parallel_degree_policy);
      EXCEPTION
         WHEN OTHERS THEN
            IF SQLCODE = -1031 THEN
               WRITE_LOG ('DEBUG_SESSION_PARALLEL', HALO_DB_LOGGER.K_LL_WARN, 'Unable to determine session PARALLEL_DEGREE_POLICY, Insufficient privileges for GV$SESSION.');
            ELSE
               WRITE_LOG ('DEBUG_SESSION_PARALLEL', HALO_DB_LOGGER.K_LL_WARN, 'Unable to determine session PARALLEL_DEGREE_POLICY, exception: ' || SQLERRM || CHR(13) || CHR(10) || DBMS_UTILITY.FORMAT_ERROR_BACKTRACE);
            END IF;
      END;

      -- Get parameters from GV$PARAMETER:  PARALLEL_DEGREE_LIMIT
      BEGIN
         EXECUTE IMMEDIATE ('SELECT VALUE FROM GV$PARAMETER WHERE UPPER(NAME) = ''PARALLEL_DEGREE_LIMIT''') INTO v_parallel_degree_limit;
         --EXECUTE IMMEDIATE ('SELECT VALUE FROM SYS.GV_$PARAMETER WHERE UPPER(NAME) = ''PARALLEL_DEGREE_LIMIT''') INTO v_parallel_degree_limit;
         --DBMS_OUTPUT.PUT_LINE ('PARALLEL_DEGREE_LIMIT=' || v_parallel_degree_limit);
         WRITE_LOG ('DEBUG_SESSION_PARALLEL', HALO_DB_LOGGER.K_LL_DEBUG, 'PARALLEL_DEGREE_LIMIT=' || v_parallel_degree_limit);
      EXCEPTION
         WHEN OTHERS THEN
            IF SQLCODE = -1031 THEN
               WRITE_LOG ('DEBUG_SESSION_PARALLEL', HALO_DB_LOGGER.K_LL_WARN, 'Unable to determine session PARALLEL_DEGREE_LIMIT, Insufficient privileges for GV$SESSION.');
            ELSE
               WRITE_LOG ('DEBUG_SESSION_PARALLEL', HALO_DB_LOGGER.K_LL_WARN, 'Unable to determine session PARALLEL_DEGREE_LIMIT, exception: ' || SQLERRM || CHR(13) || CHR(10) || DBMS_UTILITY.FORMAT_ERROR_BACKTRACE);
            END IF;
      END;

      -- Get parameters from GV$PARAMETER:  PARALLEL_MAX_SERVERS
      BEGIN
         EXECUTE IMMEDIATE ('SELECT VALUE FROM GV$PARAMETER WHERE UPPER(NAME) = ''PARALLEL_MAX_SERVERS''') INTO v_parallel_max_servers;
         --EXECUTE IMMEDIATE ('SELECT VALUE FROM SYS.GV_$PARAMETER WHERE UPPER(NAME) = ''PARALLEL_MAX_SERVERS''') INTO v_parallel_max_servers;
         --DBMS_OUTPUT.PUT_LINE ('PARALLEL_MAX_SERVERS=' || v_parallel_max_servers);
         WRITE_LOG ('DEBUG_SESSION_PARALLEL', HALO_DB_LOGGER.K_LL_DEBUG, 'PARALLEL_MAX_SERVERS=' || v_parallel_max_servers);
      EXCEPTION
         WHEN OTHERS THEN
            IF SQLCODE = -1031 THEN
               WRITE_LOG ('DEBUG_SESSION_PARALLEL', HALO_DB_LOGGER.K_LL_WARN, 'Unable to determine session PARALLEL_MAX_SERVERS, Insufficient privileges for GV$SESSION.');
            ELSE
               WRITE_LOG ('DEBUG_SESSION_PARALLEL', HALO_DB_LOGGER.K_LL_WARN, 'Unable to determine session PARALLEL_MAX_SERVERS, exception: ' || SQLERRM || CHR(13) || CHR(10) || DBMS_UTILITY.FORMAT_ERROR_BACKTRACE);
            END IF;
      END;

      -- Get parameters from GV$PARAMETER:  PARALLEL_SERVERS_TARGET
      BEGIN
         EXECUTE IMMEDIATE ('SELECT VALUE FROM GV$PARAMETER WHERE UPPER(NAME) = ''PARALLEL_SERVERS_TARGET''') INTO v_parallel_servers_target;
         --EXECUTE IMMEDIATE ('SELECT VALUE FROM SYS.GV_$PARAMETER WHERE UPPER(NAME) = ''PARALLEL_SERVERS_TARGET''') INTO v_parallel_servers_target;
         --DBMS_OUTPUT.PUT_LINE ('PARALLEL_SERVERS_TARGET=' || v_parallel_servers_target);
         WRITE_LOG ('DEBUG_SESSION_PARALLEL', HALO_DB_LOGGER.K_LL_DEBUG, 'PARALLEL_SERVERS_TARGET=' || v_parallel_servers_target);
      EXCEPTION
         WHEN OTHERS THEN
            IF SQLCODE = -1031 THEN
               WRITE_LOG ('DEBUG_SESSION_PARALLEL', HALO_DB_LOGGER.K_LL_WARN, 'Unable to determine session PARALLEL_SERVERS_TARGET, Insufficient privileges for GV$SESSION.');
            ELSE
               WRITE_LOG ('DEBUG_SESSION_PARALLEL', HALO_DB_LOGGER.K_LL_WARN, 'Unable to determine session PARALLEL_SERVERS_TARGET, exception: ' || SQLERRM || CHR(13) || CHR(10) || DBMS_UTILITY.FORMAT_ERROR_BACKTRACE);
            END IF;
      END;

      -- Turn on trace on indexes for Alex v2.0
      HALO_DB_UTIL.EXEC_NO_ERR (k_MODULE_NAME, k_PACKAGE_NAME, 'DEBUG_SESSION_PARALLEL', 'ALTER SESSION SET EVENTS ''10053 TRACE NAME CONTEXT FOREVER, LEVEL 1''');

   EXCEPTION
      WHEN OTHERS THEN
         WRITE_LOG ('DEBUG_SESSION_PARALLEL', HALO_DB_LOGGER.K_LL_ERROR, 'Unhandled exception: ' || SQLERRM || CHR(13) || CHR(10) || DBMS_UTILITY.FORMAT_ERROR_BACKTRACE);
   END DEBUG_SESSION_PARALLEL;

   PROCEDURE DEBUG_SESSION_PARALLEL_END IS
   BEGIN
      -- Turn off trace on indexes for Alex v2.0
      HALO_DB_UTIL.EXEC_NO_ERR (k_MODULE_NAME, k_PACKAGE_NAME, 'DEBUG_SESSION_PARALLEL_END', 'ALTER SESSION SET EVENTS ''10053 TRACE NAME CONTEXT OFF''');
   END DEBUG_SESSION_PARALLEL_END;

   PROCEDURE FLUSH_SHARED_POOL IS
   BEGIN
      WRITE_LOG ('FLUSH_SHARED_POOL', HALO_DB_LOGGER.K_LL_DEBUG, 'Flushing Shared Pool...');
      IF k_FLUSH_SHARED_POOL THEN
         EXEC_NO_ERR (k_MODULE_NAME, k_PACKAGE_NAME, 'FLUSH_SHARED_POOL', 'ALTER SYSTEM FLUSH SHARED_POOL');
         EXEC_NO_ERR (k_MODULE_NAME, k_PACKAGE_NAME, 'FLUSH_SHARED_POOL', 'SYS.FLUSH_POOL');  -- Alex created wrapper, to allow it to be called from this schema
         EXEC_NO_ERR (k_MODULE_NAME, k_PACKAGE_NAME, 'FLUSH_SHARED_POOL', 'ALTER SYSTEM SET "_optim_peek_user_binds"=FALSE');  -- Don't cache bad plans due to different bind vars
      END IF;
   EXCEPTION
      WHEN OTHERS THEN
         WRITE_LOG ('FLUSH_SHARED_POOL', HALO_DB_LOGGER.K_LL_ERROR, 'Unhandled exception: ' || SQLERRM || CHR(13) || CHR(10) || DBMS_UTILITY.FORMAT_ERROR_BACKTRACE);
   END FLUSH_SHARED_POOL;

   PROCEDURE DISABLE_SCHEDULER IS
   BEGIN
      WRITE_LOG ('DISABLE_SCHEDULER', HALO_DB_LOGGER.K_LL_DEBUG, 'Disabling Oracle Scheduler...');
      EXEC_NO_ERR (k_MODULE_NAME, k_PACKAGE_NAME, 'DISABLE_SCHEDULER', 'BEGIN SYS.DBMS_SCHEDULER.SET_SCHEDULER_ATTRIBUTE(''SCHEDULER_DISABLED'', ''TRUE''); END;;');
      IF NOT k_USING_AMAZON_RDS THEN
         EXEC_NO_ERR (k_MODULE_NAME, k_PACKAGE_NAME, 'DISABLE_SCHEDULER', 'ALTER SYSTEM SET JOB_QUEUE_PROCESSES=0;');  -- Not on RDS
         EXEC_NO_ERR (k_MODULE_NAME, k_PACKAGE_NAME, 'DISABLE_SCHEDULER', 'BEGIN SYS.DBMS_JOB.SET_ENABLED(FALSE); END;;');  -- Not on RDS
      END IF;
   END DISABLE_SCHEDULER;

   PROCEDURE ENABLE_SCHEDULER IS
   BEGIN
      WRITE_LOG ('ENABLE_SCHEDULER', HALO_DB_LOGGER.K_LL_DEBUG, 'Enabling Oracle Scheduler...');
      IF NOT k_USING_AMAZON_RDS THEN
         EXEC_NO_ERR (k_MODULE_NAME, k_PACKAGE_NAME, 'ENABLE_SCHEDULER', 'BEGIN SYS.DBMS_JOB.SET_ENABLED(TRUE); END;;');  -- Not on RDS
         EXEC_NO_ERR (k_MODULE_NAME, k_PACKAGE_NAME, 'ENABLE_SCHEDULER', 'ALTER SYSTEM SET JOB_QUEUE_PROCESSES=2000;');  -- Not on RDS
      END IF;
      EXEC_NO_ERR (k_MODULE_NAME, k_PACKAGE_NAME, 'ENABLE_SCHEDULER', 'BEGIN SYS.DBMS_SCHEDULER.SET_SCHEDULER_ATTRIBUTE(''SCHEDULER_DISABLED'', ''FALSE''); END;;');
   END ENABLE_SCHEDULER;

   PROCEDURE RESTART_SCHEDULER IS
   BEGIN
      WRITE_LOG ('RESTART_SCHEDULER', HALO_DB_LOGGER.K_LL_DEBUG, 'Restarting Oracle Scheduler...');
      DISABLE_SCHEDULER;
      FLUSH_SHARED_POOL;
      ENABLE_SCHEDULER;
   END RESTART_SCHEDULER;

   -- Principal overload
   PROCEDURE PERFORMANCE_FIXES_BEFORE (p_Parallel IN BOOLEAN, p_Gather_Stats IN BOOLEAN) IS
   BEGIN
      WRITE_LOG ('PERFORMANCE_FIXES_BEFORE', HALO_DB_LOGGER.K_LL_DEBUG, 'BEGIN p_Parallel=' || CASE WHEN p_Parallel THEN 'TRUE' ELSE 'FALSE' END);

      -- Force parallel on
      IF p_Parallel THEN
         FORCE_PARALLEL;
      ELSE
         DISABLE_PARALLEL;
      END IF;

      -- Fix any unusable indexes
      WRITE_LOG ('PERFORMANCE_FIXES_BEFORE', HALO_DB_LOGGER.K_LL_DEBUG, 'Checking all indexes are usable...');
      REBUILD_UNUSABLE_INDEXES;

      WRITE_LOG ('PERFORMANCE_FIXES_BEFORE', HALO_DB_LOGGER.K_LL_DEBUG, 'Enabling disabled constraints...');
      ENABLE_ALL_CONSTRAINTS;

      -- Gather stats for stale objects
      IF p_Gather_Stats THEN
         WRITE_LOG ('PERFORMANCE_FIXES_BEFORE', HALO_DB_LOGGER.K_LL_DEBUG, 'Gathering Stats for Stale objects...');
         GATHER_STATS_FOR_STALE;
      ELSE
         WRITE_LOG ('PERFORMANCE_FIXES_BEFORE', HALO_DB_LOGGER.K_LL_DEBUG, 'Not Gathering Stats for Stale objects (disabled by parameter)');
      END IF;

      -- Flush shared pool
      WRITE_LOG ('PERFORMANCE_FIXES_BEFORE', HALO_DB_LOGGER.K_LL_DEBUG, 'Flushing shared pool...');
      FLUSH_SHARED_POOL;

      -- Force hard parsing
      WRITE_LOG ('PERFORMANCE_FIXES_BEFORE', HALO_DB_LOGGER.K_LL_DEBUG, 'Forcing hard parsing...');
      FORCE_HARD_PARSING;

      -- Disable trace
      DISABLE_TRACE;

      WRITE_LOG ('PERFORMANCE_FIXES_BEFORE', HALO_DB_LOGGER.K_LL_DEBUG, 'END');
   EXCEPTION
      WHEN OTHERS THEN
         WRITE_LOG ('PERFORMANCE_FIXES_BEFORE', HALO_DB_LOGGER.K_LL_ERROR, 'Unhandled exception: ' || SQLERRM || CHR(13) || CHR(10) || DBMS_UTILITY.FORMAT_ERROR_BACKTRACE);
         RAISE;
   END PERFORMANCE_FIXES_BEFORE;

   -- Overload for backwards compatibility
   PROCEDURE PERFORMANCE_FIXES_BEFORE (p_Parallel IN BOOLEAN) IS
   BEGIN
      PERFORMANCE_FIXES_BEFORE (p_Parallel => p_Parallel, p_Gather_Stats => TRUE);
   END PERFORMANCE_FIXES_BEFORE;

   PROCEDURE PERFORMANCE_FIXES_AFTER (p_Parallel IN BOOLEAN) IS
   BEGIN
      WRITE_LOG ('PERFORMANCE_FIXES_AFTER', HALO_DB_LOGGER.K_LL_DEBUG, 'BEGIN p_Parallel=' || CASE WHEN p_Parallel THEN 'TRUE' ELSE 'FALSE' END);

      -- Enable parallel (not force)
      IF p_Parallel THEN
         ENABLE_PARALLEL;
      ELSE
         DISABLE_PARALLEL;
      END IF;

      -- Reenable trace
      --ENABLE_TRACE;

      WRITE_LOG ('PERFORMANCE_FIXES_AFTER', HALO_DB_LOGGER.K_LL_DEBUG, 'END');
   EXCEPTION
      WHEN OTHERS THEN
         WRITE_LOG ('PERFORMANCE_FIXES_AFTER', HALO_DB_LOGGER.K_LL_ERROR, 'Unhandled exception: ' || SQLERRM || CHR(13) || CHR(10) || DBMS_UTILITY.FORMAT_ERROR_BACKTRACE);
         RAISE;
   END PERFORMANCE_FIXES_AFTER;

   PROCEDURE TRUNCATE_AND_DROP_INDX (p_TableName IN VARCHAR2, p_Drop_PK IN BOOLEAN, p_PURGE IN BOOLEAN DEFAULT FALSE, p_DROP_STORAGE IN BOOLEAN DEFAULT FALSE) IS
      v_cmd        VARCHAR2(32767 CHAR);
      v_chk_count  NUMBER;
   BEGIN
      -- Check the table exists - throw an exception if it doesnt
      IF NOT TABLE_EXISTS(p_Tablename) THEN
         RAISE EX_INVALID_TABLENAME;
      END IF;

      -- Prepare the command
      v_cmd := 'TRUNCATE TABLE ' || k_USER_NAME || '."' || p_TableName || '"';
      IF p_PURGE THEN
         -- Check if tbl specified is a MV
         SELECT /*+ NO_STATEMENT_QUEUING NO_CPU_COSTING NO_PARALLEL */ count(1)
         INTO   v_chk_count
         FROM   USER_MVIEWS
         WHERE  OWNER = k_USER_NAME
         AND    MVIEW_NAME = p_TableName;
         IF v_chk_count > 0 THEN
            v_cmd := v_cmd || ' PURGE';
         END IF;
      END IF;
      IF p_DROP_STORAGE THEN
         v_cmd := v_cmd || ' DROP STORAGE';
      END IF;

      -- Run the command
      WRITE_LOG ('TRUNCATE_AND_DROP_INDX', HALO_DB_LOGGER.K_LL_DEBUG, 'Truncating table with command: ' || v_cmd || '...');
      EXECUTE IMMEDIATE (v_cmd);

      -- Drop indexes and reanalyze
      DROP_TBL_INDEXES (p_Tablename => p_Tablename, p_Drop_PK => p_Drop_PK, p_Raise_Errors => FALSE);
      ANALYZE_TABLE (p_TableName);
   EXCEPTION
      WHEN EX_INVALID_TABLENAME THEN
         WRITE_LOG ('TRUNCATE_AND_DROP_INDX', HALO_DB_LOGGER.K_LL_ERROR, 'Table ' || k_USER_NAME || '.' || p_TableName || ' does not exist, exception: ' || SQLERRM || CHR(13) || CHR(10) || DBMS_UTILITY.FORMAT_ERROR_BACKTRACE);
         RAISE;
      WHEN OTHERS THEN
         WRITE_LOG ('TRUNCATE_AND_DROP_INDX', HALO_DB_LOGGER.K_LL_ERROR, 'Unhandled exception: ' || SQLERRM || CHR(13) || CHR(10) || DBMS_UTILITY.FORMAT_ERROR_BACKTRACE);
         RAISE;
   END TRUNCATE_AND_DROP_INDX;

   PROCEDURE TRUNCATE_AND_ANALYZE (p_TableName IN VARCHAR2, p_PURGE IN BOOLEAN, p_DROP_STORAGE IN BOOLEAN, p_Raise_Exceptions IN BOOLEAN) IS
      v_cmd        VARCHAR2(32767 CHAR);
      v_chk_count  NUMBER;
   BEGIN
      -- Check the table exists - throw an exception if it doesnt
      IF TABLE_EXISTS(p_Tablename) THEN

         -- Prepare the command
         v_cmd := 'TRUNCATE TABLE ' || k_USER_NAME || '."' || p_TableName || '"';
         IF p_PURGE THEN
            -- Check if tbl specified is a MV
            SELECT /*+ NO_STATEMENT_QUEUING NO_CPU_COSTING NO_PARALLEL */ count(1)
            INTO   v_chk_count
            FROM   USER_MVIEWS
            WHERE  OWNER = k_USER_NAME
            AND    MVIEW_NAME = p_TableName;
            IF v_chk_count > 0 THEN
               v_cmd := v_cmd || ' PURGE';
            END IF;
         END IF;
         IF p_DROP_STORAGE THEN
            v_cmd := v_cmd || ' DROP STORAGE';
         END IF;


         -- Run the command
         WRITE_LOG ('TRUNCATE_AND_ANALYZE', HALO_DB_LOGGER.K_LL_DEBUG, 'Truncating table with command: ' || v_cmd || '...');
         BEGIN
            --EXECUTE IMMEDIATE ('TRUNCATE TABLE ' || k_USER_NAME || '.' || p_TableName);
            EXECUTE IMMEDIATE (v_cmd);
         EXCEPTION
            WHEN OTHERS THEN
               BEGIN
                  WRITE_LOG ('TRUNCATE_AND_ANALYZE', HALO_DB_LOGGER.K_LL_ERROR, 'Error trying to truncate table ' || k_USER_NAME || '.' || p_TableName || ': ' || SQLERRM || ', retrying by dropping constraints...');

                  -- Disable inbound referential constraints
                  DISABLE_TBL_INBOUND_REF_CONSTRAINTS (p_Table => p_TableName, p_Cascade => FALSE);

                  --EXECUTE IMMEDIATE ('TRUNCATE TABLE ' || k_USER_NAME || '.' || p_TableName);
                  EXECUTE IMMEDIATE (v_cmd);
                  WRITE_LOG ('TRUNCATE_AND_ANALYZE', HALO_DB_LOGGER.K_LL_DEBUG, 'Succeeded in retrying Truncate table after disabling constraints!');

                  -- Enable inbound referential constraints
                  ENABLE_TBL_INBOUND_REF_CONSTRAINTS (p_Table => p_TableName);
               EXCEPTION
                  WHEN OTHERS THEN
                     WRITE_LOG ('TRUNCATE_AND_ANALYZE', HALO_DB_LOGGER.K_LL_ERROR, 'Error trying to truncate ' || k_USER_NAME || '.' || p_TableName || ': ' || SQLERRM || ', even when dropping constraints...');
                     IF p_Raise_Exceptions THEN
                        RAISE;
                     END IF;
               END;
         END;

         -- Reanalyze the table
         ANALYZE_TABLE (p_TableName, 100);

      ELSE

         -- Table doesn't exist
         IF p_Raise_Exceptions THEN
            RAISE EX_INVALID_TABLENAME;
         END IF;

      END IF;

   EXCEPTION
      WHEN EX_INVALID_TABLENAME THEN
         WRITE_LOG ('TRUNCATE_AND_ANALYZE', HALO_DB_LOGGER.K_LL_ERROR, 'Table ' || k_USER_NAME || '.' || p_TableName || ' does not exist, exception: ' || SQLERRM || CHR(13) || CHR(10) || DBMS_UTILITY.FORMAT_ERROR_BACKTRACE);
         RAISE;
      WHEN OTHERS THEN
         WRITE_LOG ('TRUNCATE_AND_ANALYZE', HALO_DB_LOGGER.K_LL_ERROR, 'Unhandled exception (trying to truncate table ' || k_USER_NAME || '.' || p_TableName || '): ' || SQLERRM || CHR(13) || CHR(10) || DBMS_UTILITY.FORMAT_ERROR_BACKTRACE);
         RAISE;
   END TRUNCATE_AND_ANALYZE;

   PROCEDURE TRUNCATE_AND_ANALYZE (p_TableName IN VARCHAR2, p_PURGE IN BOOLEAN, p_DROP_STORAGE IN BOOLEAN) IS
   BEGIN
      TRUNCATE_AND_ANALYZE (p_TableName => p_TableName, p_PURGE => p_PURGE, p_DROP_STORAGE => p_DROP_STORAGE, p_Raise_Exceptions => FALSE);
   END TRUNCATE_AND_ANALYZE;

   PROCEDURE TRUNCATE_AND_ANALYZE (p_TableName IN VARCHAR2, p_PURGE IN BOOLEAN) IS
   BEGIN
      TRUNCATE_AND_ANALYZE (p_TableName => p_TableName, p_PURGE => p_PURGE, p_DROP_STORAGE => NULL, p_Raise_Exceptions => FALSE);
   END TRUNCATE_AND_ANALYZE;

   PROCEDURE TRUNCATE_AND_ANALYZE (p_TableName IN VARCHAR2) IS
   BEGIN
      TRUNCATE_AND_ANALYZE (p_TableName => p_TableName, p_PURGE => NULL, p_DROP_STORAGE => NULL, p_Raise_Exceptions => FALSE);
   END TRUNCATE_AND_ANALYZE;

   -- Use with caution!
   PROCEDURE TRUNCATE_AND_ANALYZE_TBLS (p_Pattern IN VARCHAR2, p_PURGE IN BOOLEAN, p_DROP_STORAGE IN BOOLEAN, p_Raise_Exceptions IN BOOLEAN) IS
   BEGIN
      FOR c_tbl IN
      (
         SELECT /*+ NO_STATEMENT_QUEUING NO_CPU_COSTING NO_PARALLEL */ T.TABLE_NAME
         FROM   USER_TABLES T
         WHERE  T.TABLE_NAME <> 'schema_version'
         AND    T.TABLE_NAME LIKE p_Pattern
         ORDER BY TABLE_NAME
      )
      LOOP
         BEGIN
            TRUNCATE_AND_ANALYZE (p_TableName => c_tbl.TABLE_NAME, p_PURGE => p_PURGE, p_DROP_STORAGE => p_DROP_STORAGE, p_Raise_Exceptions => p_Raise_Exceptions);
         END;
      END LOOP;
   END TRUNCATE_AND_ANALYZE_TBLS;

   PROCEDURE TRUNCATE_AND_ANALYZE_TBLS (p_Pattern IN VARCHAR2, p_PURGE IN BOOLEAN, p_DROP_STORAGE IN BOOLEAN) IS
   BEGIN
      TRUNCATE_AND_ANALYZE_TBLS (p_Pattern => p_Pattern, p_PURGE => p_PURGE, p_DROP_STORAGE => p_DROP_STORAGE, p_Raise_Exceptions => FALSE);
   END TRUNCATE_AND_ANALYZE_TBLS;

   PROCEDURE TRUNCATE_AND_ANALYZE_TBLS (p_Pattern IN VARCHAR2, p_PURGE IN BOOLEAN) IS
   BEGIN
      TRUNCATE_AND_ANALYZE_TBLS (p_Pattern => p_Pattern, p_PURGE => p_PURGE, p_DROP_STORAGE => NULL, p_Raise_Exceptions => FALSE);
   END TRUNCATE_AND_ANALYZE_TBLS;

   PROCEDURE TRUNCATE_AND_ANALYZE_TBLS (p_Pattern IN VARCHAR2) IS
   BEGIN
      TRUNCATE_AND_ANALYZE_TBLS (p_Pattern => p_Pattern, p_PURGE => NULL, p_DROP_STORAGE => NULL, p_Raise_Exceptions => FALSE);
   END TRUNCATE_AND_ANALYZE_TBLS;

   FUNCTION GET_TABLE_SIZE (p_TableName IN VARCHAR2) RETURN NUMBER IS
      v_size   NUMBER;
   BEGIN

      SELECT S.BYTES AS SIZE_B
      INTO   v_size
      FROM   USER_SEGMENTS S
      WHERE  S.SEGMENT_NAME = UPPER(TRIM(p_TableName));

      RETURN v_size;

   EXCEPTION
      WHEN OTHERS THEN
         WRITE_LOG ('GET_TABLE_SIZE', HALO_DB_LOGGER.K_LL_ERROR, 'Unhandled exception (trying to get size of table ' || k_USER_NAME || '.' || p_TableName || '): ' || SQLERRM || CHR(13) || CHR(10) || DBMS_UTILITY.FORMAT_ERROR_BACKTRACE);
         RETURN NULL;
   END GET_TABLE_SIZE;

   PROCEDURE MOVE_TBL_LOB_TABLESPACE (p_Table_Name IN VARCHAR2, p_Col_Name IN VARCHAR2, p_New_LOB_Tablespace IN VARCHAR2) IS
   BEGIN
      --EXEC_NO_ERR (k_MODULE_NAME, k_PACKAGE_NAME, 'MOVE_TBL_TABLESPACE', 'ALTER TABLE "' || p_Table_Name || '" MOVE LOB ("' || p_Col_Name || '") TABLESPACE ' || p_New_LOB_Tablespace);
      EXEC_NO_ERR (k_MODULE_NAME, k_PACKAGE_NAME, 'MOVE_TBL_TABLESPACE', 'ALTER TABLE "' || p_Table_Name || '" MOVE LOB ("' || p_Col_Name || '") STORE AS (TABLESPACE ' || p_New_LOB_Tablespace || ')');
   END MOVE_TBL_LOB_TABLESPACE;

   PROCEDURE MOVE_TBL_LOBS_TABLESPACE (p_Table_Name IN VARCHAR2, p_New_LOB_Tablespace IN VARCHAR2) IS
   BEGIN
      WRITE_LOG ('MOVE_TBL_LOBS_TABLESPACE', HALO_DB_LOGGER.K_LL_DEBUG, 'Moving LOBs in Table: ' || p_Table_Name || ', to new LOB Tablespace: ' || p_New_LOB_Tablespace);

      -- Move all LOB columns
      FOR c_col IN
      (
         SELECT C.COLUMN_NAME
         FROM   USER_TAB_COLS C
         WHERE  UPPER(C.TABLE_NAME) = UPPER(p_Table_Name)
         AND    UPPER(C.DATA_TYPE) LIKE '%LOB%' ESCAPE '\'
         ORDER BY C.COLUMN_NAME
      )
      LOOP
         MOVE_TBL_LOB_TABLESPACE (p_Table_Name => p_Table_Name, p_Col_Name => c_col.COLUMN_NAME, p_New_LOB_Tablespace => p_New_LOB_Tablespace);
      END LOOP;
   END MOVE_TBL_LOBS_TABLESPACE;

   PROCEDURE MOVE_TBL_TABLESPACE (p_Table_Name IN VARCHAR2, p_New_Tablespace IN VARCHAR2, p_New_LOB_Tablespace IN VARCHAR2) IS
   BEGIN
      WRITE_LOG ('MOVE_TBL_TABLESPACE', HALO_DB_LOGGER.K_LL_DEBUG, 'Moving Table: ' || p_Table_Name || ', to new Tablespace: ' || p_New_Tablespace);
      EXEC_NO_ERR (k_MODULE_NAME, k_PACKAGE_NAME, 'MOVE_TBL_TABLESPACE', 'ALTER TABLE "' || p_Table_Name || '" MOVE TABLESPACE ' || p_New_Tablespace);

      -- Move all LOB columns
      MOVE_TBL_LOBS_TABLESPACE (p_Table_Name => p_Table_Name, p_New_LOB_Tablespace => p_New_LOB_Tablespace);
   END MOVE_TBL_TABLESPACE;

   PROCEDURE MOVE_IDX_TABLESPACE (p_Index_Name IN VARCHAR2, p_New_Tablespace IN VARCHAR2) IS
      v_idx_type   VARCHAR2(2000 CHAR);
   BEGIN
      WRITE_LOG ('MOVE_IDX_TABLESPACE', HALO_DB_LOGGER.K_LL_DEBUG, 'Moving Index: ' || p_Index_Name || ', to new Tablespace: ' || p_New_Tablespace);

      -- Determine Type of Index
      BEGIN
         SELECT UPPER(TRIM(I.INDEX_TYPE))
         INTO   v_idx_type
         FROM   USER_INDEXES I
         WHERE  I.INDEX_NAME = p_Index_Name;
      EXCEPTION
         WHEN OTHERS THEN
            NULL;
      END;

      IF NVL(v_idx_type, '-1') <> 'DOMAIN' THEN
         IF k_USING_EE THEN
            EXEC_NO_ERR (k_MODULE_NAME, k_PACKAGE_NAME, 'MOVE_IDX_TABLESPACE', 'ALTER INDEX "' || p_Index_Name || '" REBUILD TABLESPACE ' || p_New_Tablespace || ' ONLINE');
         ELSE
            EXEC_NO_ERR (k_MODULE_NAME, k_PACKAGE_NAME, 'MOVE_IDX_TABLESPACE', 'ALTER INDEX "' || p_Index_Name || '" REBUILD TABLESPACE ' || p_New_Tablespace);
         END IF;
      END IF;

   END MOVE_IDX_TABLESPACE;

   PROCEDURE MOVE_TABLESPACE (p_Object_Name IN VARCHAR2, p_Object_Type IN VARCHAR2, p_New_Tablespace IN VARCHAR2) IS
   BEGIN
      CASE UPPER(TRIM(p_Object_Type))
         WHEN 'TABLE' THEN
            MOVE_TBL_TABLESPACE (p_Table_Name => p_Object_Name, p_New_Tablespace => p_New_Tablespace, p_New_LOB_Tablespace => p_New_Tablespace);
         WHEN 'INDEX' THEN
            MOVE_IDX_TABLESPACE (p_Index_Name => p_Object_Name, p_New_Tablespace => p_New_Tablespace);
         ELSE
            WRITE_LOG ('MOVE_TABLESPACE', HALO_DB_LOGGER.K_LL_ERROR, 'Unrecognized table of object ' || p_Object_Type || ', with name: ' || p_Object_Name);
      END CASE;
   END MOVE_TABLESPACE;

   PROCEDURE MOVE_OBJECTS_TABLESPACE (p_Pattern IN VARCHAR2, p_Old_Tablespace IN VARCHAR2, p_New_Tablespace IN VARCHAR2) IS
   BEGIN
      WRITE_LOG ('MOVE_OBJECTS_TABLESPACE', HALO_DB_LOGGER.K_LL_DEBUG, 'BEGIN p_Pattern=' || p_Pattern || ', p_Old_Tablespace=' || p_Old_Tablespace || ', p_New_Tablespace=' || p_New_Tablespace);

      -- Rebuild any unusable indexes for this table pattern first (otherwise moving the table may fail)
      REBUILD_UNUSABLE_TBLS_INDEXES (p_Pattern => p_Pattern);      

      -- Move tables
      FOR c_tbl IN
      (
         SELECT T.TABLE_NAME, T.TABLESPACE_NAME, S.BYTES AS SIZE_BYTES
         FROM   USER_TABLES T
         LEFT JOIN USER_SEGMENTS S ON S.SEGMENT_NAME = T.TABLE_NAME
         WHERE  T.TABLE_NAME LIKE p_Pattern ESCAPE '\'
         AND    T.TABLE_NAME NOT LIKE '%$%' ESCAPE '\'
         AND    T.TABLE_NAME NOT LIKE 'HALO\_DB\_LOG\_%' ESCAPE '\'
         AND    NVL(T.TABLESPACE_NAME, '-1') = NVL(p_Old_Tablespace, T.TABLESPACE_NAME)
         AND    NVL(T.TABLESPACE_NAME, '-1') <> p_New_Tablespace
         ORDER BY S.BYTES DESC NULLS LAST, T.TABLE_NAME
      )
      LOOP
         WRITE_LOG ('MOVE_OBJECTS_TABLESPACE', HALO_DB_LOGGER.K_LL_DEBUG, 'Moving Table: ' || c_tbl.TABLE_NAME || ' (' || FORMAT_NUMBER (p_Val => c_tbl.SIZE_BYTES/(1024*1024), p_Decimals => 1, p_Trailing_Zeroes => 0) || ' Mb), from tablespace: ' || c_tbl.TABLESPACE_NAME || ' to tablespace: ' || p_New_Tablespace || '...');
         MOVE_TBL_TABLESPACE (p_Table_Name => c_tbl.TABLE_NAME, p_New_Tablespace => p_New_Tablespace, p_New_LOB_Tablespace => p_New_Tablespace);
         WRITE_LOG ('MOVE_OBJECTS_TABLESPACE', HALO_DB_LOGGER.K_LL_INFO, 'Moving Table: ' || c_tbl.TABLE_NAME || ' (' || FORMAT_NUMBER (p_Val => c_tbl.SIZE_BYTES/(1024*1024), p_Decimals => 1, p_Trailing_Zeroes => 0) || ' Mb), from tablespace: ' || c_tbl.TABLESPACE_NAME || ', to tablespace: ' || p_New_Tablespace || '...   ...done!');
      END LOOP;

      -- Move Indexes
      FOR c_idx IN
      (
         SELECT I.INDEX_NAME, I.TABLESPACE_NAME
         FROM   USER_INDEXES I
         WHERE  I.INDEX_NAME LIKE p_Pattern ESCAPE '\'
         AND    I.INDEX_NAME NOT LIKE '%$%' ESCAPE '\'
         AND    I.TABLE_NAME NOT LIKE 'HALO\_DB\_LOG\_%' ESCAPE '\'
         AND    NVL(I.TABLESPACE_NAME, '-1') = NVL(p_Old_Tablespace, I.TABLESPACE_NAME)
         AND    NVL(I.TABLESPACE_NAME, '-1') <> p_New_Tablespace
         ORDER BY I.INDEX_NAME
      )
      LOOP
         WRITE_LOG ('MOVE_OBJECTS_TABLESPACE', HALO_DB_LOGGER.K_LL_DEBUG, 'Moving Index: ' || c_idx.INDEX_NAME || ', from tablespace: ' || c_idx.TABLESPACE_NAME || ', to tablespace: ' || p_New_Tablespace || '...');
         MOVE_IDX_TABLESPACE (p_Index_Name => c_idx.INDEX_NAME, p_New_Tablespace => p_New_Tablespace);
         WRITE_LOG ('MOVE_OBJECTS_TABLESPACE', HALO_DB_LOGGER.K_LL_INFO, 'Moving Index: ' || c_idx.INDEX_NAME || ', from tablespace: ' || c_idx.TABLESPACE_NAME || ', to tablespace: ' || p_New_Tablespace || '...   ...done!');
      END LOOP;

      WRITE_LOG ('MOVE_OBJECTS_TABLESPACE', HALO_DB_LOGGER.K_LL_DEBUG, 'END');
   END MOVE_OBJECTS_TABLESPACE;

   PROCEDURE MOVE_OBJECTS_TABLESPACE (p_Pattern IN VARCHAR2, p_New_Tablespace IN VARCHAR2) IS
   BEGIN
      WRITE_LOG ('MOVE_OBJECTS_TABLESPACE', HALO_DB_LOGGER.K_LL_DEBUG, 'BEGIN p_Pattern=' || p_Pattern || ', p_New_Tablespace=' || p_New_Tablespace);

      WRITE_LOG ('MOVE_OBJECTS_TABLESPACE', HALO_DB_LOGGER.K_LL_DEBUG, 'END');
   END MOVE_OBJECTS_TABLESPACE;
   
   PROCEDURE TRUNCATE_NOLOGGING_TABLES IS
   BEGIN
      WRITE_LOG ('TRUNCATE_NOLOGGING_TABLES', HALO_DB_LOGGER.K_LL_DEBUG, 'BEGIN');

      FOR c_tbl IN
      (
         SELECT /*+ NO_STATEMENT_QUEUING NO_CPU_COSTING NO_PARALLEL */ TABLE_NAME
         FROM   USER_TABLES A
         WHERE  A.LOGGING <> 'YES'
         AND    A.TABLE_NAME <> 'schema_version'
      )
      LOOP
         WRITE_LOG ('TRUNCATE_NOLOGGING_TABLES', HALO_DB_LOGGER.K_LL_DEBUG, 'Truncating NOLOGGING table: ' || k_USER_NAME || '.' || c_tbl.TABLE_NAME);
         TRUNCATE_AND_ANALYZE (c_tbl.TABLE_NAME);
      END LOOP;

      WRITE_LOG ('TRUNCATE_NOLOGGING_TABLES', HALO_DB_LOGGER.K_LL_DEBUG, 'END');
   END TRUNCATE_NOLOGGING_TABLES;

   PROCEDURE CHECK_NOLOGGING_TABLES IS

   BEGIN
      WRITE_LOG ('CHECK_NOLOGGING_TABLES', HALO_DB_LOGGER.K_LL_DEBUG, 'BEGIN');

      FOR c_tbl IN
      (
         SELECT /*+ NO_STATEMENT_QUEUING NO_CPU_COSTING NO_PARALLEL */ TABLE_NAME
         FROM   USER_TABLES A
         WHERE  A.LOGGING <> 'YES'
         AND    A.TABLE_NAME <> 'schema_version'
      )
      LOOP
         BEGIN
            EXECUTE IMMEDIATE ('ANALYZE /*+ PARALLEL (' || k_PARALLEL_SERVERS_TARGET || ') */ TABLE ' || k_USER_NAME || '.' || c_tbl.TABLE_NAME || ' VALIDATE STRUCTURE');
            WRITE_LOG ('CHECK_NOLOGGING_TABLES', HALO_DB_LOGGER.K_LL_DEBUG, 'Not truncating NOLOGGING table: ' || k_USER_NAME || '.' || c_tbl.TABLE_NAME || ' because structure appears to be valid!');
         EXCEPTION
            WHEN OTHERS THEN
               WRITE_LOG ('CHECK_NOLOGGING_TABLES', HALO_DB_LOGGER.K_LL_WARN, 'Truncating corrupted NOLOGGING table: ' || k_USER_NAME || '.' || c_tbl.TABLE_NAME);
               TRUNCATE_AND_ANALYZE (c_tbl.TABLE_NAME);
         END;
      END LOOP;

      WRITE_LOG ('CHECK_NOLOGGING_TABLES', HALO_DB_LOGGER.K_LL_DEBUG, 'END');
   END CHECK_NOLOGGING_TABLES;

   PROCEDURE DEBUG_IDX_CNS_FOR_TBL (p_TableName IN VARCHAR2) IS

   v_description   VARCHAR2 (200 CHAR);

   BEGIN
      WRITE_LOG ('DEBUG_IDX_CNS_FOR_TBL', HALO_DB_LOGGER.K_LL_DEBUG, 'Showing indexes for table: ' || p_TableName);

      -- Get the parallel status of the table
      BEGIN
         SELECT /*+ NO_STATEMENT_QUEUING NO_CPU_COSTING NO_PARALLEL */ 'DEGREE ' || A.DEGREE || ' INSTANCES ' || A.INSTANCES DESCRIPTION
         INTO   v_description
         FROM   USER_TABLES A
         WHERE  (UPPER(TABLE_NAME) = UPPER(p_TableName));
      EXCEPTION
         WHEN OTHERS THEN
            NULL;
      END;

      WRITE_LOG ('DEBUG_IDX_CNS_FOR_TBL', HALO_DB_LOGGER.K_LL_DEBUG, 'Table: ' || p_TableName || ' [no]parallel ' || v_description);

      -- Check the table exists - throw an exception if it doesnt
      IF NOT TABLE_EXISTS (p_Tablename) THEN
         RAISE EX_INVALID_TABLENAME;
      END IF;

      -- Debug Indexes
      WRITE_LOG ('DEBUG_IDX_CNS_FOR_TBL', HALO_DB_LOGGER.K_LL_DEBUG, 'Indexes on table ' || p_TableName || ': ' || HALO_DB_UTIL.LIST_IDX_FOR_TBL (p_TableName));
      WRITE_LOG ('DEBUG_IDX_CNS_FOR_TBL', HALO_DB_LOGGER.K_LL_DEBUG, 'Constraints on table ' || p_TableName || ': ' || HALO_DB_UTIL.LIST_CNS_FOR_TBL (p_TableName));

   EXCEPTION
      WHEN OTHERS THEN
         WRITE_LOG ('DEBUG_IDX_CNS_FOR_TBL', HALO_DB_LOGGER.K_LL_ERROR, 'Unhandled exception: ' || SQLERRM || CHR(13) || CHR(10) || DBMS_UTILITY.FORMAT_ERROR_BACKTRACE);
   END DEBUG_IDX_CNS_FOR_TBL;

   FUNCTION TABLE_EXISTS (p_Tablename IN VARCHAR2) RETURN BOOLEAN IS

   v_check_tblname   NUMBER;

   BEGIN
      -- Check if the specified table exists (otherwise we would not know)
      SELECT /*+ NO_STATEMENT_QUEUING NO_CPU_COSTING NO_PARALLEL */ COUNT(1)
      INTO   v_check_tblname
      FROM   USER_TABLES
      WHERE  UPPER(TABLE_NAME) = UPPER(p_Tablename);

      RETURN (v_check_tblname > 0);
   END TABLE_EXISTS;

   PROCEDURE DROP_TBL_INDEXES (p_Tablename IN VARCHAR2, p_Drop_PK IN BOOLEAN, p_Raise_Errors IN BOOLEAN) IS

   BEGIN
      WRITE_LOG ('DROP_TBL_INDEXES', HALO_DB_LOGGER.K_LL_DEBUG, 'Dropping Indexes for table: ' || p_TableName || '...');

      -- Check the table exists - throw an exception if it doesnt
      IF p_Raise_Errors AND (NOT TABLE_EXISTS(p_Tablename)) THEN
         RAISE EX_INVALID_TABLENAME;
      END IF;

      -- Drop the PK
      IF p_Drop_PK THEN
         WRITE_LOG ('DROP_TBL_INDEXES', HALO_DB_LOGGER.K_LL_DEBUG, 'Dropping PK for table: ' || p_TableName || '...');
         EXEC_NO_ERR (k_MODULE_NAME, k_PACKAGE_NAME, 'DROP_TBL_INDEXES', 'ALTER TABLE "' || p_Tablename || '" DROP PRIMARY KEY CASCADE');
      END IF;

      -- Drop all existing Indexes (dynamically created - so existence may vary)
      FOR c_indx IN
      (
         SELECT /*+ NO_STATEMENT_QUEUING NO_CPU_COSTING NO_PARALLEL */ 'DROP INDEX "' || k_USER_NAME || '"."' || A.INDEX_NAME || '"' AS SQUIRREL,
                CASE WHEN A.INDEX_TYPE = 'DOMAIN' THEN 1 ELSE 0 END AS FORCEABLE
         FROM   USER_INDEXES A
         WHERE  UPPER(A.TABLE_OWNER) = k_USER_NAME
         AND    UPPER(A.TABLE_NAME) = p_Tablename
         AND    A.INDEX_TYPE <> 'LOB'
         AND    NOT EXISTS
         (
            -- Don't drop the PK!  (it is dropped separately above, if specified)
            SELECT C.INDEX_NAME
            FROM   USER_CONSTRAINTS C
            WHERE  UPPER(C.OWNER) = UPPER(A.TABLE_OWNER)
            AND    UPPER(C.TABLE_NAME) = UPPER(A.TABLE_NAME)
            AND    UPPER(C.INDEX_NAME) = UPPER(A.INDEX_NAME)
            AND    C.CONSTRAINT_TYPE = 'P'
         )
      )
      LOOP
         BEGIN
            WRITE_LOG ('DROP_TBL_INDEXES', HALO_DB_LOGGER.K_LL_DEBUG, 'Dropping index (for table ' || p_Tablename || '): ' || c_indx.SQUIRREL);
            EXECUTE IMMEDIATE (c_indx.SQUIRREL);
         EXCEPTION
            WHEN OTHERS THEN
               --dbms_output.put_line('Error dropping Index: "' || c_indx.SQUIRREL || '": ' || SQLERRM);
               WRITE_LOG ('DROP_TBL_INDEXES', HALO_DB_LOGGER.K_LL_ERROR, 'Error dropping Index: "' || c_indx.SQUIRREL || '": ' || SQLERRM);
               -- Try with FORCE, but this only works for Domain Indexes
               IF c_indx.FORCEABLE = 1 THEN
                  BEGIN
                     WRITE_LOG ('DROP_TBL_INDEXES', HALO_DB_LOGGER.K_LL_DEBUG, 'Dropping index (for table ' || p_Tablename ||') with FORCE: ' || c_indx.SQUIRREL || ' FORCE');
                     EXECUTE IMMEDIATE (c_indx.SQUIRREL || ' FORCE');
                  EXCEPTION
                     WHEN OTHERS THEN
                        --dbms_output.put_line('Error dropping Index: "' || c_indx.SQUIRREL || '": ' || SQLERRM);
                        WRITE_LOG ('DROP_TBL_INDEXES', HALO_DB_LOGGER.K_LL_ERROR, 'Error dropping Index with FORCE: "' || c_indx.SQUIRREL || ' FORCE' || '": ' || SQLERRM);
                  END;
               END IF;
         END;
      END LOOP;
   END DROP_TBL_INDEXES;

   PROCEDURE DROP_TBL_INDEXES (p_Tablename IN VARCHAR2, p_Comprising_Column IN VARCHAR2, p_Drop_PK IN BOOLEAN, p_Raise_Errors IN BOOLEAN) IS

   BEGIN
      -- Check the table exists - throw an exception if it doesnt
      IF p_Raise_Errors AND (NOT TABLE_EXISTS(p_Tablename)) THEN
         RAISE EX_INVALID_TABLENAME;
      END IF;

      -- Drop the PK
      IF p_Drop_PK THEN
         EXEC_NO_ERR (k_MODULE_NAME, k_PACKAGE_NAME, 'DROP_TBL_INDEXES', 'ALTER TABLE "' || p_Tablename || '" DROP PRIMARY KEY CASCADE');
      END IF;

      -- Drop all existing Indexes (dynamically created - so existence may vary)
      FOR c_indx IN
      (
         SELECT /*+ NO_STATEMENT_QUEUING NO_CPU_COSTING NO_PARALLEL */ 'DROP INDEX "' || k_USER_NAME || '"."' || A.INDEX_NAME || '"' SQUIRREL
         FROM   USER_INDEXES A
         WHERE  UPPER(A.TABLE_OWNER) = k_USER_NAME
         AND    UPPER(A.TABLE_NAME) = p_Tablename
         AND    A.INDEX_TYPE <> 'LOB'
         AND    EXISTS
         (
            SELECT 1
            FROM   USER_IND_COLUMNS C
            WHERE  C.INDEX_NAME = A.INDEX_NAME
            AND    C.TABLE_NAME = C.TABLE_NAME
            AND    UPPER(C.COLUMN_NAME) = p_Comprising_Column
         )
         AND    NOT EXISTS
         (
            -- Don't drop the PK!  (it is dropped separately above, if specified)
            SELECT C.INDEX_NAME
            FROM   USER_CONSTRAINTS C
            WHERE  UPPER(C.OWNER) = UPPER(A.TABLE_OWNER)
            AND    UPPER(C.TABLE_NAME) = UPPER(A.TABLE_NAME)
            AND    UPPER(C.INDEX_NAME) = UPPER(A.INDEX_NAME)
            AND    C.CONSTRAINT_TYPE = 'P'
         )
      )
      LOOP
         BEGIN
            WRITE_LOG ('DROP_TBL_INDEXES', HALO_DB_LOGGER.K_LL_DEBUG, 'Dropping index (for table ' || p_Tablename ||'): ' || c_indx.SQUIRREL);
            EXECUTE IMMEDIATE (c_indx.SQUIRREL);
         EXCEPTION
            WHEN OTHERS THEN
               --dbms_output.put_line('Error dropping Index: "' || c_indx.SQUIRREL || '": ' || SQLERRM);
               WRITE_LOG ('DROP_TBL_INDEXES', HALO_DB_LOGGER.K_LL_ERROR, 'Error dropping Index: "' || c_indx.SQUIRREL || '": ' || SQLERRM);
         END;
      END LOOP;
   END DROP_TBL_INDEXES;

   PROCEDURE DROP_TBL_INDEXES (p_TableName IN VARCHAR2, p_Drop_PK IN BOOLEAN) IS
   BEGIN
      DROP_TBL_INDEXES (p_TableName => p_TableName, p_Drop_PK => p_Drop_PK, p_Raise_Errors => FALSE);
   END DROP_TBL_INDEXES;

   PROCEDURE DROP_TBL_INDEXES (p_TableName IN VARCHAR2) IS
   BEGIN
      DROP_TBL_INDEXES (p_TableName => p_TableName, p_Drop_PK => FALSE, p_Raise_Errors => FALSE);
   END DROP_TBL_INDEXES;

   PROCEDURE DROP_TBLS_INDEXES (p_Pattern IN VARCHAR2, p_Drop_PK IN BOOLEAN) IS
   BEGIN
      WRITE_LOG ('DROP_TBLS_INDEXES', HALO_DB_LOGGER.K_LL_DEBUG, 'BEGIN');

      -- Do all matching tables
      FOR c_tbl IN
      (
         SELECT /*+ NO_STATEMENT_QUEUING NO_CPU_COSTING NO_PARALLEL */ T.TABLE_NAME
         FROM   USER_TABLES T
         WHERE  UPPER(T.TABLE_NAME) LIKE UPPER(p_Pattern) ESCAPE '\'
      )
      LOOP
         DROP_TBL_INDEXES (p_Tablename => c_tbl.TABLE_NAME, p_Drop_PK => p_Drop_PK, p_Raise_Errors => FALSE); 
      END LOOP;
   END DROP_TBLS_INDEXES;

   PROCEDURE DROP_INDEXES (p_Pattern IN VARCHAR2) IS
   BEGIN
      WRITE_LOG ('DROP_INDEXES', HALO_DB_LOGGER.K_LL_DEBUG, 'BEGIN');

      -- Do all matching tables
      FOR c_indx IN
      (
         SELECT /*+ NO_STATEMENT_QUEUING NO_CPU_COSTING NO_PARALLEL */ 'DROP INDEX "' || k_USER_NAME || '"."' || I.INDEX_NAME || '"' SQUIRREL
         FROM   USER_INDEXES I
         WHERE  UPPER(I.INDEX_NAME) LIKE UPPER(TRIM(p_Pattern)) ESCAPE '\'
      )
      LOOP
         BEGIN
            WRITE_LOG ('DROP_INDEXES', HALO_DB_LOGGER.K_LL_INFO, 'Dropping index: ' || c_indx.SQUIRREL);
            EXECUTE IMMEDIATE (c_indx.SQUIRREL);
         EXCEPTION
            WHEN OTHERS THEN
               --dbms_output.put_line('Error dropping Index: "' || c_indx.SQUIRREL || '": ' || SQLERRM);
               WRITE_LOG ('DROP_INDEXES', HALO_DB_LOGGER.K_LL_ERROR, 'Error dropping Index: "' || c_indx.SQUIRREL || '": ' || SQLERRM);
         END;
      END LOOP;
   END DROP_INDEXES;

   PROCEDURE DROP_TBL_INDEXES_FOR_COL (p_TableName IN VARCHAR2, p_ColumnName IN VARCHAR2) IS
   BEGIN
      -- Drop all existing Indexes (dynamically created - so existence may vary)
      FOR c_indx IN
      (
         SELECT /*+ NO_STATEMENT_QUEUING NO_CPU_COSTING NO_PARALLEL */ 'DROP INDEX "' || k_USER_NAME || '"."' || I.INDEX_NAME || '"' SQUIRREL
         FROM   USER_INDEXES I
         WHERE  UPPER(I.TABLE_NAME) = UPPER(TRIM(p_TableName))
         AND EXISTS
         (
            SELECT /*+ NO_STATEMENT_QUEUING NO_CPU_COSTING NO_PARALLEL */ 1
            FROM   USER_IND_COLUMNS A
            WHERE  I.INDEX_NAME = A.INDEX_NAME
            AND    UPPER(A.COLUMN_NAME) = UPPER(TRIM(p_ColumnName))
         )
      )
      LOOP
         BEGIN
            WRITE_LOG ('DROP_TBL_INDEXES_FOR_COL', HALO_DB_LOGGER.K_LL_INFO, 'Dropping index (for table ' || p_TableName ||'): ' || c_indx.SQUIRREL);
            EXECUTE IMMEDIATE (c_indx.SQUIRREL);
         EXCEPTION
            WHEN OTHERS THEN
               --dbms_output.put_line('Error dropping Index: "' || c_indx.SQUIRREL || '": ' || SQLERRM);
               WRITE_LOG ('DROP_TBL_INDEXES_FOR_COL', HALO_DB_LOGGER.K_LL_ERROR, 'Error dropping Index: "' || c_indx.SQUIRREL || '": ' || SQLERRM);
         END;
      END LOOP;
   END DROP_TBL_INDEXES_FOR_COL;

   PROCEDURE DROP_TBL_CONSTRAINTS (p_Tablename IN VARCHAR2, p_Raise_Errors IN BOOLEAN) IS

   BEGIN
      -- Check the table exists - throw an exception if it doesnt
      IF p_Raise_Errors AND (NOT TABLE_EXISTS(p_Tablename)) THEN
         RAISE EX_INVALID_TABLENAME;
      END IF;

      -- Drop all existing Constraints (dynamically created - so existence may vary)
      FOR c_cns IN
      (
         SELECT /*+ NO_STATEMENT_QUEUING NO_CPU_COSTING NO_PARALLEL */ 'ALTER TABLE ' || A.OWNER || '."' || A.TABLE_NAME || '" DROP CONSTRAINT ' || CONSTRAINT_NAME SQUIRREL
         FROM   USER_CONSTRAINTS A
         WHERE  UPPER(A.TABLE_NAME) = UPPER(TRIM(p_Tablename))
      )
      LOOP
         BEGIN
            --dbms_output.put_line('Executing: ' || c_indx.SQUIRREL);
            WRITE_LOG ('DROP_TBL_CONSTRAINTS', HALO_DB_LOGGER.K_LL_INFO, 'Dropping constraint (for table ' || p_Tablename ||'): ' || c_cns.SQUIRREL);
            EXECUTE IMMEDIATE (c_cns.SQUIRREL);
         EXCEPTION
            WHEN OTHERS THEN
               --dbms_output.put_line('Error dropping Constraint: "' || c_indx.SQUIRREL || '": ' || SQLERRM);
               WRITE_LOG ('DROP_TBL_CONSTRAINTS', HALO_DB_LOGGER.K_LL_ERROR, 'Error dropping Constraint: "' || c_cns.SQUIRREL || '": ' || SQLERRM);
         END;
      END LOOP;

   END DROP_TBL_CONSTRAINTS;

   -- Wrapper
   PROCEDURE DROP_TBL_CONSTRAINTS (p_Tablename IN VARCHAR2) IS
   BEGIN
      DROP_TBL_CONSTRAINTS (p_Tablename => p_Tablename, p_Raise_Errors => TRUE);
   END DROP_TBL_CONSTRAINTS;

   PROCEDURE DROP_TBLS_CONSTRAINTS (p_Pattern IN VARCHAR2) IS
   BEGIN
      WRITE_LOG ('DROP_TBLS_CONSTRAINTS', HALO_DB_LOGGER.K_LL_DEBUG, 'BEGIN');

      -- Do all matching tables
      FOR c_tbl IN
      (
         SELECT /*+ NO_STATEMENT_QUEUING NO_CPU_COSTING NO_PARALLEL */ T.TABLE_NAME
         FROM   USER_TABLES T
         WHERE  UPPER(T.TABLE_NAME) LIKE UPPER(TRIM(p_Pattern)) ESCAPE '\'
      )
      LOOP
         DROP_TBL_CONSTRAINTS (p_Tablename => c_tbl.TABLE_NAME, p_Raise_Errors => FALSE); 
      END LOOP;
   END DROP_TBLS_CONSTRAINTS;

   PROCEDURE DROP_ALL_SEQUENCES IS

   BEGIN
      WRITE_LOG ('DROP_ALL_SEQUENCES', HALO_DB_LOGGER.K_LL_DEBUG, 'Begin');

      FOR c_tbl IN
      (
         SELECT /*+ NO_STATEMENT_QUEUING NO_CPU_COSTING NO_PARALLEL */ SEQUENCE_NAME AS OBJECT_NAME
         FROM   USER_SEQUENCES
      )
      LOOP
         EXEC_NO_ERR (k_MODULE_NAME, k_PACKAGE_NAME, 'DROP_ALL_SEQUENCES', 'DROP SEQUENCE "' || k_USER_NAME || '"."' || c_tbl.OBJECT_NAME || '"');
      END LOOP;

      WRITE_LOG ('DROP_ALL_SEQUENCES', HALO_DB_LOGGER.K_LL_DEBUG, 'End');
   END;

   PROCEDURE DROP_ALL_TABLES IS
   BEGIN
      WRITE_LOG ('DROP_ALL_TABLES', HALO_DB_LOGGER.K_LL_DEBUG, 'Begin');

      FOR c_tbl IN
      (
         SELECT /*+ NO_STATEMENT_QUEUING NO_CPU_COSTING NO_PARALLEL */ A.TABLE_NAME    OBJECT_NAME
         FROM   USER_TABLES A
         WHERE  A.TABLE_NAME <> 'schema_version'
      )
      LOOP
         EXEC_NO_ERR (k_MODULE_NAME, k_PACKAGE_NAME, 'DROP_ALL_TABLES', 'DROP TABLE "' || k_USER_NAME || '"."' || c_tbl.OBJECT_NAME || '" CASCADE CONSTRAINTS');
      END LOOP;

      WRITE_LOG ('DROP_ALL_TABLES', HALO_DB_LOGGER.K_LL_DEBUG, 'End');
   END DROP_ALL_TABLES;

   PROCEDURE DROP_TBLS (p_Pattern IN VARCHAR2) IS
   BEGIN
      WRITE_LOG ('DROP_TBLS', HALO_DB_LOGGER.K_LL_DEBUG, 'BEGIN');

      FOR c_tbl IN
      (
         SELECT /*+ NO_STATEMENT_QUEUING NO_CPU_COSTING NO_PARALLEL */ A.TABLE_NAME    OBJECT_NAME
         FROM   USER_TABLES A
         WHERE  A.TABLE_NAME <> 'schema_version'
         AND    A.TABLE_NAME LIKE p_Pattern ESCAPE '\'
         ORDER BY A.TABLE_NAME
      )
      LOOP
         EXEC_NO_ERR (k_MODULE_NAME, k_PACKAGE_NAME, 'DROP_TBLS', 'DROP TABLE "' || k_USER_NAME || '"."' || c_tbl.OBJECT_NAME || '" CASCADE CONSTRAINTS');
      END LOOP;

      WRITE_LOG ('DROP_TBLS', HALO_DB_LOGGER.K_LL_DEBUG, 'END');
   END DROP_TBLS;

   PROCEDURE DROP_CIDX_TBLS IS
   BEGIN
      WRITE_LOG ('DROP_CIDX_TBLS', HALO_DB_LOGGER.K_LL_DEBUG, 'BEGIN');

      FOR c_tbl IN
      (
         --SELECT /*+ NO_STATEMENT_QUEUING NO_CPU_COSTING NO_PARALLEL */ 'DROP TABLE "' || T.TABLE_NAME || '" CASCADE CONSTRAINTS;'  AS SQUIRREL
         SELECT /*+ NO_STATEMENT_QUEUING NO_CPU_COSTING NO_PARALLEL */ 'DROP TABLE "' || T.TABLE_NAME || '";'  AS SQUIRREL
         FROM   USER_TABLES T
         WHERE  T.TABLE_NAME LIKE 'DR$%' ESCAPE '\'
         AND NOT EXISTS
         (
            SELECT 1
            FROM   USER_INDEXES I
            WHERE  T.TABLE_NAME LIKE 'DR$' || I.INDEX_NAME || '$%' ESCAPE '\'
         )
      )
      LOOP
         EXEC_NO_ERR (k_MODULE_NAME, k_PACKAGE_NAME, 'DROP_TBLS', c_tbl.SQUIRREL);
      END LOOP;
      WRITE_LOG ('DROP_CIDX_TBLS', HALO_DB_LOGGER.K_LL_DEBUG, 'END');
   END DROP_CIDX_TBLS;

   PROCEDURE DROP_VIEWS (p_Pattern IN VARCHAR2) IS
   BEGIN
      WRITE_LOG ('DROP_VIEWS', HALO_DB_LOGGER.K_LL_DEBUG, 'BEGIN');

      FOR c_tbl IN
      (
         SELECT /*+ NO_STATEMENT_QUEUING NO_CPU_COSTING NO_PARALLEL */ A.VIEW_NAME    OBJECT_NAME
         FROM   USER_VIEWS A
         WHERE  A.VIEW_NAME <> 'schema_version'
         AND    A.VIEW_NAME LIKE p_Pattern ESCAPE '\'
         ORDER BY A.VIEW_NAME
      )
      LOOP
         EXEC_NO_ERR (k_MODULE_NAME, k_PACKAGE_NAME, 'DROP_VIEWS', 'DROP VIEW "' || k_USER_NAME || '"."' || c_tbl.OBJECT_NAME || '" CASCADE CONSTRAINTS');
      END LOOP;

      WRITE_LOG ('DROP_VIEWS', HALO_DB_LOGGER.K_LL_DEBUG, 'END');
   END DROP_VIEWS;

   PROCEDURE DROP_ALL_GRANTS_TO_TABLES IS

   BEGIN
      WRITE_LOG ('DROP_ALL_GRANTS_TO_TABLES', HALO_DB_LOGGER.K_LL_DEBUG, 'Begin');

      FOR C IN (SELECT /*+ NO_STATEMENT_QUEUING NO_CPU_COSTING NO_PARALLEL */ T.TABLE_NAME OBJECT_NAME FROM USER_TABLES T)
      LOOP
         FOR C2 IN (SELECT /*+ NO_STATEMENT_QUEUING NO_CPU_COSTING NO_PARALLEL */ U.USERNAME FROM ALL_USERS U WHERE U.USERNAME <> k_USER_NAME)
         LOOP
            EXEC_NO_ERR (k_MODULE_NAME, k_PACKAGE_NAME, 'DROP_ALL_GRANTS_TO_TABLES', 'REVOKE ALL ON "' || k_USER_NAME || '"."' || C.OBJECT_NAME || '" FROM ' || C2.USERNAME || ' CASCADE CONSTRAINTS');
         END LOOP;
      END LOOP;

      WRITE_LOG ('DROP_ALL_GRANTS_TO_TABLES', HALO_DB_LOGGER.K_LL_DEBUG, 'End');
   END DROP_ALL_GRANTS_TO_TABLES;

   PROCEDURE DROP_ALL_GRANTS_TO_SEQUENCES IS

   CMD VARCHAR2 (32767 CHAR);

   BEGIN
      WRITE_LOG ('DROP_ALL_GRANTS_TO_SEQUENCES', HALO_DB_LOGGER.K_LL_DEBUG, 'Begin');

      FOR C IN (SELECT /*+ NO_STATEMENT_QUEUING NO_CPU_COSTING NO_PARALLEL */ SEQUENCE_NAME OBJECT_NAME FROM USER_SEQUENCES)
      LOOP
         FOR C2 IN (SELECT /*+ NO_STATEMENT_QUEUING NO_CPU_COSTING NO_PARALLEL */ U.USERNAME FROM ALL_USERS U WHERE U.USERNAME <> k_USER_NAME)
         LOOP
            EXEC_NO_ERR (k_MODULE_NAME, k_PACKAGE_NAME, 'DROP_ALL_GRANTS_TO_SEQUENCES', 'REVOKE ALL ON "' || k_USER_NAME || '"."' || C.OBJECT_NAME || '" FROM ' || C2.USERNAME);
         END LOOP;
      END LOOP;

      WRITE_LOG ('DROP_ALL_GRANTS_TO_SEQUENCES', HALO_DB_LOGGER.K_LL_DEBUG, 'End');
   END;

   PROCEDURE DROP_ALL_GRANTS_TO_USER (p_User IN VARCHAR2) IS

   v_sql VARCHAR2(2000);

   BEGIN
      WRITE_LOG ('DROP_ALL_GRANTS_TO_USER', HALO_DB_LOGGER.K_LL_DEBUG, 'Begin');

--      FOR C IN (SELECT SEQUENCE_NAME OBJECT_NAME FROM USER_SEQUENCES)
--      LOOP
--         FOR C2 IN (SELECT U.USERNAME FROM ALL_USERS U WHERE U.USERNAME <> k_USER_NAME)
--         LOOP
--            EXEC_NO_ERR (k_MODULE_NAME, k_PACKAGE_NAME, 'DROP_ALL_GRANTS_TO_USER', 'REVOKE ALL ON ' || k_USER_NAME || '.' || C.OBJECT_NAME || ' FROM ' || C2.USERNAME);
--         END LOOP;
--      END LOOP;

      FOR c_tbl IN
      (
         SELECT /*+ NO_STATEMENT_QUEUING NO_CPU_COSTING NO_PARALLEL */ DISTINCT
            --A."TYPE" OBJECT_TYPE,
            A.TABLE_SCHEMA, A.TABLE_NAME, A.GRANTEE
         FROM   ALL_TAB_PRIVS A
         WHERE  A.TABLE_SCHEMA = k_USER_NAME
         AND    A.TABLE_NAME <> k_USER_NAME
         --AND    A."TYPE" NOT IN ('USER')
         --ORDER BY DECODE(A."TYPE", 'PACKAGE', 1, 'TYPE', 2,  'PROCEDURE', 3,  'FUNCTION', 4,  'JAVA CLASS', 5,  'SEQUENCE', 6,  'VIEW', 7, 'TABLE', 8, 'EDITION', 9, 'QUEUE', 10,  'OPERATOR', 11, 'JAVA RESOURCE', 12,  'UNKNOWN', 13,  'DIRECTORY', 14, 'INDEXTYPE', 15, 'USER', 16)
      )
      LOOP
         v_sql := 'REVOKE ALL ON "' || c_tbl.TABLE_SCHEMA || '"."' || c_tbl.TABLE_NAME || '" FROM "' || c_tbl.GRANTEE || '"' || ' CASCADE CONSTRAINTS';
         --dbms_output.put_line (v_sql);
         --EXECUTE IMMEDIATE (v_sql);
         EXEC_NO_ERR (k_MODULE_NAME, k_PACKAGE_NAME, 'DROP_ALL_GRANTS_TO_USER', v_sql);

--         v_sql := 'REVOKE ALL ON "' || A.TABLE_SCHEMA || '"."' || A.TABLE_NAME || '" FROM "' || A.GRANTEE || '"' || ' FORCE';
--         --dbms_output.put_line (v_sql);
--         --EXECUTE IMMEDIATE (v_sql);
--         EXEC_NO_ERR (k_MODULE_NAME, k_PACKAGE_NAME, 'DROP_ALL_GRANTS_TO_USER', v_sql);
      END LOOP;

      WRITE_LOG ('DROP_ALL_GRANTS_TO_USER', HALO_DB_LOGGER.K_LL_DEBUG, 'End');
   END DROP_ALL_GRANTS_TO_USER;

   FUNCTION RND RETURN INTEGER IS
      x  PLS_INTEGER;
   BEGIN
      --dbms_random.initialize(to_number(TO_CHAR(SYSTIMESTAMP, 'MMSSFF6')));
      x := dbms_random.random;
      --dbms_random.terminate;
      RETURN x;
   END RND;

   FUNCTION RND RETURN NUMBER IS
      x  NUMBER;
   BEGIN
      --dbms_random.initialize(to_number(TO_CHAR(SYSTIMESTAMP, 'MMSSFF6')));
      dbms_random.seed(to_number(TO_CHAR(SYSTIMESTAMP, 'MMSSFF6')));
      x := dbms_random.random;
      --dbms_random.terminate;
      RETURN x;
   END RND;

   FUNCTION IS_NUMBER (p_String IN VARCHAR2) RETURN BOOLEAN DETERMINISTIC RESULT_CACHE IS
      v_new_num NUMBER;
   BEGIN
      v_new_num := TO_NUMBER(p_String);
      RETURN TRUE;
   EXCEPTION
      WHEN OTHERS THEN
         RETURN FALSE;
   END IS_NUMBER;

   FUNCTION GET_NUMBER (p_String IN VARCHAR2) RETURN NUMBER DETERMINISTIC RESULT_CACHE IS
      v_new_num NUMBER;
   BEGIN
      v_new_num := TO_NUMBER(p_String);
      RETURN v_new_num;
   EXCEPTION
      WHEN OTHERS THEN
         RETURN NULL;
   END GET_NUMBER;

   FUNCTION COUNT_OCCURRENCES (p_Char IN VARCHAR, p_String IN VARCHAR2) RETURN NUMBER DETERMINISTIC RESULT_CACHE IS
      v_result   NUMBER;
   BEGIN
      v_result := COALESCE(LENGTH(p_String) - LENGTH(REPLACE(p_String, p_Char, '')), LENGTH(p_String), 0);
      RETURN v_result;
   EXCEPTION
      WHEN OTHERS THEN
         WRITE_LOG ('COUNT_OCCURRENCES', HALO_DB_LOGGER.K_LL_WARN, 'Error counting occurrences of character ("' || p_Char || '"), within string: ' || p_String);
         RETURN NULL;
   END COUNT_OCCURRENCES;

   FUNCTION UNFORMAT_NUMBER (p_String IN VARCHAR2) RETURN NUMBER DETERMINISTIC RESULT_CACHE IS
      v_tmp             VARCHAR2(2000 CHAR);
      v_count_periods   NUMBER;
      v_count_commas    NUMBER;
      v_result          NUMBER;
   BEGIN
      v_tmp := TRIM(REPLACE(p_String, ' ', ''));

      -- Try native conversion
      BEGIN
         v_result := TO_NUMBER(v_tmp);
      EXCEPTION
         WHEN OTHERS THEN
            -- Didnt work.  See how it looks and clean the string
            v_count_commas := COUNT_OCCURRENCES (p_Char => ',', p_String => v_tmp);
            v_count_periods := COUNT_OCCURRENCES (p_Char => '.', p_String => v_tmp);

            IF (v_count_commas > 1) AND (v_count_periods <= 1) THEN
               -- English format
               v_tmp := REPLACE(v_tmp, ',', '');
            ELSIF (v_count_commas <= 1) AND (v_count_periods > 1) THEN
               -- Yurp'ean format
               v_tmp := REPLACE(v_tmp, '.', '');
               v_tmp := REPLACE(v_tmp, ',', '.');
            END IF;
      END;

      v_result := TO_NUMBER(v_tmp);

      RETURN v_result;

   EXCEPTION
      WHEN OTHERS THEN
         WRITE_LOG ('UNFORMAT_NUMBER', HALO_DB_LOGGER.K_LL_WARN, 'Cannot recognize number format: ' || p_String);
         RETURN NULL;
   END UNFORMAT_NUMBER;

   -- This is a super-clean version of TRIM
   FUNCTION SUPERTRIM (p_Term IN VARCHAR2) RETURN VARCHAR2 DETERMINISTIC IS

      v_Term   VARCHAR2(32767 CHAR) := p_Term;

   BEGIN
      -- Always replace CRLF / CR / LF with a space (even inside)
      v_Term := REPLACE(REPLACE(v_Term, CHR(13), CHR(10)), CHR(10), ' ');

      -- Remove any whitespace characters at the beginning, and end of the line; not just spaces.  (Also Tabs / CR / LF).
      -- But this one does not clean whitespace inside the string.  For that; use SUPERTRIM_INSIDE
      v_Term := REGEXP_REPLACE (v_Term, k_REGEXP_CLEAN_STR_SEARCH_TRIM, '');

      RETURN v_Term; 
   END SUPERTRIM;

   -- This is a super-clean version of TRIM
   FUNCTION SUPERTRIM_INSIDE (p_Term IN VARCHAR2) RETURN VARCHAR2 DETERMINISTIC IS

      v_Term   VARCHAR2(32767 CHAR) := p_Term;

   BEGIN
      -- SuperTrim
      v_Term := SUPERTRIM (v_Term);

      -- Replace duplicate whitespace inside with single space
      v_Term := REGEXP_REPLACE(v_Term, k_REGEXP_CLEAN_STR_SEARCH_WS, ' ');

      RETURN v_Term;
   END SUPERTRIM_INSIDE;

   -- This is a super-clean version of TRIM
   FUNCTION SUPERTRIM (p_Term IN VARCHAR2, p_Outer_Char IN VARCHAR2) RETURN VARCHAR2 DETERMINISTIC IS
      v_Term   VARCHAR2(32767 CHAR) := p_Term;
   BEGIN
      -- SuperTrim outside of quotes
      v_Term := SUPERTRIM (v_Term);

      -- Remove specified outer char (usually quotes)
      v_Term := LTRIM(RTRIM(p_Term, p_Outer_Char), p_Outer_Char);

      -- SuperTrim inside of quotes
      v_Term := SUPERTRIM (v_Term);

      RETURN v_Term; 
   END SUPERTRIM;

   FUNCTION TRIM_ELIPSIS (p_Input IN VARCHAR2, p_Max_Length IN NUMBER) RETURN VARCHAR2 DETERMINISTIC IS
      v_Input     VARCHAR2(32767 CHAR);
      v_result    VARCHAR2(32767 CHAR);
      v_abbrev    VARCHAR2(32767 CHAR);
      v_num_hid   NUMBER;
   BEGIN
      v_Input := TRIM(p_Input);
      IF LENGTH(v_Input) > p_Max_Length THEN
         v_abbrev := '...[{count} chars hidden]...';
         IF p_Max_Length > LENGTH(v_abbrev)+5+5 THEN
            -- Long enough to show chars hidden
            v_num_hid := LENGTH(v_Input) - (p_Max_Length-LENGTH(v_abbrev));
            v_result := LEFTSTR(v_Input, p_Max_Length-(LENGTH(v_abbrev)+5)) || REPLACE(v_abbrev, '{count}', FORMAT_NUMBER(v_num_hid)) || RIGHTSTR(v_Input, 5);
         ELSE
            -- Compact version
            v_result := SUBSTR(v_Input, 1, p_Max_Length-3) || '...';
         END IF;
      ELSE
         v_result := v_Input;
      END IF;

      RETURN v_result;
   END TRIM_ELIPSIS;

   FUNCTION SUPERTRIM_ELIPSIS (p_Input IN VARCHAR2, p_Max_Length IN NUMBER) RETURN VARCHAR2 DETERMINISTIC IS
      v_Input    VARCHAR2(32767 CHAR);
      v_result   VARCHAR2(32767 CHAR);
   BEGIN
      v_Input := SUPERTRIM (p_Input);
      v_result := TRIM_ELIPSIS (v_Input, p_Max_Length);
      RETURN v_result;
   END SUPERTRIM_ELIPSIS;

   -- This is the Term/string Cleaning function which must match the cleaning done in the new PI-SP, so that the cleaned terms match!
   FUNCTION CLEAN_STR (p_Term IN VARCHAR2) RETURN VARCHAR2 DETERMINISTIC IS
      v_Term   VARCHAR2(32767 CHAR) := p_Term;
   BEGIN
      v_Term := SUPERTRIM_INSIDE(REGEXP_REPLACE(v_Term, k_REGEXP_CLEAN_STR_SEARCH, ' '));
      RETURN v_Term;
   END CLEAN_STR;

   FUNCTION CLEAN_STR_U (p_Term IN VARCHAR2) RETURN VARCHAR2 DETERMINISTIC IS
   BEGIN
      RETURN UPPER(CLEAN_STR(p_Term));
   END CLEAN_STR_U;

   FUNCTION LEFTSTR (p_Term IN VARCHAR2, p_Chars IN NUMBER) RETURN VARCHAR2 DETERMINISTIC IS
      v_result   VARCHAR2(32767 CHAR);
   BEGIN
      IF (p_Term IS NOT NULL) AND (p_Chars >= 1) THEN
         v_result := SUBSTR(p_Term, 1, p_Chars);
      END IF;

      RETURN v_result;
   END LEFTSTR;

   FUNCTION RIGHTSTR (p_Term IN VARCHAR2, p_Chars IN NUMBER) RETURN VARCHAR2 DETERMINISTIC IS
      v_result   VARCHAR2(32767 CHAR);
   BEGIN
      IF (p_Term IS NOT NULL) AND (p_Chars >= 1) AND (p_Chars <= LENGTH(p_Term)) THEN
         v_result := SUBSTR(p_Term, (LENGTH(p_Term)-p_Chars) + 1, p_Chars);
      END IF;

      RETURN v_result;
   END RIGHTSTR;

   FUNCTION PAD_STR_TO_MULTIPLE (p_In_Str IN VARCHAR2, p_Multiple IN NUMBER, p_PadChar IN VARCHAR2) RETURN VARCHAR2 DETERMINISTIC IS
      v_units    NUMBER;
      v_result   VARCHAR2(32767 CHAR);
   BEGIN
      IF LENGTH(p_In_Str) MOD p_Multiple > 0 THEN
         v_units := TRUNC(LENGTH(p_In_Str)/p_Multiple) + 1;
         v_result  := RPAD(p_In_Str, v_units * p_Multiple, p_PadChar);
      END IF;

      RETURN v_result;
   END PAD_STR_TO_MULTIPLE;

   -- Wrapper without Pad Character explicitly specified
   FUNCTION PAD_STR_TO_MULTIPLE (p_In_Str IN VARCHAR2, p_Multiple IN NUMBER) RETURN VARCHAR2 DETERMINISTIC IS
   BEGIN
      RETURN PAD_STR_TO_MULTIPLE (p_In_Str => p_In_Str, p_Multiple => p_Multiple, p_PadChar => '¬');
   END PAD_STR_TO_MULTIPLE;

   PROCEDURE DROP_SCHEDULED_JOB (p_Job_Name IN VARCHAR2, p_Force IN BOOLEAN) IS
   BEGIN
      BEGIN
         WRITE_LOG ('DROP_SCHEDULED_JOB', HALO_DB_LOGGER.K_LL_DEBUG, 'Dropping job: ' || p_Job_Name || '...');
         DBMS_SCHEDULER.DROP_JOB(JOB_NAME => p_Job_Name, FORCE => p_Force);
      EXCEPTION
         WHEN OTHERS THEN
            WRITE_LOG ('DROP_SCHEDULED_JOB', HALO_DB_LOGGER.K_LL_ERROR, 'Error dropping job (error suppressed): ' || SQLERRM || CHR(13) || CHR(10) || DBMS_UTILITY.FORMAT_ERROR_BACKTRACE);
      END;
   END DROP_SCHEDULED_JOB;

   PROCEDURE DROP_SCHEDULED_JOB (p_Job_Name IN VARCHAR2) IS
   BEGIN
      BEGIN
         WRITE_LOG ('DROP_SCHEDULED_JOB', HALO_DB_LOGGER.K_LL_DEBUG, 'Dropping job: ' || p_Job_Name || '...');
         DBMS_SCHEDULER.DROP_JOB(JOB_NAME => p_Job_Name, FORCE => FALSE);
      EXCEPTION
         WHEN OTHERS THEN
            WRITE_LOG ('DROP_SCHEDULED_JOB', HALO_DB_LOGGER.K_LL_ERROR, 'Error dropping job (error suppressed): ' || SQLERRM || CHR(13) || CHR(10) || DBMS_UTILITY.FORMAT_ERROR_BACKTRACE);
      END;

      BEGIN
         WRITE_LOG ('DROP_SCHEDULED_JOB', HALO_DB_LOGGER.K_LL_DEBUG, 'Force Dropping job: ' || p_Job_Name || '...');
         DBMS_SCHEDULER.DROP_JOB(JOB_NAME => p_Job_Name, FORCE => TRUE);
      EXCEPTION
         WHEN OTHERS THEN
            WRITE_LOG ('DROP_SCHEDULED_JOB', HALO_DB_LOGGER.K_LL_ERROR, 'Error force dropping job (error suppressed): ' || SQLERRM || CHR(13) || CHR(10) || DBMS_UTILITY.FORMAT_ERROR_BACKTRACE);
      END;
   END DROP_SCHEDULED_JOB;

   --start_date      => TO_TIMESTAMP_TZ('2023/04/19 20:30:00.000000 +01:00','yyyy/mm/dd hh24:mi:ss.ff tzh:tzm')
   --start_date      => CAST(trunc(sysdate, 'YEAR')+2/24 AS TIMESTAMP) at time zone 'Europe/Berlin'
   --repeat_interval => 'FREQ=DAILY;INTERVAL=1'
   --'freq=daily; byhour=6; byminute=0; bysecond=0;'
   --'freq=hourly;'

   PROCEDURE JOB_SCHEDULE_DAILY (p_Job_Name IN VARCHAR2) IS

   BEGIN
      DBMS_SCHEDULER.SET_ATTRIBUTE
      (
         name      => p_Job_Name,
         attribute => 'REPEAT_INTERVAL',
         value     => 'FREQ=DAILY;INTERVAL=1'
      );
   END JOB_SCHEDULE_DAILY;

   PROCEDURE JOB_SCHEDULE_HOURLY (p_Job_Name IN VARCHAR2) IS

   BEGIN
      DBMS_SCHEDULER.SET_ATTRIBUTE
      (
         name      => p_Job_Name,
         attribute => 'REPEAT_INTERVAL',
         value     => 'FREQ=HOURLY;INTERVAL=1'
      );
   END JOB_SCHEDULE_HOURLY;

   PROCEDURE JOB_SCHEDULE (p_Job_Name IN VARCHAR2, p_Job_Action IN VARCHAR2, p_Job_Type IN VARCHAR2, p_Auto_Drop IN BOOLEAN, p_Start_Date IN TIMESTAMP, p_Repeat_Interval IN VARCHAR2) IS
   BEGIN
      DROP_SCHEDULED_JOB (p_Job_Name);

      WRITE_LOG ('JOB_SCHEDULE', HALO_DB_LOGGER.K_LL_DEBUG, 'Creating job: ' || p_Job_Name || '...');
      DBMS_SCHEDULER.CREATE_JOB
      (
         job_name             => p_Job_Name,
         job_type             => NVL(p_Job_Type, 'PLSQL_BLOCK'),
         job_action           => p_Job_Action,
         start_date           => p_Start_Date,
         repeat_interval      => p_Repeat_Interval,
         end_date             => NULL,
         auto_drop            => p_Auto_Drop,
         enabled              => FALSE,
         comments             => 'Job created by procedure on ' || to_char(current_timestamp, 'rrrrmmddhh24miss')  --v1.10
      );
   END JOB_SCHEDULE;

   -- Overload
   PROCEDURE JOB_SCHEDULE (p_Job_Name IN VARCHAR2, p_Job_Action IN VARCHAR2, p_Job_Type IN VARCHAR2, p_Auto_Drop IN BOOLEAN, p_Start_Date IN TIMESTAMP) IS
   BEGIN
      JOB_SCHEDULE (p_Job_Name => p_Job_Name, p_Job_Action => p_Job_Action, p_Job_Type => p_Job_Type, p_Auto_Drop => p_Auto_Drop, p_Start_Date => p_Start_Date, p_Repeat_Interval => NULL);
   END JOB_SCHEDULE;

   -- Overload
   PROCEDURE JOB_SCHEDULE (p_Job_Name IN VARCHAR2, p_Job_Action IN VARCHAR2, p_Job_Type IN VARCHAR2, p_Auto_Drop IN BOOLEAN) IS
   BEGIN
      JOB_SCHEDULE (p_Job_Name => p_Job_Name, p_Job_Action => p_Job_Action, p_Job_Type => p_Job_Type, p_Auto_Drop => p_Auto_Drop, p_Start_Date => NULL, p_Repeat_Interval => NULL);
   END JOB_SCHEDULE;

   -- Overload
   PROCEDURE JOB_SCHEDULE (p_Job_Name IN VARCHAR2, p_Job_Action IN VARCHAR2, p_Job_Type IN VARCHAR2) IS
   BEGIN
      JOB_SCHEDULE (p_Job_Name => p_Job_Name, p_Job_Action => p_Job_Action, p_Job_Type => p_Job_Type, p_Auto_Drop => FALSE, p_Start_Date => NULL, p_Repeat_Interval => NULL);
   END JOB_SCHEDULE;

   PROCEDURE START_SCHEDULED_JOB (p_Job_Name IN VARCHAR2, p_Raise_Exceptions IN BOOLEAN) IS
   BEGIN
      WRITE_LOG ('START_SCHEDULED_JOB', HALO_DB_LOGGER.K_LL_DEBUG, 'Starting scheduled job: ' || p_Job_Name || '...');
      DBMS_SCHEDULER.RUN_JOB
      (
         JOB_NAME            => p_Job_Name,
         USE_CURRENT_SESSION => FALSE
      );
      WRITE_LOG ('START_SCHEDULED_JOB', HALO_DB_LOGGER.K_LL_DEBUG, 'Started scheduled job: ' || p_Job_Name);
   EXCEPTION
      WHEN OTHERS THEN
         IF SQLCODE = -27478 THEN
            -- Job is already running!
            WRITE_LOG ('START_SCHEDULED_JOB', HALO_DB_LOGGER.K_LL_WARN, 'Scheduled Job (' || p_Job_Name || ') is already running!');
            IF p_Raise_Exceptions THEN
               RAISE;
            END IF;
         ELSE
            -- Unhandled exception
            WRITE_LOG ('START_SCHEDULED_JOB', HALO_DB_LOGGER.K_LL_ERROR, 'Unhandled exception: ' || SQLERRM || CHR(13) || CHR(10) || DBMS_UTILITY.FORMAT_ERROR_BACKTRACE);
            RAISE;
         END IF;
   END START_SCHEDULED_JOB;

   PROCEDURE START_SCHEDULED_JOB (p_Job_Name IN VARCHAR2) IS
   BEGIN
      START_SCHEDULED_JOB (p_Job_Name => p_Job_Name, p_Raise_Exceptions => TRUE);
   END START_SCHEDULED_JOB;

   PROCEDURE STOP_SCHEDULED_JOB (p_Job_Name IN VARCHAR2, p_Force IN BOOLEAN) IS
   BEGIN
      WRITE_LOG ('STOP_SCHEDULED_JOB', HALO_DB_LOGGER.K_LL_DEBUG, 'Stopping scheduled job: ' || p_Job_Name || '...');
      DBMS_SCHEDULER.STOP_JOB (JOB_NAME => p_Job_Name, FORCE => p_Force);
      WRITE_LOG ('STOP_SCHEDULED_JOB', HALO_DB_LOGGER.K_LL_DEBUG, 'Stopped scheduled job: ' || p_Job_Name);
   EXCEPTION
      WHEN OTHERS THEN
         WRITE_LOG ('STOP_SCHEDULED_JOB', HALO_DB_LOGGER.K_LL_ERROR, 'Unhandled exception: ' || SQLERRM || CHR(13) || CHR(10) || DBMS_UTILITY.FORMAT_ERROR_BACKTRACE);
         RAISE;
   END STOP_SCHEDULED_JOB;

   PROCEDURE STOP_SCHEDULED_JOB (p_Job_Name IN VARCHAR2) IS
   BEGIN
      STOP_SCHEDULED_JOB (p_Job_Name => p_Job_Name, p_Force => FALSE);
      STOP_SCHEDULED_JOB (p_Job_Name => p_Job_Name, p_Force => TRUE);
   END STOP_SCHEDULED_JOB;

   PROCEDURE STOP_ALL_SCHEDULER_JOBS IS
   BEGIN
      WRITE_LOG ('STOP_ALL_SCHEDULER_JOBS', HALO_DB_LOGGER.K_LL_DEBUG, 'Stopping scheduled jobs...');

      -- Find all Scheduler jobs [which are running]
      FOR c_job IN
      (
         SELECT JOB_NAME
         FROM   USER_SCHEDULER_JOBS
         WHERE  STATE = 'RUNNING'
      )
      LOOP
         -- Kill normally
         BEGIN
            WRITE_LOG ('STOP_ALL_SCHEDULER_JOBS', HALO_DB_LOGGER.K_LL_DEBUG, 'Stopping scheduled job: ' || c_job.JOB_NAME || '...');
            DBMS_SCHEDULER.STOP_JOB (JOB_NAME => c_job.Job_Name, FORCE => FALSE);
         EXCEPTION
            WHEN OTHERS THEN
               WRITE_LOG ('STOP_ALL_SCHEDULER_JOBS', HALO_DB_LOGGER.K_LL_ERROR, 'Unable to stop Scheduled Job ' || c_job.JOB_NAME || ': ' || SQLERRM || CHR(13) || CHR(10) || DBMS_UTILITY.FORMAT_ERROR_BACKTRACE);
         END;
      END LOOP;

      -- Find all Scheduler jobs [which are STILL running]
      FOR c_job IN
      (
         SELECT JOB_NAME
         FROM   USER_SCHEDULER_JOBS
         WHERE  STATE = 'RUNNING'
      )
      LOOP
         -- Kill with force
         BEGIN
            WRITE_LOG ('STOP_ALL_SCHEDULER_JOBS', HALO_DB_LOGGER.K_LL_DEBUG, 'Force stopping scheduled job: ' || c_job.JOB_NAME || '...');
            DBMS_SCHEDULER.STOP_JOB (JOB_NAME => c_job.Job_Name, FORCE => TRUE);
         EXCEPTION
            WHEN OTHERS THEN
               WRITE_LOG ('STOP_ALL_SCHEDULER_JOBS', HALO_DB_LOGGER.K_LL_ERROR, 'Unable to force stop Scheduled Job ' || c_job.JOB_NAME || ': ' || SQLERRM || CHR(13) || CHR(10) || DBMS_UTILITY.FORMAT_ERROR_BACKTRACE);
         END;
      END LOOP;
   END STOP_ALL_SCHEDULER_JOBS;

   PROCEDURE DISABLE_ALL_SCHEDULER_JOBS IS
   BEGIN
      WRITE_LOG ('DISABLE_ALL_SCHEDULER_JOBS', HALO_DB_LOGGER.K_LL_DEBUG, 'Disabling scheduled jobs...');

      -- Find all Scheduler jobs [which are not disabled]
      FOR c_job IN
      (
         SELECT JOB_NAME
         FROM   USER_SCHEDULER_JOBS
         WHERE  STATE <> 'DISABLED'
      )
      LOOP
         -- Disable normally
         BEGIN
            WRITE_LOG ('STOP_ALL_SCHEDULER_JOBS', HALO_DB_LOGGER.K_LL_DEBUG, 'Disabling scheduled job: ' || c_job.JOB_NAME || '...');
            DBMS_SCHEDULER.DISABLE (NAME => c_job.Job_Name, FORCE => FALSE);
         EXCEPTION
            WHEN OTHERS THEN
               WRITE_LOG ('STOP_ALL_SCHEDULER_JOBS', HALO_DB_LOGGER.K_LL_ERROR, 'Unable to disable Scheduled Job ' || c_job.JOB_NAME || ': ' || SQLERRM || CHR(13) || CHR(10) || DBMS_UTILITY.FORMAT_ERROR_BACKTRACE);
         END;
      END LOOP;

      -- Find all Scheduler jobs [which are STILL not disabled]
      FOR c_job IN
      (
         SELECT JOB_NAME
         FROM   USER_SCHEDULER_JOBS
         WHERE  STATE <> 'DISABLED'
      )
      LOOP
         -- Disable with force
         BEGIN
            WRITE_LOG ('STOP_ALL_SCHEDULER_JOBS', HALO_DB_LOGGER.K_LL_DEBUG, 'Force disabling scheduled job: ' || c_job.JOB_NAME || '...');
            DBMS_SCHEDULER.DISABLE (NAME => c_job.Job_Name, FORCE => TRUE);
         EXCEPTION
            WHEN OTHERS THEN
               WRITE_LOG ('STOP_ALL_SCHEDULER_JOBS', HALO_DB_LOGGER.K_LL_ERROR, 'Unable to force disable Scheduled Job ' || c_job.JOB_NAME || ': ' || SQLERRM || CHR(13) || CHR(10) || DBMS_UTILITY.FORMAT_ERROR_BACKTRACE);
         END;
      END LOOP;
   END DISABLE_ALL_SCHEDULER_JOBS;

   FUNCTION GET_MY_SID RETURN NUMBER IS
      v_Result   NUMBER;
   BEGIN
      -- Get my SID
      EXECUTE IMMEDIATE 'SELECT S.SID FROM SYS.GV_$SESSION S WHERE S.SID = (SELECT MS.SID FROM SYS.V_$MYSTAT MS WHERE ROWNUM=1)' INTO v_Result;

      -- Plan B
      IF v_Result IS NULL THEN
         EXECUTE IMMEDIATE 'SELECT MS.SID FROM SYS.V_$MYSTAT MS WHERE ROWNUM=1' INTO v_Result;
      END IF;

      -- Plan C
      IF v_Result IS NULL THEN
         v_Result := SYS_CONTEXT ('USERENV','SID');
      END IF;

      RETURN v_Result;

   EXCEPTION
      WHEN OTHERS THEN
         WRITE_LOG ('GET_MY_SID', HALO_DB_LOGGER.K_LL_ERROR, 'Unhandled exception: ' || SQLERRM || CHR(13) || CHR(10) || DBMS_UTILITY.FORMAT_ERROR_BACKTRACE);
         RAISE;
   END GET_MY_SID;

   FUNCTION GET_MY_SERIAL RETURN NUMBER IS
      v_Result   NUMBER;
   BEGIN
      -- Get my Serial
      EXECUTE IMMEDIATE 'SELECT S.SERIAL# FROM SYS.GV_$SESSION S WHERE S.SID = (SELECT MS.SID FROM SYS.V_$MYSTAT MS WHERE ROWNUM=1)' INTO v_Result;

      RETURN v_Result;
   EXCEPTION
      WHEN OTHERS THEN
         WRITE_LOG ('GET_MY_SID', HALO_DB_LOGGER.K_LL_ERROR, 'Unhandled exception: ' || SQLERRM || CHR(13) || CHR(10) || DBMS_UTILITY.FORMAT_ERROR_BACKTRACE);
         RAISE;
   END GET_MY_SERIAL;

   PROCEDURE KILL_SESSION_RDS (p_SID IN NUMBER, p_Serial IN NUMBER) IS
      v_sql   VARCHAR2(32767 CHAR);
   BEGIN
      BEGIN
         -- Requires Grant:   GRANT EXECUTE ON RDSADMIN.RDSADMIN_UTIL TO HALODB;
         --RDSADMIN.RDSADMIN_UTIL.KILL (SID => p_SID, SERIAL => p_Serial, METHOD => 'IMMEDIATE');
         v_sql := 'RDSADMIN.RDSADMIN_UTIL.KILL (SID => :1, SERIAL => :2, METHOD => ''IMMEDIATE'')';
         EXECUTE IMMEDIATE v_sql USING p_SID, p_Serial;
      EXCEPTION
         WHEN OTHERS THEN
            WRITE_LOG ('KILL_SESSION_RDS', HALO_DB_LOGGER.K_LL_ERROR, 'Error killing session using command: "' || v_sql || '" (IMMEDIATE); Exception occurred: ' || SQLERRM || CHR(13) || CHR(10) || DBMS_UTILITY.FORMAT_ERROR_BACKTRACE);
      END;

      BEGIN
         -- Requires Grant:   GRANT EXECUTE ON RDSADMIN.RDSADMIN_UTIL TO HALODB;
         --RDSADMIN.RDSADMIN_UTIL.KILL (SID => p_SID, SERIAL => p_Serial, METHOD => 'PROCESS');
         v_sql := 'RDSADMIN.RDSADMIN_UTIL.KILL (SID => :1, SERIAL => :2, METHOD => ''PROCESS'')';
         EXECUTE IMMEDIATE v_sql USING p_SID, p_Serial;
      EXCEPTION
         WHEN OTHERS THEN
            WRITE_LOG ('KILL_SESSION_RDS', HALO_DB_LOGGER.K_LL_ERROR, 'Error killing session using command: "' || v_sql || '" (PROCESS); Exception occurred: ' || SQLERRM || CHR(13) || CHR(10) || DBMS_UTILITY.FORMAT_ERROR_BACKTRACE);
      END;
   END KILL_SESSION_RDS;

   PROCEDURE KILL_SESSION_STD (p_SID IN NUMBER, p_Serial IN NUMBER) IS
      v_sql   VARCHAR2(32767 CHAR);
   BEGIN
      -- ALTER SYSTEM KILL SESSION 'sid,serial#';
      v_sql := 'ALTER SYSTEM KILL SESSION ''' || p_SID || ',' || p_Serial || '''';
      EXECUTE IMMEDIATE (v_sql);
   EXCEPTION
      WHEN OTHERS THEN
         WRITE_LOG ('KILL_SESSION_RDS', HALO_DB_LOGGER.K_LL_ERROR, 'Error killing session using command: "' || v_sql || '" exception occurred: ' || SQLERRM || CHR(13) || CHR(10) || DBMS_UTILITY.FORMAT_ERROR_BACKTRACE);
   END KILL_SESSION_STD;

   PROCEDURE KILL_SESSION (p_SID IN NUMBER, p_Serial IN NUMBER) IS
   BEGIN
      IF k_USING_AMAZON_RDS THEN
         KILL_SESSION_RDS (p_SID => p_SID, p_Serial => p_Serial);
      ELSE
         KILL_SESSION_STD (p_SID => p_SID, p_Serial => p_Serial);
      END IF;
   END KILL_SESSION;

   PROCEDURE KILL_ALL_SESSIONS IS
      v_my_sid      NUMBER;
      v_my_serial   NUMBER;
      c_sess        SYS_REFCURSOR;
      TYPE t_sess_rec IS RECORD 
      (
         THE_SID      NUMBER,
         THE_SERIAL   NUMBER
      );
      v_sess_rec    t_sess_rec;
   BEGIN
      -- Get My SID and My Serial#
      v_my_sid := GET_MY_SID;
      v_my_serial := GET_MY_SERIAL;

      -- GRANT SELECT ON SYS.GV_$SESSION TO HALODB;
      --S.SID || '','' || S.SERIAL# AS KILL_THIS
      OPEN c_sess FOR
      '   SELECT S.SID AS THE_SID, S.SERIAL# AS THE_SERIAL' ||
      '   FROM   SYS.GV_$SESSION S' ||   
      '   WHERE  S.TYPE != ''BACKGROUND''' ||
      '   AND (S.SID, S.SERIAL#) NOT IN ((' || to_char(v_my_sid) || ', ' || to_char(v_my_serial) || '))' ||
      '   ORDER BY' ||
      '      CASE USERNAME' ||
      '         WHEN ''HALODB'' THEN ''1''' ||
      '         WHEN ''RDSADMIN'' THEN ''3''' ||
      '         WHEN ''INSIFEROOT'' THEN ''4''' ||
      '         WHEN ''SYSTEM'' THEN ''5''' ||
      '         WHEN ''SYS'' THEN ''6''' ||
      '         ELSE ''2:'' || USERNAME' ||
      '      END,' ||
      '      S.SQL_ID NULLS LAST';

      -- Kill ALL Sessions
      LOOP
         FETCH c_sess INTO v_sess_rec;
         EXIT WHEN c_sess%NOTFOUND;
         KILL_SESSION (p_SID => v_sess_rec.THE_SID, p_Serial => v_sess_rec.THE_SERIAL);
      END LOOP;

      CLOSE c_sess;

   END KILL_ALL_SESSIONS;

   FUNCTION GET_LOCK_COUNT (p_Object_Name IN VARCHAR2) RETURN NUMBER IS

      v_count   NUMBER;

   BEGIN
      -- BUG:  No access to V$ tables.  See alternative described at: https://asktom.oracle.com/pls/apex/f?p=100:11:::::P11_QUESTION_ID:77579471985961
      EXECUTE IMMEDIATE 'SELECT COUNT(1) FROM V$LOCKED_OBJECT A JOIN V$SESSION B ON B.SID = A.SESSION_ID JOIN ALL_OBJECTS C ON A.OBJECT_ID = C.OBJECT_ID WHERE UPPER(C.OBJECT_NAME) = UPPER(p_Object_Name)' INTO v_count;

      RETURN v_count;
   EXCEPTION
      WHEN OTHERS THEN
         WRITE_LOG ('GET_LOCK_COUNT', HALO_DB_LOGGER.K_LL_ERROR, 'Unhandled exception, getting lock count for table (' || p_Object_Name || '): ' || SQLERRM || CHR(13) || CHR(10) || DBMS_UTILITY.FORMAT_ERROR_BACKTRACE);
         RETURN NULL;
   END GET_LOCK_COUNT;

   -- Kill everything else, except this session and the job
   PROCEDURE KILL_OTHERS (p_Except_Pattern IN VARCHAR2) IS
      v_my_sid      NUMBER;
      v_my_serial   NUMBER;
      c_sess        SYS_REFCURSOR;
      TYPE t_sess_rec IS RECORD 
      (
         THE_SID      NUMBER,
         THE_SERIAL   NUMBER
      );
      v_sess_rec    t_sess_rec;
      v_Sql         VARCHAR2(4000 CHAR);
   BEGIN
      -- Get My SID and My Serial#
      v_my_sid := GET_MY_SID;
      v_my_serial := GET_MY_SERIAL;

      -- Prepare SQL
      v_Sql :=
      '   SELECT S.SID AS THE_SID, S.SERIAL# AS THE_SERIAL ' ||
      '   FROM   SYS.GV_$SESSION S ' ||   
      '   WHERE  (S.SID, S.SERIAL#) NOT IN ((' || to_char(v_my_sid) || ', ' || to_char(v_my_serial) || '))' ||
      '   AND    (UPPER(NVL(S.ACTION, ''-1'')) NOT LIKE ''' || UPPER(TRIM(p_Except_Pattern)) || ''' ESCAPE ''\'')';
      dbms_output.put_line (v_Sql);

      OPEN c_sess FOR v_Sql;

      -- Kill ALL Sessions
      LOOP
         FETCH c_sess INTO v_sess_rec;
         EXIT WHEN c_sess%NOTFOUND;
         dbms_output.put_line ('Killing Session:  SID=' || v_sess_rec.THE_SID || ', Serial=' || v_sess_rec.THE_SERIAL);
         HALO_DB_UTIL.KILL_SESSION (p_SID => v_sess_rec.THE_SID, p_Serial => v_sess_rec.THE_SERIAL);
      END LOOP;

      CLOSE c_sess;
   END KILL_OTHERS;

   -- Kills everything so you can work again
   PROCEDURE NUCLEAR_OPTION IS
   BEGIN
      EXEC_NO_ERR (k_MODULE_NAME, k_PACKAGE_NAME, 'NUCLEAR_OPTION', 'ALTER SYSTEM SET MAX_PARALLEL_SERVERS=2000;');
      EXEC_NO_ERR (k_MODULE_NAME, k_PACKAGE_NAME, 'NUCLEAR_OPTION', 'ALTER SYSTEM SET PROCESSES=2000;');
      EXEC_NO_ERR (k_MODULE_NAME, k_PACKAGE_NAME, 'NUCLEAR_OPTION', 'ALTER SYSTEM SET TRANSACTIONS=2000;');
      EXEC_NO_ERR (k_MODULE_NAME, k_PACKAGE_NAME, 'NUCLEAR_OPTION', 'ALTER SYSTEM SET SESSIONS=2000;');
      EXEC_NO_ERR (k_MODULE_NAME, k_PACKAGE_NAME, 'NUCLEAR_OPTION', 'ALTER SYSTEM SET JOB_QUEUE_PROCESSES=2000;');  -- Not on RDS
      DISABLE_ALL_SCHEDULER_JOBS;
      DISABLE_SCHEDULER;
      STOP_ALL_SCHEDULER_JOBS;
      DISABLE_ALL_SCHEDULER_JOBS;
      STOP_ALL_SCHEDULER_JOBS;
      DISABLE_TRACE;
      KILL_ALL_SESSIONS;
      ENABLE_SCHEDULED_JOB ('SCHEDULE_JOB_DB_LOG_CLEAN');
   END NUCLEAR_OPTION;

   PROCEDURE ENABLE_SCHEDULED_JOB (p_Job_Name IN VARCHAR2) IS
   BEGIN
      WRITE_LOG ('ENABLE_SCHEDULED_JOB', HALO_DB_LOGGER.K_LL_DEBUG, 'Enabling scheduled job: ' || p_Job_Name || '...');
      DBMS_SCHEDULER.ENABLE (NAME => p_Job_Name);
      WRITE_LOG ('ENABLE_SCHEDULED_JOB', HALO_DB_LOGGER.K_LL_INFO, 'Enabling scheduled job: ' || p_Job_Name || '...   ...Done!');
   EXCEPTION
      WHEN OTHERS THEN
         WRITE_LOG ('ENABLE_SCHEDULED_JOB', HALO_DB_LOGGER.K_LL_ERROR, 'Unhandled exception: ' || SQLERRM || CHR(13) || CHR(10) || DBMS_UTILITY.FORMAT_ERROR_BACKTRACE);
         RAISE;
   END ENABLE_SCHEDULED_JOB;

   PROCEDURE DISABLE_SCHEDULED_JOB (p_Job_Name IN VARCHAR2, p_Force IN BOOLEAN) IS
   BEGIN
      WRITE_LOG ('DISABLE_SCHEDULED_JOB', HALO_DB_LOGGER.K_LL_DEBUG, 'Disabling scheduled job: ' || p_Job_Name || '...');
      DBMS_SCHEDULER.DISABLE (NAME => p_Job_Name, FORCE => p_Force);
      WRITE_LOG ('DISABLE_SCHEDULED_JOB', HALO_DB_LOGGER.K_LL_INFO, 'Disabling scheduled job: ' || p_Job_Name || '...   ...Done!');
   EXCEPTION
      WHEN OTHERS THEN
         WRITE_LOG ('DISABLE_SCHEDULED_JOB', HALO_DB_LOGGER.K_LL_ERROR, 'Unhandled exception: ' || SQLERRM || CHR(13) || CHR(10) || DBMS_UTILITY.FORMAT_ERROR_BACKTRACE);
   END DISABLE_SCHEDULED_JOB;

   PROCEDURE DISABLE_SCHEDULED_JOB (p_Job_Name IN VARCHAR2) IS
   BEGIN
      DISABLE_SCHEDULED_JOB (p_Job_Name => p_Job_Name, p_Force => FALSE);
      DISABLE_SCHEDULED_JOB (p_Job_Name => p_Job_Name, p_Force => TRUE);
   END DISABLE_SCHEDULED_JOB;

   PROCEDURE DISABLE_SCHEDULED_JOBS (p_Pattern IN VARCHAR2, p_Force IN BOOLEAN, p_Except IN VARCHAR2) IS
   BEGIN
      WRITE_LOG ('DISABLE_SCHEDULED_JOBS', HALO_DB_LOGGER.K_LL_DEBUG, 'Disabling scheduled jobs: ' || p_Pattern || '...');

      FOR c_job IN
      (
         SELECT DISTINCT J.JOB_NAME
         FROM   USER_SCHEDULER_JOBS J
         WHERE  J.SCHEDULE_TYPE <> 'ONCE'
         AND    J.ENABLED = 'TRUE'
         AND    J.JOB_NAME LIKE NVL(p_Pattern, J.JOB_NAME) ESCAPE '\'
         AND    J.JOB_NAME NOT LIKE p_Except ESCAPE '\'
         ORDER BY J.JOB_NAME
      )
      LOOP
         DISABLE_SCHEDULED_JOB (p_Job_Name => c_job.JOB_NAME, p_Force => p_Force);
      END LOOP;

      WRITE_LOG ('DISABLE_SCHEDULED_JOBS', HALO_DB_LOGGER.K_LL_INFO, 'Disabling scheduled jobs, with pattern: ' || p_Pattern || ' (except ' || p_Except || ')...   ...Done!');
   EXCEPTION
      WHEN OTHERS THEN
         WRITE_LOG ('DISABLE_SCHEDULED_JOBS', HALO_DB_LOGGER.K_LL_ERROR, 'Unhandled exception: ' || SQLERRM || CHR(13) || CHR(10) || DBMS_UTILITY.FORMAT_ERROR_BACKTRACE);
   END DISABLE_SCHEDULED_JOBS;

   PROCEDURE DISABLE_SCHEDULED_JOBS (p_Pattern IN VARCHAR2, p_Force IN BOOLEAN) IS
   BEGIN
      WRITE_LOG ('DISABLE_SCHEDULED_JOBS', HALO_DB_LOGGER.K_LL_DEBUG, 'Disabling scheduled jobs: ' || p_Pattern || '...');

      FOR c_job IN
      (
         SELECT DISTINCT J.JOB_NAME
         FROM   USER_SCHEDULER_JOBS J
         WHERE  J.SCHEDULE_TYPE <> 'ONCE'
         AND    J.ENABLED = 'TRUE'
         AND    J.JOB_NAME LIKE NVL(p_Pattern, J.JOB_NAME) ESCAPE '\'
         ORDER BY J.JOB_NAME
      )
      LOOP
         DISABLE_SCHEDULED_JOB (p_Job_Name => c_job.JOB_NAME, p_Force => p_Force);
      END LOOP;

      WRITE_LOG ('DISABLE_SCHEDULED_JOBS', HALO_DB_LOGGER.K_LL_INFO, 'Disabling scheduled jobs, with pattern: ' || p_Pattern || '...   ...Done!');
   EXCEPTION
      WHEN OTHERS THEN
         WRITE_LOG ('DISABLE_SCHEDULED_JOBS', HALO_DB_LOGGER.K_LL_ERROR, 'Unhandled exception: ' || SQLERRM || CHR(13) || CHR(10) || DBMS_UTILITY.FORMAT_ERROR_BACKTRACE);
   END DISABLE_SCHEDULED_JOBS;

   PROCEDURE DISABLE_SCHEDULED_JOBS (p_Pattern IN VARCHAR2) IS
   BEGIN
      DISABLE_SCHEDULED_JOBS (p_Pattern => p_Pattern, p_Force => FALSE);
   END DISABLE_SCHEDULED_JOBS;

   PROCEDURE BACKUP_STATS (p_Tablename IN VARCHAR2) IS

   PRAGMA AUTONOMOUS_TRANSACTION;

   BEGIN
      WRITE_LOG ('BACKUP_STATS', HALO_DB_LOGGER.K_LL_DEBUG, 'Backing up stats for table: ' || k_USER_NAME || '.' || p_Tablename);

      -- Check the table exists - throw an exception if it doesnt
      IF NOT TABLE_EXISTS(p_Tablename) THEN
         RAISE EX_INVALID_TABLENAME;
      END IF;

      -- Get table's stats into a temporary table k_TBL_STATS_TMP_EXPORT (Oracle format)
      IF TABLE_EXISTS(k_TBL_STATS_TMP_EXPORT) THEN
         TRUNCATE_AND_ANALYZE(k_TBL_STATS_TMP_EXPORT);
      ELSE
         WRITE_LOG ('BACKUP_STATS', HALO_DB_LOGGER.K_LL_DEBUG, 'Creating stats table: ' || k_USER_NAME || '.' || k_TBL_STATS_TMP_EXPORT);
         DBMS_STATS.create_stat_table(k_USER_NAME, k_TBL_STATS_TMP_EXPORT);
      END IF;
      WRITE_LOG ('BACKUP_STATS', HALO_DB_LOGGER.K_LL_DEBUG, 'Exporting stats from table: ' || k_USER_NAME || '.' || k_TBL_STATS_TMP_EXPORT);
      DBMS_STATS.export_table_stats(k_USER_NAME, p_Tablename, NULL, k_TBL_STATS_TMP_EXPORT);

      -- Create table stats snapshot (permanent) table, if it doesnt exist already
      IF NOT TABLE_EXISTS(k_TBL_STATS_EXPORT) THEN
         WRITE_LOG ('BACKUP_STATS', HALO_DB_LOGGER.K_LL_DEBUG, 'Creating stats table: ' || k_USER_NAME || '.' || k_TBL_STATS_EXPORT);
         EXECUTE IMMEDIATE(
            'CREATE /*+ NO_STATEMENT_QUEUING NO_PARALLEL */ TABLE "' || k_USER_NAME || '"."' || k_TBL_STATS_EXPORT || '" ' ||
            '( ' ||
            '  OWNER       VARCHAR2(40 CHAR), ' ||
            '  TABLE_NAME  VARCHAR2(40 CHAR), ' ||
            '  STATID   VARCHAR2(30 BYTE), ' ||
            '  TYPE     CHAR(1 BYTE), ' ||
            '  VERSION  NUMBER, ' ||
            '  FLAGS    NUMBER, ' ||
            '  C1       VARCHAR2(30 BYTE), ' ||
            '  C2       VARCHAR2(30 BYTE), ' ||
            '  C3       VARCHAR2(30 BYTE), ' ||
            '  C4       VARCHAR2(30 BYTE), ' ||
            '  C5       VARCHAR2(30 BYTE), ' ||
            '  N1       NUMBER, ' ||
            '  N2       NUMBER, ' ||
            '  N3       NUMBER, ' ||
            '  N4       NUMBER, ' ||
            '  N5       NUMBER, ' ||
            '  N6       NUMBER, ' ||
            '  N7       NUMBER, ' ||
            '  N8       NUMBER, ' ||
            '  N9       NUMBER, ' ||
            '  N10      NUMBER, ' ||
            '  N11      NUMBER, ' ||
            '  N12      NUMBER, ' ||
            '  D1       DATE, ' ||
            '  R1       RAW(32), ' ||
            '  R2       RAW(32), ' ||
            '  CH1      VARCHAR2(1000 BYTE), ' ||
            '  CL1      CLOB ' ||
            ') ' ||
            'LOGGING ' ||
            'NOCOMPRESS ' ||
            'NOCACHE ' ||
            'NOPARALLEL ' ||
            'MONITORING');

         WRITE_LOG ('BACKUP_STATS', HALO_DB_LOGGER.K_LL_DEBUG, 'Creating index on stats table: ' || k_USER_NAME || '.' || k_TBL_STATS_EXPORT);
         EXECUTE IMMEDIATE (
            'CREATE /*+ NO_STATEMENT_QUEUING NO_PARALLEL */ INDEX "' || k_USER_NAME || '"."IDX_' || k_TBL_STATS_EXPORT || '" ON "' || k_USER_NAME || '"."' || k_TBL_STATS_EXPORT || '" ' ||
            '(STATID, TYPE, C5, C1, C2, C3, C4, VERSION) ' ||
            'LOGGING ' ||
            'NOPARALLEL'
         );
      END IF;

      -- Delete the stats snapshot data from the permanent backup table, under the table's owner and name
      -- It is dynamic SQL here because the table may not exist
      WRITE_LOG ('BACKUP_STATS', HALO_DB_LOGGER.K_LL_DEBUG, 'Deleting stats table: ' || k_USER_NAME || '.' || k_TBL_STATS_EXPORT);
      EXECUTE IMMEDIATE (
         'DELETE /*+ NO_STATEMENT_QUEUING NO_CPU_COSTING NO_PARALLEL */ ' ||
         'FROM  "' || k_TBL_STATS_EXPORT || '" TGT ' ||
         'WHERE TGT.OWNER = ''' || k_USER_NAME || ''' ' ||
         'AND   TGT.TABLE_NAME = ''' || p_Tablename || ''''
      );

      -- Really back up the stats in a more permanent backup table
      -- It is dynamic SQL here because the table may not exist
      WRITE_LOG ('BACKUP_STATS', HALO_DB_LOGGER.K_LL_DEBUG, 'Backing up stats from ' || k_USER_NAME || '.' || k_TBL_STATS_TMP_EXPORT || ' into table: ' || k_USER_NAME || '.' || k_TBL_STATS_EXPORT);
      EXECUTE IMMEDIATE (
         'INSERT /*+ NO_STATEMENT_QUEUING NO_CPU_COSTING NO_PARALLEL */ INTO "' || k_USER_NAME || '"."' || k_TBL_STATS_EXPORT || '" TGT ' ||
         'SELECT /*+ NO_STATEMENT_QUEUING NO_CPU_COSTING NO_PARALLEL */ ''' || k_USER_NAME || ''' OWNER, ''' || p_Tablename || ''' TABLE_NAME, STATID, TYPE, VERSION, FLAGS, C1, C2, C3, C4, C5, N1, N2, N3, N4, N5, N6, N7, N8, N9, N10, N11, N12, D1, R1, R2, CH1, CL1 ' ||
         'FROM "' || k_TBL_STATS_TMP_EXPORT || '" SRC'
      );

      -- Truncate the temporary table
      TRUNCATE_AND_ANALYZE(k_TBL_STATS_TMP_EXPORT);

   EXCEPTION
      WHEN OTHERS THEN
         WRITE_LOG ('BACKUP_STATS', HALO_DB_LOGGER.K_LL_ERROR, 'Unhandled exception: ' || SQLERRM || CHR(13) || CHR(10) || DBMS_UTILITY.FORMAT_ERROR_BACKTRACE);
         RAISE;
   END;

   FUNCTION SAVED_STATS_EXIST (p_Tablename IN VARCHAR2) RETURN BOOLEAN IS
      v_count      NUMBER;
      v_tablename  VARCHAR2(32 CHAR);
      v_result     BOOLEAN;
   BEGIN
      v_tablename := UPPER(p_Tablename);
      v_result    := FALSE;

      -- Check the table exists - throw an exception if it doesnt
      IF NOT TABLE_EXISTS(p_Tablename) THEN
         RAISE EX_INVALID_TABLENAME;
      END IF;

      IF TABLE_EXISTS (k_TBL_STATS_EXPORT) THEN

         WRITE_LOG ('SAVED_STATS_EXIST', HALO_DB_LOGGER.K_LL_DEBUG, 'Stats table ' || k_USER_NAME || '.' || k_TBL_STATS_EXPORT || ' exists, checking for stats for table: ' || k_USER_NAME || '.' || v_tablename);

         -- Check if stats exist in the Stats table
         EXECUTE IMMEDIATE (
            'SELECT /*+ NO_STATEMENT_QUEUING NO_CPU_COSTING NO_PARALLEL */ COUNT(1) ' ||
            'FROM   "' || k_TBL_STATS_EXPORT || '" T ' ||
            'WHERE  UPPER(T.OWNER) = ''' || k_USER_NAME || ''' ' ||
            'AND    UPPER(T.TABLE_NAME) = ''' || v_tablename || ''' '
         ) INTO v_count;

         IF (v_count > 0) THEN
            WRITE_LOG ('SAVED_STATS_EXIST', HALO_DB_LOGGER.K_LL_DEBUG, 'Saved stats exist for table: ' || k_USER_NAME || '.' || v_tablename);
            v_result := TRUE;
         ELSE
            WRITE_LOG ('SAVED_STATS_EXIST', HALO_DB_LOGGER.K_LL_DEBUG, 'Saved stats do not exist for table: ' || k_USER_NAME || '.' || v_tablename);
         END IF;

      ELSE

         WRITE_LOG ('SAVED_STATS_EXIST', HALO_DB_LOGGER.K_LL_DEBUG, 'Stats table ' || k_USER_NAME || '.' || k_TBL_STATS_EXPORT || ' does not exist exist, so there are no saved stats for table: ' || k_USER_NAME || '.' || v_tablename);

      END IF;

      RETURN v_result;
   END;

   PROCEDURE UPGRADE_STATS_TABLE (p_Tablename IN VARCHAR2) IS

   PRAGMA AUTONOMOUS_TRANSACTION;

   BEGIN
      WRITE_LOG ('UPGRADE_STATS_TABLE', HALO_DB_LOGGER.K_LL_DEBUG, 'Upgrading stats table: ' || k_USER_NAME || '.' || p_Tablename);
      dbms_stats.upgrade_stat_table (k_USER_NAME, p_Tablename);
      WRITE_LOG ('UPGRADE_STATS_TABLE', HALO_DB_LOGGER.K_LL_DEBUG, 'Stats table: ' || k_USER_NAME || '.' || p_Tablename || ' upgraded OK!');
   EXCEPTION
      WHEN OTHERS THEN
         WRITE_LOG ('UPGRADE_STATS_TABLE', HALO_DB_LOGGER.K_LL_ERROR, 'Unhandled exception: ' || SQLERRM || CHR(13) || CHR(10) || DBMS_UTILITY.FORMAT_ERROR_BACKTRACE);
         RAISE;
   END;

   PROCEDURE RESTORE_STATS (p_Tablename IN VARCHAR2) IS

   PRAGMA AUTONOMOUS_TRANSACTION;

   v_cols_1   VARCHAR2(2000 CHAR);
   v_cols_2   VARCHAR2(2000 CHAR);

   BEGIN
      WRITE_LOG ('RESTORE_STATS', HALO_DB_LOGGER.K_LL_DEBUG, 'Restoring up stats for table: ' || k_USER_NAME || '.' || p_Tablename);

      -- Check the table exists - throw an exception if it doesnt
      IF NOT TABLE_EXISTS(p_Tablename) THEN
         RAISE EX_INVALID_TABLENAME;
      END IF;

      IF TABLE_EXISTS(k_TBL_STATS_EXPORT) THEN

         -- Prepare a temporary table k_TBL_STATS_TMP_EXPORT (Oracle format)
         IF TABLE_EXISTS(k_TBL_STATS_TMP_EXPORT) THEN

            -- Check cols are the same
            v_cols_1 := GET_COLUMN_LIST (k_TBL_STATS_EXPORT);
            v_cols_2 := GET_COLUMN_LIST (k_TBL_STATS_TMP_EXPORT);
            IF v_cols_1 <> v_cols_2 THEN
               -- Recreate if different
               WRITE_LOG ('RESTORE_STATS', HALO_DB_LOGGER.K_LL_DEBUG, 'Recreating stats table: ' || k_USER_NAME || '.' || k_TBL_STATS_TMP_EXPORT);
               EXECUTE IMMEDIATE ('DROP TABLE "' || k_USER_NAME || '"."' || k_TBL_STATS_TMP_EXPORT || '"');
               DBMS_STATS.create_stat_table (k_USER_NAME, k_TBL_STATS_TMP_EXPORT);
            END IF;

            TRUNCATE_AND_ANALYZE(k_TBL_STATS_TMP_EXPORT);
         ELSE
            WRITE_LOG ('RESTORE_STATS', HALO_DB_LOGGER.K_LL_DEBUG, 'Creating stats table: ' || k_USER_NAME || '.' || k_TBL_STATS_TMP_EXPORT);
            DBMS_STATS.create_stat_table (k_USER_NAME, k_TBL_STATS_TMP_EXPORT);
         END IF;

         -- Copy the stats from the permanent table to the temporary table
         WRITE_LOG ('RESTORE_STATS', HALO_DB_LOGGER.K_LL_DEBUG, 'Restoring stats from ' || k_USER_NAME || '.' || k_TBL_STATS_EXPORT || ' into table: ' || k_USER_NAME || '.' || k_TBL_STATS_TMP_EXPORT);
         EXECUTE IMMEDIATE (
            'INSERT /*+ NO_STATEMENT_QUEUING NO_CPU_COSTING NO_PARALLEL */ INTO "' || k_USER_NAME || '"."' || k_TBL_STATS_TMP_EXPORT || '" TGT ' ||
            --'SELECT /*+ NO_STATEMENT_QUEUING NO_CPU_COSTING NO_PARALLEL */ STATID, TYPE, VERSION, FLAGS, C1, C2, C3, C4, C5, N1, N2, N3, N4, N5, N6, N7, N8, N9, N10, N11, N12, D1, R1, R2, CH1, CL1 '
            'SELECT /*+ NO_STATEMENT_QUEUING NO_CPU_COSTING NO_PARALLEL */ ' || replace(v_cols_1, 'OWNER, TABLE_NAME, ', '') || ' ' ||  -- 12c Migration: In case stats table structure changes again
            'FROM ' || k_TBL_STATS_EXPORT || ' SRC ' ||
            'WHERE  SRC.OWNER = ''' || k_USER_NAME || ''' ' ||
            'AND    SRC.TABLE_NAME = ''' || p_Tablename || ''''
         );

         -- Restore the stats from the temporary table to the dictionary
         WRITE_LOG ('RESTORE_STATS', HALO_DB_LOGGER.K_LL_DEBUG, 'Importing stats for table: ' || k_USER_NAME || '.' || p_Tablename || ' from stats table: ' || k_USER_NAME || '.' || k_TBL_STATS_TMP_EXPORT);
         DBMS_STATS.import_table_stats (k_USER_NAME, p_Tablename, NULL, k_TBL_STATS_TMP_EXPORT);

         -- Truncate the temporary table
         TRUNCATE_AND_ANALYZE (k_TBL_STATS_TMP_EXPORT);

      ELSE

         WRITE_LOG ('RESTORE_STATS', HALO_DB_LOGGER.K_LL_WARN, 'ERROR: Stats table ''' || k_USER_NAME || '.' || k_TBL_STATS_EXPORT || ''' does not exist - cannot restore stats from there!');

      END IF;

   EXCEPTION
      WHEN EX_STATS_TBL_TOO_OLD THEN
         WRITE_LOG ('RESTORE_STATS', HALO_DB_LOGGER.K_LL_ERROR, 'Error restoring stats (' || SQLERRM || ') - Version of stats table is too old and needs upgrading for this Oracle version');
         RAISE;
      WHEN OTHERS THEN
         WRITE_LOG ('RESTORE_STATS', HALO_DB_LOGGER.K_LL_ERROR, 'Unhandled exception: ' || SQLERRM || CHR(13) || CHR(10) || DBMS_UTILITY.FORMAT_ERROR_BACKTRACE);
         RAISE;
   END;

   PROCEDURE RESTORE_STATS_OR_ANALYZE (p_Tablename IN VARCHAR2) IS

   BEGIN
      -- Check the table exists - throw an exception if it doesnt
      IF NOT TABLE_EXISTS(p_Tablename) THEN
         RAISE EX_INVALID_TABLENAME;
      END IF;

      IF SAVED_STATS_EXIST (p_Tablename) THEN
         WRITE_LOG ('RESTORE_STATS_OR_ANALYZE', HALO_DB_LOGGER.K_LL_DEBUG, 'Saved stats found for ' || k_USER_NAME || '.' || p_Tablename || ' - Restoring');
         RESTORE_STATS (p_Tablename);
      ELSE
         WRITE_LOG ('RESTORE_STATS_OR_ANALYZE', HALO_DB_LOGGER.K_LL_DEBUG, 'Saved stats not available for ' || k_USER_NAME || '.' || p_Tablename || ' - Analyzing instead');
         ANALYZE_TABLE  (p_Tablename);
      END IF;

   EXCEPTION
      WHEN EX_STATS_TBL_TOO_OLD THEN
         -- Upgrade
         WRITE_LOG ('RESTORE_STATS_OR_ANALYZE', HALO_DB_LOGGER.K_LL_ERROR, 'Error restoring stats: ' || SQLERRM || ' - will attempt to upgrade it now!  Stats table will not be used until the next call.');
         UPGRADE_STATS_TABLE (p_Tablename);
         -- Retry
         WRITE_LOG ('RESTORE_STATS_OR_ANALYZE', HALO_DB_LOGGER.K_LL_INFO, 'Retrying restoring stats...');
         RESTORE_STATS (p_Tablename);
      WHEN OTHERS THEN
         -- Some other unfixable error
         WRITE_LOG ('RESTORE_STATS_OR_ANALYZE', HALO_DB_LOGGER.K_LL_ERROR, 'Unhandled exception: ' || SQLERRM || CHR(13) || CHR(10) || DBMS_UTILITY.FORMAT_ERROR_BACKTRACE);
         RAISE;
   END;

   PROCEDURE BACKUP_TBL (p_Tablename IN VARCHAR2) IS
   BEGIN
      EXEC_NO_ERR (k_MODULE_NAME, k_PACKAGE_NAME, 'BACKUP_TBL', 'CREATE TABLE ' || k_USER_NAME || '."' || p_Tablename || '_BAK_' || TO_CHAR(CURRENT_TIMESTAMP, 'RRRR_MM_DD_HH24_MI_SS') || '" AS SELECT * FROM "' || p_Tablename || '"');
   EXCEPTION
      WHEN OTHERS THEN
         WRITE_LOG ('BACKUP_TBL', HALO_DB_LOGGER.K_LL_ERROR, 'Unhandled exception: ' || SQLERRM || CHR(13) || CHR(10) || DBMS_UTILITY.FORMAT_ERROR_BACKTRACE);
         RAISE;
   END BACKUP_TBL;

   PROCEDURE BACKUP_TBLS (p_Pattern IN VARCHAR2) IS
   BEGIN
      FOR c_tbl IN
      (
         SELECT /*+ NO_STATEMENT_QUEUING NO_CPU_COSTING NO_PARALLEL */ T.TABLE_NAME
         FROM   USER_TABLES T
         WHERE  T.TABLE_NAME <> 'schema_version'
         AND    T.TABLE_NAME LIKE p_Pattern ESCAPE '\'
         AND    T.TABLE_NAME NOT LIKE '%BAK%' ESCAPE '\'
         AND    T.TABLE_NAME NOT LIKE '%$%' ESCAPE '\'
         ORDER BY TABLE_NAME
      )
      LOOP
         BEGIN
            BACKUP_TBL (c_tbl.TABLE_NAME);
         EXCEPTION
            WHEN OTHERS THEN
               WRITE_LOG ('BACKUP_TBLS', HALO_DB_LOGGER.K_LL_ERROR, 'Unhandled exception: ' || SQLERRM || CHR(13) || CHR(10) || DBMS_UTILITY.FORMAT_ERROR_BACKTRACE);
         END;
      END LOOP;
   END BACKUP_TBLS;

   PROCEDURE DO_BACKGROUND_JOB (p_Job_Name IN VARCHAR2, p_SQL IN VARCHAR2, p_Disable_Scheduler IN NUMBER) IS

      v_JOB_NAME   VARCHAR2(32) := NVL(p_Job_Name, 'TMP_JOB_' || to_char(CURRENT_DATE, 'RRRR_MM_DD_HH24_MI_SS'));
      v_SQL        VARCHAR2(2000 CHAR);

   BEGIN
      -- Fix the SQL for PL/SQL block mode (which allows you to do more)
      v_SQL := TRIM(p_SQL);
      IF substr(v_SQL, length(v_SQL), 1) <> ';' THEN
         v_SQL := v_SQL || ';';
      END IF;
      IF UPPER(substr(v_SQL, 1, 5)) <> 'BEGIN' THEN
         v_SQL := 'BEGIN ' || v_SQL;
      END IF;
      IF UPPER(substr(v_SQL, length(v_SQL), 4)) <> 'END;' THEN
         v_SQL := v_SQL || ' END;';
      END IF;

      ENABLE_SCHEDULER;

      -- Drop
      WRITE_LOG ('DO_BACKGROUND_JOB', HALO_DB_LOGGER.K_LL_DEBUG, 'Dropping old job having name ' || v_JOB_NAME);
      DROP_SCHEDULED_JOB (v_JOB_NAME);

      -- [Re]create job
      WRITE_LOG ('DO_BACKGROUND_JOB', HALO_DB_LOGGER.K_LL_DEBUG, 'Calling JOB_SCHEDULE with SQL=' || v_SQL);
      --JOB_SCHEDULE (v_JOB_NAME, v_SQL, 'STORED_PROCEDURE');
      JOB_SCHEDULE (v_JOB_NAME, v_SQL, 'PLSQL_BLOCK');

      -- Mark as auto-drop
      WRITE_LOG ('DO_BACKGROUND_JOB', HALO_DB_LOGGER.K_LL_DEBUG, 'Marking job ' || k_USER_NAME || '.' || v_JOB_NAME || ' as auto-drop');
      SYS.DBMS_SCHEDULER.SET_ATTRIBUTE
      (
         NAME      => k_USER_NAME || '.' || v_JOB_NAME,
         ATTRIBUTE => 'AUTO_DROP',
         VALUE     => TRUE
      );

      -- Start the scheduled job
      WRITE_LOG ('DO_BACKGROUND_JOB', HALO_DB_LOGGER.K_LL_DEBUG, 'Starting job having name ' || v_JOB_NAME);
      START_SCHEDULED_JOB (v_JOB_NAME);

      -- Disable the scheduler
      IF p_Disable_Scheduler = 1 THEN
         DISABLE_SCHEDULER;
      END IF;

   EXCEPTION
      WHEN OTHERS THEN
         WRITE_LOG ('DO_BACKGROUND_JOB', HALO_DB_LOGGER.K_LL_ERROR, 'Unhandled exception: ' || SQLERRM || CHR(13) || CHR(10) || DBMS_UTILITY.FORMAT_ERROR_BACKTRACE);
         RAISE;
   END DO_BACKGROUND_JOB;

   -- Wrapper for above, without p_Disable_Scheduler
   PROCEDURE DO_BACKGROUND_JOB (p_Job_Name IN VARCHAR2, p_SQL IN VARCHAR2) IS
   BEGIN
      DO_BACKGROUND_JOB (p_Job_Name => NULL, p_SQL => p_SQL, p_Disable_Scheduler => 0);
   END DO_BACKGROUND_JOB;

   -- Wrapper for above, without p_Job_Name + p_Disable_Scheduler
   PROCEDURE DO_BACKGROUND_JOB (p_SQL IN VARCHAR2) IS
   BEGIN
      DO_BACKGROUND_JOB (p_Job_Name => NULL, p_SQL => p_SQL);
   END DO_BACKGROUND_JOB;

   FUNCTION GET_DB_INFO RETURN VARCHAR2 IS

      v_Result  VARCHAR2(2000 CHAR);
      v1a       VARCHAR2(2000 CHAR);
      v1b       VARCHAR2(2000 CHAR);
      v1c       VARCHAR2(2000 CHAR);
      v2        VARCHAR2(2000 CHAR);
      v3        VARCHAR2(2000 CHAR);
      v4        VARCHAR2(2000 CHAR);
      v5        VARCHAR2(2000 CHAR);

   BEGIN
      WRITE_LOG ('GET_DB_INFO', HALO_DB_LOGGER.K_LL_DEBUG, 'BEGIN');

      BEGIN EXECUTE IMMEDIATE ('SELECT /*+ NO_STATEMENT_QUEUING NO_CPU_COSTING NO_PARALLEL */ INSTANCE_NAME, HOST_NAME, VERSION FROM V$INSTANCE') INTO v1a, v1b, v1c; EXCEPTION WHEN OTHERS THEN NULL; END;
      BEGIN EXECUTE IMMEDIATE ('SELECT /*+ NO_STATEMENT_QUEUING NO_CPU_COSTING NO_PARALLEL */ SYS_CONTEXT(''USERENV'',''INSTANCE_NAME'') FROM DUAL') INTO v2; EXCEPTION WHEN OTHERS THEN NULL; END;
      BEGIN EXECUTE IMMEDIATE ('SELECT /*+ NO_STATEMENT_QUEUING NO_CPU_COSTING NO_PARALLEL */ SYS_CONTEXT(''USERENV'', ''SID'') FROM DUAL') INTO v3; EXCEPTION WHEN OTHERS THEN NULL; END;
      BEGIN EXECUTE IMMEDIATE ('SELECT /*+ NO_STATEMENT_QUEUING NO_CPU_COSTING NO_PARALLEL */ INSTANCE FROM V$THREAD') INTO v4; EXCEPTION WHEN OTHERS THEN NULL; END;
      BEGIN EXECUTE IMMEDIATE ('SELECT /*+ NO_STATEMENT_QUEUING NO_CPU_COSTING NO_PARALLEL */ NAME FROM V$DATABASE') INTO v5; EXCEPTION WHEN OTHERS THEN NULL; END;

      v_Result := '';
      v_Result := v_Result || 'Instance instance_name: ' || v1a || CHR(13) || CHR(10);
      v_Result := v_Result || 'Instance host_name: ' || v1b || CHR(13) || CHR(10);
      v_Result := v_Result || 'Instance version: ' || v1c || CHR(13) || CHR(10);
      v_Result := v_Result || 'UserEnv instance_name: ' || v2 || CHR(13) || CHR(10);
      v_Result := v_Result || 'UserEnv SID: ' || v3 || CHR(13) || CHR(10);
      v_Result := v_Result || 'Thread instance: ' || v4 || CHR(13) || CHR(10);
      v_Result := v_Result || 'Database name: ' || v5 || CHR(13) || CHR(10);

      WRITE_LOG ('GET_DB_INFO', HALO_DB_LOGGER.K_LL_DEBUG, 'END');

      RETURN v_Result;
   END;

   PROCEDURE SEND_MAIL_MULTI (p_to				 IN typ_email_address_array,
                              p_cc            IN typ_email_address_array,
                              p_bcc           IN typ_email_address_array,
                              p_from			 IN VARCHAR2,
                              p_subject		 IN VARCHAR2,
                              p_text_msg      IN CLOB,
                              p_attach_name	 IN VARCHAR2,
                              p_attach_mime	 IN VARCHAR2,
                              p_attach_clob	 IN CLOB,
                              p_smtp_host 	 IN VARCHAR2,
                              p_smtp_port 	 IN NUMBER,
                              p_Username      IN VARCHAR2,
                              p_Password      IN VARCHAR2,
                              p_Wallet_Path   IN VARCHAR2
                             ) IS

      objConnection       UTL_SMTP.connection;
      --v_boundary	        VARCHAR2 (50) := '----=*#abc1234321cba#*=';   -- Doesn't work!
      v_boundary	        VARCHAR2 (200 CHAR) := '----=abc1234321cba=';
      v_step		        PLS_INTEGER := 12000; 															-- make sure you set a multiple of 3 not higher than 24573

      v_to_list           VARCHAR2(4000 CHAR);
      v_cc_list           VARCHAR2(4000 CHAR);
      v_bcc_list          VARCHAR2(4000 CHAR);

      v_count_recipients  NUMBER := 0;

   BEGIN
      WRITE_LOG ('SEND_MAIL_MULTI', HALO_DB_LOGGER.K_LL_DEBUG, 'BEGIN p_smtp_host=' || p_smtp_host || ', p_smtp_port=' || p_smtp_port || ', p_Wallet_Path=' || p_Wallet_Path);

      -- Secure or insecure
      IF p_Wallet_Path IS NOT NULL THEN
         objConnection := utl_smtp.open_connection(p_smtp_host, port => NVL(p_smtp_port, 25), wallet_path => p_Wallet_Path);
         UTL_SMTP.STARTTLS(objConnection);
      ELSE
         objConnection   := UTL_SMTP.open_connection (p_smtp_host, NVL(p_smtp_port, 25));
      END IF;
      UTL_SMTP.helo (objConnection, p_smtp_host);

      -- Pass Username + Password if provided
      IF p_Username IS NOT NULL THEN
         utl_smtp.command(objConnection, 'AUTH LOGIN');
         utl_smtp.command(objConnection, utl_raw.cast_to_varchar2(utl_encode.base64_encode(utl_raw.cast_to_raw(p_Username))));
         utl_smtp.command(objConnection, utl_raw.cast_to_varchar2(utl_encode.base64_encode(utl_raw.cast_to_raw(p_Password))));
      END IF;
      UTL_SMTP.mail (objConnection, p_from);

      -- Add all TO recipients
      BEGIN
         --WRITE_LOG ('SEND_MAIL_MULTI', HALO_DB_LOGGER.K_LL_DEBUG, 'Number of recipients in to field: ' || p_to.COUNT);
         IF (p_to.COUNT > 0) THEN
            FOR v_rcpt_no IN p_to.FIRST..p_to.LAST
            LOOP
               UTL_SMTP.rcpt (objConnection, p_to(v_rcpt_no));
               v_to_list := v_to_list || p_to(v_rcpt_no) || k_SMTP_RECIPIENT_DELIMITER;
               v_count_recipients := v_count_recipients + 1;
            END LOOP;
         END IF;
      EXCEPTION
         WHEN OTHERS THEN
            WRITE_LOG ('SEND_MAIL_MULTI', HALO_DB_LOGGER.K_LL_WARN, 'Error suppressed while adding To: recipients: ' || SQLERRM || CHR(13) || CHR(10) || DBMS_UTILITY.FORMAT_ERROR_BACKTRACE);
      END;
      v_to_list := RTRIM(v_to_list, k_SMTP_RECIPIENT_DELIMITER);
      --WRITE_LOG ('SEND_MAIL_MULTI', HALO_DB_LOGGER.K_LL_DEBUG, 'Sending email to: ' || v_to_list);

      -- Add all CC recipients
      BEGIN
         IF (p_cc.COUNT > 0) THEN
            FOR v_rcpt_no IN p_cc.FIRST..p_cc.LAST
            LOOP
               UTL_SMTP.rcpt (objConnection, p_cc(v_rcpt_no));
               v_cc_list := v_cc_list || p_cc(v_rcpt_no) || k_SMTP_RECIPIENT_DELIMITER;
               v_count_recipients := v_count_recipients + 1;
            END LOOP;
         END IF;
      EXCEPTION
         WHEN OTHERS THEN
            WRITE_LOG ('SEND_MAIL_MULTI', HALO_DB_LOGGER.K_LL_WARN, 'Error suppressed while adding Cc: recipients: ' || SQLERRM || CHR(13) || CHR(10) || DBMS_UTILITY.FORMAT_ERROR_BACKTRACE);
      END;
      v_cc_list := RTRIM(v_cc_list, k_SMTP_RECIPIENT_DELIMITER);
      --WRITE_LOG ('SEND_MAIL_MULTI', HALO_DB_LOGGER.K_LL_DEBUG, 'Sending email CC: ' || v_cc_list);

      -- Add all BCC recipients
      BEGIN
         IF (p_Bcc.COUNT > 0) THEN
            FOR v_rcpt_no IN p_bcc.FIRST..p_bcc.LAST
            LOOP
               UTL_SMTP.rcpt (objConnection, p_bcc(v_rcpt_no));
               v_bcc_list := v_bcc_list || p_bcc(v_rcpt_no) || k_SMTP_RECIPIENT_DELIMITER;
               v_count_recipients := v_count_recipients + 1;
            END LOOP;
         END IF;
      EXCEPTION
         WHEN OTHERS THEN
            WRITE_LOG ('SEND_MAIL_MULTI', HALO_DB_LOGGER.K_LL_WARN, 'Error suppressed while adding Bcc: recipients: ' || SQLERRM || CHR(13) || CHR(10) || DBMS_UTILITY.FORMAT_ERROR_BACKTRACE);
      END;
      v_bcc_list := RTRIM(v_bcc_list, k_SMTP_RECIPIENT_DELIMITER);
      --WRITE_LOG ('SEND_MAIL_MULTI', HALO_DB_LOGGER.K_LL_DEBUG, 'Sending email BCC: ' || v_bcc_list);

      -- Check there is at least one recipient
      IF v_count_recipients = 0 THEN
         RAISE_APPLICATION_ERROR (k_EX_INVALID_RECIPIENTS, 'No recipients given in To, Cc or Bcc fields.');
      END IF;

      UTL_SMTP.open_data (objConnection);

      -- Write header text
      --UTL_SMTP.write_data (objConnection, 'Date: ' || TO_CHAR (CURRENT_TIMESTAMP, 'DD-MON-YYYY HH24:MI:SS') || UTL_TCP.crlf);  --v1.10  -- SD-371467: Fix wrong Sent time, by simply omitting it
      UTL_SMTP.write_data (objConnection, 'To: ' || v_to_list || UTL_TCP.crlf);
      UTL_SMTP.write_data (objConnection, 'Cc: ' || v_cc_list || UTL_TCP.crlf);
      UTL_SMTP.write_data (objConnection, 'Bcc: ' || v_bcc_list || UTL_TCP.crlf);
      UTL_SMTP.write_data (objConnection, 'From: ' || p_from || UTL_TCP.crlf);
      UTL_SMTP.write_data (objConnection, 'Subject: ' || p_subject || UTL_TCP.crlf);
      UTL_SMTP.write_data (objConnection, 'Reply-To: ' || p_from || UTL_TCP.crlf);
      UTL_SMTP.write_data (objConnection, 'MIME-Version: 1.0' || UTL_TCP.crlf);
      UTL_SMTP.write_data (objConnection, 'Content-Type: multipart/alternative; charset=UTF-8; boundary="' || v_boundary || '"' || UTL_TCP.crlf);   -- Working
      --UTL_SMTP.write_data (objConnection, 'Content-Type: multipart/mixed; boundary="' || v_boundary || '"' || UTL_TCP.crlf);
      --UTL_SMTP.write_data (objConnection, 'Content-Type: text/html; charset=UTF-8; boundary="' || v_boundary || '"' || UTL_TCP.crlf);
      --UTL_SMTP.write_data (objConnection, 'Content-Transfer-Encoding=' || '"8Bit"' || UTL_TCP.crlf);
      UTL_SMTP.write_data (objConnection, UTL_TCP.crlf);

      -- Write body text
      IF p_text_msg IS NOT NULL THEN
         UTL_SMTP.write_data (objConnection, '--' || v_boundary || UTL_TCP.crlf);
         --UTL_SMTP.write_data (objConnection, 'Content-Type: text/html; charset="iso-8859-1"' || UTL_TCP.crlf || UTL_TCP.crlf);
         UTL_SMTP.write_data (objConnection, 'Content-Type: text/html; charset=UTF8' || UTL_TCP.crlf || UTL_TCP.crlf);
         --UTL_SMTP.write_data (objConnection, 'Content-Type: multipart/mixed; charset="UTF8"' || UTL_TCP.crlf || UTL_TCP.crlf);
         UTL_SMTP.write_data (objConnection, UTL_TCP.crlf);

         -- Write from CLOB in parts
         --UTL_SMTP.write_data (objConnection, p_text_msg);
         FOR i IN 0 .. TRUNC ( (DBMS_LOB.getlength (p_text_msg) - 1) / v_step)
         LOOP
            --UTL_SMTP.write_data (objConnection, DBMS_LOB.SUBSTR (p_text_msg, v_step, i * v_step + 1));
            UTL_SMTP.write_raw_data(objConnection, utl_raw.cast_to_raw(DBMS_LOB.SUBSTR (p_text_msg, v_step, i * v_step + 1)));
         END LOOP;

         UTL_SMTP.write_data (objConnection, UTL_TCP.crlf);
         UTL_SMTP.write_data (objConnection, UTL_TCP.crlf);
      END IF;

      -- Write attachment
      IF p_attach_name IS NOT NULL THEN
         UTL_SMTP.write_data (objConnection, '--' || v_boundary || UTL_TCP.crlf);
         UTL_SMTP.write_data (objConnection, 'Content-Type: ' || p_attach_mime || '; name="' || p_attach_name || '"' || UTL_TCP.crlf);
         UTL_SMTP.write_data (objConnection, 'Content-Disposition: attachment; filename="' || p_attach_name || '"' || UTL_TCP.crlf);
         UTL_SMTP.write_data (objConnection, UTL_TCP.crlf);

         FOR i IN 0 .. TRUNC ( (DBMS_LOB.getlength (p_attach_clob) - 1) / v_step)
         LOOP
            UTL_SMTP.write_data (objConnection, DBMS_LOB.SUBSTR (p_attach_clob, v_step, i * v_step + 1));
         END LOOP;

         UTL_SMTP.write_data (objConnection, UTL_TCP.crlf);
         UTL_SMTP.write_data (objConnection, UTL_TCP.crlf);
      END IF;

      -- Write EOF and close
      UTL_SMTP.write_data (objConnection, '--' || v_boundary || '--' || UTL_TCP.crlf);
      UTL_SMTP.close_data (objConnection);
      UTL_SMTP.quit (objConnection);

      WRITE_LOG ('SEND_MAIL_MULTI', HALO_DB_LOGGER.K_LL_DEBUG, 'END');

   EXCEPTION
      WHEN OTHERS THEN
         WRITE_LOG ('SEND_MAIL_MULTI', HALO_DB_LOGGER.K_LL_ERROR, 'Error sending email: ' || SQLERRM || CHR(13) || CHR(10) || DBMS_UTILITY.FORMAT_ERROR_BACKTRACE);
         RAISE;
   END SEND_MAIL_MULTI;

   -- Wrapper for SEND_MAIL_MULTI
   PROCEDURE SEND_MAIL (p_to            IN VARCHAR2,
                        p_cc            IN VARCHAR2,
                        p_bcc           IN VARCHAR2,
                        p_from          IN VARCHAR2,
                        p_subject       IN VARCHAR2,
                        p_text_msg      IN CLOB,
                        p_attach_name   IN VARCHAR2,
                        p_attach_mime   IN VARCHAR2,
                        p_attach_clob   IN CLOB,
                        p_smtp_host     IN VARCHAR2,
                        p_smtp_port     IN NUMBER,
                        p_Username      IN VARCHAR2,
                        p_Password      IN VARCHAR2,
                        p_Wallet_Path   IN VARCHAR2
                       ) IS

      v_to_list   typ_email_address_array;
      v_cc_list   typ_email_address_array;
      v_bcc_list  typ_email_address_array;

   BEGIN
      WRITE_LOG ('SEND_MAIL', HALO_DB_LOGGER.K_LL_DEBUG, 'BEGIN');
      WRITE_LOG ('SEND_MAIL', HALO_DB_LOGGER.K_LL_DEBUG, 'Sending email to: ' || p_to);

      -- Initialize
      v_to_list(1) := p_to;

      SEND_MAIL_MULTI (p_to => v_to_list, p_cc => v_cc_list, p_bcc => v_bcc_list, p_from => p_from, p_subject => p_subject, p_text_msg => p_text_msg,
                       p_attach_name => p_attach_name, p_attach_mime => p_attach_mime, p_attach_clob => p_attach_clob,
                       p_smtp_host => p_smtp_host, p_smtp_port => p_smtp_port, p_Username => p_Username, p_Password => p_Password, p_Wallet_Path => p_Wallet_Path);
      WRITE_LOG ('SEND_MAIL', HALO_DB_LOGGER.K_LL_DEBUG, 'END');
   EXCEPTION
      WHEN OTHERS THEN
         WRITE_LOG ('SEND_MAIL', HALO_DB_LOGGER.K_LL_ERROR, 'Error sending email: ' || SQLERRM || CHR(13) || CHR(10) || DBMS_UTILITY.FORMAT_ERROR_BACKTRACE);
         RAISE;
   END SEND_MAIL;

   -- Wrapper for SEND_MAIL without p_cc or p_bcc
   PROCEDURE SEND_MAIL (p_to            IN VARCHAR2,
                        p_from          IN VARCHAR2,
                        p_subject       IN VARCHAR2,
                        p_text_msg      IN CLOB,
                        p_attach_name   IN VARCHAR2,
                        p_attach_mime   IN VARCHAR2,
                        p_attach_clob   IN CLOB,
                        p_smtp_host     IN VARCHAR2,
                        p_smtp_port     IN NUMBER,
                        p_Username      IN VARCHAR2,
                        p_Password      IN VARCHAR2,
                        p_Wallet_Path   IN VARCHAR2
                       ) IS

   BEGIN
      WRITE_LOG ('SEND_MAIL_w', HALO_DB_LOGGER.K_LL_DEBUG, 'BEGIN');
      WRITE_LOG ('SEND_MAIL_w', HALO_DB_LOGGER.K_LL_DEBUG, 'Sending email to: ' || p_to);
      SEND_MAIL (p_to => p_to, p_cc => NULL, p_bcc => NULL, p_from => p_from, p_subject => p_subject, p_text_msg => p_text_msg,
                 p_attach_name => p_attach_name, p_attach_mime => p_attach_mime, p_attach_clob => p_attach_clob,
                 p_smtp_host => p_smtp_host, p_smtp_port => p_smtp_port, p_Username => p_Username, p_Password => p_Password, p_Wallet_Path => p_Wallet_Path);
      WRITE_LOG ('SEND_MAIL_w', HALO_DB_LOGGER.K_LL_DEBUG, 'END');
   EXCEPTION
      WHEN OTHERS THEN
         WRITE_LOG ('SEND_MAIL_w', HALO_DB_LOGGER.K_LL_ERROR, 'Error sending email: ' || SQLERRM || CHR(13) || CHR(10) || DBMS_UTILITY.FORMAT_ERROR_BACKTRACE);
         RAISE;
   END SEND_MAIL;

   PROCEDURE DISABLE_ALL_CONSTRAINTS IS

   BEGIN
      WRITE_LOG ('DISABLE_ALL_CONSTRAINTS', HALO_DB_LOGGER.K_LL_DEBUG, 'BEGIN');

      FOR c_cns IN
      (
         SELECT /*+ NO_STATEMENT_QUEUING NO_CPU_COSTING NO_PARALLEL */ DISTINCT A.TABLE_NAME
         FROM   USER_CONSTRAINTS A
         WHERE  A.OWNER = k_USER_NAME
         AND    A.STATUS <> 'DISABLED'
         AND    A.TABLE_NAME <> 'schema_version'
      )
      LOOP
         DISABLE_TBL_CONSTRAINTS (c_cns.TABLE_NAME, TRUE);
      END LOOP;

      WRITE_LOG ('DISABLE_ALL_CONSTRAINTS', HALO_DB_LOGGER.K_LL_DEBUG, 'END');
   END;

   PROCEDURE DISABLE_TBL_CONSTRAINTS (p_Table IN VARCHAR2, p_Cascade IN BOOLEAN, p_Raise_Errors IN BOOLEAN) IS

   BEGIN
      WRITE_LOG ('DISABLE_TBL_CONSTRAINTS', HALO_DB_LOGGER.K_LL_DEBUG, 'BEGIN p_Table=' || p_Table || ', p_Cascade=' || CASE p_Cascade WHEN TRUE THEN 'TRUE' ELSE 'FALSE' END || ', p_Raise_Errors=' || CASE p_Raise_Errors WHEN TRUE THEN 'TRUE' ELSE 'FALSE' END);

      -- Check the table exists - throw an exception if it doesnt
      IF p_Raise_Errors AND (NOT TABLE_EXISTS(p_Table)) THEN
         RAISE EX_INVALID_TABLENAME;
      END IF;

      FOR c_cns IN
      (
         SELECT /*+ NO_STATEMENT_QUEUING NO_CPU_COSTING NO_PARALLEL */ A.TABLE_NAME, A.CONSTRAINT_NAME
         FROM   USER_CONSTRAINTS A
         WHERE  UPPER(A.TABLE_NAME) = UPPER(p_Table)
         AND    A.STATUS <> 'DISABLED'
         AND    A.TABLE_NAME <> 'schema_version'
         AND    NOT EXISTS
         (
            SELECT /*+ NO_STATEMENT_QUEUING NO_CPU_COSTING NO_PARALLEL */ 1  -- Exclude SoundEx tables - their constraints cannot be disabled
            FROM   USER_TABLES A2
            WHERE  A2.TABLE_NAME = A.TABLE_NAME
            AND    A2.SECONDARY = 'Y'
         )
      )
      LOOP
         EXEC_NO_ERR (k_MODULE_NAME, k_PACKAGE_NAME, 'DISABLE_TBL_CONSTRAINTS', 'ALTER TABLE "' || k_USER_NAME || '"."' || c_cns.TABLE_NAME || '" DISABLE CONSTRAINT "' || c_cns.CONSTRAINT_NAME || '"' || CASE WHEN p_Cascade THEN ' CASCADE' ELSE '' END);
      END LOOP;

      WRITE_LOG ('DISABLE_TBL_CONSTRAINTS', HALO_DB_LOGGER.K_LL_DEBUG, 'END');
   END DISABLE_TBL_CONSTRAINTS;

   PROCEDURE DISABLE_TBL_CONSTRAINTS (p_Table IN VARCHAR2, p_Cascade IN BOOLEAN) IS

   BEGIN
      WRITE_LOG ('DISABLE_TBL_CONSTRAINTS', HALO_DB_LOGGER.K_LL_DEBUG, 'BEGIN p_Pattern=' || p_Table || ', p_Cascade=' || CASE p_Cascade WHEN TRUE THEN 'TRUE' ELSE 'FALSE' END);
      DISABLE_TBL_CONSTRAINTS (p_Table => p_Table, p_Cascade => p_Cascade, p_Raise_Errors => FALSE);
   END DISABLE_TBL_CONSTRAINTS;

   PROCEDURE DISABLE_TBLS_CONSTRAINTS (p_Pattern IN VARCHAR2, p_Cascade IN BOOLEAN) IS

   BEGIN
      WRITE_LOG ('DISABLE_TBLS_CONSTRAINTS', HALO_DB_LOGGER.K_LL_DEBUG, 'BEGIN p_Pattern=' || p_Pattern || ', p_Cascade=' || CASE p_Cascade WHEN TRUE THEN 'TRUE' ELSE 'FALSE' END);

      -- Do all matching tables
      FOR c_tbl IN
      (
         SELECT /*+ NO_STATEMENT_QUEUING NO_CPU_COSTING NO_PARALLEL */ T.TABLE_NAME
         FROM   USER_TABLES T
         WHERE  UPPER(T.TABLE_NAME) LIKE UPPER(p_Pattern) ESCAPE '\'
      )
      LOOP
         DISABLE_TBL_CONSTRAINTS (c_tbl.TABLE_NAME, p_Cascade); 
      END LOOP;
   END DISABLE_TBLS_CONSTRAINTS;

   PROCEDURE FIX_TBL_CNS_DISABLED_VALIDATED (p_Pattern IN VARCHAR2) IS

      --Unhandled exception: ORA-25128: No insert/update/delete on table with constraint (HALODB.MPD_PI_PK) disabled and validated
      --ORA-06512: at "HALODB.MPD_PI_SP_BULK", line 5182

   BEGIN
     FOR c_rec IN
     (
         SELECT 'ALTER TABLE ' || C.OWNER || '.' || C.TABLE_NAME || ' MODIFY CONSTRAINT ' || C.CONSTRAINT_NAME || ' DISABLE;' SQUIRREL
         FROM   USER_CONSTRAINTS C
         WHERE  C.TABLE_NAME LIKE p_Pattern ESCAPE '\'
         AND    C.STATUS = 'DISABLED'
         AND    C.VALIDATED = 'VALIDATED'
     )
     LOOP
         EXEC_NO_ERR (p_ModuleName => NULL, p_PackageName => NULL, p_Procname => 'Anonymous block', p_Cmd => c_rec.SQUIRREL);
         DBMS_OUTPUT.PUT_LINE (c_rec.SQUIRREL);
     END LOOP;
   END FIX_TBL_CNS_DISABLED_VALIDATED;

   PROCEDURE DISABLE_TBL_TRIGGERS (p_Table IN VARCHAR2, p_Raise_Errors IN BOOLEAN) IS

   BEGIN
      WRITE_LOG ('DISABLE_TBL_TRIGGERS', HALO_DB_LOGGER.K_LL_DEBUG, 'BEGIN');

      -- Check the table exists - throw an exception if it doesnt
      IF p_Raise_Errors AND (NOT TABLE_EXISTS(p_Table)) THEN
         RAISE EX_INVALID_TABLENAME;
      END IF;

      FOR c_cns IN
      (
         SELECT /*+ NO_STATEMENT_QUEUING NO_CPU_COSTING NO_PARALLEL */ A.TABLE_NAME, A.TRIGGER_NAME
         FROM   USER_TRIGGERS A
         WHERE  UPPER(A.TABLE_NAME) = UPPER(p_Table)
         AND    A.STATUS <> 'DISABLED'
         AND    A.TABLE_NAME <> 'schema_version'
         AND    NOT EXISTS
         (
            SELECT /*+ NO_STATEMENT_QUEUING NO_CPU_COSTING NO_PARALLEL */ 1  -- Exclude SoundEx tables - their constraints cannot be disabled
            FROM   USER_TABLES A2
            WHERE  A2.TABLE_NAME = A.TABLE_NAME
            AND    A2.SECONDARY = 'Y'
         )
      )
      LOOP
         EXEC_NO_ERR (k_MODULE_NAME, k_PACKAGE_NAME, 'DISABLE_TBL_TRIGGERS', 'ALTER TRIGGER "' || k_USER_NAME || '"."' || c_cns.TRIGGER_NAME || '" DISABLE');
      END LOOP;

      WRITE_LOG ('DISABLE_TBL_TRIGGERS', HALO_DB_LOGGER.K_LL_DEBUG, 'END');
   END DISABLE_TBL_TRIGGERS;

   -- Wrapper
   PROCEDURE DISABLE_TBL_TRIGGERS (p_Table IN VARCHAR2) IS
   BEGIN
      WRITE_LOG ('DISABLE_TBL_TRIGGERS', HALO_DB_LOGGER.K_LL_DEBUG, 'BEGIN p_Table=' || p_Table);
      DISABLE_TBL_TRIGGERS (p_Table => p_Table, p_Raise_Errors => FALSE);
   END DISABLE_TBL_TRIGGERS;

   PROCEDURE DISABLE_TBLS_TRIGGERS (p_Pattern IN VARCHAR2) IS

   BEGIN
      WRITE_LOG ('DISABLE_TBLS_TRIGGERS', HALO_DB_LOGGER.K_LL_DEBUG, 'BEGIN');

      -- Do all matching tables
      FOR c_tbl IN
      (
         SELECT /*+ NO_STATEMENT_QUEUING NO_CPU_COSTING NO_PARALLEL */ T.TABLE_NAME
         FROM   USER_TABLES T
         WHERE  UPPER(T.TABLE_NAME) LIKE UPPER(p_Pattern) ESCAPE '\'
      )
      LOOP
         DISABLE_TBL_TRIGGERS (c_tbl.TABLE_NAME); 
      END LOOP;
   END DISABLE_TBLS_TRIGGERS;

   PROCEDURE DISABLE_ALL_TRIGGERS IS

   BEGIN
      WRITE_LOG ('DISABLE_ALL_TRIGGERS', HALO_DB_LOGGER.K_LL_DEBUG, 'BEGIN');

      FOR c_cns IN
      (
         SELECT /*+ NO_STATEMENT_QUEUING NO_CPU_COSTING NO_PARALLEL */ A.TABLE_NAME, A.TRIGGER_NAME
         FROM   USER_TRIGGERS A
         WHERE  A.STATUS <> 'DISABLED'
         AND    A.TABLE_NAME <> 'schema_version'
         AND    NOT EXISTS
         (
            SELECT /*+ NO_STATEMENT_QUEUING NO_CPU_COSTING NO_PARALLEL */ 1  -- Exclude SoundEx tables - their constraints cannot be disabled
            FROM   USER_TABLES A2
            WHERE  A2.TABLE_NAME = A.TABLE_NAME
            AND    A2.SECONDARY = 'Y'
         )
      )
      LOOP
         EXEC_NO_ERR (k_MODULE_NAME, k_PACKAGE_NAME, 'DISABLE_ALL_TRIGGERS', 'ALTER TRIGGER "' || k_USER_NAME || '"."' || c_cns.TRIGGER_NAME || '" DISABLE');
      END LOOP;

      WRITE_LOG ('DISABLE_ALL_TRIGGERS', HALO_DB_LOGGER.K_LL_DEBUG, 'END');
   END DISABLE_ALL_TRIGGERS;

   PROCEDURE DROP_TBL_TRIGGERS (p_Table IN VARCHAR2, p_Raise_Errors IN BOOLEAN) IS

   BEGIN
      WRITE_LOG ('DROP_TBL_TRIGGERS', HALO_DB_LOGGER.K_LL_DEBUG, 'BEGIN');

      -- Check the table exists - throw an exception if it doesnt
      IF p_Raise_Errors AND (NOT TABLE_EXISTS(p_Table)) THEN
         RAISE EX_INVALID_TABLENAME;
      END IF;

      FOR c_cns IN
      (
         SELECT /*+ NO_STATEMENT_QUEUING NO_CPU_COSTING NO_PARALLEL */ A.TABLE_NAME, A.TRIGGER_NAME
         FROM   USER_TRIGGERS A
         WHERE  UPPER(A.TABLE_NAME) = UPPER(p_Table)
         AND    A.TABLE_NAME <> 'schema_version'
      )
      LOOP
         EXEC_NO_ERR (k_MODULE_NAME, k_PACKAGE_NAME, 'DROP_TBL_TRIGGERS', 'DROP TRIGGER "' || k_USER_NAME || '"."' || c_cns.TRIGGER_NAME || '"');
      END LOOP;

      WRITE_LOG ('DROP_TBL_TRIGGERS', HALO_DB_LOGGER.K_LL_DEBUG, 'END');
   END DROP_TBL_TRIGGERS;

   -- Wrapper
   PROCEDURE DROP_TBL_TRIGGERS (p_Table IN VARCHAR2) IS
   BEGIN
      WRITE_LOG ('DROP_TBL_TRIGGERS', HALO_DB_LOGGER.K_LL_DEBUG, 'BEGIN p_Table=' || p_Table);
      DROP_TBL_TRIGGERS (p_Table => p_Table, p_Raise_Errors => FALSE);
   END DROP_TBL_TRIGGERS;

   PROCEDURE DROP_TBLS_TRIGGERS (p_Pattern IN VARCHAR2) IS
   BEGIN
      WRITE_LOG ('DROP_TBLS_TRIGGERS', HALO_DB_LOGGER.K_LL_DEBUG, 'BEGIN');

      -- Do all matching tables
      FOR c_tbl IN
      (
         SELECT /*+ NO_STATEMENT_QUEUING NO_CPU_COSTING NO_PARALLEL */ T.TABLE_NAME
         FROM   USER_TABLES T
         WHERE  UPPER(T.TABLE_NAME) LIKE UPPER(p_Pattern) ESCAPE '\'
      )
      LOOP
         DROP_TBL_TRIGGERS (p_Table => c_tbl.TABLE_NAME, p_Raise_Errors => FALSE); 
      END LOOP;
   END DROP_TBLS_TRIGGERS;

   PROCEDURE DISABLE_TBL_INBOUND_REF_CONSTRAINTS (p_Table IN VARCHAR2, p_Cascade IN BOOLEAN) IS

   BEGIN
      WRITE_LOG ('DISABLE_TBL_INBOUND_REF_CONSTRAINTS', HALO_DB_LOGGER.K_LL_DEBUG, 'BEGIN');

      FOR c_cns IN
      (
         SELECT /*+ NO_STATEMENT_QUEUING NO_CPU_COSTING NO_PARALLEL */ C.CONSTRAINT_NAME, CC1.TABLE_NAME
         FROM   USER_CONSTRAINTS C,
                USER_CONS_COLUMNS CC1,
                USER_CONS_COLUMNS CC2
         WHERE  C.OWNER = CC1.OWNER
           AND  CC1.OWNER = CC2.OWNER  
           AND  C.CONSTRAINT_NAME = CC1.CONSTRAINT_NAME
           AND  C.R_CONSTRAINT_NAME = CC2.CONSTRAINT_NAME
           AND  CC1.POSITION = CC2.POSITION
           AND  C.CONSTRAINT_TYPE = 'R'
           AND  C.STATUS = 'ENABLED'
           AND  UPPER(CC2.TABLE_NAME) = UPPER(p_Table)
      )
      LOOP
         WRITE_LOG ('DISABLE_TBL_INBOUND_REF_CONSTRAINTS', HALO_DB_LOGGER.K_LL_INFO, 'Disabling Constraints for table: ' || p_Table || '...');
         EXEC_NO_ERR (k_MODULE_NAME, k_PACKAGE_NAME, 'DISABLE_TBL_INBOUND_REF_CONSTRAINTS', 'ALTER TABLE "' || k_USER_NAME || '"."' || c_cns.TABLE_NAME || '" DISABLE CONSTRAINT "' || c_cns.CONSTRAINT_NAME || '"' || CASE WHEN p_Cascade THEN ' CASCADE' ELSE '' END);
      END LOOP;

      WRITE_LOG ('DISABLE_TBL_INBOUND_REF_CONSTRAINTS', HALO_DB_LOGGER.K_LL_DEBUG, 'END');
   END;

   PROCEDURE ENABLE_TBL_INBOUND_REF_CONSTRAINTS (p_Table IN VARCHAR2) IS

   BEGIN
      WRITE_LOG ('ENABLE_TBL_INBOUND_REF_CONSTRAINTS', HALO_DB_LOGGER.K_LL_DEBUG, 'BEGIN p_Table=' || p_Table);

      FOR c_cns IN
      (
         SELECT /*+ NO_STATEMENT_QUEUING NO_CPU_COSTING NO_PARALLEL */ C.CONSTRAINT_NAME, CC1.TABLE_NAME
         FROM   USER_CONSTRAINTS C,
                USER_CONS_COLUMNS CC1,
                USER_CONS_COLUMNS CC2
         WHERE  C.OWNER = CC1.OWNER
           AND  CC1.OWNER = CC2.OWNER  
           AND  C.CONSTRAINT_NAME = CC1.CONSTRAINT_NAME
           AND  C.R_CONSTRAINT_NAME = CC2.CONSTRAINT_NAME
           AND  CC1.POSITION = CC2.POSITION
           AND  C.CONSTRAINT_TYPE = 'R'
           AND  C.STATUS <> 'ENABLED'
           AND  UPPER(CC2.TABLE_NAME) = UPPER(p_Table)
      )
      LOOP
         WRITE_LOG ('ENABLE_TBL_INBOUND_REF_CONSTRAINTS', HALO_DB_LOGGER.K_LL_INFO, 'Enabling Constraints for table: ' || p_Table || '...');
         EXEC_NO_ERR (k_MODULE_NAME, k_PACKAGE_NAME, 'ENABLE_TBL_INBOUND_REF_CONSTRAINTS', 'ALTER TABLE "' || k_USER_NAME || '"."' || c_cns.TABLE_NAME || '" MODIFY CONSTRAINT "' || c_cns.CONSTRAINT_NAME || '" ENABLE NOVALIDATE');
         WRITE_LOG ('ENABLE_TBL_INBOUND_REF_CONSTRAINTS', HALO_DB_LOGGER.K_LL_INFO, 'Validating Constraints for table: ' || p_Table || '...');
         EXEC_NO_ERR (k_MODULE_NAME, k_PACKAGE_NAME, 'ENABLE_TBL_INBOUND_REF_CONSTRAINTS', 'ALTER TABLE "' || k_USER_NAME || '"."' || c_cns.TABLE_NAME || '" MODIFY CONSTRAINT "' || c_cns.CONSTRAINT_NAME || '" ENABLE VALIDATE');
      END LOOP;

      WRITE_LOG ('ENABLE_TBL_INBOUND_REF_CONSTRAINTS', HALO_DB_LOGGER.K_LL_DEBUG, 'END');
   END ENABLE_TBL_INBOUND_REF_CONSTRAINTS;

   PROCEDURE ENABLE_TBL_CONSTRAINTS (p_Table IN VARCHAR2, p_Raise_Errors IN BOOLEAN, p_Validate IN BOOLEAN) IS
      v_sql   VARCHAR2(32767 CHAR);
      v_msg   VARCHAR2(32767 CHAR);
   BEGIN
      WRITE_LOG ('ENABLE_TBL_CONSTRAINTS', HALO_DB_LOGGER.K_LL_DEBUG, 'BEGIN p_Table=' || p_Table || ', p_Raise_Errors=' || CASE p_Raise_Errors WHEN TRUE THEN 'TRUE' ELSE 'FALSE' END || ', p_Validate=' || CASE p_Validate WHEN TRUE THEN 'TRUE' ELSE 'FALSE' END);

      -- Do all PRIMARY or UNIQUE type (Keys)
      FOR c_cns IN
      (
         SELECT /*+ NO_STATEMENT_QUEUING NO_CPU_COSTING NO_PARALLEL */ A.CONSTRAINT_NAME
         FROM   USER_CONSTRAINTS A
         WHERE  UPPER(A.TABLE_NAME) = UPPER(p_Table)
         AND    ((A.STATUS <> 'ENABLED') OR (A.VALIDATED <> 'VALIDATED'))
         AND    A.CONSTRAINT_TYPE IN ('P', 'U')
      )
      LOOP
         BEGIN
            -- First, enable the constraint - WITHOUT VALIDATION
            v_sql := 'ALTER /*+ ENABLE_PARALLEL_DML NO_STATEMENT_QUEUING PARALLEL */ TABLE "' || k_USER_NAME || '"."' || p_Table || '" MODIFY CONSTRAINT "' || c_cns.CONSTRAINT_NAME || '" ENABLE NOVALIDATE';
            WRITE_LOG ('ENABLE_TBL_CONSTRAINTS', HALO_DB_LOGGER.K_LL_DEBUG, v_SQL);
            EXECUTE IMMEDIATE (v_sql);

            -- Second, Validate in parallel
            IF p_Validate THEN
               v_sql := 'ALTER /*+ ENABLE_PARALLEL_DML NO_STATEMENT_QUEUING PARALLEL */ TABLE "' || k_USER_NAME || '"."' || p_Table || '" MODIFY CONSTRAINT "' || c_cns.CONSTRAINT_NAME || '" VALIDATE';
               WRITE_LOG ('ENABLE_TBL_CONSTRAINTS', HALO_DB_LOGGER.K_LL_DEBUG, v_SQL);
               EXECUTE IMMEDIATE (v_sql);
            END IF;
         EXCEPTION
            WHEN OTHERS THEN
               v_msg := to_char(CURRENT_TIMESTAMP, 'RRRR/MM/DD HH24:MI:SS') || ': Error re-enabling constraint: ' || v_sql || ': ' || SQLERRM || ' ' || DBMS_UTILITY.FORMAT_ERROR_BACKTRACE;  --v1.10
               --dbms_output.put_line (v_msg);
               WRITE_LOG ('ENABLE_TBL_CONSTRAINTS', HALO_DB_LOGGER.K_LL_WARN, v_msg);
               IF p_Raise_Errors THEN
                  RAISE_APPLICATION_ERROR (k_EX_CONSTRAINT_ERROR, v_msg);
               END IF;
         END;
      END LOOP;

      -- Do all CHECK type (C)s
      FOR c_cns IN
      (
         SELECT /*+ NO_STATEMENT_QUEUING NO_CPU_COSTING NO_PARALLEL */ A.CONSTRAINT_NAME
         FROM   USER_CONSTRAINTS A
         WHERE  UPPER(A.TABLE_NAME) = UPPER(p_Table)
         AND    ((A.STATUS <> 'ENABLED') OR (A.VALIDATED <> 'VALIDATED'))
         AND    A.CONSTRAINT_TYPE = 'C'
      )
      LOOP
         BEGIN
            -- First, enable the constraint - WITHOUT VALIDATION
            v_sql := 'ALTER /*+ ENABLE_PARALLEL_DML NO_STATEMENT_QUEUING PARALLEL */ TABLE "' || k_USER_NAME || '"."' || p_Table || '" MODIFY CONSTRAINT "' || c_cns.CONSTRAINT_NAME || '" ENABLE NOVALIDATE';
            WRITE_LOG ('ENABLE_TBL_CONSTRAINTS', HALO_DB_LOGGER.K_LL_DEBUG, v_SQL);
            EXECUTE IMMEDIATE (v_sql);

            -- Second, Validate in parallel
            IF p_Validate THEN
               v_sql := 'ALTER /*+ ENABLE_PARALLEL_DML NO_STATEMENT_QUEUING PARALLEL */ TABLE "' || k_USER_NAME || '"."' || p_Table || '" MODIFY CONSTRAINT "' || c_cns.CONSTRAINT_NAME || '" VALIDATE';
               WRITE_LOG ('ENABLE_TBL_CONSTRAINTS', HALO_DB_LOGGER.K_LL_DEBUG, v_SQL);
               EXECUTE IMMEDIATE (v_sql);
            END IF;
         EXCEPTION
            WHEN OTHERS THEN
               v_msg := to_char(CURRENT_TIMESTAMP, 'RRRR/MM/DD HH24:MI:SS') || ': Error re-enabling constraint: ' || v_sql || ': ' || SQLERRM || ' ' || DBMS_UTILITY.FORMAT_ERROR_BACKTRACE;  --v1.10
               --dbms_output.put_line (v_msg);
               WRITE_LOG ('ENABLE_TBL_CONSTRAINTS', HALO_DB_LOGGER.K_LL_WARN, v_msg);
               IF p_Raise_Errors THEN
                  RAISE_APPLICATION_ERROR (k_EX_CONSTRAINT_ERROR, v_msg);
               END IF;
         END;
      END LOOP;

      -- Do all Rs
      FOR c_cns IN
      (
         SELECT /*+ NO_STATEMENT_QUEUING NO_CPU_COSTING NO_PARALLEL */ A.CONSTRAINT_NAME
         FROM   USER_CONSTRAINTS A
         WHERE  UPPER(A.TABLE_NAME) = UPPER(p_Table)
         AND    ((A.STATUS <> 'ENABLED') OR (A.VALIDATED <> 'VALIDATED'))
         AND    A.CONSTRAINT_TYPE = 'R'
      )
      LOOP
         BEGIN
            -- First, enable the constraint - WITHOUT VALIDATION
            v_sql := 'ALTER /*+ ENABLE_PARALLEL_DML NO_STATEMENT_QUEUING PARALLEL */ TABLE "' || k_USER_NAME || '"."' || p_Table || '" MODIFY CONSTRAINT "' || c_cns.CONSTRAINT_NAME || '" ENABLE NOVALIDATE';
            WRITE_LOG ('ENABLE_TBL_CONSTRAINTS', HALO_DB_LOGGER.K_LL_DEBUG, v_SQL);
            EXECUTE IMMEDIATE (v_sql);

            -- Second, Validate in parallel
            IF p_Validate THEN
               v_sql := 'ALTER /*+ ENABLE_PARALLEL_DML NO_STATEMENT_QUEUING PARALLEL */ TABLE "' || k_USER_NAME || '"."' || p_Table || '" MODIFY CONSTRAINT "' || c_cns.CONSTRAINT_NAME || '" VALIDATE';
               WRITE_LOG ('ENABLE_TBL_CONSTRAINTS', HALO_DB_LOGGER.K_LL_DEBUG, v_SQL);
               EXECUTE IMMEDIATE (v_sql);
            END IF;
         EXCEPTION
            WHEN OTHERS THEN
               v_msg := to_char(CURRENT_TIMESTAMP, 'RRRR/MM/DD HH24:MI:SS') || ': Error re-enabling constraint: ' || v_sql || ': ' || SQLERRM || ' ' || DBMS_UTILITY.FORMAT_ERROR_BACKTRACE;  --v1.10
               --dbms_output.put_line (v_msg);
               WRITE_LOG ('ENABLE_TBL_CONSTRAINTS', HALO_DB_LOGGER.K_LL_WARN, v_msg);
               IF p_Raise_Errors THEN
                  RAISE_APPLICATION_ERROR (k_EX_CONSTRAINT_ERROR, v_msg);
               END IF;
         END;
      END LOOP;

      WRITE_LOG ('ENABLE_TBL_CONSTRAINTS', HALO_DB_LOGGER.K_LL_DEBUG, 'END');
   END ENABLE_TBL_CONSTRAINTS;

   PROCEDURE ENABLE_TBL_CONSTRAINTS (p_Table IN VARCHAR2, p_Raise_Errors IN BOOLEAN) IS

   BEGIN
      WRITE_LOG ('ENABLE_TBL_CONSTRAINTS', HALO_DB_LOGGER.K_LL_DEBUG, 'BEGIN p_Table=' || p_Table || ', p_Raise_Errors=' || CASE p_Raise_Errors WHEN TRUE THEN 'TRUE' ELSE 'FALSE' END);
      ENABLE_TBL_CONSTRAINTS (p_Table => p_Table, p_Raise_Errors => p_Raise_Errors, p_Validate => TRUE);
   END ENABLE_TBL_CONSTRAINTS;

   PROCEDURE ENABLE_ALL_CONSTRAINTS IS

   BEGIN
      WRITE_LOG ('ENABLE_ALL_CONSTRAINTS', HALO_DB_LOGGER.K_LL_DEBUG, 'BEGIN');

      -- Do all tables [having disabled constraints]
      FOR c_tbl IN
      (
         SELECT /*+ NO_STATEMENT_QUEUING NO_CPU_COSTING NO_PARALLEL */ DISTINCT A.TABLE_NAME
         FROM   USER_CONSTRAINTS A
         WHERE  A.OWNER = k_USER_NAME
         AND    ((A.STATUS <> 'ENABLED') OR (A.VALIDATED <> 'VALIDATED'))
         AND    A.TABLE_NAME <> 'schema_version'
      )
      LOOP
         ENABLE_TBL_CONSTRAINTS (c_tbl.TABLE_NAME, FALSE);
      END LOOP;

      WRITE_LOG ('ENABLE_ALL_CONSTRAINTS', HALO_DB_LOGGER.K_LL_DEBUG, 'END');
   END ENABLE_ALL_CONSTRAINTS;

   PROCEDURE ENABLE_TBLS_CONSTRAINTS (p_Pattern IN VARCHAR2, p_Raise_Errors IN BOOLEAN, p_Validate IN BOOLEAN) IS

   BEGIN
      WRITE_LOG ('ENABLE_TBLS_CONSTRAINTS', HALO_DB_LOGGER.K_LL_DEBUG, 'BEGIN p_Pattern=' || p_Pattern || ', p_Raise_Errors=' || CASE p_Raise_Errors WHEN TRUE THEN 'TRUE' ELSE 'FALSE' END || ', p_Validate=' || CASE p_Validate WHEN TRUE THEN 'TRUE' ELSE 'FALSE' END);

      -- Do all matching tables
      FOR c_tbl IN
      (
         SELECT /*+ NO_STATEMENT_QUEUING NO_CPU_COSTING NO_PARALLEL */ T.TABLE_NAME
         FROM   USER_TABLES T
         WHERE  UPPER(T.TABLE_NAME) LIKE UPPER(p_Pattern) ESCAPE '\'
      )
      LOOP
         ENABLE_TBL_CONSTRAINTS (p_Table => c_tbl.TABLE_NAME, p_Raise_Errors => p_Raise_Errors, p_Validate => p_Validate); 
      END LOOP;
   END ENABLE_TBLS_CONSTRAINTS;

   PROCEDURE ENABLE_TBLS_CONSTRAINTS (p_Pattern IN VARCHAR2, p_Raise_Errors IN BOOLEAN) IS

   BEGIN
      WRITE_LOG ('ENABLE_TBLS_CONSTRAINTS', HALO_DB_LOGGER.K_LL_DEBUG, 'BEGIN p_Pattern=' || p_Pattern || ', p_Raise_Errors=' || CASE p_Raise_Errors WHEN TRUE THEN 'TRUE' ELSE 'FALSE' END);

      -- First, enable without validating.  Then validate.
      ENABLE_TBLS_CONSTRAINTS (p_Pattern => p_Pattern, p_Raise_Errors => p_Raise_Errors, p_Validate => FALSE);
      ENABLE_TBLS_CONSTRAINTS (p_Pattern => p_Pattern, p_Raise_Errors => p_Raise_Errors, p_Validate => TRUE);
   END ENABLE_TBLS_CONSTRAINTS;

   PROCEDURE ENABLE_TBL_TRIGGERS (p_Table IN VARCHAR2) IS

   BEGIN
      WRITE_LOG ('ENABLE_TBL_TRIGGERS', HALO_DB_LOGGER.K_LL_DEBUG, 'BEGIN p_Table=' || p_Table);

      FOR c_trg IN
      (
         SELECT /*+ NO_STATEMENT_QUEUING NO_CPU_COSTING NO_PARALLEL */ A.TABLE_NAME, A.TRIGGER_NAME
         FROM   USER_TRIGGERS A
         WHERE  UPPER(A.TABLE_NAME) = UPPER(p_Table)
         AND    A.STATUS <> 'ENABLED'
         AND    A.TABLE_NAME <> 'schema_version'
         AND    NOT EXISTS
         (
            SELECT /*+ NO_STATEMENT_QUEUING NO_CPU_COSTING NO_PARALLEL */ 1  -- Exclude SoundEx tables - their constraints cannot be ENABLEd
            FROM   USER_TABLES A2
            WHERE  A2.TABLE_NAME = A.TABLE_NAME
            AND    A2.SECONDARY = 'Y'
         )
      )
      LOOP
         EXEC_NO_ERR (k_MODULE_NAME, k_PACKAGE_NAME, 'ENABLE_TBL_TRIGGERS', 'ALTER TRIGGER "' || k_USER_NAME || '"."' || c_trg.TRIGGER_NAME || '" ENABLE');
      END LOOP;

      WRITE_LOG ('ENABLE_TBL_TRIGGERS', HALO_DB_LOGGER.K_LL_DEBUG, 'END');
   END ENABLE_TBL_TRIGGERS;

   PROCEDURE ENABLE_TBLS_TRIGGERS (p_Table IN VARCHAR2) IS

   BEGIN
      WRITE_LOG ('ENABLE_TBLS_TRIGGERS', HALO_DB_LOGGER.K_LL_DEBUG, 'BEGIN p_Table=' || p_Table);

      FOR c_tbl IN
      (
         SELECT /*+ NO_STATEMENT_QUEUING NO_CPU_COSTING NO_PARALLEL */ T.TABLE_NAME
         FROM   USER_TABLES T
         WHERE  T.TABLE_NAME LIKE p_Table ESCAPE '\'
         AND    T.TABLE_NAME <> 'schema_version'
         AND    NOT EXISTS
         (
            SELECT /*+ NO_STATEMENT_QUEUING NO_CPU_COSTING NO_PARALLEL */ 1  -- Exclude SoundEx tables - their constraints cannot be ENABLEd
            FROM   USER_TABLES T2
            WHERE  T2.TABLE_NAME = T.TABLE_NAME
            AND    T2.SECONDARY = 'Y'
         )
      )
      LOOP
         ENABLE_TBL_TRIGGERS (c_tbl.TABLE_NAME);
      END LOOP;

      WRITE_LOG ('ENABLE_TBLS_TRIGGERS', HALO_DB_LOGGER.K_LL_DEBUG, 'END');
   END ENABLE_TBLS_TRIGGERS;

   PROCEDURE ENABLE_ALL_TRIGGERS IS

   BEGIN
      WRITE_LOG ('ENABLE_ALL_TRIGGERS', HALO_DB_LOGGER.K_LL_DEBUG, 'BEGIN');

      FOR c_trg IN
      (
         SELECT /*+ NO_STATEMENT_QUEUING NO_CPU_COSTING NO_PARALLEL */ A.TABLE_NAME, A.TRIGGER_NAME
         FROM   USER_TRIGGERS A
         WHERE  A.STATUS <> 'ENABLED'
         AND    A.TABLE_NAME <> 'schema_version'
         AND    NOT EXISTS
         (
            SELECT /*+ NO_STATEMENT_QUEUING NO_CPU_COSTING NO_PARALLEL */ 1  -- Exclude SoundEx tables - their constraints cannot be ENABLEd
            FROM   USER_TABLES A2
            WHERE  A2.TABLE_NAME = A.TABLE_NAME
            AND    A2.SECONDARY = 'Y'
         )
      )
      LOOP
         EXEC_NO_ERR (k_MODULE_NAME, k_PACKAGE_NAME, 'ENABLE_ALL_TRIGGERS', 'ALTER TRIGGER "' || k_USER_NAME || '"."' || c_trg.TRIGGER_NAME || '" ENABLE');
      END LOOP;

      WRITE_LOG ('ENABLE_ALL_TRIGGERS', HALO_DB_LOGGER.K_LL_DEBUG, 'END');
   END ENABLE_ALL_TRIGGERS;

   PROCEDURE ENABLE_TBL_ROW_MOVEMENT (p_TableName IN VARCHAR2) IS

   BEGIN
      WRITE_LOG ('ENABLE_TBL_ROW_MOVEMENT', HALO_DB_LOGGER.K_LL_DEBUG, 'BEGIN p_TableName=' || p_TableName);
      EXEC_NO_ERR (k_MODULE_NAME, k_PACKAGE_NAME, 'ENABLE_TBL_ROW_MOVEMENT', 'ALTER TABLE "' || k_USER_NAME || '"."' || p_TableName || '" ENABLE ROW MOVEMENT');
      WRITE_LOG ('ENABLE_TBL_ROW_MOVEMENT', HALO_DB_LOGGER.K_LL_DEBUG, 'END');
   END ENABLE_TBL_ROW_MOVEMENT;

   PROCEDURE SHRINK_TBL (p_TableName IN VARCHAR2) IS

   BEGIN
      WRITE_LOG ('SHRINK_TBL', HALO_DB_LOGGER.K_LL_DEBUG, 'BEGIN Shrinking space for table: ' || p_TableName);
      EXEC_NO_ERR (k_MODULE_NAME, k_PACKAGE_NAME, 'SHRINK_TBL', 'ALTER TABLE "' || k_USER_NAME || '"."' || p_TableName || '" SHRINK SPACE');
      WRITE_LOG ('SHRINK_TBL', HALO_DB_LOGGER.K_LL_DEBUG, 'END');
   END SHRINK_TBL;

   PROCEDURE DEFRAG_TBL (p_TableName IN VARCHAR2, p_Estimate_Percent IN NUMBER) IS

   BEGIN
      WRITE_LOG ('DEFRAG_TBL', HALO_DB_LOGGER.K_LL_DEBUG, 'BEGIN defragging table: ' || p_TableName);

      -- Disable all triggers
      WRITE_LOG ('DEFRAG_TBL', HALO_DB_LOGGER.K_LL_DEBUG, 'Disabling Triggers for table: ' || p_TableName);
      DISABLE_TBL_TRIGGERS (p_TableName);

      -- Disable all constraints
      WRITE_LOG ('DEFRAG_TBL', HALO_DB_LOGGER.K_LL_DEBUG, 'Disabling Constraints for table: ' || p_TableName);
      DISABLE_TBL_CONSTRAINTS (p_TableName, TRUE);

      -- Disable all indexes
      WRITE_LOG ('DEFRAG_TBL', HALO_DB_LOGGER.K_LL_DEBUG, 'Disabling Indexes for table: ' || p_TableName);
      MARK_TBL_INDEXES_UNUSABLE (p_TableName);

      -- A MOVE copies the table to remove fragmented dead space
      WRITE_LOG ('DEFRAG_TBL', HALO_DB_LOGGER.K_LL_DEBUG, 'Moving within the same tablespace, table: ' || p_TableName);
      EXEC_NO_ERR (k_MODULE_NAME, k_PACKAGE_NAME, 'DEFRAG_TBL', 'ALTER TABLE "' || k_USER_NAME || '"."' || p_TableName || '" MOVE');

      -- Shrink Space depends on ROW MOVEMENT being enabled.  This would change ROWIDs, so should never be used on a table where ROWIDs are referenced or recorded anywhere.  N.B. *_DELETE_LOG tbls for DWH.
      WRITE_LOG ('DEFRAG_TBL', HALO_DB_LOGGER.K_LL_DEBUG, 'Shrinking space for table: ' || p_TableName);
      EXEC_NO_ERR (k_MODULE_NAME, k_PACKAGE_NAME, 'DEFRAG_TBL', 'ALTER TABLE "' || k_USER_NAME || '"."' || p_TableName || '" SHRINK SPACE');

      -- Reenable all indexes
      WRITE_LOG ('DEFRAG_TBL', HALO_DB_LOGGER.K_LL_DEBUG, 'Rebuilding Indexes for table: ' || p_TableName);
      REBUILD_TBL_INDEXES (p_TableName);

      -- Reenable all constraints
      WRITE_LOG ('DEFRAG_TBL', HALO_DB_LOGGER.K_LL_DEBUG, 'Enabling Constraints for table: ' || p_TableName);
      ENABLE_TBL_CONSTRAINTS (p_TableName, FALSE);

      -- Reenable all triggers
      WRITE_LOG ('DEFRAG_TBL', HALO_DB_LOGGER.K_LL_DEBUG, 'Enabling Triggers for table: ' || p_TableName); 
      ENABLE_TBL_TRIGGERS (p_TableName);

      -- Analyze to 100% for performance.
      WRITE_LOG ('DEFRAG_TBL', HALO_DB_LOGGER.K_LL_DEBUG, 'Analyzing table: ' || p_TableName);
      ANALYZE_TABLE (p_TableName, p_Estimate_Percent);

      --ALTER TABLE GOM_E2BR3_G_K_7_R ENABLE ROW MOVEMENT;
      --ALTER TABLE GOM_E2BR3_G_K_7_R SHRINK SPACE;

      WRITE_LOG ('DEFRAG_TBL', HALO_DB_LOGGER.K_LL_DEBUG, 'END');

   END DEFRAG_TBL;

   PROCEDURE DEFRAG_TBL (p_TableName IN VARCHAR2) IS

   BEGIN
      DEFRAG_TBL (p_TableName => p_TableName, p_Estimate_Percent => 100);
   END DEFRAG_TBL;

   PROCEDURE ENABLE_SEQUENCE_CACHE (p_Sequence IN VARCHAR2) IS

   BEGIN
      WRITE_LOG ('ENABLE_SEQUENCE_CACHE', HALO_DB_LOGGER.K_LL_DEBUG, 'BEGIN');

      EXEC_NO_ERR (k_MODULE_NAME, k_PACKAGE_NAME, 'ENABLE_SEQUENCE_CACHE', 'ALTER SEQUENCE "' || k_USER_NAME || '"."' || p_Sequence || '" CACHE 10000');

      WRITE_LOG ('ENABLE_SEQUENCE_CACHE', HALO_DB_LOGGER.K_LL_DEBUG, 'END');
   END ENABLE_SEQUENCE_CACHE;

   PROCEDURE DISABLE_SEQUENCE_CACHE (p_Sequence IN VARCHAR2) IS

   BEGIN
      WRITE_LOG ('DISABLE_SEQUENCE_CACHE', HALO_DB_LOGGER.K_LL_DEBUG, 'BEGIN');

      EXEC_NO_ERR (k_MODULE_NAME, k_PACKAGE_NAME, 'DISABLE_SEQUENCE_CACHE', 'ALTER SEQUENCE "' || k_USER_NAME || '"."' || p_Sequence || '" NOCACHE');

      WRITE_LOG ('DISABLE_SEQUENCE_CACHE', HALO_DB_LOGGER.K_LL_DEBUG, 'END');
   END DISABLE_SEQUENCE_CACHE;

   PROCEDURE FIX_SEQUENCE (p_Sequence_Name IN VARCHAR2) IS

   BEGIN
      WRITE_LOG ('FIX_SEQUENCE', HALO_DB_LOGGER.K_LL_DEBUG, 'BEGIN');

      EXEC_NO_ERR (k_MODULE_NAME, k_PACKAGE_NAME, 'FIX_SEQUENCE', 'ALTER SEQUENCE "' || p_Sequence_Name || '" INCREMENT BY 1 NOCYCLE ORDER NOCACHE MINVALUE 0 MAXVALUE 9999999999999999999999999999');

      WRITE_LOG ('FIX_SEQUENCE', HALO_DB_LOGGER.K_LL_DEBUG, 'END');
   END FIX_SEQUENCE;

   PROCEDURE SET_SEQUENCE_VAL (p_Sequence_Name IN VARCHAR2, p_New_Value IN NUMBER) IS

      v_Curr_Val   NUMBER;
      --v_Increment  NUMBER;
      --v_Cmd        VARCHAR2(32767 CHAR);
      v_err_msg    VARCHAR2(32767 CHAR);

   BEGIN
      WRITE_LOG ('SET_SEQUENCE_VAL', HALO_DB_LOGGER.K_LL_DEBUG, 'BEGIN');

      IF k_ORACLE_FEATURE_VERSION >= 12 THEN
         WRITE_LOG ('SET_SEQUENCE_VAL', HALO_DB_LOGGER.K_LL_DEBUG, 'Restarting sequence: ' || p_Sequence_Name || ' at ' || p_New_Value || ' using the new Oracle 12c RESTART method!');
         EXEC_NO_ERR (k_MODULE_NAME, k_PACKAGE_NAME, 'SET_SEQUENCE_VAL', 'ALTER SEQUENCE "' || p_Sequence_Name || '" RESTART START WITH ' || p_New_Value);
      ELSE
         WRITE_LOG ('SET_SEQUENCE_VAL', HALO_DB_LOGGER.K_LL_DEBUG, 'Restarting sequence: ' || p_Sequence_Name || ' at ' || p_New_Value || ' using a dirty hack!');
         EXECUTE IMMEDIATE ('SELECT /*+ NO_STATEMENT_QUEUING NO_CPU_COSTING NO_PARALLEL */ ' || p_Sequence_Name || '.nextval FROM DUAL') INTO v_Curr_Val;
         EXEC_NO_ERR (k_MODULE_NAME, k_PACKAGE_NAME, 'SET_SEQUENCE_VAL', 'ALTER SEQUENCE "' || p_Sequence_Name || '" INCREMENT BY -' || v_Curr_Val || ' MINVALUE 0');
         EXECUTE IMMEDIATE ('SELECT /*+ NO_STATEMENT_QUEUING NO_CPU_COSTING NO_PARALLEL */ ' || p_Sequence_Name || '.nextval FROM DUAL') INTO v_Curr_Val;
         EXEC_NO_ERR (k_MODULE_NAME, k_PACKAGE_NAME, 'SET_SEQUENCE_VAL', 'ALTER SEQUENCE "' || p_Sequence_Name || '" INCREMENT BY 1 MINVALUE 0');
      END IF;

      WRITE_LOG ('SET_SEQUENCE_VAL', HALO_DB_LOGGER.K_LL_DEBUG, 'END');

   EXCEPTION
      WHEN OTHERS THEN
         v_err_msg := SQLERRM || CHR(13) || CHR(10) || DBMS_UTILITY.FORMAT_ERROR_BACKTRACE;
         WRITE_LOG ('SET_SEQUENCE_VAL', HALO_DB_LOGGER.K_LL_ERROR, 'Error during set of sequence value.  Sequence min/max/increment values will be reset.  Error: ' || v_err_msg);
         FIX_SEQUENCE (p_Sequence_Name);
         RAISE;
   END SET_SEQUENCE_VAL;

   PROCEDURE SET_SEQUENCE_VAL (p_Sequence_Owner IN VARCHAR2, p_Sequence_Name IN VARCHAR2, p_New_Value IN NUMBER) IS

      v_Curr_Val   NUMBER;
      --v_Increment  NUMBER;
      --v_Cmd        VARCHAR2(32767 CHAR);
      v_err_msg    VARCHAR2(32767 CHAR);

   BEGIN
      WRITE_LOG ('SET_SEQUENCE_VAL', HALO_DB_LOGGER.K_LL_DEBUG, 'BEGIN');

      IF k_ORACLE_FEATURE_VERSION >= 12 THEN
         WRITE_LOG ('SET_SEQUENCE_VAL', HALO_DB_LOGGER.K_LL_DEBUG, 'Restarting sequence: ' || p_Sequence_Owner || '.' || p_Sequence_Name || ' at ' || p_New_Value || ' using the new Oracle 12c RESTART method!');
         EXEC_NO_ERR (k_MODULE_NAME, k_PACKAGE_NAME, 'SET_SEQUENCE_VAL', 'ALTER SEQUENCE "' || p_Sequence_Owner || '"."' || p_Sequence_Name || '" RESTART START WITH ' || p_New_Value);
      ELSE
         WRITE_LOG ('SET_SEQUENCE_VAL', HALO_DB_LOGGER.K_LL_DEBUG, 'Restarting sequence: ' || p_Sequence_Owner || '.' || p_Sequence_Name || ' at ' || p_New_Value || ' using a dirty hack!');
         EXECUTE IMMEDIATE ('SELECT /*+ NO_STATEMENT_QUEUING NO_CPU_COSTING NO_PARALLEL */ "' || p_Sequence_Owner || '"."' || p_Sequence_Name || '".nextval FROM DUAL') INTO v_Curr_Val;
         EXEC_NO_ERR (k_MODULE_NAME, k_PACKAGE_NAME, 'SET_SEQUENCE_VAL', 'ALTER SEQUENCE "' || p_Sequence_Owner || '"."' || p_Sequence_Name || '" INCREMENT BY -' || v_Curr_Val || ' MINVALUE 0');
         EXECUTE IMMEDIATE ('SELECT /*+ NO_STATEMENT_QUEUING NO_CPU_COSTING NO_PARALLEL */ ' || p_Sequence_Owner || '"."' || p_Sequence_Name || '.nextval FROM DUAL') INTO v_Curr_Val;
         EXEC_NO_ERR (k_MODULE_NAME, k_PACKAGE_NAME, 'SET_SEQUENCE_VAL', 'ALTER SEQUENCE "' || p_Sequence_Owner || '"."' || p_Sequence_Name || '" INCREMENT BY 1 MINVALUE 0');
      END IF;

      WRITE_LOG ('SET_SEQUENCE_VAL', HALO_DB_LOGGER.K_LL_DEBUG, 'END');

   EXCEPTION
      WHEN OTHERS THEN
         v_err_msg := SQLERRM || CHR(13) || CHR(10) || DBMS_UTILITY.FORMAT_ERROR_BACKTRACE;
         WRITE_LOG ('SET_SEQUENCE_VAL', HALO_DB_LOGGER.K_LL_ERROR, 'Error during set of sequence value.  Sequence min/max/increment values will be reset.  Error: ' || v_err_msg);
         FIX_SEQUENCE (p_Sequence_Name);
         RAISE;
   END SET_SEQUENCE_VAL;
   PROCEDURE ALIGN_SEQUENCE_VAL (p_Table_Name IN VARCHAR2, p_Column_Name IN VARCHAR2, p_Sequence_Name IN VARCHAR2) IS

      v_SQL        VARCHAR2(2000 CHAR);
      v_Curr_Val   NUMBER;
      v_Seq_Val    NUMBER;
      v_err_msg    VARCHAR2(32767 CHAR);

   BEGIN
      -- Get max value
      WRITE_LOG ('ALIGN_SEQUENCE_VAL', HALO_DB_LOGGER.K_LL_DEBUG, 'Checking maximum value in table: ' || p_Table_Name || ' (Column: ' || p_Column_Name || ')');
      v_SQL := 'SELECT MAX("' || p_Column_Name || '") FROM "' || p_Table_Name || '"';
      EXECUTE IMMEDIATE (v_SQL) INTO v_Curr_Val;

      -- Check Sequence
      SELECT LAST_NUMBER
      INTO   v_Seq_Val
      FROM   USER_SEQUENCES S
      WHERE  SEQUENCE_NAME = p_Sequence_Name;

      -- Only alter sequence if necessary
      IF v_Seq_Val <= v_Curr_Val THEN
         -- Alter sequence
         WRITE_LOG ('ALIGN_SEQUENCE_VAL', HALO_DB_LOGGER.K_LL_DEBUG, 'Sequence: ' || p_Sequence_Name || ' has a last value of: ' || to_char(v_Seq_Val) || ', but maximum value in Table: ' || p_Table_Name || ' Column: ' || p_Column_Name || ' is ' || to_char(v_Curr_Val) || '.  Aligning Sequence!');
         SET_SEQUENCE_VAL (p_Sequence_Name, v_Curr_Val+1);
      ELSE
         WRITE_LOG ('ALIGN_SEQUENCE_VAL', HALO_DB_LOGGER.K_LL_DEBUG, 'Sequence: ' || p_Sequence_Name || ' has a last value of: ' || to_char(v_Seq_Val) || ', and the maximum value in Table: ' || p_Table_Name || ' Column: ' || p_Column_Name || ' is ' || to_char(v_Curr_Val) || '.  Sequence OK, no action taken.');
      END IF;

   EXCEPTION
      WHEN OTHERS THEN
         v_err_msg := SQLERRM || CHR(13) || CHR(10) || DBMS_UTILITY.FORMAT_ERROR_BACKTRACE;
         WRITE_LOG ('ALIGN_SEQUENCE_VAL', HALO_DB_LOGGER.K_LL_ERROR, 'Error during alignment of sequence value.  Error: ' || v_err_msg);
         RAISE;
   END ALIGN_SEQUENCE_VAL;

   PROCEDURE ALIGN_SEQUENCE_VAL (p_Table_Owner IN VARCHAR2, p_Table_Name IN VARCHAR2, p_Column_Name IN VARCHAR2, p_Sequence_Owner IN VARCHAR2, p_Sequence_Name IN VARCHAR2) IS

      v_SQL        VARCHAR2(2000 CHAR);
      v_Curr_Val   NUMBER;
      v_Seq_Val    NUMBER;
      v_err_msg    VARCHAR2(32767 CHAR);

   BEGIN
      -- Get max value
      WRITE_LOG ('ALIGN_SEQUENCE_VAL', HALO_DB_LOGGER.K_LL_DEBUG, 'Checking maximum value in table: ' || p_Table_Owner || '.' || p_Table_Name || ' (Column: ' || p_Column_Name || ')');
      v_SQL := 'SELECT MAX("' || p_Column_Name || '") FROM "' || p_Table_Owner || '"."' || p_Table_Name || '"';
      EXECUTE IMMEDIATE (v_SQL) INTO v_Curr_Val;

      -- Check Sequence
      BEGIN
         SELECT S.LAST_NUMBER
         INTO   v_Seq_Val
         FROM   ALL_SEQUENCES S
         WHERE  S.SEQUENCE_OWNER = p_Sequence_Owner
         AND    S.SEQUENCE_NAME = p_Sequence_Name;
      EXCEPTION
         WHEN OTHERS THEN
            v_err_msg := SQLERRM || CHR(13) || CHR(10) || DBMS_UTILITY.FORMAT_ERROR_BACKTRACE;
            WRITE_LOG ('ALIGN_SEQUENCE_VAL', HALO_DB_LOGGER.K_LL_ERROR, 'Error during alignment of sequence value.  Error: ' || v_err_msg);
      END;

      -- Only alter sequence if necessary
      IF v_Seq_Val IS NOT NULL AND v_Curr_Val IS NOT NULL THEN
         IF v_Seq_Val <= v_Curr_Val THEN
            -- Alter sequence
            WRITE_LOG ('ALIGN_SEQUENCE_VAL', HALO_DB_LOGGER.K_LL_DEBUG, 'Sequence: ' || p_Sequence_Name || ' has a last value of: ' || to_char(v_Seq_Val) || ', but maximum value in Table: ' || p_Table_Owner || '.' || p_Table_Name || ' Column: ' || p_Column_Name || ' is ' || to_char(v_Curr_Val) || '.  Aligning Sequence!');
            SET_SEQUENCE_VAL (p_Sequence_Owner, p_Sequence_Name, v_Curr_Val+1);
         ELSE
            WRITE_LOG ('ALIGN_SEQUENCE_VAL', HALO_DB_LOGGER.K_LL_DEBUG, 'Sequence: ' || p_Sequence_Name || ' has a last value of: ' || to_char(v_Seq_Val) || ', and the maximum value in Table: ' || p_Table_Owner || '.' || p_Table_Name || ' Column: ' || p_Column_Name || ' is ' || to_char(v_Curr_Val) || '.  Sequence OK, no action taken.');
         END IF;
      END IF;

   EXCEPTION
      WHEN OTHERS THEN
         v_err_msg := SQLERRM || CHR(13) || CHR(10) || DBMS_UTILITY.FORMAT_ERROR_BACKTRACE;
         WRITE_LOG ('ALIGN_SEQUENCE_VAL', HALO_DB_LOGGER.K_LL_ERROR, 'Error during alignment of sequence value.  Error: ' || v_err_msg);
         RAISE;
   END ALIGN_SEQUENCE_VAL;

   PROCEDURE ENABLE_SEQUENCES_CACHE (p_Seq_Name_Pattern IN VARCHAR2) IS
      v_cmd VARCHAR2(32767 CHAR);
   BEGIN
      HALO_DB_UTIL.WRITE_LOG ('ENABLE_SEQUENCES_CACHE', HALO_DB_LOGGER.K_LL_DEBUG, 'Begin');

      -- For all sequences in this schema
      FOR c_tbl IN
      (
         SELECT /*+ NO_STATEMENT_QUEUING  NO_CPU_COSTING NO_PARALLEL */ A.SEQUENCE_NAME
         FROM   USER_SEQUENCES A
         WHERE  SEQUENCE_NAME LIKE p_Seq_Name_Pattern ESCAPE '\'
         AND    SEQUENCE_NAME NOT LIKE '%$%' ESCAPE '\'
      )
      LOOP

         -- Alter the sequence - set a new start value
         BEGIN
            v_cmd := 'ALTER SEQUENCE ' ||  c_tbl.SEQUENCE_NAME || ' CACHE ' || k_SEQ_CACHE_SIZE;
            HALO_DB_UTIL.WRITE_LOG ('ENABLE_SEQUENCES_CACHE', HALO_DB_LOGGER.K_LL_DEBUG, 'Enabling sequence cache for sequence:' || c_tbl.SEQUENCE_NAME);
            HALO_DB_UTIL.EXEC_NO_ERR (k_MODULE_NAME, k_PACKAGE_NAME, 'ENABLE_SEQUENCES_CACHE', v_cmd);
         EXCEPTION
            WHEN OTHERS THEN
               HALO_DB_UTIL.WRITE_LOG ('ENABLE_SEQUENCES_CACHE', HALO_DB_LOGGER.K_LL_ERROR, 'Unable to enable cache on sequence: ' || c_tbl.SEQUENCE_NAME);
         END;

      END LOOP;

      HALO_DB_UTIL.WRITE_LOG ('ENABLE_SEQUENCES_CACHE', HALO_DB_LOGGER.K_LL_DEBUG, 'End');
   END ENABLE_SEQUENCES_CACHE;

   PROCEDURE ENABLE_SEQUENCES_CACHE IS
   BEGIN
      HALO_DB_UTIL.WRITE_LOG ('ENABLE_SEQUENCES_CACHE', HALO_DB_LOGGER.K_LL_DEBUG, 'Begin');
      ENABLE_SEQUENCES_CACHE ('%');
      HALO_DB_UTIL.WRITE_LOG ('ENABLE_SEQUENCES_CACHE', HALO_DB_LOGGER.K_LL_DEBUG, 'End');
   END ENABLE_SEQUENCES_CACHE;

   PROCEDURE DISABLE_SEQUENCES_CACHE (p_Seq_Name_Pattern IN VARCHAR2) IS
      v_cmd VARCHAR2(32767 CHAR);
   BEGIN
      HALO_DB_UTIL.WRITE_LOG ('DISABLE_SEQUENCES_CACHE', HALO_DB_LOGGER.K_LL_DEBUG, 'Begin');

      -- For all sequences in this schema
      FOR c_tbl IN
      (
         SELECT /*+ NO_STATEMENT_QUEUING NO_CPU_COSTING NO_PARALLEL */ UPPER(A.SEQUENCE_NAME) SEQUENCE_NAME
         FROM   USER_SEQUENCES A
         WHERE  CACHE_SIZE > 0
         AND    SEQUENCE_NAME LIKE p_Seq_Name_Pattern ESCAPE '\'
         AND    SEQUENCE_NAME NOT LIKE '%$%' ESCAPE '\'
      )
      LOOP

         -- Alter the sequence - set a new start value
         BEGIN
            v_cmd := 'ALTER SEQUENCE ' ||  c_tbl.SEQUENCE_NAME || ' NOCACHE';
            HALO_DB_UTIL.WRITE_LOG ('DISABLE_SEQUENCES_CACHE', HALO_DB_LOGGER.K_LL_DEBUG, 'Disabling sequence cache for sequence:' || c_tbl.SEQUENCE_NAME);
            HALO_DB_UTIL.EXEC_NO_ERR (k_MODULE_NAME, k_PACKAGE_NAME, 'DISABLE_SEQUENCES_CACHE', v_cmd);
         EXCEPTION
            WHEN OTHERS THEN
               HALO_DB_UTIL.WRITE_LOG ('DISABLE_SEQUENCES_CACHE', HALO_DB_LOGGER.K_LL_WARN, 'Unable to disable cache for sequence: ' || c_tbl.SEQUENCE_NAME);
         END;

      END LOOP;

      HALO_DB_UTIL.WRITE_LOG ('DISABLE_SEQUENCES_CACHE', HALO_DB_LOGGER.K_LL_DEBUG, 'End');
   END DISABLE_SEQUENCES_CACHE;

   PROCEDURE DISABLE_SEQUENCES_CACHE IS
   BEGIN
      HALO_DB_UTIL.WRITE_LOG ('DISABLE_SEQUENCES_CACHE', HALO_DB_LOGGER.K_LL_DEBUG, 'Begin');
      DISABLE_SEQUENCES_CACHE ('%');
      HALO_DB_UTIL.WRITE_LOG ('DISABLE_SEQUENCES_CACHE', HALO_DB_LOGGER.K_LL_DEBUG, 'End');
   END DISABLE_SEQUENCES_CACHE;

   PROCEDURE SET_LOCK_TIMEOUT (p_Wait_Duration IN NUMBER) IS

      v_cmd       VARCHAR2(32767 CHAR);
      v_err_msg   VARCHAR2(32767 CHAR);

   BEGIN
      v_cmd := 'ALTER SESSION SET DDL_LOCK_TIMEOUT=' || to_char(p_Wait_Duration);
      EXEC_NO_ERR (k_MODULE_NAME, k_PACKAGE_NAME, 'SET_LOCK_TIMEOUT', v_cmd);
   EXCEPTION
     WHEN OTHERS THEN
        v_err_msg := SQLERRM || CHR(13) || CHR(10) || DBMS_UTILITY.FORMAT_ERROR_BACKTRACE;
        WRITE_LOG ('SET_LOCK_TIMEOUT', HALO_DB_LOGGER.K_LL_ERROR, 'Error during set of DDL lock timeout: "' || v_Cmd || '"');
   END SET_LOCK_TIMEOUT;

   FUNCTION ALPHA (pInStr IN VARCHAR2) RETURN VARCHAR2  DETERMINISTIC IS

   intPosition     NUMBER ;
   intStartofword  NUMBER ;
   intWordCount    NUMBER ;
   strIn           VARCHAR2 (32767) ;
   strResult       VARCHAR2 (32767) ;
   booNewWord      BOOLEAN ;

   BEGIN
      -- Initialize
      intPosition := 1 ;
      intStartofword := 1 ;
      intWordCount := 0 ;
      booNewWord := FALSE ;
      strResult := '' ;

      -- Check valid string
      strIn := replace(upper(trim(pInStr)), '-', ' ') ;   -- DL: Treat hyphen (-) as a space
      IF (strIn is null) THEN
         RETURN '' ;
      END IF ;

      -- Go through character by character
      FOR intPosition IN 1 .. length(strIn)
      LOOP
         IF substr(strIn, intPosition, 1) NOT IN ('A', 'B', 'C', 'D', 'E', 'F', 'G', 'H', 'I', 'J', 'K', 'L', 'M',
                                                  'N', 'O', 'P', 'Q', 'R', 'S', 'T', 'U', 'V', 'W', 'X', 'Y', 'Z',
                                                  '0', '1', '2', '3', '4', '5', '6', '7', '8', '9', ' ') THEN
            -- A symbol / punctuation character found
            IF (NOT booNewWord) THEN
               IF ((intPosition-intStartofword) > 0) THEN
                  strResult := strResult || ' ' || substr(strIn, intStartofword, (intPosition-intStartofword)) ;
               END IF ;
               intWordCount := intWordCount + 1 ;
               booNewWord := TRUE ;
            END IF ;
         ELSE
            -- A non-symbolic character found
            IF booNewWord THEN
               -- The new word has started
               intStartofword := intPosition ;
               booNewWord := FALSE ;
            END IF ;
         END IF ;
      END LOOP ;

      -- Get the last word (also if it's the only one!)
      IF NOT booNewWord THEN
         strResult := trim(strResult || substr(strIn, intStartofword, (length(strIn)-intStartofword)+1)) ;
      END IF ;

      -- Return the string
      RETURN strResult;

   EXCEPTION
     WHEN OTHERS THEN
        BEGIN
           -- Consider logging the error and then re-raise
           WRITE_LOG ('ALPHA', HALO_DB_LOGGER.K_LL_ERROR, 'Exception in ALPHA for incoming string "' || pInStr || '": ' || SQLERRM || CHR(13) || CHR(10) || DBMS_UTILITY.FORMAT_ERROR_BACKTRACE);
           RAISE;
           RETURN NULL;
        END ;
   END ALPHA ;

   FUNCTION COMPARE_STRINGS_EDIT_DISTANCE (pString1 IN VARCHAR2, pString2 IN VARCHAR2) RETURN NUMBER  DETERMINISTIC IS

   v_String1  VARCHAR2(32767) ;
   v_String2  VARCHAR2(32767) ;
   v_result   NUMBER ;
   v_error    VARCHAR2(32767);

   BEGIN
      -- Get, Trim, and Upper the incoming Strings
      v_String1 := upper(trim(pString1)) ;
      v_String2 := upper(trim(pString2)) ;

      -- Get The Levenshtein Edit Distance - handling any exception therein
      BEGIN
         v_result := UTL_MATCH.EDIT_DISTANCE(v_String1, v_String2) ;
      EXCEPTION
         WHEN OTHERS THEN
            v_error := SQLERRM ;
      END ;

      -- Check if result is error (-1) and log
      IF (v_result < 0) OR (v_error IS NOT NULL) THEN
         -- Some error occurred - result not valid
         WRITE_LOG ('COMPARE_STRINGS_EDIT_DISTANCE', HALO_DB_LOGGER.K_LL_DEBUG, 'Handled error in Compare_Strings_Edit_Distance, result: ' || v_result);
         WRITE_LOG ('COMPARE_STRINGS_EDIT_DISTANCE', HALO_DB_LOGGER.K_LL_DEBUG, 'Handled error in Compare_Strings_Edit_Distance, error was: ' || v_error);
         v_result := -1 ;
      END IF ;

      -- Return the result
      RETURN v_Result ;

   EXCEPTION
     WHEN OTHERS THEN
        BEGIN
           -- Consider logging the error and then re-raise
           WRITE_LOG ('COMPARE_STRINGS_EDIT_DISTANCE', HALO_DB_LOGGER.K_LL_ERROR, 'Exception in COMPARE_STRINGS_EDIT_DISTANCE for incoming strings "' || pString1 || '" + "' || pString2 || '": ' || SQLERRM || CHR(13) || CHR(10) || DBMS_UTILITY.FORMAT_ERROR_BACKTRACE);
           RAISE;
           RETURN v_result;
        END ;
   END COMPARE_STRINGS_EDIT_DISTANCE;

   FUNCTION COMPARE_STRINGS_GET_SIMILARITY (pString1 IN CLOB, pString2 IN CLOB) RETURN NUMBER  DETERMINISTIC IS

   v_String1               CLOB ;
   v_String2               CLOB ;
   v_longest_length        NUMBER ;
   v_longest_block_length  NUMBER ;
   v_blocks                NUMBER ;
   v_block                 NUMBER ;
   v_result                NUMBER ;
   v_tmp_result            NUMBER ;
   v_total_result          NUMBER ;
   v_block_data1           VARCHAR2(32767);
   v_block_data2           VARCHAR2(32767);
   v_error                 VARCHAR2(32767);

   BEGIN
      -- Get, Trim, and Upper the incoming Strings
      v_String1 := pString1 ;
      v_String2 := pString2 ;

      -- Check if the strings are too long to be compared directly
      IF (length(v_String1) <= 4000) AND (length(v_String2) <= 4000) THEN

         -- OK: The strings are not too long to be compared directly

         -- Get The Levenshtein Edit Distance - handling any exception therein
         BEGIN
            v_result := UTL_MATCH.EDIT_DISTANCE_SIMILARITY(v_String1, v_String2) ;
         EXCEPTION
            WHEN OTHERS THEN
               v_error := SQLERRM ;
         END ;

      ELSE

         -- NOT OK: The strings are too long - compare them in blocks
         WRITE_LOG ('COMPARE_STRINGS_GET_SIMILARITY', HALO_DB_LOGGER.K_LL_DEBUG, 'Compare_Strings_Get_Similarity: Block compare mode with texts of length ' || length(v_String1) || ' vs. ' || length(v_String2)) ;

         -- Calculate the longest length
         IF length(v_String1) > length(v_String2) THEN
            v_longest_length := length(v_String1) ;
         ELSE
            v_longest_length := length(v_String2) ;
         END IF ;

         -- Calculate how many blocks of 4,000 characters required
         v_blocks := trunc(v_longest_length / 4000) ;
         IF (v_longest_length MOD 4000) > 0 THEN
            v_blocks := v_blocks + 1 ;
         END IF ;

         -- Compare each block
         v_total_result := 0 ;
         v_tmp_result := 0 ;
         FOR v_block IN 1..v_blocks
         LOOP
            -- Get the block of text
            v_block_data1 := substr(v_String1, ((v_block-1)*4000) + 1, 4000) ;
            v_block_data2 := substr(v_String2, ((v_block-1)*4000) + 1, 4000) ;

            BEGIN
               -- Compare these blocks (Get The Levenshtein Edit Distance) - handling any exception therein
               -- but only compare if we actually have text in both blocks
               IF (length(v_block_data1) > 0) AND (length(v_block_data2) > 0) THEN
                  v_tmp_result := UTL_MATCH.EDIT_DISTANCE_SIMILARITY(v_block_data1, v_block_data2) ;

                  -- Calculate the longest length
                  IF length(v_block_data1) > length(v_block_data2) THEN
                     v_longest_block_length := length(v_block_data1) ;
                  ELSE
                     v_longest_block_length := length(v_block_data2) ;
                  END IF ;

                  -- Add the weighted total:  result x longest-block-length
                  v_total_result := v_total_result + (v_tmp_result * v_longest_block_length) ;
                  --dbms_output.put_line('Block ' || v_block || '/' || v_blocks || ' Compared ' || length(v_block_data1) || ' chars with ' || length(v_block_data2) || ' chars, and got: ' || v_tmp_result) ;

               ELSE
                  -- One of the blocks is empty - comparison result is obviously zero
                  --dbms_output.put_line('Block ' || v_block || '/' || v_blocks || ' is empty on one side.') ;
                  NULL;

               END IF ;

            EXCEPTION
               WHEN OTHERS THEN
                  v_error := SQLERRM ;
                  WRITE_LOG ('COMPARE_STRINGS_GET_SIMILARITY', HALO_DB_LOGGER.K_LL_ERROR, 'Compare_Strings_Get_Similarity: Block ' || v_block || '/' || v_blocks || ' FAILED to compare ' || length(v_block_data1) || ' chars with ' || length(v_block_data2) || ' chars, Error: ' || v_error) ;
                  --dbms_output.put_line('Block ' || v_block || '/' || v_blocks || ' FAILED to compare ' || length(v_block_data1) || ' chars with ' || length(v_block_data2) || ' chars, Error: ' || v_error) ;
            END ;
         END LOOP ;

         -- Consolidate the result from all the blocks
         v_result := v_total_result / v_longest_length ;

         -- Debug info
         --dbms_output.put_line('v_total_result=' || v_total_result) ;
         --dbms_output.put_line('v_result=' || v_result) ;
      END IF ;

      -- Check if result is error (-1) and log
      IF (v_result < 0) OR (v_error IS NOT NULL) THEN
         -- Some error occurred - result not valid
         WRITE_LOG ('COMPARE_STRINGS_GET_SIMILARITY', HALO_DB_LOGGER.K_LL_DEBUG, 'Handled error in Compare_Strings_Get_Similarity, result: ' || v_result) ;
         WRITE_LOG ('COMPARE_STRINGS_GET_SIMILARITY', HALO_DB_LOGGER.K_LL_DEBUG, 'Handled error in Compare_Strings_Get_Similarity, error was: ' || v_error) ;
         v_result := -1 ;
      ELSE
         -- If no problems, divide by 100
         v_result := v_result / 100 ;
      END IF ;

      -- Return the result
      RETURN v_Result ;

   EXCEPTION
     WHEN OTHERS THEN
        BEGIN
           -- Consider logging the error and then re-raise
           WRITE_LOG('COMPARE_STRINGS_GET_SIMILARITY', HALO_DB_LOGGER.K_LL_ERROR, 'Exception in COMPARE_STRINGS_GET_SIMILARITY: ' || SQLERRM || CHR(13) || CHR(10) || DBMS_UTILITY.FORMAT_ERROR_BACKTRACE);
           RAISE;
           RETURN v_result;
        END ;
   END COMPARE_STRINGS_GET_SIMILARITY;

   FUNCTION COMPARE_STRINGS (p_SR1string VARCHAR2, p_SR2string VARCHAR2) RETURN NUMBER  DETERMINISTIC IS
      v_String1  VARCHAR2(32767) ;
      v_String2  VARCHAR2(32767) ;
      v_result   NUMBER ;

   BEGIN
      -- Are any of the strings null?  If so, return 0
      IF (p_SR1string is null) OR (p_SR2string is null) THEN
         RETURN 0 ;
      END IF ;

      -- Fix case & trim
      v_String1 := alpha(p_SR1string);
      v_String2 := alpha(p_SR2string);

      -- Are the strings identical now?
      IF v_String1 = v_String2 THEN
         RETURN 1 ;
      END IF;

      -- Check strings are non-empty
      IF (length(v_String1) > 0) AND (length(v_String2) > 0) THEN
         -- Get The Levenshtein Edit Distance  (into a number of limited length)
         -- Call the Oracle function
         v_Result := COMPARE_STRINGS_GET_SIMILARITY(v_String1, v_String2) ;
      ELSE
         -- One of the strings is empty - zero similarity
         v_Result := 0 ;
      END IF ;

      -- Check if result is error (-1) and log
      IF (v_result < 0) THEN
         WRITE_LOG ('COMPARE_STRINGS', HALO_DB_LOGGER.K_LL_DEBUG, 'Handled error in Compare_Strings, result: ' || v_result) ;
      END IF ;

      -- Return it
      RETURN v_Result ;

   EXCEPTION
     WHEN OTHERS THEN
        BEGIN
           -- Consider logging the error and then re-raise
           WRITE_LOG('COMPARE_STRINGS', HALO_DB_LOGGER.K_LL_ERROR, 'Exception in Compare_Strings for incoming strings "' || p_SR1string || '", "' || p_SR2string || '": ' || SQLERRM || CHR(13) || CHR(10) || DBMS_UTILITY.FORMAT_ERROR_BACKTRACE);
           RAISE;
           RETURN v_result;
        END ;
   END compare_strings;

   FUNCTION CARTAESIAN_SIMILARITY_INDEX (p_SQL1 IN VARCHAR2, p_SQL2 IN VARCHAR2) RETURN NUMBER IS
   /******************************************************************************

                    Perform Cartaesian similarity on two sets

            See: http://en.wikipedia.org/wiki/S%C3%B8rensen_similarity_index

   Usage:

   This function expects the SQL to retrieve two sets of non-DISTINCTed terms, e.g:

      p_SQL1 = SELECT PT as index_code FROM REPORTED_PTS WHERE REPORT_ID = 1
      p_SQL2 = SELECT PT as index_code FROM REPORTED_PTS WHERE REPORT_ID = 2

               N.B. The columns MUST be Aliased as "index_code"
               N.B. NULLS should first be Nvl()d to 0
               N.B. Then, values of 0 will be treated as unequal to each other

                     SET A                         SET B

                     PT1                           PT1
                     PT1                           PT2
                     PT3                           PT3
                     PT4                           PT5
                     PT6

                     (5 elements)                  (4 elements)
                                (2 common elements)

                    So  2 x C     2 x 2    4
                        -----  =  ----- =  -  =  0.4444...  (44%)
                        A + B     5 + 4    9

   ******************************************************************************/

     TYPE t_cursor IS REF CURSOR ;

     TYPE t_result_rec IS RECORD
        (
        result         NUMBER
        ) ;
     v_result          t_result_rec ;
     v_cursor          t_cursor ;
     v_intersect_sql   VARCHAR2(2000) ;
     v_SQL_set1        VARCHAR2(2000) ;
     v_SQL_set2        VARCHAR2(2000) ;
     v_count_set1      NUMBER ;
     v_count_set2      NUMBER ;
     v_count_intersect NUMBER ;
     v_index           NUMBER(8,6) ;
     v_err_code        NUMBER ;
     v_err_msg         VARCHAR2(2000) ;

   BEGIN
      -- Clean and check the incoming SQL
      -- N.B. Do not upper() in case the data is case sensitive
      v_SQL_set1 := trim(p_SQL1) ;
      v_SQL_set2 := trim(p_SQL2) ;
      IF substr(v_SQL_set1, length(v_SQL_set1)) IN (';', '/') THEN
         v_SQL_set1 := trim(substr(v_SQL_set1, 1, length(v_SQL_set1)-1)) ;
      END IF ;
      IF substr(v_SQL_set2, length(v_SQL_set2)) IN (';', '/') THEN
         v_SQL_set2 := trim(substr(v_SQL_set2, 1, length(v_SQL_set2)-1)) ;
      END IF ;

      --dbms_output.put_line('v_SQL_set1=' || v_SQL_set1) ;
      --dbms_output.put_line('v_SQL_set2=' || v_SQL_set2) ;

      -- Derive the INTERSECT SQL
      --v_intersect_sql := v_SQL_set1 || ' INTERSECT ' || v_SQL_set2 ;
      --dbms_output.put_line('S' || CHR(50104) || 'rensen similarity, INTERSECT SQL: ' || v_intersect_sql) ;

      -- Derive the INTERSECT count SQL
      v_intersect_sql := 'SELECT COUNT(1) ' ;
      v_intersect_sql := v_intersect_sql || 'FROM ' ;
      v_intersect_sql := v_intersect_sql || '( ' || v_SQL_set1 || ') a, ' ;
      v_intersect_sql := v_intersect_sql || '( ' || v_SQL_set2 || ') b ' ;
      v_intersect_sql := v_intersect_sql || 'WHERE a.index_code = b.index_code ' ;
      --dbms_output.put_line('v_intersect_sql=' || v_intersect_sql) ;

      -- Run the INTERSECT count SQL and read the result
      --dbms_output.put_line('S' || CHR(50104) || 'rensen similarity, INTERSECT SQL: ' || v_intersect_sql) ;
      OPEN v_cursor FOR v_intersect_sql ;
      FETCH v_cursor INTO v_result ;
      v_count_intersect := v_result.result ;
      CLOSE v_cursor ;

      -- Set 1
      --dbms_output.put_line('S' || CHR(50104) || 'rensen similarity, SET 1 SQL: ' || v_SQL_set1) ;
      OPEN v_cursor FOR 'select count(1) from ( ' || v_SQL_set1 || ' )' ;
      FETCH v_cursor INTO v_result ;
      v_count_set1 := v_result.result ;
      CLOSE v_cursor ;
      --dbms_output.put_line('v_count_set1=' || v_count_set1) ;

      -- Set 2
      --dbms_output.put_line('S' || CHR(50104) || 'rensen similarity, SET 2 SQL: ' || v_SQL_set2) ;
      OPEN v_cursor FOR 'select count(1) from ( ' || v_SQL_set2 || ' )' ;
      FETCH v_cursor INTO v_result ;
      v_count_set2 := v_result.result ;
      CLOSE v_cursor ;
      --dbms_output.put_line('v_count_set2=' || v_count_set2) ;

      -- Calculate the Cartaesian similarity
      IF (v_count_set1 * v_count_set2) <> 0 THEN
         v_index := v_count_intersect / (v_count_set1 * v_count_set2) ;
      ELSE
         v_index := null ;
      END IF ;

      -- Return the result
      --dbms_output.put_line('v_index=' || v_index) ;
      RETURN v_index ;

   -- Handle unhandled errors by logging and aborting
   EXCEPTION
      WHEN OTHERS THEN
         -- Get errors
         v_err_code := SQLCODE ;
         v_err_msg  := SUBSTR(SQLERRM, 1, 241) ;

         -- Output for debugging
         WRITE_LOG ('CARTAESIAN_SIMILARITY_INDEX', HALO_DB_LOGGER.K_LL_ERROR, 'Cartaesian_similarity_index, error in procedure: ' || v_err_msg);
         RETURN NULL ;
   END Cartaesian_Similarity_Index;

   FUNCTION SORENSEN_SIMILARITY_INDEX (p_SQL1 IN VARCHAR2, p_SQL2 IN VARCHAR2) RETURN NUMBER IS
   /******************************************************************************

                    Perform S?rensen similarity on two sets

            See: http://en.wikipedia.org/wiki/S%C3%B8rensen_similarity_index

   Usage:

   This function expects the SQL to retrieve two sets of non-DISTINCTed terms, e.g:

      p_SQL1 = SELECT PT as index_code FROM REPORTED_PTS WHERE REPORT_ID = 1
      p_SQL2 = SELECT PT as index_code FROM REPORTED_PTS WHERE REPORT_ID = 2

               N.B. The columns MUST be Aliased as "index_code"
               N.B. NULLS should first be Nvl()d to 0
               N.B. Then, values of 0 will be treated as unequal to each other

                     SET A                         SET B

                     PT1                           PT1
                     PT1                           PT2
                     PT3                           PT3
                     PT4                           PT5
                     PT6

                     (5 elements)                  (4 elements)
                                (2 common elements)

                    So  2 x C     2 x 2    4
                        -----  =  ----- =  -  =  0.4444...  (44%)
                        A + B     5 + 4    9

   ******************************************************************************/

     TYPE t_cursor IS REF CURSOR ;

     TYPE t_result_rec IS RECORD
        (
        result         NUMBER
        ) ;
     v_result          t_result_rec ;
     v_cursor          t_cursor ;
     v_intersect_sql   VARCHAR2(2000) ;
     v_SQL_set1        VARCHAR2(2000) ;
     v_SQL_set2        VARCHAR2(2000) ;
     v_count_set1      NUMBER ;
     v_count_set2      NUMBER ;
     v_count_intersect NUMBER ;
     v_index           NUMBER(8,6) ;
     v_err_code        NUMBER ;
     v_err_msg         VARCHAR2(2000) ;

   BEGIN
      -- Clean and check the incoming SQL
      -- N.B. Do not upper() in case the data is case sensitive
      v_SQL_set1 := trim(p_SQL1) ;
      v_SQL_set2 := trim(p_SQL2) ;
      IF substr(v_SQL_set1, length(v_SQL_set1)) IN (';', '/') THEN
         v_SQL_set1 := trim(substr(v_SQL_set1, 1, length(v_SQL_set1)-1)) ;
      END IF ;
      IF substr(v_SQL_set2, length(v_SQL_set2)) IN (';', '/') THEN
         v_SQL_set2 := trim(substr(v_SQL_set2, 1, length(v_SQL_set2)-1)) ;
      END IF ;

      --dbms_output.put_line('v_SQL_set1=' || v_SQL_set1) ;
      --dbms_output.put_line('v_SQL_set2=' || v_SQL_set2) ;

      -- Derive the INTERSECT SQL
      --v_intersect_sql := v_SQL_set1 || ' INTERSECT ' || v_SQL_set2 ;
      --dbms_output.put_line('S' || CHR(50104) || 'rensen similarity, INTERSECT SQL: ' || v_intersect_sql) ;

      -- Derive the INTERSECT count SQL
      v_intersect_sql := 'select count(1) from ( ' ;
      v_intersect_sql := v_intersect_sql || 'select index_code, row_number() over (partition by index_code order by 1) instance from ( ' ;
      v_intersect_sql := v_intersect_sql || v_SQL_set1 || ' ) ) a, ' ;
      v_intersect_sql := v_intersect_sql || '( select index_code, row_number() over (partition by index_code order by 1) instance from ( ' ;
      v_intersect_sql := v_intersect_sql || v_SQL_set2 || ' ) ) b ' ;
      v_intersect_sql := v_intersect_sql || 'where (a.index_code = b.index_code) and (a.instance = b.instance) and (a.index_code is not null) and (b.index_code is not null)' ;
      --dbms_output.put_line('v_intersect_sql=' || v_intersect_sql) ;

      -- Run the INTERSECT count SQL and read the result
      --dbms_output.put_line('S' || CHR(50104) || 'rensen similarity, INTERSECT SQL: ' || v_intersect_sql) ;
      OPEN v_cursor FOR v_intersect_sql ;
      FETCH v_cursor INTO v_result ;
      v_count_intersect := v_result.result ;
      CLOSE v_cursor ;

      -- Set 1
      --dbms_output.put_line('S' || CHR(50104) || 'rensen similarity, SET 1 SQL: ' || v_SQL_set1) ;
      OPEN v_cursor FOR 'select count(1) from ( ' || v_SQL_set1 || ' )' ;
      FETCH v_cursor INTO v_result ;
      v_count_set1 := v_result.result ;
      CLOSE v_cursor ;
      --dbms_output.put_line('v_count_set1=' || v_count_set1) ;

      -- Set 2
      --dbms_output.put_line('S' || CHR(50104) || 'rensen similarity, SET 2 SQL: ' || v_SQL_set2) ;
      OPEN v_cursor FOR 'select count(1) from ( ' || v_SQL_set2 || ' )' ;
      FETCH v_cursor INTO v_result ;
      v_count_set2 := v_result.result ;
      CLOSE v_cursor ;
      --dbms_output.put_line('v_count_set2=' || v_count_set2) ;

      -- Calculate the S?rensen similarity
      IF (v_count_set1 + v_count_set2) <> 0 THEN
         v_index := (2 * v_count_intersect) / (v_count_set1 + v_count_set2) ;
      ELSE
         v_index := null ;
      END IF ;

      -- Return the result
      --dbms_output.put_line('v_index=' || v_index) ;
      RETURN v_index ;

   -- Handle unhandled errors by logging and aborting
   EXCEPTION
      WHEN OTHERS THEN
         -- Get errors
         v_err_code := SQLCODE ;
         v_err_msg  := SUBSTR(SQLERRM, 1, 241) ;

         -- Output for debugging
         -- Too much logging for DD Lit. Algorithm - comment out
         --WRITE_LOG ('SORENSEN_SIMILARITY_INDEX', HALO_DB_LOGGER.K_LL_DEBUG, 'SQL 1: ' || p_SQL1);
         --WRITE_LOG ('SORENSEN_SIMILARITY_INDEX', HALO_DB_LOGGER.K_LL_DEBUG, 'SQL 2: ' || p_SQL2);
         WRITE_LOG ('SORENSEN_SIMILARITY_INDEX', HALO_DB_LOGGER.K_LL_ERROR, 'Sorensen_similarity_index, error in procedure: ' || v_err_msg);
         RETURN NULL ;
   END Sorensen_Similarity_Index;

   FUNCTION leftshift(pNumber IN NUMBER, pPlaces IN NUMBER, pMaxWidth IN NUMBER) RETURN NUMBER DETERMINISTIC IS

   vResult NUMBER ;
   vMask   NUMBER ;
   BEGIN
      -- Perform left shift (in binary this is x2)
      vResult := pNumber * power(2, pPlaces) ;

      -- Trim if it got too big
      IF vResult >= power(2, pMaxWidth) THEN
         -- Create a mask for the maximum size
         vMask := power(2, pMaxWidth)-1 ;

         -- Apply mask to trim to maximum size
         vResult := BitAND(vResult, vMask) ;
      END IF ;

      RETURN vResult ;
   END ;

   FUNCTION BitOR(pNumber1 IN NUMBER, pNumber2 IN NUMBER) RETURN NUMBER DETERMINISTIC IS

   BEGIN
      RETURN pNumber1+pNumber2-BitAND(pNumber1,pNumber2) ;
   END BitOR;

   FUNCTION BitXOR(pNumber1 IN NUMBER, pNumber2 IN NUMBER) RETURN NUMBER DETERMINISTIC IS

   BEGIN
      RETURN BitOR(pNumber1, pNumber2) - BitAND(pNumber1, pNumber2) ;
   END BitXOR;

   FUNCTION GetBit(p_Number IN NUMBER, p_Position IN NUMBER) RETURN NUMBER DETERMINISTIC IS

   BEGIN
      RETURN LEAST(BITAND(p_Number, POWER(2, p_Position-1)), 1);
   END GetBit;
   
   FUNCTION ClearBit(p_Number IN NUMBER, p_Position IN NUMBER) RETURN NUMBER DETERMINISTIC IS
      v_bitmask     NUMBER;
      v_posval      NUMBER;
      v_result      NUMBER := p_Number;
   BEGIN
      v_bitmask := POWER(2, 32) - 1;
      v_posval  := POWER(2, p_Position-1);
      v_bitmask := v_bitmask - v_posval;

      v_result := BITAND(p_Number, v_bitmask);

      RETURN v_result;
   END ClearBit;
   
   FUNCTION SetBit(p_Number IN NUMBER, p_Position IN NUMBER) RETURN NUMBER DETERMINISTIC IS
      v_posval      NUMBER;
      v_result      NUMBER := p_Number;
   BEGIN
      v_posval := POWER(2, p_Position-1);
      v_result := BitOR(v_result, v_posval);
      RETURN v_result;
   END SetBit;

   FUNCTION SetBit(p_Number IN NUMBER, p_Position IN NUMBER, p_Value IN NUMBER) RETURN NUMBER DETERMINISTIC IS
      v_result NUMBER := p_Number;
   BEGIN
      IF p_Value IS NOT NULL THEN
         IF p_Value <> 0 THEN
            -- Set
            RETURN SetBit(p_Number, p_Position);
         ELSE
            -- Clear
            RETURN ClearBit(p_Number, p_Position);      
         END IF;
      END IF;
      
      RETURN v_result;
   END SetBit;

--   PROCEDURE DBMS_PRINT_CLOB (pClob IN CLOB) IS
--
--   L_OFFSET   NUMBER := 0;
--
--   BEGIN
--      LOOP EXIT WHEN L_OFFSET > DBMS_LOB.GETLENGTH (pClob);
--         DBMS_OUTPUT.PUT_LINE (DBMS_LOB.SUBSTR (pClob, 1999, L_OFFSET));
--         L_OFFSET := L_OFFSET + 2000;
--      END LOOP;
--   END;
--
--   PROCEDURE DBMS_PRINT_CLOB (pClob IN CLOB) IS
--
--   L_OFFSET   NUMBER := 0;
--
--   BEGIN
--      LOOP EXIT WHEN L_OFFSET > DBMS_LOB.GETLENGTH (pClob);
--         DBMS_OUTPUT.PUT_LINE (DBMS_LOB.SUBSTR (pClob, 254, L_OFFSET) || '~');
--         L_OFFSET := L_OFFSET + 255;
--      END LOOP;
--   END;

   PROCEDURE DBMS_PRINT_CLOB (pClob IN CLOB) IS

      v_amt INTEGER := 3000;
      v_pos INTEGER := 1;
      v_buf VARCHAR2 (4000 CHAR);

   BEGIN
      -- New taken from Peter's REST API writer
      LOOP
         BEGIN
            dbms_lob.read(pClob, v_amt, v_pos, v_buf);
            v_pos := v_pos + v_amt;
            DBMS_OUTPUT.PUT_LINE (v_buf); 
         EXCEPTION
            WHEN NO_DATA_FOUND THEN
               EXIT;
         END;
      END LOOP;
   END DBMS_PRINT_CLOB;

   FUNCTION CRC_STR (pString IN VARCHAR2) RETURN NUMBER IS

   vPos       NUMBER ;
   vPos2      NUMBER ;
   --vCRC       NUMBER := 16 ;        -- Use Poly 4129
   vCRC       NUMBER := 32;           -- Use Poly 79764919
   --vPoly      NUMBER := 4129 ;      -- x^16+x^12+x^5+1 = (1) 0001 0000 0010 0001 = 0x1021
   vPoly      NUMBER := 79764919 ;    -- IEEE 802.3 x32 + x26 + x23 + x22 + x16 + x12 + x11 + x10 + x8 + x7 + x5 + x4 + x2 + x + 1 (V.42, MPEG-2, PNG [10]);
   vRemainder NUMBER := 0;
   vByte      NUMBER(8, 0) ;
   vLength    NUMBER := 0;

   -- // Most significant bit first (big-endian)
   -- // x^16+x^12+x^5+1 = (1) 0001 0000 0010 0001 = 0x1021

   -- function crc(byte array string[1..len], int len) {
   --     remainder := 0
   --     // A popular variant complements remainder here
   --     for i from 1 to len {
   --         remainder := remainder xor (string[i] leftShift (n-8))   // n = 16 in this example
   --
   --         for j from 1 to 8 {   // Assuming 8 bits per byte
   --             if remainder and 0x8000 {   // if leftmost (most significant) bit is set
   --                 remainder := (remainder leftShift 1) xor 0x1021
   --             } else {
   --                 remainder := remainder leftShift 1
   --             }
   --             remainder := remainder and 0xffff      // Trim remainderainder to 16 bits
   --         }
   --     }
   --     // A popular variant complements remainder here
   --     return remainder
   -- }

   BEGIN
      vLength := length(pString);
      --dbms_output.put_line ('Length=' || to_char(vLength));

      FOR vPos IN 1..vLength LOOP
         vByte := ascii(substr(pString, vPos, 1)) ;
         vRemainder := BitXOR(vRemainder, leftshift(vByte, vCRC-8, vCRC)) ;

         FOR vPos2 IN 1..8
         LOOP

            -- Check if most significant bit is set
            IF BitAND(vRemainder, power(2, vCRC-1)) = (power(2, vCRC-1)) THEN  -- 32767
               vRemainder := BitXOR(leftshift(vRemainder, 1, vCRC), vPoly) ;
            ELSE
               vRemainder := leftshift(vRemainder, 1, vCRC) ;
            END IF ;

            vRemainder := BitAND(vRemainder, power(2, vCRC) - 1) ;   -- 65535
         END LOOP ;

      END LOOP ;

      RETURN vRemainder ;

   EXCEPTION
     WHEN OTHERS THEN
        BEGIN
           -- Consider logging the error and then re-raise
           WRITE_LOG('CRC_STR', HALO_DB_LOGGER.K_LL_ERROR, 'Exception in CRC_STR for incoming string "' || pString || '": ' || SQLERRM || CHR(13) || CHR(10) || DBMS_UTILITY.FORMAT_ERROR_BACKTRACE);
           RAISE;
           RETURN vRemainder;
        END ;
   END CRC_STR;

   FUNCTION CRC_CLOB (pString IN CLOB) RETURN NUMBER DETERMINISTIC IS

   vPos       NUMBER ;
   vPos2      NUMBER ;
   --vCRC       NUMBER := 16 ;        -- Use Poly 4129
   vCRC       NUMBER := 32;           -- Use Poly 79764919
   --vPoly      NUMBER := 4129 ;      -- x^16+x^12+x^5+1 = (1) 0001 0000 0010 0001 = 0x1021
   vPoly      NUMBER := 79764919 ;    -- IEEE 802.3 x32 + x26 + x23 + x22 + x16 + x12 + x11 + x10 + x8 + x7 + x5 + x4 + x2 + x + 1 (V.42, MPEG-2, PNG [10]);
   vRemainder NUMBER := 0;
   vByte      NUMBER(8, 0) ;
   vLength    NUMBER := 0;

   -- // Most significant bit first (big-endian)
   -- // x^16+x^12+x^5+1 = (1) 0001 0000 0010 0001 = 0x1021

   -- function crc(byte array string[1..len], int len) {
   --     remainder := 0
   --     // A popular variant complements remainder here
   --     for i from 1 to len {
   --         remainder := remainder xor (string[i] leftShift (n-8))   // n = 16 in this example
   --
   --         for j from 1 to 8 {   // Assuming 8 bits per byte
   --             if remainder and 0x8000 {   // if leftmost (most significant) bit is set
   --                 remainder := (remainder leftShift 1) xor 0x1021
   --             } else {
   --                 remainder := remainder leftShift 1
   --             }
   --             remainder := remainder and 0xffff      // Trim remainderainder to 16 bits
   --         }
   --     }
   --     // A popular variant complements remainder here
   --     return remainder
   -- }

   BEGIN
      vLength := dbms_lob.getlength(pString);
      --dbms_output.put_line ('Length=' || to_char(vLength));
      FOR vPos IN 1..vLength
      LOOP
         vByte := ascii(DBMS_LOB.substr(pString, 1, vPos)) ;
         --dbms_output.put_line ('Byte=' || to_char(vByte));
         vRemainder := BitXOR(vRemainder, leftshift(vByte, vCRC-8, vCRC)) ;

         FOR vPos2 IN 1..8 LOOP

            -- Check if most significant bit is set
            IF BitAND(vRemainder, power(2, vCRC-1)) = (power(2, vCRC-1)) THEN  -- 32767 or 2147483647
               vRemainder := BitXOR(leftshift(vRemainder, 1, vCRC), vPoly) ;
            ELSE
               vRemainder := leftshift(vRemainder, 1, vCRC) ;
            END IF ;

            vRemainder := BitAND(vRemainder, power(2, vCRC) - 1) ;   -- 65535
         END LOOP ;

      END LOOP ;

      RETURN vRemainder ;

   EXCEPTION
     WHEN OTHERS THEN
        BEGIN
           -- Consider logging the error and then re-raise
           WRITE_LOG('CRC_CLOB', HALO_DB_LOGGER.K_LL_ERROR, 'Exception in CRC_CLOB for incoming string "' || pString || '": ' || SQLERRM || CHR(13) || CHR(10) || DBMS_UTILITY.FORMAT_ERROR_BACKTRACE);
           RAISE;
           RETURN vRemainder;
        END ;
   END CRC_CLOB;

   FUNCTION FIRSTWORD (strIn IN VARCHAR2) RETURN VARCHAR2 DETERMINISTIC IS

   v_counter   NUMBER ;
   v_found_at  NUMBER ;
   strResult   VARCHAR2 (32767) ;

   BEGIN
      -- Initialize
      strResult  := trim(strIn) ;
      v_counter  := 0 ;
      v_found_at := 0 ;

      -- Check valid string
      IF (strResult is null) THEN
         RETURN null ;
      END IF ;

      -- Find any non A to Z character
      FOR v_counter IN 1 .. length(strResult) LOOP
         IF upper(substr(strResult, v_counter, 1)) NOT IN ('A', 'B', 'C', 'D', 'E', 'F', 'G', 'H', 'I', 'J', 'K', 'L', 'M',
                                                           'N', 'O', 'P', 'Q', 'R', 'S', 'T', 'U', 'V', 'W', 'X', 'Y', 'Z') THEN
            v_found_at := v_counter ;
            EXIT ;
         END IF ;
      END LOOP ;

      -- Take the first word
      IF v_found_at > 0 THEN
         strResult := substr(strResult, 1, v_found_at-1) ;
      END IF ;

      -- Return the string
      RETURN strResult;

   EXCEPTION
     WHEN OTHERS THEN
        BEGIN
           -- Consider logging the error and then re-raise
           WRITE_LOG('FIRSTWORD', HALO_DB_LOGGER.K_LL_ERROR, 'Exception in FIRSTWORD for incoming string "' || strIn || '": ' || SQLERRM || CHR(13) || CHR(10) || DBMS_UTILITY.FORMAT_ERROR_BACKTRACE);
           RAISE;
           RETURN NULL;
        END ;
   END FIRSTWORD ;

   FUNCTION LASTWORD (strIn IN VARCHAR2) RETURN VARCHAR2 DETERMINISTIC IS

   v_counter   NUMBER ;
   v_found_at  NUMBER ;
   strResult   VARCHAR2 (32767) ;

   BEGIN
      -- Initialize
      strResult  := trim(strIn) ;
      v_counter  := 0 ;
      v_found_at := 0 ;

      -- Check valid string
      IF (strResult is null) THEN
         RETURN null ;
      END IF ;

      -- Find any non A to Z character
      FOR v_counter IN REVERSE 1..length(strResult) LOOP
         IF upper(substr(strResult, v_counter, 1)) NOT IN ('A', 'B', 'C', 'D', 'E', 'F', 'G', 'H', 'I', 'J', 'K', 'L', 'M',
                                                           'N', 'O', 'P', 'Q', 'R', 'S', 'T', 'U', 'V', 'W', 'X', 'Y', 'Z') THEN
            v_found_at := v_counter ;
            EXIT ;
         END IF ;
      END LOOP ;

      -- Take the last word
      strResult := substr(strResult, v_found_at+1) ;

      -- Return the string
      RETURN strResult;

   EXCEPTION
     WHEN OTHERS THEN
        BEGIN
           -- Consider logging the error and then re-raise
           WRITE_LOG('LASTWORD', HALO_DB_LOGGER.K_LL_ERROR, 'Exception in LASTWORD for incoming string "' || strIn || '": ' || SQLERRM || CHR(13) || CHR(10) || DBMS_UTILITY.FORMAT_ERROR_BACKTRACE);
           RAISE;
           RETURN NULL;
        END ;
   END LASTWORD ;

   FUNCTION SOUNDEX_TRIM (pIn IN VARCHAR2) RETURN VARCHAR2 DETERMINISTIC IS

      intPosition     NUMBER ;
      intStartofword  NUMBER ;
      intWordCount    NUMBER ;
      strIn           VARCHAR2 (32767) ;
      strResult       VARCHAR2 (32767) ;
      booNewWord      BOOLEAN ;

      /*
      TYPE typWord IS TABLE OF VARCHAR2(255) INDEX BY VARCHAR2(255) ;
      arrWord typWord ;
      */

      FUNCTION SOUNDEX_REALLY_TRIM (pMiniString IN VARCHAR2)
      RETURN VARCHAR2 IS

      intCounter  NUMBER ;
      strResult   VARCHAR2 (32767) ;

      BEGIN
         strResult := trim(pMiniString) ;
         intCounter := length(strResult) ;
         WHILE (intCounter > 0)
         LOOP
            IF substr(strResult, intCounter, 1) = '0' THEN
               strResult := substr(strResult, 1, length(strResult)-1) ;
               intCounter := intCounter - 1 ;
            ELSE
               EXIT ;
            END IF ;
         END LOOP ;
         RETURN strResult ;
      EXCEPTION
        WHEN OTHERS THEN
           BEGIN
              -- Consider logging the error and then re-raise
              WRITE_LOG('SOUNDEX_REALLY_TRIM', HALO_DB_LOGGER.K_LL_ERROR, 'Exception in SOUNDEX_REALLY_TRIM for incoming string "' || pMiniString || '": ' || SQLERRM || CHR(13) || CHR(10) || DBMS_UTILITY.FORMAT_ERROR_BACKTRACE);
              RAISE;
              RETURN NULL;
           END ;
      END ;

   BEGIN
      -- Initialize
      intPosition := 1 ;
      intStartofword := 1 ;
      intWordCount := 0 ;
      booNewWord := FALSE ;
      strResult := '' ;
      strIn := pIn ;

      -- Check valid string
      IF (strIn is null) THEN
         RETURN null ;
      END IF ;

      -- Go through character by character
      FOR intPosition IN 1 .. length(strIn)
      LOOP
         IF substr(strIn, intPosition, 1) IN (';', ' ') THEN
            -- A symbol / punctuation character found
            IF (NOT booNewWord) THEN
               IF ((intPosition-intStartofword) > 0) THEN
                  strResult := strResult || SOUNDEX_REALLY_TRIM(substr(strIn, intStartofword, (intPosition-intStartofword))) || ';' ;
               END IF ;
               intWordCount := intWordCount + 1 ;
               booNewWord := TRUE ;
            END IF ;
         ELSE
            -- A non-symbolic character found
            IF booNewWord THEN
               -- The new word has started
               intStartofword := intPosition ;
               booNewWord := FALSE ;
            END IF ;
         END IF ;
      END LOOP ;

      -- Get the last word (also if it's the only one!)
      IF NOT booNewWord THEN
         strResult := strResult || SOUNDEX_REALLY_TRIM(substr(strIn, intStartofword, (length(strIn)-intStartofword)+1)) ;
      END IF ;

      -- Remove any trailing semi-colon delimiter
      IF substr(strResult, length(strResult), 1) = ';' THEN
         strResult := substr(strResult, 1, length(strResult)-1) ;
      END IF ;

      -- Return the string
      RETURN strResult;

   EXCEPTION
     WHEN OTHERS THEN
        BEGIN
           -- Consider logging the error and then re-raise
           WRITE_LOG('SOUNDEX_TRIM', HALO_DB_LOGGER.K_LL_ERROR, 'Exception in SOUNDEX_TRIM for incoming string "' || strIn || '": ' || SQLERRM || CHR(13) || CHR(10) || DBMS_UTILITY.FORMAT_ERROR_BACKTRACE);
           RAISE;
           RETURN NULL;
        END ;
   END SOUNDEX_TRIM;

   FUNCTION SOUNDEX_PREFIX (strIn IN VARCHAR2) RETURN VARCHAR2 DETERMINISTIC IS

   strResult VARCHAR2(32767) ;

   BEGIN
      -- Capitalize the incoming string
      strResult := upper(trim(strIn)) ;

      -- Check valid string
      IF (strResult is null) THEN
         RETURN null ;
      END IF ;

      -- Perform the following substitutions which are significant at the beginning of the word
      -- KN -> N
      -- PF -> F
      -- PS -> S
      -- PH -> F
      -- K -> C

      -- First two characters
      CASE substr(strResult, 1, 2)
         WHEN 'KN' THEN
            strResult := 'N' || substr(strResult, 3) ;
         WHEN 'PF' THEN
            strResult := 'F' || substr(strResult, 3) ;
         WHEN 'PH' THEN
            strResult := 'F' || substr(strResult, 3) ;
         WHEN 'PS' THEN
            strResult := 'S' || substr(strResult, 3) ;
         ELSE
            strResult := strResult ;
      END CASE ;

      -- First character
      CASE substr(strResult, 1, 1)
         WHEN 'K' THEN
            strResult := 'C' || substr(strResult, 2) ;
         ELSE
            strResult := strResult ;
      END CASE ;

      -- Call normal Soundex
      RETURN SOUNDEX(strResult) ;

   EXCEPTION
     WHEN OTHERS THEN
        -- Consider logging the error and then re-raise
        WRITE_LOG('SOUNDEX_PREFIX', HALO_DB_LOGGER.K_LL_ERROR, 'Exception in SOUNDEX_PREFIX for incoming string "' || strIn || '": ' || SQLERRM || CHR(13) || CHR(10) || DBMS_UTILITY.FORMAT_ERROR_BACKTRACE);
        RAISE;
        RETURN NULL;
   END SOUNDEX_PREFIX ;

   FUNCTION SOUNDEX2 (pIn IN VARCHAR2) RETURN VARCHAR2 DETERMINISTIC IS

   intPosition     NUMBER ;
   intStartofword  NUMBER ;
   intWordCount    NUMBER ;
   strIn           VARCHAR2 (32767) ;
   strResult       VARCHAR2 (32767) ;
   booNewWord      BOOLEAN ;

   /*
   TYPE typWord IS TABLE OF VARCHAR2(32767) INDEX BY VARCHAR2(32767) ;
   arrWord typWord ;
   */

   BEGIN
      -- Initialize
      intPosition := 1 ;
      intStartofword := 1 ;
      intWordCount := 0 ;
      booNewWord := FALSE ;
      strResult := '' ;
      strIn := upper(trim(pIn)) ;    -- This upper(trim())s and removes everything except A-Z and 0-9

      -- Check valid string
      IF (strIn is null) THEN
         RETURN null ;
      END IF ;

      -- Go through character by character
      FOR intPosition IN 1 .. length(strIn)
      LOOP
         IF upper(substr(strIn, intPosition, 1)) NOT IN ('A', 'B', 'C', 'D', 'E', 'F', 'G', 'H', 'I', 'J', 'K', 'L', 'M',
                                                         'N', 'O', 'P', 'Q', 'R', 'S', 'T', 'U', 'V', 'W', 'X', 'Y', 'Z') THEN
            -- A symbol / punctuation character found
            IF (NOT booNewWord) THEN
               IF ((intPosition-intStartofword) > 0) THEN
                  strResult := strResult || SOUNDEX_PREFIX(substr(strIn, intStartofword, (intPosition-intStartofword))) || ';' ;
               END IF ;
               intWordCount := intWordCount + 1 ;
               booNewWord := TRUE ;
            END IF ;
         ELSE
            -- A non-symbolic character found
            IF booNewWord THEN
               -- The new word has started
               intStartofword := intPosition ;
               booNewWord := FALSE ;
            END IF ;
         END IF ;
      END LOOP ;

      -- Get the last word (also if it's the only one!)
      IF NOT booNewWord THEN
         strResult := strResult || SOUNDEX_PREFIX(substr(strIn, intStartofword, (length(strIn)-intStartofword)+1)) ;
      END IF ;

      -- Remove any trailing semi-colon delimiter
      IF substr(strResult, length(strResult), 1) = ';' THEN
         strResult := substr(strResult, 1, length(strResult)-1) ;
      END IF ;

      -- Return the string
      RETURN strResult;

   EXCEPTION
     WHEN OTHERS THEN
        BEGIN
           -- Consider logging the error and then re-raise
           WRITE_LOG('SOUNDEX2', HALO_DB_LOGGER.K_LL_ERROR, 'Exception in SOUNDEX2 for incoming string "' || pIn || '": ' || SQLERRM || CHR(13) || CHR(10) || DBMS_UTILITY.FORMAT_ERROR_BACKTRACE);
           RAISE;
           RETURN NULL;
        END ;
   END SOUNDEX2 ;

   FUNCTION DATE_DIFF (date1 IN DATE, date2 IN DATE) RETURN DATE DETERMINISTIC IS

   v_diff_secs  NUMBER ;
   v_days       NUMBER ;
   v_secs       NUMBER ;
   v_whole_secs NUMBER ;
   v_frac_secs  NUMBER ;
   v_diff_date  DATE ;

   BEGIN
      -- If either date is null, we can't calculate a difference
      IF (date1 IS NULL) OR (date2 IS NULL) THEN
         RETURN NULL ;
      END IF ;

      -- Calculate the difference in seconds
      v_diff_secs := (date1 - date2)*24*60*60 ;
      IF v_diff_secs IS NULL THEN
         RETURN NULL ;
      END IF ;

      -- Get the number of whole days  (date portion)
      v_days := v_diff_secs / 86400 ;  -- This isn't used in this version

      -- Get the number of seconds remaining  (time portion)
      v_secs := mod(v_diff_secs, 86400) ;

      -- Get the number of whole seconds (non-fractional)
      v_whole_secs := trunc(v_secs) ;

      -- Get the fractional part of the seconds
      v_frac_secs := v_secs-v_whole_secs ;

      -- Convert to date
      BEGIN
         -- Convert the whole seconds into date format
         v_diff_date := TO_DATE(v_whole_secs,'SSSSS') ;

         -- Add on the fractional seconds - as days!
         v_diff_date := v_diff_date + (v_frac_secs/86400) ;
      EXCEPTION
         WHEN OTHERS THEN
            dbms_output.put_line('DATE_DIFF Error: ' || SQLERRM) ;
            dbms_output.put_line('DATE_DIFF v_diff_secs: ' || v_diff_secs) ;
            RETURN NULL ;
      END ;

      -- Return as date
      RETURN v_diff_date ;

   EXCEPTION
     WHEN OTHERS THEN
        -- Consider logging the error and then re-raise
        WRITE_LOG('DATE_DIFF', HALO_DB_LOGGER.K_LL_ERROR, 'Exception in DATE_DIFF for incoming date1="' || date1 || '", date2="' || date2 || '": ' || SQLERRM || CHR(13) || CHR(10) || DBMS_UTILITY.FORMAT_ERROR_BACKTRACE);
        RAISE;
   END DATE_DIFF;

   FUNCTION TIMESTAMP_DIFF (A TIMESTAMP, B TIMESTAMP) RETURN NUMBER DETERMINISTIC IS
      v_result      NUMBER;
      v_gt_val      VARCHAR2(1 CHAR);
      v_diff        INTERVAL DAY TO SECOND;   -- See: https://www.oracletutorial.com/oracle-basics/oracle-interval/
      v_diff_days   NUMBER;
      v_diff_hrs    NUMBER;
      v_diff_mins   NUMBER;
      v_diff_secs   NUMBER;
   BEGIN
      IF (A IS NOT NULL) AND (B IS NOT NULL) THEN

         -- Calculate | absolute | difference
         BEGIN
            IF A >= B THEN
               WRITE_LOG('TIMESTAMP_DIFF', HALO_DB_LOGGER.K_LL_DEBUG, 'Parameter A has the greater value');
               v_diff := A-B;
               v_gt_val := 'A';
            ELSE
               WRITE_LOG('TIMESTAMP_DIFF', HALO_DB_LOGGER.K_LL_DEBUG, 'Parameter B has the greater value');
               v_diff := B-A;
               v_gt_val := 'B';
            END IF;
         EXCEPTION
            WHEN OTHERS THEN
               IF SQLCODE = -01873 THEN  -- Leading Interval is too small!
                  IF A >= B THEN
                     WRITE_LOG('TIMESTAMP_DIFF', HALO_DB_LOGGER.K_LL_DEBUG, 'Parameter A has the greater value, and the difference was > 365 days!');
                     v_diff := (A-365)-B;
                     v_gt_val := 'A';
                  ELSE
                     WRITE_LOG('TIMESTAMP_DIFF', HALO_DB_LOGGER.K_LL_DEBUG, 'Parameter B has the greater value, and the difference was > 365 days!');
                     v_diff := (B-365)-A;
                     v_gt_val := 'B';
                  END IF;
               ELSE
                  RAISE;
               END IF;
         END;

         -- Extract the diffs as separate fields
         v_diff_days := EXTRACT (DAY FROM v_diff);
         v_diff_hrs := EXTRACT (HOUR FROM v_diff);
         v_diff_mins := EXTRACT (MINUTE FROM v_diff);
         v_diff_secs := EXTRACT (SECOND FROM v_diff);
         
         -- Sum up the diff in seconds
         v_result := (v_diff_days*24*60*60) + (v_diff_hrs*60*60) + (v_diff_mins*60) + v_diff_secs;

         -- Flip it negative if B was greater than A
         IF v_gt_val = 'B' THEN
            WRITE_LOG('TIMESTAMP_DIFF', HALO_DB_LOGGER.K_LL_DEBUG, 'Parameter B has the greater value, so result will be negated!');
            v_result := -v_result;
         END IF;

      END IF;

      RETURN v_result;
   EXCEPTION
     WHEN OTHERS THEN
        -- Consider logging the error and then re-raise
        WRITE_LOG('TIMESTAMP_DIFF', HALO_DB_LOGGER.K_LL_ERROR, 'Exception in TIMESTAMP_DIFF for incoming A="' || A || '", B="' || B || '": ' || SQLERRM || CHR(13) || CHR(10) || DBMS_UTILITY.FORMAT_ERROR_BACKTRACE);
        RAISE;
   END TIMESTAMP_DIFF;

   FUNCTION FORMAT_TIMESTAMP (p_TS IN TIMESTAMP) RETURN VARCHAR2 DETERMINISTIC IS
   BEGIN
      RETURN to_char(p_TS, 'RRRR-MM-DD HH24:MI:SS');
   EXCEPTION
     WHEN OTHERS THEN
        -- Consider logging the error and then re-raise
        WRITE_LOG('FORMAT_TIMESTAMP', HALO_DB_LOGGER.K_LL_ERROR, 'Exception in FORMAT_TIMESTAMP for incoming p_TS="' || p_TS || '": ' || SQLERRM || CHR(13) || CHR(10) || DBMS_UTILITY.FORMAT_ERROR_BACKTRACE);
        RAISE;
   END FORMAT_TIMESTAMP;

   FUNCTION TO_TIMESTAMP_NO_TZ (p_TS IN TIMESTAMP) RETURN TIMESTAMP DETERMINISTIC IS
   BEGIN
      RETURN TO_TIMESTAMP(TO_CHAR(p_TS, 'RRRR-MM-DD HH24:MI:SS.FF'), 'RRRR-MM-DD HH24:MI:SS.FF');
   EXCEPTION
     WHEN OTHERS THEN
        -- Consider logging the error and then re-raise
        WRITE_LOG('TO_TIMESTAMP_NO_TZ', HALO_DB_LOGGER.K_LL_ERROR, 'Exception in TO_TIMESTAMP_NO_TZ for incoming p_TS="' || p_TS || '": ' || SQLERRM || CHR(13) || CHR(10) || DBMS_UTILITY.FORMAT_ERROR_BACKTRACE);
        RAISE;
   END TO_TIMESTAMP_NO_TZ;

   PROCEDURE RESET_TBL_DEGREE (p_TableName IN VARCHAR2) IS
      v_sql VARCHAR2(2000);
   BEGIN
      v_sql := 'ALTER TABLE "' || p_TableName || '" PARALLEL (DEGREE ' || CASE k_PARALLEL_DEGREE_ATTRIBUTE WHEN 0 THEN 'DEFAULT' ELSE to_char(k_PARALLEL_DEGREE_ATTRIBUTE) END || ' INSTANCES ' || CASE k_PARALLEL_INSTANCES_ATTRIBUTE WHEN 0 THEN 'DEFAULT' ELSE to_char(k_PARALLEL_INSTANCES_ATTRIBUTE) END || ')';
      EXEC_NO_ERR (k_MODULE_NAME, k_PACKAGE_NAME, 'RESET_TBL_DEGREE', v_sql);
   END RESET_TBL_DEGREE;

   PROCEDURE RESET_IDX_DEGREE (p_IndexName IN VARCHAR2) IS
      v_sql VARCHAR2(2000);
   BEGIN
      v_sql := 'ALTER INDEX "' || p_IndexName || '" PARALLEL (DEGREE ' || CASE k_PARALLEL_DEGREE_ATTRIBUTE WHEN 0 THEN 'DEFAULT' ELSE to_char(k_PARALLEL_DEGREE_ATTRIBUTE) END || ' INSTANCES ' || CASE k_PARALLEL_INSTANCES_ATTRIBUTE WHEN 0 THEN 'DEFAULT' ELSE to_char(k_PARALLEL_INSTANCES_ATTRIBUTE) END || ')';
      EXEC_NO_ERR (k_MODULE_NAME, k_PACKAGE_NAME, 'RESET_IDX_DEGREE', v_sql);
   END RESET_IDX_DEGREE;

   PROCEDURE RESET_DEGREES_FOR_TBL (p_TableName IN VARCHAR2) IS
      v_sql VARCHAR2(2000);
   BEGIN
      -- This is a procedure to dynamically alter all of the Tables & Indexes in the Schema.  It sets:

      -- Do Tables
      RESET_TBL_DEGREE (p_TableName);

      -- Do Indexes
      FOR c_indexes IN (SELECT /*+ NO_STATEMENT_QUEUING NO_CPU_COSTING NO_PARALLEL */ INDEX_NAME FROM USER_INDEXES WHERE (TABLE_NAME = p_TableName) AND (INDEX_TYPE <> 'LOB') AND (TABLESPACE_NAME IS NOT NULL) AND (nvl(GENERATED, 'N') = 'N') AND TRIM(DEGREE) <> to_char(k_PARALLEL_DEGREE_ATTRIBUTE))
      LOOP
         -- Disable parallelism by default
         v_sql := 'ALTER INDEX ' || c_indexes.INDEX_NAME || ' PARALLEL (DEGREE ' || CASE k_PARALLEL_DEGREE_ATTRIBUTE WHEN 0 THEN 'DEFAULT' ELSE to_char(k_PARALLEL_DEGREE_ATTRIBUTE) END || ' INSTANCES ' || CASE k_PARALLEL_INSTANCES_ATTRIBUTE WHEN 0 THEN 'DEFAULT' ELSE to_char(k_PARALLEL_INSTANCES_ATTRIBUTE) END || ')';
         EXEC_NO_ERR (k_MODULE_NAME, k_PACKAGE_NAME, 'RESET_DEGREES_FOR_TBL', v_sql);
      END LOOP ;
   END RESET_DEGREES_FOR_TBL;

   PROCEDURE RESET_DEGREES IS
      v_sql VARCHAR2(2000);
   BEGIN
      -- This is a procedure to dynamically alter all of the Tables & Indexes in the Schema.  It sets:

      -- Do Tables
      FOR c_tables IN (SELECT /*+ NO_STATEMENT_QUEUING NO_CPU_COSTING NO_PARALLEL */ TABLE_NAME FROM USER_TABLES WHERE TABLESPACE_NAME IS NOT NULL AND TRIM(DEGREE) <> to_char(k_PARALLEL_DEGREE_ATTRIBUTE))
      LOOP
         -- Disable parallelism by default
         v_sql := 'ALTER TABLE ' || c_tables.TABLE_NAME || ' PARALLEL (DEGREE ' || CASE k_PARALLEL_DEGREE_ATTRIBUTE WHEN 0 THEN 'DEFAULT' ELSE to_char(k_PARALLEL_DEGREE_ATTRIBUTE) END || ' INSTANCES ' || CASE k_PARALLEL_INSTANCES_ATTRIBUTE WHEN 0 THEN 'DEFAULT' ELSE to_char(k_PARALLEL_INSTANCES_ATTRIBUTE) END || ')';
         EXEC_NO_ERR (k_MODULE_NAME, k_PACKAGE_NAME, 'RESET_DEGREES', v_sql);
      END LOOP ;

      -- Do Indexes
      FOR c_indexes IN (SELECT /*+ NO_STATEMENT_QUEUING NO_CPU_COSTING NO_PARALLEL */ INDEX_NAME FROM USER_INDEXES WHERE (INDEX_TYPE <> 'LOB') AND (TABLESPACE_NAME IS NOT NULL) AND (COALESCE (GENERATED, 'N') = 'N') AND TRIM(DEGREE) <> to_char(k_PARALLEL_DEGREE_ATTRIBUTE))
      LOOP
         -- Disable parallelism by default
         v_sql := 'ALTER INDEX ' || c_indexes.INDEX_NAME || ' PARALLEL (DEGREE ' || CASE k_PARALLEL_DEGREE_ATTRIBUTE WHEN 0 THEN 'DEFAULT' ELSE to_char(k_PARALLEL_DEGREE_ATTRIBUTE) END || ' INSTANCES ' || CASE k_PARALLEL_INSTANCES_ATTRIBUTE WHEN 0 THEN 'DEFAULT' ELSE to_char(k_PARALLEL_INSTANCES_ATTRIBUTE) END || ')';
         EXEC_NO_ERR (k_MODULE_NAME, k_PACKAGE_NAME, 'RESET_DEGREES', v_sql);
      END LOOP;
   END RESET_DEGREES;

   FUNCTION LONG_TO_CHAR (IN_TABLE_NAME VARCHAR2, IN_COLUMN VARCHAR2, IN_COLUMN_NAME VARCHAR2, IN_TAB_NAME VARCHAR2) RETURN VARCHAR2 IS
      TEXT_C1   VARCHAR2 (32767);
      SQL_CUR   VARCHAR2 (2000);
   BEGIN
      SQL_CUR := 'SELECT /*+ NO_STATEMENT_QUEUING NO_CPU_COSTING NO_PARALLEL */ ' || IN_COLUMN || ' FROM ' || IN_TABLE_NAME || ' WHERE COLUMN_NAME=''' || IN_COLUMN_NAME || ''' AND TABLE_NAME=''' || IN_TAB_NAME || ''' AND ROWNUM = 1';
      DBMS_OUTPUT.PUT_LINE (SQL_CUR);
      EXECUTE IMMEDIATE SQL_CUR INTO TEXT_C1;
      TEXT_C1 := SUBSTR (TEXT_C1, 1, 4000);
      RETURN TEXT_C1;
   END LONG_TO_CHAR;

   FUNCTION GET_COLUMN_DEFAULT (p_Table_Name IN VARCHAR2, p_Column_Name IN VARCHAR2) RETURN VARCHAR2 IS
      v_Long     LONG;
      v_Result   VARCHAR2 (32767);
   BEGIN
      SELECT DATA_DEFAULT
      INTO   v_Long
      FROM   USER_TAB_COLS C
      WHERE  C.TABLE_NAME = p_Table_Name
      AND    C.COLUMN_NAME = p_Column_Name;

      v_Result := TRIM(SUBSTR(v_Long, 1, 32767));

      RETURN v_Result;

   EXCEPTION
      WHEN OTHERS THEN
         LOG_ERROR ('GET_COLUMN_DEFAULT', 'Unhandled exception: ' || SQLERRM || CHR (13) || CHR (10) || DBMS_UTILITY.FORMAT_ERROR_BACKTRACE());
         RETURN NULL;
   END GET_COLUMN_DEFAULT;

   FUNCTION GET_SEARCH_CONDITION (pv_table_name VARCHAR2, pv_column_name  VARCHAR2) RETURN VARCHAR2 AS

     /* Declare local variables. */
     lv_cursor           INTEGER := DBMS_SQL.open_cursor;
     --lv_feedback         INTEGER;         -- Acknowledgement of dynamic execution
     lv_length           INTEGER;         -- Length of the input string
     lv_value_length     INTEGER;         -- Length of the output string
     --lv_constraint_name  VARCHAR2(30);    -- Constraint name
     lv_return           VARCHAR2(32767); -- Function output
     lv_stmt             VARCHAR2(2000);  -- Dynamic SQL statement
     --lv_long             LONG;            -- Dynamic LONG data type.
     lv_string           VARCHAR2(32760); -- Maximum length of LONG data type

     FUNCTION RETURN_LENGTH (pv_table_name VARCHAR2, pv_column_name VARCHAR2 ) RETURN VARCHAR2 IS

       /* Declare a target variable,  because of the limit of SELECT-INTO. */
       lv_long_view  LONG;

       /* Declare a dynamic cursor. */
       CURSOR c
       ( cv_table_name   VARCHAR2
       , cv_column_name  VARCHAR2 ) IS
         SELECT   /*+ NO_STATEMENT_QUEUING NO_CPU_COSTING NO_PARALLEL */ uc.search_condition
         FROM     user_constraints uc INNER JOIN user_cons_columns ucc
         ON       uc.table_name = ucc.table_name
         AND      uc.constraint_name = ucc.constraint_name
         WHERE    uc.table_name = UPPER(cv_table_name)
         AND      ucc.column_name = UPPER(cv_column_name)
         AND      uc.constraint_type = 'C';

     BEGIN
       /* Open, fetch, and close cursor to capture view text. */
       OPEN c (pv_table_name, pv_column_name);
       FETCH c INTO lv_long_view;
       CLOSE c;

       /* Return the output CLOB length value. */
       RETURN LENGTH(lv_long_view);
     END RETURN_LENGTH;

   BEGIN

     /* Get the length of the CLOB column value. */
     lv_length := return_length(pv_table_name, pv_column_name);

     /* Create dynamic statement. */
     lv_stmt := 'SELECT uc.search_condition'||CHR(10)
             || 'FROM   user_constraints uc INNER JOIN user_cons_columns ucc'||CHR(10)
             || 'ON     uc.table_name = ucc.table_name'||CHR(10)
             || 'AND    uc.constraint_name = ucc.constraint_name'||CHR(10)
             || 'WHERE  uc.table_name = UPPER('''||pv_table_name||''')'||CHR(10)
             || 'AND    ucc.column_name = UPPER('''||pv_column_name||''')'||CHR(10)
             || 'AND    uc.constraint_type = ''C''';

     /* Parse and define VARCHAR2 and LONG columns. */
     DBMS_SQL.parse (lv_cursor, lv_stmt, DBMS_SQL.native);
     DBMS_SQL.define_column_long (lv_cursor,1);

     /* Only attempt to process the return value when fetched. */
     IF DBMS_SQL.execute_and_fetch (lv_cursor) = 1 THEN
       DBMS_SQL.column_value_long (
           lv_cursor
         , 1
         , lv_length
         , 0
         , lv_string
         , lv_value_length);
     END IF;

     /* Check for an open cursor. */
     IF DBMS_SQL.is_open(lv_cursor) THEN
       DBMS_SQL.close_cursor(lv_cursor);
     END IF;

     /* Convert the long length string to a maximum size length. */
     lv_return := lv_string;

     RETURN lv_return;
   END GET_SEARCH_CONDITION;

   FUNCTION LONG_TO_CLOB_C (p_DBMS_SQL_CURSOR IN INTEGER, p_Col_ID IN INTEGER) RETURN CLOB AS
      /**
       * Fetches LONG column value and converts it to a CLOB.
       * @param   p_DBMS_SQL_CURSOR
       *                  DBMS_SQL cursor parsed, prepared (given column "defined"
       *                  with DBMS_SQL.DEFINE_COLUMN_LONG) and executed.
       * @param   p_Col_ID  Column ID.
       * @return  LONG column value as a CLOB.
       */

      LONG_VAL   LONG;
      LONG_LEN   INTEGER;
      BUF_LEN    INTEGER := 32760;
      CUR_POS    NUMBER := 0;

      RESULT     CLOB;
   BEGIN
      -- Create CLOB.
      DBMS_LOB.CREATETEMPORARY (RESULT, FALSE, DBMS_LOB.CALL);

      -- Piecewise fetching of the LONG column, appending to the CLOB.
      LOOP
         DBMS_SQL.COLUMN_VALUE_LONG (p_DBMS_SQL_CURSOR,
                                     p_Col_ID,
                                     BUF_LEN,
                                     CUR_POS,
                                     LONG_VAL,
                                     LONG_LEN);
         EXIT WHEN LONG_LEN = 0;
         DBMS_LOB.APPEND (RESULT, LONG_VAL);
         CUR_POS := CUR_POS + LONG_LEN;
      END LOOP;

      RETURN RESULT;
   END LONG_TO_CLOB_C;

   FUNCTION LONG_TO_CLOB (p_Tablename IN VARCHAR2, p_Row_ID IN VARCHAR2, p_Col_Name IN VARCHAR2) RETURN CLOB AS

   v_source_cursor   INTEGER;
   v_ignore          INTEGER;
   v_result_CLOB     CLOB;

   BEGIN
      v_source_cursor := DBMS_SQL.OPEN_CURSOR;
      DBMS_SQL.PARSE (v_source_cursor, 'SELECT ' || p_Col_Name || ' FROM ' || p_Tablename || ' T WHERE T.ROWID = ''' || p_Row_ID || '''', DBMS_SQL.NATIVE);
      v_ignore := DBMS_SQL.EXECUTE (v_source_cursor);
      DBMS_SQL.DEFINE_COLUMN_LONG (v_source_cursor, 1);  -- moved down 1
      IF DBMS_SQL.FETCH_ROWS (v_source_cursor) > 0 THEN
         v_result_CLOB := LONG_TO_CLOB_C (v_source_cursor, 1);
      END IF;
      DBMS_SQL.CLOSE_CURSOR(v_source_cursor);
      RETURN v_result_CLOB;
   END LONG_TO_CLOB;

   -- Handle NULL
   PROCEDURE CLOB_APPEND_CLOB (p_Clob IN OUT NOCOPY CLOB, p_Suffix IN CLOB) IS

   BEGIN
      IF p_Suffix IS NOT NULL THEN
         DBMS_LOB.APPEND (p_Clob, p_Suffix);
      END IF;
   END CLOB_APPEND_CLOB;

   -- Not a Wrapper for performance reasons
   PROCEDURE CLOB_APPEND_VARCHAR2 (p_Clob IN OUT NOCOPY CLOB, p_Suffix IN VARCHAR2) IS

   BEGIN
      IF p_Suffix IS NOT NULL THEN
         DBMS_LOB.APPEND (p_Clob, p_Suffix);
      END IF;
   END CLOB_APPEND_VARCHAR2;

   FUNCTION LIST_ACTIVE_PROCS (p_Object_Filter IN VARCHAR2) RETURN typ_running_procs IS

   v_list     typ_running_procs;
   v_cursor   SYS_REFCURSOR;
   v_sql      VARCHAR2(2000 CHAR);

   BEGIN

      v_sql :=
         'SELECT * ' ||
         'FROM ' ||
         '( ' ||
         '   SELECT ''CALLED PLSQL'' AS "TYPE", VS.USERNAME, D_O.OBJECT_NAME, D_O.STATUS, VS.SCHEMANAME, VS.OSUSER, VS.MACHINE, VS.PROGRAM AS "PROGRAM" ' ||
         '   FROM   ' || CASE WHEN k_USE_DBA_VIEW THEN 'DBA' ELSE 'ALL' END || '_OBJECTS D_O INNER JOIN GV$SESSION VS ON D_O.OBJECT_ID = VS.PLSQL_ENTRY_OBJECT_ID ' ||
         '   UNION ALL ' ||
         '   SELECT ''CURRENT PLSQL'' AS "TYPE", VS.USERNAME, D_O.OBJECT_NAME, D_O.STATUS, VS.SCHEMANAME, VS.OSUSER, VS.MACHINE, VS.PROGRAM AS "PROGRAM" ' ||
         '   FROM   ' || CASE WHEN k_USE_DBA_VIEW THEN 'DBA' ELSE 'ALL' END || '_OBJECTS D_O INNER JOIN GV$SESSION VS ON D_O.OBJECT_ID = VS.PLSQL_OBJECT_ID ' ||
         ') SRC ' ||
         'WHERE UPPER(SRC.OBJECT_NAME) LIKE ''%' || UPPER(p_Object_Filter) || '%'' ESCAPE ''\''';
      dbms_output.put_line (v_sql);
      OPEN v_cursor FOR v_sql;
      FETCH v_cursor
      BULK COLLECT INTO v_list;
      CLOSE v_cursor;

      RETURN v_list;

   EXCEPTION
      WHEN OTHERS THEN
         IF SQLCODE = -00942 THEN  -- Table does not exist - No permission for GV$SESSION
            -- Consider logging the error and then re-raise
            WRITE_LOG('LIST_RUNNING', HALO_DB_LOGGER.K_LL_ERROR, 'Exception in LIST_RUNNING - no permission for GV$SESSION: ' || SQLERRM || CHR(13) || CHR(10) || DBMS_UTILITY.FORMAT_ERROR_BACKTRACE);
            RAISE;
         ELSE
            WRITE_LOG('LIST_RUNNING', HALO_DB_LOGGER.K_LL_ERROR, 'Unhandled Exception in LIST_RUNNING: ' || SQLERRM || CHR(13) || CHR(10) || DBMS_UTILITY.FORMAT_ERROR_BACKTRACE);
            RAISE;
         END IF;
   END LIST_ACTIVE_PROCS;

   FUNCTION LIST_ACTIVE_SQL RETURN SYS_REFCURSOR IS
      v_cursor   SYS_REFCURSOR;
   BEGIN
      OPEN v_cursor FOR
         'SELECT   SES.USERNAME, ' ||
         '         SES.SQL_ID, ' ||
         '         SES.PREV_SQL_ID, ' ||
         '         SES.SQL_CHILD_NUMBER, ' ||
         '         SES.STATUS, ' ||
         '         SES.SCHEMANAME, ' ||
         '         SES.OSUSER, ' ||
         '         SES.SID, ' ||
         '         SES.SERIAL#, ' ||
         '         SES.MACHINE, ' ||
         '         SES.PROGRAM, ' ||
         '         SES.MODULE, ' ||
         '         SES.ACTION, ' ||
         '         SES.SQL_ADDRESS, ' ||
         '         SES.SQL_HASH_VALUE, ' ||
         '         LTRIM (TO_CHAR (FLOOR (SES.LAST_CALL_ET / 3600), ''09'')) || '':'' || LTRIM (TO_CHAR (FLOOR (MOD (SES.LAST_CALL_ET, 3600) / 60), ''09'')) || '':'' || LTRIM (TO_CHAR (MOD (SES.LAST_CALL_ET, 60), ''09'')) RUNT, ' ||
         '         SQLAREA.OPTIMIZER_MODE, ' ||
         '         SQLAREA.ADDRESS, ' ||
         '         SQLAREA.HASH_VALUE, ' ||
         '         SQLAREA.SQL_TEXT ' ||
         'FROM     GV$SESSION SES ' ||
         'JOIN     GV$SESSION SES ON ((SES.SQL_HASH_VALUE = SQLAREA.HASH_VALUE) AND (SES.SQL_ADDRESS = SQLAREA.ADDRESS)) ' ||
         'WHERE    SES.USERNAME = ''' || k_USER_NAME || ''' ' ||
         'AND      SES.STATUS = ''ACTIVE'' ' ||
         'AND      SES.AUDSID <> USERENV (''SESSIONID'') ' ||
         'ORDER BY RUNT DESC';

      RETURN v_cursor;

   EXCEPTION
      WHEN OTHERS THEN
         WRITE_LOG('LIST_ACTIVE_SQL', HALO_DB_LOGGER.K_LL_ERROR, 'Unhandled Exception in LIST_ACTIVE_SQL: ' || SQLERRM || CHR(13) || CHR(10) || DBMS_UTILITY.FORMAT_ERROR_BACKTRACE);
         RAISE;
   END LIST_ACTIVE_SQL;

   FUNCTION GET_ACTIVE_EXPLAIN_PLAN (p_SQL_ID IN VARCHAR2) RETURN CLOB IS
      v_cursor   SYS_REFCURSOR;
      v_result   CLOB;
   BEGIN

      v_result := '';

      FOR c_xp IN
      (
         SELECT *
         FROM TABLE(DBMS_XPLAN.DISPLAY_CURSOR(p_SQL_ID))  -- SQL ID
      )
      LOOP
         dbms_output.put_line(c_xp.PLAN_TABLE_OUTPUT);
         v_result := v_result || c_xp.PLAN_TABLE_OUTPUT || chr(13) || chr(10);
      END LOOP;

      RETURN v_result;

   EXCEPTION
      WHEN OTHERS THEN
         WRITE_LOG('GET_ACTIVE_EXPLAIN_PLAN', HALO_DB_LOGGER.K_LL_ERROR, 'Unhandled Exception in GET_ACTIVE_EXPLAIN_PLAN: ' || SQLERRM || CHR(13) || CHR(10) || DBMS_UTILITY.FORMAT_ERROR_BACKTRACE);
         RAISE;
   END GET_ACTIVE_EXPLAIN_PLAN;

   FUNCTION GET_SQL (p_Address IN VARCHAR2, p_Hash_Value IN VARCHAR2) RETURN VARCHAR2 IS
      v_result   VARCHAR2(32767 CHAR);
   BEGIN

--      SELECT LISTAGG(REPLACE (SQL.SQL_TEXT, CHR (10), ''), '') WITHIN GROUP (ORDER BY SQL.PIECE) AS SQUIRREL
--      FROM   V$SQLTEXT_WITH_NEWLINES SQL
--      WHERE  SQL.ADDRESS = '0000000356F2B798'
--      AND    SQL.HASH_VALUE = '524716738';

      EXECUTE IMMEDIATE
      (
         'SELECT LISTAGG(REPLACE (SQL.SQL_TEXT, CHR (10), ''''), '''') WITHIN GROUP (ORDER BY SQL.PIECE) AS SQUIRREL ' ||
         'FROM   V$SQLTEXT_WITH_NEWLINES SQL ' ||
         'WHERE  SQL.ADDRESS = UPPER(TRIM(:p_Address)) ' || -- '0000000356F2B798'
         'AND    SQL.HASH_VALUE = UPPER(TRIM(:p_Hash_Value))'  -- '524716738'
      )
      INTO  v_result
      USING p_Address, p_Hash_Value;

      RETURN v_result;

   EXCEPTION
      WHEN OTHERS THEN
         IF SQLCODE = -00942 THEN  -- Table does not exist - No permission for GV$SESSION
            -- Consider logging the error and then re-raise
            WRITE_LOG('GET_SQL', HALO_DB_LOGGER.K_LL_ERROR, 'Exception in GET_SQL - no permission for V$SQLTEXT_WITH_NEWLINES: ' || SQLERRM || CHR(13) || CHR(10) || DBMS_UTILITY.FORMAT_ERROR_BACKTRACE);
            RAISE;
         ELSE
            WRITE_LOG('GET_SQL', HALO_DB_LOGGER.K_LL_ERROR, 'Unhandled Exception in GET_SQL: ' || SQLERRM || CHR(13) || CHR(10) || DBMS_UTILITY.FORMAT_ERROR_BACKTRACE);
            RAISE;
         END IF;
   END GET_SQL;

   FUNCTION LIST_IDX_FOR_TBL (p_Tablename IN VARCHAR2) RETURN VARCHAR2 IS
      --v_index_description   VARCHAR2(2000 CHAR) := '';
      v_list                VARCHAR2(2000 CHAR) := '';
   BEGIN
      FOR c_idx IN
      (
         --SELECT /*+ NO_STATEMENT_QUEUING NO_CPU_COSTING NO_PARALLEL */ UPPER(TRIM(LISTAGG(INDEX_NAME, ', ') WITHIN GROUP (ORDER BY INDEX_NAME))) DESCRIPTION
         SELECT /*+ NO_STATEMENT_QUEUING NO_CPU_COSTING NO_PARALLEL */ 'Index: ' || A.INDEX_NAME || ' [no]parallel DEGREE ' || A.DEGREE || ' INSTANCES ' || A.INSTANCES DESCRIPTION
         FROM   USER_INDEXES A
         WHERE  UPPER(A.TABLE_NAME) = UPPER(p_Tablename)
         AND    COALESCE(A.DROPPED, 'NO') = 'NO'
         AND    COALESCE(A.STATUS, 'VALID') = 'VALID'
      )
      LOOP
         v_list := v_list || ' ' || c_idx.DESCRIPTION;
      END LOOP;

      RETURN v_list;

   EXCEPTION
      WHEN OTHERS THEN
         WRITE_LOG('LIST_IDX_FOR_TBL', HALO_DB_LOGGER.K_LL_ERROR, 'Unhandled Exception in LIST_IDX_FOR_TBL: ' || SQLERRM || CHR(13) || CHR(10) || DBMS_UTILITY.FORMAT_ERROR_BACKTRACE);
   END LIST_IDX_FOR_TBL;

   FUNCTION LIST_CNS_FOR_TBL (p_Tablename IN VARCHAR2) RETURN VARCHAR2 IS
      v_list   VARCHAR2(2000 CHAR) := '';
   BEGIN
      SELECT /*+ NO_STATEMENT_QUEUING NO_CPU_COSTING NO_PARALLEL */ UPPER (TRIM (LISTAGG (A.CONSTRAINT_NAME, ', ') WITHIN GROUP (ORDER BY A.CONSTRAINT_NAME))) DESCRIPTION
      INTO   v_list
      FROM   USER_CONSTRAINTS A
      WHERE  UPPER(A.TABLE_NAME) = UPPER(p_Tablename)
      AND    COALESCE(A.STATUS, 'ENABLED') = 'ENABLED';

      RETURN v_list;

   EXCEPTION
      WHEN OTHERS THEN
         WRITE_LOG('LIST_CNS_FOR_TBL', HALO_DB_LOGGER.K_LL_ERROR, 'Unhandled Exception in LIST_CNS_FOR_TBL: ' || SQLERRM || CHR(13) || CHR(10) || DBMS_UTILITY.FORMAT_ERROR_BACKTRACE);
   END;

   PROCEDURE LIST_INVALID_OBJECTS IS
      v_msg    VARCHAR2 (32767 CHAR); 
   BEGIN
      -- List invalids
      FOR cur_rec IN
      (
         SELECT DISTINCT
            OBJECT_NAME,
            CASE OBJECT_TYPE WHEN 'PACKAGE BODY' THEN 'PACKAGE' ELSE OBJECT_TYPE END AS OBJECT_TYPE
         FROM     USER_OBJECTS
         WHERE    OBJECT_TYPE IN ('VIEW', 'FUNCTION', 'PROCEDURE', 'PACKAGE', 'PACKAGE BODY')
         AND      STATUS != 'VALID'
         ORDER BY 2, 1
      )
      LOOP
         v_msg := 'Invalid ' || cur_rec.OBJECT_TYPE || ': ' || cur_rec.OBJECT_NAME;
         DBMS_OUTPUT.put_line (v_msg);
         WRITE_LOG('LIST_INVALID_OBJECTS', HALO_DB_LOGGER.K_LL_INFO, v_msg);
      END LOOP;
   END LIST_INVALID_OBJECTS;

   PROCEDURE INVOKE_RECOMPILE_ME IS
      v_result_code   NUMBER;
      v_result_msg    VARCHAR2 (32767 CHAR); 
      v_err_count     NUMBER;
   BEGIN
      -- TODO: Put in loop x times
      v_err_count := 0;
      FOR c_pkg IN
      (
         SELECT O.OBJECT_NAME
         FROM   ALL_OBJECTS O
         WHERE  O.OBJECT_TYPE = 'PACKAGE BODY' 
         AND    O.OWNER = k_USER_NAME
         ORDER BY CASE O.STATUS WHEN 'VALID' THEN 1 ELSE 2 END, O.OBJECT_NAME
      )
      LOOP
         v_result_code := NULL;
         v_result_msg := NULL;
         --v_result_code := EXEC_NO_ERR_F (p_ModuleName => k_MODULE_NAME, p_PackageName => k_PACKAGE_NAME, p_Procname => 'INVOKE_RECOMPILE_ME', p_Cmd => 'BEGIN "' || c_pkg.OBJECT_NAME || '".RECOMPILE_ME; END;');
         BEGIN
            EXECUTE IMMEDIATE ('BEGIN "' || c_pkg.OBJECT_NAME || '".RECOMPILE_ME; END;');
            --EXECUTE IMMEDIATE ('"' || c_pkg.OBJECT_NAME || '".RECOMPILE_ME;');
            v_result_code := SQLCODE;
            v_result_msg := SQLERRM;
            COMMIT;
         EXCEPTION
            WHEN OTHERS THEN
               v_result_code := SQLCODE;
               v_result_msg := SQLERRM;
         END;
         CASE v_result_code
            WHEN 0 THEN
               LOG_INFO ('INVOKE_RECOMPILE_ME', 'Successfully called: ' || c_pkg.OBJECT_NAME || '.RECOMPILE_ME;');
            WHEN -6550 THEN
               LOG_DEBUG ('INVOKE_RECOMPILE_ME', 'Package: ' || c_pkg.OBJECT_NAME || ' does not have RECOMPILE_ME procedure!');
            ELSE
               LOG_WARN ('INVOKE_RECOMPILE_ME', 'Error calling: ' || c_pkg.OBJECT_NAME || '.RECOMPILE_ME;  Result: (' || v_result_code || ') ' || v_result_msg);
               v_err_count := v_err_count + 1;
         END CASE;
      END LOOP;
   END INVOKE_RECOMPILE_ME;

   PROCEDURE COMPILE_INVALID_OBJECTS IS
      v_sql   VARCHAR2 (32767 CHAR);
   BEGIN
      LOG_DEBUG ('COMPILE_INVALID_OBJECTS', 'BEGIN');

      -- Fix falsely invalid synonyms by reselecting from them
      FOR c_syn IN
      (
         SELECT O.OBJECT_NAME
         FROM   USER_OBJECTS O
         WHERE  O.STATUS <> 'VALID'
         AND    O.OBJECT_TYPE = 'SYNONYM'
         ORDER BY O.OBJECT_NAME
      )
      LOOP
         BEGIN
            EXECUTE IMMEDIATE ('SELECT /*+ FIRST_ROWS */ * FROM ' || c_syn.OBJECT_NAME || ' WHERE ROWNUM <= 10');
         EXCEPTION
            WHEN OTHERS THEN
               NULL;
         END;
      END LOOP;

      -- Force recompile by calling RECOMPILE_ME
      SET_LOCK_TIMEOUT (5);
      INVOKE_RECOMPILE_ME;
      COMMIT;

      -- Oracle recompile of explicitly invalid
      FOR cur_rec IN
      (
         SELECT DISTINCT
            OBJECT_NAME,
            CASE OBJECT_TYPE WHEN 'PACKAGE BODY' THEN 'PACKAGE' ELSE OBJECT_TYPE END AS OBJECT_TYPE,
            DECODE (OBJECT_TYPE, 'TRIGGER', 1, 'VIEW', 2, 'FUNCTION', 3, 'PROCEDURE', 4, 'PACKAGE', 5, 'PACKAGE BODY', 6, 7) AS RECOMPILE_ORDER,
            STATUS
         FROM     USER_OBJECTS
         WHERE    OBJECT_TYPE IN ('TRIGGER', 'VIEW', 'FUNCTION', 'PROCEDURE', 'PACKAGE', 'PACKAGE BODY')
         AND      STATUS != 'VALID'
         ORDER BY 3, 1
      )
      LOOP
         BEGIN
            CASE cur_rec.OBJECT_TYPE
               WHEN 'PACKAGE' THEN
                  v_sql := 'ALTER PACKAGE "' || cur_rec.OBJECT_NAME || '" COMPILE';
                  v_sql := 'ALTER PACKAGE "' || cur_rec.OBJECT_NAME || '" COMPILE BODY';
               ELSE
                  v_sql := 'ALTER ' || cur_rec.OBJECT_TYPE || ' "' || cur_rec.OBJECT_NAME || '" COMPILE';
            END CASE;
            DBMS_OUTPUT.put_line ('Compiling ' || cur_rec.STATUS || ' ' || cur_rec.OBJECT_TYPE || ' using SQL: ' || v_sql);
            EXECUTE IMMEDIATE (v_sql);
            COMMIT;
         EXCEPTION
            WHEN OTHERS THEN
               DBMS_OUTPUT.put_line ('Unable to compile: ' || cur_rec.OBJECT_TYPE || ' ' || cur_rec.OBJECT_NAME || ', Error: ' || SQLERRM);
         END;
      END LOOP;

      -- Force recompile by calling RECOMPILE_ME
      INVOKE_RECOMPILE_ME;
      COMMIT;

      LOG_DEBUG ('COMPILE_INVALID_OBJECTS', 'END');
   END COMPILE_INVALID_OBJECTS;

   PROCEDURE COMPILE_ALL_OBJECTS IS
      v_sql   VARCHAR2 (32767 CHAR);
   BEGIN
      LOG_DEBUG ('COMPILE_ALL_OBJECTS', 'BEGIN');

      -- Force recompile by calling RECOMPILE_ME
      SET_LOCK_TIMEOUT (5);
      INVOKE_RECOMPILE_ME;
      COMMIT;

      -- Oracle recompile of ALL objects - but invalid first
      FOR cur_rec IN
      (
         SELECT DISTINCT
            OBJECT_NAME,
            CASE OBJECT_TYPE WHEN 'PACKAGE BODY' THEN 'PACKAGE' ELSE OBJECT_TYPE END AS OBJECT_TYPE,
            CASE STATUS WHEN 'VALID' THEN 2 ELSE 1 END AS RECOMPILE_ORDER_1,
            DECODE (OBJECT_TYPE, 'VIEW', 1, 'FUNCTION', 2, 'PROCEDURE', 3, 'PACKAGE', 4, 'PACKAGE BODY', 5, 6) AS RECOMPILE_ORDER_2,
            STATUS
         FROM     USER_OBJECTS
         WHERE    OBJECT_TYPE IN ('VIEW', 'FUNCTION', 'PROCEDURE', 'PACKAGE', 'PACKAGE BODY')
         --ORDER BY 3, 1
         ORDER BY RECOMPILE_ORDER_1, RECOMPILE_ORDER_2
      )
      LOOP
         BEGIN
            CASE cur_rec.OBJECT_TYPE
               WHEN 'PACKAGE' THEN
                  v_sql := 'ALTER PACKAGE "' || cur_rec.OBJECT_NAME || '" COMPILE';
                  v_sql := 'ALTER PACKAGE "' || cur_rec.OBJECT_NAME || '" COMPILE BODY';
               ELSE
                  v_sql := 'ALTER ' || cur_rec.OBJECT_TYPE || ' "' || cur_rec.OBJECT_NAME || '" COMPILE';
            END CASE;
            DBMS_OUTPUT.put_line ('Compiling ' || cur_rec.STATUS || ' ' || cur_rec.OBJECT_TYPE || ' using SQL: ' || v_sql);
            EXECUTE IMMEDIATE (v_sql);
            COMMIT;
         EXCEPTION
            WHEN OTHERS THEN
               DBMS_OUTPUT.put_line ('Unable to compile: ' || cur_rec.OBJECT_TYPE || ' ' || cur_rec.OBJECT_NAME || ', Error: ' || SQLERRM);
         END;
      END LOOP;

      -- Force recompile by calling RECOMPILE_ME
      INVOKE_RECOMPILE_ME;
      COMMIT;

      LOG_DEBUG ('COMPILE_ALL_OBJECTS', 'END');
   END COMPILE_ALL_OBJECTS;

   PROCEDURE LIST_CORRUPTED_TABLES IS

   BEGIN
      -- ANALYZE TABLE VETERINARY.TMP_TR_TERMS_SUB_SRS_SUMMARY VALIDATE STRUCTURE CASCADE ONLINE;
      FOR c_obj IN
      (
         SELECT T.TABLE_NAME
         FROM   USER_TABLES T
         WHERE  LOGGING <> 'YES'
      )
      LOOP
         BEGIN
            EXECUTE IMMEDIATE ('SELECT /*+ PARALLEL(T) */ COUNT(1) FROM "' || c_obj.TABLE_NAME || '" T');
            WRITE_LOG ('LIST_CORRUPTED_OBJECTS', HALO_DB_LOGGER.K_LL_DEBUG, 'No Block corruption found in table: "' || c_obj.TABLE_NAME || '"');
         EXCEPTION
            WHEN OTHERS THEN
               IF SQLCODE = 1578 THEN
                  -- Block corruption
                  WRITE_LOG ('LIST_CORRUPTED_OBJECTS', HALO_DB_LOGGER.K_LL_ERROR, 'Block corruption found in table: "' || c_obj.TABLE_NAME || '"');
               ELSE
                  WRITE_LOG ('LIST_CORRUPTED_OBJECTS', HALO_DB_LOGGER.K_LL_ERROR, 'Unhandled Exception (' || to_char(SQLCODE) || ') in LIST_CORRUPTED_OBJECTS: ' || SQLERRM || CHR(13) || CHR(10) || DBMS_UTILITY.FORMAT_ERROR_BACKTRACE);
               END IF;
         END;
      END LOOP;
   END;

   PROCEDURE FIX_CORRUPTED_TABLES IS

   BEGIN
      -- ANALYZE TABLE VETERINARY.TMP_TR_TERMS_SUB_SRS_SUMMARY VALIDATE STRUCTURE CASCADE ONLINE;
      FOR c_obj IN
      (
         SELECT T.TABLE_NAME
         FROM   USER_TABLES T
         WHERE  LOGGING <> 'YES'
         AND    UPPER(TABLE_NAME) LIKE 'TMP%' ESCAPE '\'
      )
      LOOP
         BEGIN
            EXECUTE IMMEDIATE ('ANALYZE TABLE "' || c_obj.TABLE_NAME || '" VALIDATE STRUCTURE CASCADE ONLINE');
            WRITE_LOG ('FIX_CORRUPTED_TABLES', HALO_DB_LOGGER.K_LL_DEBUG, 'No Block corruption found in table: "' || c_obj.TABLE_NAME || '"');
         EXCEPTION
            WHEN OTHERS THEN
               IF SQLCODE = 1578 THEN
                  -- Block corruption
                  WRITE_LOG ('FIX_CORRUPTED_TABLES', HALO_DB_LOGGER.K_LL_ERROR, 'Block corruption found in table: "' || c_obj.TABLE_NAME || '"');
                  IF UPPER(c_obj.TABLE_NAME) LIKE 'TMP%' ESCAPE '\' THEN
                     -- Truncate the table
                     WRITE_LOG ('FIX_CORRUPTED_TABLES', HALO_DB_LOGGER.K_LL_DEBUG, 'Truncating corrupt table: "' || c_obj.TABLE_NAME || '"...');
                     EXEC_NO_ERR (k_MODULE_NAME, k_PACKAGE_NAME, 'FIX_CORRUPTED_OBJECTS', 'TRUNCATE TABLE "' || c_obj.TABLE_NAME || '"');

                     -- Revalidate the table
                     WRITE_LOG ('FIX_CORRUPTED_TABLES', HALO_DB_LOGGER.K_LL_DEBUG, 'Validating corrupt table: "' || c_obj.TABLE_NAME || '"...');
                     EXEC_NO_ERR (k_MODULE_NAME, k_PACKAGE_NAME, 'FIX_CORRUPTED_OBJECTS', 'ANALYZE TABLE "' || c_obj.TABLE_NAME || '" VALIDATE STRUCTURE CASCADE ONLINE');

                     -- Reanalyze the empty table to fix the stats
                     WRITE_LOG ('FIX_CORRUPTED_TABLES', HALO_DB_LOGGER.K_LL_DEBUG, 'Analyzing corrupt table: "' || c_obj.TABLE_NAME || '"...');
                     ANALYZE_TABLE(c_obj.TABLE_NAME);
                  END IF;
               ELSE
                  WRITE_LOG ('FIX_CORRUPTED_TABLES', HALO_DB_LOGGER.K_LL_ERROR, 'Unhandled Exception (' || to_char(SQLCODE) || ') in FIX_CORRUPTED_TABLES: ' || SQLERRM || CHR(13) || CHR(10) || DBMS_UTILITY.FORMAT_ERROR_BACKTRACE);
               END IF;
         END;
      END LOOP;
   END;

   FUNCTION STRIP_ACCENTED_CHARS (p_Input IN VARCHAR2) RETURN VARCHAR2 IS

   BEGIN
      RETURN REPLACE ( UTL_RAW.CAST_TO_VARCHAR2 ( NLSSORT ( p_Input, 'nls_sort=binary_ai') ) , CHR(0), '' );
   END;

   FUNCTION GET_COLUMN_LIST (p_Tablename IN VARCHAR2) RETURN VARCHAR2 IS

   v_list   VARCHAR2(2000 CHAR);

   BEGIN
      SELECT /*+ NO_STATEMENT_QUEUING NO_CPU_COSTING NO_PARALLEL */ LISTAGG(COLUMN_NAME, ', ') WITHIN GROUP (ORDER BY COLUMN_ID)
      INTO   v_list
      FROM   USER_TAB_COLS T
      WHERE  T.TABLE_NAME = 'TBL_STATS_EXPORT';

      RETURN v_list;

   EXCEPTION
      WHEN OTHERS THEN
         WRITE_LOG ('GET_COLUMN_LIST', HALO_DB_LOGGER.K_LL_ERROR, 'Unhandled Exception in GET_COLUMN_LIST: ' || SQLERRM || CHR(13) || CHR(10) || DBMS_UTILITY.FORMAT_ERROR_BACKTRACE);
   END GET_COLUMN_LIST;

   FUNCTION GET_UNIX_DATE (p_Date IN DATE) RETURN NUMBER DETERMINISTIC IS
   BEGIN
      RETURN (p_Date - TO_DATE('1970/01/01', 'rrrr/mm/dd'))*24*60*60*1000;
   END GET_UNIX_DATE;

   FUNCTION GET_DATE_FROM_UNIX_DATE (p_UnixDate IN NUMBER) RETURN DATE DETERMINISTIC IS
   BEGIN
      RETURN (TO_DATE('1970/01/01', 'rrrr/mm/dd')+(p_UnixDate/(24*60*60*1000)));
   END GET_DATE_FROM_UNIX_DATE;

   FUNCTION GET_TIMESTAMP (p_Timestamp IN VARCHAR2) RETURN TIMESTAMP DETERMINISTIC IS
      v_tmp      VARCHAR2(2000 CHAR);
      v_result   TIMESTAMP;
   BEGIN
      -- Full Regex \d\d(\d\d)?(\-\d\d(\-\d\d(T\d\d?(:\d\d(:\d\d(\.\d+))?)?)?)?)?

      v_tmp := UPPER(TRIM(REGEXP_REPLACE(p_Timestamp, '\s+', ' ')));
      v_tmp := REPLACE(v_tmp, 'T', ' ');
      v_tmp := REPLACE(v_tmp, '/', '-');
      v_tmp := REPLACE(v_tmp, '\', '-');

      -- Check basic format type
      IF REGEXP_SUBSTR(v_tmp, '(JAN)|(FEB)|(MAR)|(APR)|(MAY)|(JUN)|(JUL)|(AUG)|(SEP)|(OCT)|(NOV)|(DEC)') IS NOT NULL THEN

         -- Assume Oracle style format
         CASE LENGTH(v_tmp)
            WHEN 20 THEN -- 'dd-mon-rrrr hh24:mi:ss'
               v_result := TO_TIMESTAMP(v_tmp, 'dd-mon-rrrr hh24:mi:ss');
            WHEN 18 THEN -- 'dd-mon-rr hh24:mi:ss'
               v_result := TO_TIMESTAMP(v_tmp, 'dd-mon-rr hh24:mi:ss');
            WHEN 17 THEN -- 'dd-mon-rrrr hh24:mi'
               v_result := TO_TIMESTAMP(v_tmp, 'dd-mon-rrrr hh24:mi');
            WHEN 15 THEN -- 'dd-mon-rr hh24:mi'
               v_result := TO_TIMESTAMP(v_tmp, 'dd-mon-rr hh24:mi');
            WHEN 14 THEN -- 'dd-mon-rrrr hh24'
               v_result := TO_TIMESTAMP(v_tmp, 'dd-mon-rrrr hh24');
            WHEN 12 THEN -- 'dd-mon-rr hh24'
               v_result := TO_TIMESTAMP(v_tmp, 'dd-mon-rr hh24');
            WHEN 11 THEN -- 'dd-mon-rrrr'
               v_result := TO_TIMESTAMP(v_tmp, 'dd-mon-rrrr');
            WHEN 9 THEN -- 'dd-mon-rr'
               v_result := TO_TIMESTAMP(v_tmp, 'dd-mon-rr');
         END CASE;
      
      ELSE

         -- Assume ISO style numeric format; most significant first
         CASE LENGTH(v_tmp)
            WHEN 19 THEN -- 'rrrr-mm-dd hh24:mi:ss'
               v_result := TO_TIMESTAMP(v_tmp, 'rrrr-mm-dd hh24:mi:ss');
            WHEN 17 THEN -- 'rrrr-mm-dd hh24:mi:ss'
               v_result := TO_TIMESTAMP(v_tmp, 'rrrr-mm-dd hh24:mi');
            WHEN 13 THEN -- 'rrrr-mm-dd hh24:mi:ss'
               v_result := TO_TIMESTAMP(v_tmp, 'rrrr-mm-dd hh24');
            WHEN 10 THEN -- 'rrrr-mm-dd hh24:mi:ss'
               v_result := TO_TIMESTAMP(v_tmp, 'rrrr-mm-dd');
            WHEN 8 THEN -- 'rrrr-mm-dd hh24:mi:ss'
               v_result := TO_TIMESTAMP(v_tmp, 'rr-mm-dd');
         END CASE;

      END IF;

      IF v_result IS NULL THEN
         -- Let Oracle interpret
         v_result := TO_TIMESTAMP(v_tmp);
      END IF;

      RETURN v_result;

   EXCEPTION
      WHEN OTHERS THEN
         WRITE_LOG ('GET_TIMESTAMP', HALO_DB_LOGGER.K_LL_ERROR, 'Unhandled Exception in GET_TIMESTAMP: ' || SQLERRM || CHR(13) || CHR(10) || DBMS_UTILITY.FORMAT_ERROR_BACKTRACE);
         RETURN NULL;
   END GET_TIMESTAMP;

   PROCEDURE FORCE_HARD_PARSING IS
   BEGIN
      FOR c_tbl IN
      (
         SELECT TABLE_NAME
         FROM   USER_TABLES T
      )
      LOOP
         EXEC_NO_ERR (k_MODULE_NAME, k_PACKAGE_NAME, 'FORCE_HARD_PARSE', 'GRANT SELECT ON "' || c_tbl.TABLE_NAME || '" TO ' || k_USER_NAME);
      END LOOP;
   END FORCE_HARD_PARSING;

   PROCEDURE COPY_PACKAGE (OLD_NAME IN VARCHAR2, NEW_NAME IN VARCHAR2) IS
      v_DDL   CLOB;
   BEGIN
      v_DDL   := DBMS_METADATA.GET_DDL (OBJECT_TYPE => 'PACKAGE_SPEC', NAME => OLD_NAME);
      v_DDL   := REPLACE (v_DDL, UPPER (OLD_NAME), UPPER (NEW_NAME));
      v_DDL   := REPLACE (v_DDL, LOWER (OLD_NAME), LOWER (NEW_NAME));
      EXECUTE IMMEDIATE v_DDL;

      v_DDL   := DBMS_METADATA.GET_DDL (OBJECT_TYPE => 'PACKAGE_BODY', NAME => OLD_NAME);
      v_DDL   := REPLACE (v_DDL, UPPER (OLD_NAME), UPPER (NEW_NAME));
      v_DDL   := REPLACE (v_DDL, LOWER (OLD_NAME), LOWER (NEW_NAME));
      EXECUTE IMMEDIATE v_DDL;
   END COPY_PACKAGE;

   FUNCTION EVAL (p_Expression IN VARCHAR2) RETURN NUMBER IS
      v_result   NUMBER;
   BEGIN
      EXECUTE IMMEDIATE 'SELECT ' || p_Expression || ' FROM DUAL' INTO v_result;

      RETURN v_result;
   EXCEPTION
      WHEN OTHERS THEN
         WRITE_LOG('EVAL', HALO_DB_LOGGER.K_LL_ERROR, 'Unhandled Exception in EVAL: ' || SQLERRM || CHR(13) || CHR(10) || DBMS_UTILITY.FORMAT_ERROR_BACKTRACE);
   END EVAL;

   PROCEDURE MAKE_TBL_INMEMORY (p_Tablename IN VARCHAR2) IS
   BEGIN
      HALO_DB_UTIL.EXEC_NO_ERR (k_MODULE_NAME, k_PACKAGE_NAME, 'MAKE_TBL_INMEMORY', 'ALTER TABLE ' || p_Tablename || ' CACHE');
      HALO_DB_UTIL.EXEC_NO_ERR (k_MODULE_NAME, k_PACKAGE_NAME, 'MAKE_TBL_INMEMORY', 'ALTER TABLE ' || p_Tablename || ' STORAGE (BUFFER_POOL KEEP)');
      HALO_DB_UTIL.EXEC_NO_ERR (k_MODULE_NAME, k_PACKAGE_NAME, 'MAKE_TBL_INMEMORY', 'ALTER TABLE ' || p_Tablename || ' INMEMORY');
      HALO_DB_UTIL.EXEC_NO_ERR (k_MODULE_NAME, k_PACKAGE_NAME, 'MAKE_TBL_INMEMORY', 'ALTER TABLE ' || p_Tablename || ' INMEMORY MEMCOMPRESS FOR QUERY HIGH');
      HALO_DB_UTIL.EXEC_NO_ERR (k_MODULE_NAME, k_PACKAGE_NAME, 'MAKE_TBL_INMEMORY', 'ALTER TABLE ' || p_Tablename || ' INMEMORY PRIORITY CRITICAL');      
   END MAKE_TBL_INMEMORY;

   PROCEDURE MAKE_TBL_NOTINMEMORY (p_Tablename IN VARCHAR2) IS
   BEGIN
      HALO_DB_UTIL.EXEC_NO_ERR (k_MODULE_NAME, k_PACKAGE_NAME, 'MAKE_TBL_INMEMORY', 'ALTER TABLE ' || p_Tablename || ' NOCACHE');
      HALO_DB_UTIL.EXEC_NO_ERR (k_MODULE_NAME, k_PACKAGE_NAME, 'MAKE_TBL_INMEMORY', 'ALTER TABLE ' || p_Tablename || ' STORAGE (BUFFER_POOL DEFAULT)');
      HALO_DB_UTIL.EXEC_NO_ERR (k_MODULE_NAME, k_PACKAGE_NAME, 'MAKE_TBL_INMEMORY', 'ALTER TABLE ' || p_Tablename || ' NO INMEMORY');
   END MAKE_TBL_NOTINMEMORY;
   
   PROCEDURE MAKE_TBL_PARALLEL (p_ModuleName IN VARCHAR2, p_PackageName IN VARCHAR2, p_Procname IN VARCHAR2, p_Tablename IN VARCHAR2, p_Parallel_Mode IN BOOLEAN) IS
   BEGIN
      -- Check the table exists - throw an exception if it doesnt
      IF NOT TABLE_EXISTS(p_Tablename) THEN
         RAISE EX_INVALID_TABLENAME;
      END IF;

      -- Change parallel state of table
      EXEC_NO_ERR (k_MODULE_NAME, k_PACKAGE_NAME, 'MAKE_TBL_PARALLEL', 'ALTER TABLE "' || k_USER_NAME || '"."' || p_Tablename || '" ' || CASE WHEN p_Parallel_Mode THEN 'PARALLEL (DEGREE DEFAULT INSTANCES DEFAULT)' ELSE 'NOPARALLEL' END || '');

      -- Loop through its indexes
      FOR c_idx IN
      (
         SELECT *
         FROM   USER_INDEXES I
         WHERE  I.TABLE_NAME = p_Tablename
      )
      LOOP
         EXEC_NO_ERR (k_MODULE_NAME, k_PACKAGE_NAME, 'MAKE_TBL_PARALLEL', 'ALTER INDEX "' || k_USER_NAME || '"."' || c_idx.INDEX_NAME || '" ' || CASE WHEN p_Parallel_Mode THEN 'PARALLEL (DEGREE DEFAULT INSTANCES DEFAULT)' ELSE 'NOPARALLEL' END || '');
      END LOOP;

   EXCEPTION
      WHEN EX_INVALID_TABLENAME THEN
         WRITE_LOG ('MAKE_TBL_PARALLEL', HALO_DB_LOGGER.K_LL_ERROR, 'Table not found: "' || p_Tablename || '": ' || SQLERRM || CHR(13) || CHR(10) || DBMS_UTILITY.FORMAT_ERROR_BACKTRACE);
      WHEN OTHERS THEN
         WRITE_LOG ('MAKE_TBL_PARALLEL', HALO_DB_LOGGER.K_LL_ERROR, 'Unhandled exception, trying to make table "' || p_Tablename || '" parallel: ' || SQLERRM || CHR(13) || CHR(10) || DBMS_UTILITY.FORMAT_ERROR_BACKTRACE);
   END MAKE_TBL_PARALLEL;

   PROCEDURE MAKE_TBL_NOLOGGING (p_Tablename IN VARCHAR2, p_Cascade IN BOOLEAN) IS
   BEGIN
      -- Check the table exists - throw an exception if it doesnt
      IF NOT TABLE_EXISTS(p_Tablename) THEN
         RAISE EX_INVALID_TABLENAME;
      END IF;

      -- Change parallel state of table
      EXEC_NO_ERR (k_MODULE_NAME, k_PACKAGE_NAME, 'MAKE_TBL_NOLOGGING', 'ALTER TABLE "' || k_USER_NAME || '"."' || p_Tablename || '" NOLOGGING');

      -- Loop through its indexes
      IF p_Cascade THEN
         FOR c_idx IN
         (
            SELECT *
            FROM   USER_INDEXES I
            WHERE  I.TABLE_NAME = p_Tablename
         )
         LOOP
            EXEC_NO_ERR (k_MODULE_NAME, k_PACKAGE_NAME, 'MAKE_TBL_NOLOGGING', 'ALTER INDEX "' || k_USER_NAME || '"."' || c_idx.INDEX_NAME || '" NOLOGGING');
         END LOOP;
      END IF;

   EXCEPTION
      WHEN OTHERS THEN
         WRITE_LOG ('MAKE_TBL_NOLOGGING', HALO_DB_LOGGER.K_LL_ERROR, 'Unhandled exception: ' || SQLERRM || CHR(13) || CHR(10) || DBMS_UTILITY.FORMAT_ERROR_BACKTRACE);
   END MAKE_TBL_NOLOGGING;

   PROCEDURE MAKE_TBL_LOGGING (p_Tablename IN VARCHAR2, p_Cascade IN BOOLEAN) IS
   BEGIN
      -- Check the table exists - throw an exception if it doesnt
      IF NOT TABLE_EXISTS(p_Tablename) THEN
         RAISE EX_INVALID_TABLENAME;
      END IF;

      -- Change parallel state of table
      EXEC_NO_ERR (k_MODULE_NAME, k_PACKAGE_NAME, 'MAKE_TBL_NOLOGGING', 'ALTER TABLE "' || k_USER_NAME || '"."' || p_Tablename || '" LOGGING');

      -- Loop through its indexes
      IF p_Cascade THEN
         FOR c_idx IN
         (
            SELECT *
            FROM   USER_INDEXES I
            WHERE  I.TABLE_NAME = p_Tablename
         )
         LOOP
            EXEC_NO_ERR (k_MODULE_NAME, k_PACKAGE_NAME, 'MAKE_TBL_NOLOGGING', 'ALTER INDEX "' || k_USER_NAME || '"."' || c_idx.INDEX_NAME || '" LOGGING');
         END LOOP;
      END IF;

   EXCEPTION
      WHEN OTHERS THEN
         WRITE_LOG ('MAKE_TBL_NOLOGGING', HALO_DB_LOGGER.K_LL_ERROR, 'Unhandled exception: ' || SQLERRM || CHR(13) || CHR(10) || DBMS_UTILITY.FORMAT_ERROR_BACKTRACE);
   END MAKE_TBL_LOGGING;
 
   FUNCTION PI RETURN NUMBER DETERMINISTIC IS
   BEGIN
      RETURN ACOS(-1);
   END PI;

   /*
   -- Human readible format
   FUNCTION FORMAT_NUMBER (p_Val IN NUMBER, p_Decimals IN NUMBER, p_Trailing_Zeroes IN NUMBER) RETURN VARCHAR2 DETERMINISTIC IS
      v_result   VARCHAR2(200 CHAR);
   BEGIN
      v_result := 
         CASE
            WHEN p_Val IS NULL THEN NULL
            WHEN MOD(p_Val, 1) = 0 THEN TO_CHAR(p_Val, 'FM999,999,999,999,999,999,999,999,999,999')
            WHEN MOD(p_Val, 1) != 0 THEN TO_CHAR(TRUNC(p_Val), 'FM999,999,999,999,999,999,999,999,999,999') || TO_CHAR(MOD(ABS(p_Val), 1), 'FM9.999999999999999999999999999999')   -- HLP-7424: Fix rounding up of 0.5.
            ELSE TO_CHAR(p_Val, 'FM0.99')
         END;

      -- HLP-7424: Rescue the sign
      IF p_Val IS NOT NULL AND p_Val < 0 THEN
         v_result := '-' || TRIM(LTRIM(v_result, '-'));
      END IF;

      RETURN v_result;
   EXCEPTION
      WHEN OTHERS THEN
         RETURN TRIM(TO_CHAR(p_Val));
   END FORMAT_NUMBER;
   */
   
   -- Human readible format
   FUNCTION FORMAT_NUMBER (p_Val IN NUMBER, p_Decimals IN NUMBER, p_Trailing_Zeroes IN NUMBER) RETURN VARCHAR2 DETERMINISTIC IS
      v_result   VARCHAR2(2000 CHAR);
      v_fm_int   VARCHAR2(200 CHAR);
      v_fm_fra   VARCHAR2(200 CHAR);
   BEGIN
      -- Value is NULL?
      IF p_Val IS NULL THEN
         -- Do nothing
         RETURN NULL;
      END IF;

      -- Build format masks, depending on type of number
      IF (NVL(p_Decimals, 0) = 0) AND (NVL(p_Trailing_Zeroes, 0) = 0) THEN
         -- Integer
         v_fm_int := 'FM999,999,999,999,999,999,999,999,999,999';
      ELSE
         -- Fractional
         v_fm_int := 'FM999,999,999,999,999,999,999,999,999,999';
         v_fm_fra := 'FM.' || REPEAT_CHR('0', NVL(p_Trailing_Zeroes, 0)) || REPEAT_CHR('9', NVL(p_Decimals, 0) - NVL(p_Trailing_Zeroes, 0));   -- HLP-7424: Fix rounding up of 0.5.
      END IF;
      
      IF v_fm_fra IS NOT NULL THEN
         -- Use Integer + Fractional
         WRITE_LOG ('FORMAT_NUMBER', HALO_DB_LOGGER.K_LL_DEBUG, 'Formatting number p_Val=' || to_char(p_Val) || ', p_Decimals=' || to_char(p_Decimals) || ', p_Trailing_Zeroes=' || to_char(p_Trailing_Zeroes) || ' using v_fm_int=' || v_fm_int || ', v_fm_fra=' || v_fm_fra) ;
         v_result := TO_CHAR(TRUNC(p_Val), v_fm_int) || TO_CHAR(MOD(ABS(p_Val), 1), v_fm_fra);   -- HLP-7424: Fix rounding up of 0.5.
      ELSE
         -- Use Integer only
         WRITE_LOG ('FORMAT_NUMBER', HALO_DB_LOGGER.K_LL_DEBUG, 'Formatting number p_Val=' || to_char(p_Val) || ', p_Decimals=' || to_char(p_Decimals) || ', p_Trailing_Zeroes=' || to_char(p_Trailing_Zeroes) || ' using v_fm_int=' || v_fm_int) ;
         v_result := TO_CHAR(TRUNC(p_Val), v_fm_int);
      END IF;

      -- Remove trailing .
      v_result := RTRIM(v_result, '.');

      -- IF leading . then add 0
      IF v_result IS NOT NULL THEN
         IF LEFTSTR(v_result, 1) = '.' THEN
            v_result := SUBSTR(v_result, 2);
         END IF;
      END IF;

      -- HLP-7424: Rescue the sign
      IF p_Val < 0 THEN
         v_result := '-' || TRIM(LTRIM(v_result, '-'));
      END IF;

      RETURN v_result;
   EXCEPTION
      WHEN OTHERS THEN
         RETURN TRIM(TO_CHAR(p_Val));
   END FORMAT_NUMBER;

   -- Overload
   FUNCTION FORMAT_NUMBER (p_Val IN NUMBER, p_Decimals IN NUMBER) RETURN VARCHAR2 DETERMINISTIC IS
   BEGIN
      RETURN FORMAT_NUMBER(p_Val => p_Val, p_Decimals => p_Decimals, p_Trailing_Zeroes => 0);
   END FORMAT_NUMBER;

   -- Overload
   FUNCTION FORMAT_NUMBER (p_Val IN NUMBER) RETURN VARCHAR2 DETERMINISTIC IS
   BEGIN
      RETURN FORMAT_NUMBER(p_Val => p_Val, p_Decimals => 3, p_Trailing_Zeroes => 0);
   END FORMAT_NUMBER;

   FUNCTION STRIP_CURLIES (p_Src IN VARCHAR2) RETURN VARCHAR2 IS
   v_result   VARCHAR2(2000 CHAR);
   BEGIN
      -- For single values, strip the curlies
      IF (substr(p_Src, 1, 1) = '{') AND (substr(p_Src, length(p_Src), 1) = '}') THEN
         v_result := trim(substr(p_Src, 2, length(p_Src)-2));
      END IF;

      RETURN v_result;
   END STRIP_CURLIES;

   -- Hic sunt dracones
   FUNCTION XML_NODE_TO_JSON (p_XMLNode IN DBMS_XMLDOM.DOMNode) RETURN VARCHAR2 IS
      v_xml_nodelist   DBMS_XMLDOM.DOMNodeList;
      v_xml_node       DBMS_XMLDOM.DOMNode;
      v_leaf_node      BOOLEAN := FALSE;
      v_child_count    NUMBER;
      v_result_inner   VARCHAR2(2000 CHAR);
      v_result         VARCHAR2(2000 CHAR);
      v_node_value_text   VARCHAR2(2000 CHAR);
      v_node_default_value   VARCHAR2(2000 CHAR);
   BEGIN
      --DBMS_OUTPUT.PUT_LINE ('Entered node: ' || DBMS_XMLDOM.getNodeName(p_XMLNode));

      -- Get child nodes and count
      v_xml_nodelist   := DBMS_XMLDOM.getChildNodes(p_XMLNode);
      v_child_count  := DBMS_XMLDOM.getLength(v_xml_nodelist);

      IF v_child_count = 1 THEN
         IF DBMS_XMLDOM.getNodeName(DBMS_XMLDOM.getFirstChild(p_XMLNode)) = '#text' THEN
            v_leaf_node := TRUE;
         END IF;
      END IF;

      IF NOT v_leaf_node THEN

         -- Structure to iterate through
         
         -- loop through child nodes
         FOR v_child_ref IN 0 .. v_child_count - 1
         LOOP
            -- Get the child node
            v_xml_node := DBMS_XMLDOM.item(v_xml_nodelist, v_child_ref);
            
            -- Check for floating text
            IF DBMS_XMLDOM.getNodeName (v_xml_node) = '#text' THEN
               -- Floating text found - keep it at the end of the list
               v_node_default_value := DBMS_XMLDOM.getNodeValue(v_xml_node);
            ELSE
               -- Normal child node - recurse!
               v_result_inner := v_result_inner || XML_NODE_TO_JSON (v_xml_node) || CASE WHEN (v_child_ref < (v_child_count - 1)) OR (v_node_default_value IS NOT NULL)  THEN ', ' END;
            END IF;
         END LOOP;
         
         -- If there is default text, append it as a child node called defaultValue
         IF v_node_default_value IS NOT NULL THEN
            v_result_inner := v_result_inner || STRIP_CURLIES(JSON_OBJECT ('defaultValue' VALUE v_node_default_value));
         END IF;

         -- Wrap the inner result concatenation set of child nodes
         --DBMS_OUTPUT.PUT_LINE ('Inner set: ' || v_result_inner);
         --v_result := JSON_OBJECT (COALESCE(DBMS_XMLDOM.getNodeName(p_XMLNode), 'nullNodeName') VALUE v_result_inner FORMAT JSON);
         v_result := '"' || COALESCE(DBMS_XMLDOM.getNodeName(p_XMLNode), 'nullNodeName') || '": { ' || v_result_inner || '}';
         --DBMS_OUTPUT.PUT_LINE ('Concatenated set: ' || v_result);
         
         
      ELSE

         -- Value node only

         -- This section is a leaf, assumed to have a value.  Just wrap the value.
         v_node_value_text := DBMS_XMLDOM.getNodeValue(DBMS_XMLDOM.getFirstChild(p_XMLNode));
         --DBMS_OUTPUT.PUT_LINE ('Node: ' || DBMS_XMLDOM.getNodeName(p_XMLNode) || ' has value: ' || v_node_value_text);
         v_result := trim(JSON_OBJECT (COALESCE(DBMS_XMLDOM.getNodeName(p_XMLNode), 'nullNodeName') VALUE v_node_value_text));

         -- For single values, strip the curlies
         v_result := STRIP_CURLIES(v_result);
         
      END IF;

      RETURN v_result;
   END XML_NODE_TO_JSON;

   FUNCTION XML_TO_JSON (p_XMLTypeDoc IN XMLTYPE) RETURN VARCHAR2 IS
      v_xml_doc            DBMS_XMLDOM.DOMDocument;
      v_xml_root_element   DBMS_XMLDOM.DOMElement;
      v_xml_root_node      DBMS_XMLDOM.DOMNode;
      v_node_name          VARCHAR2(2000 CHAR);
      v_result             VARCHAR2(2000 CHAR);
      v_pos                NUMBER;
   BEGIN
      -- Convert XML to DOMDocument
      v_xml_doc := DBMS_XMLDOM.newDOMDocument(p_XMLTypeDoc);
      
      -- Get root node
      v_xml_root_element := DBMS_XMLDOM.getDocumentElement(v_xml_doc);
      v_xml_root_node := DBMS_XMLDOM.makeNode(v_xml_root_element);

      -- Traverse the tree, starting with the root node
      v_result := trim(XML_NODE_TO_JSON(v_xml_root_node));
      --v_result := v_result || JSON_OBJECT (COALESCE(DBMS_XMLDOM.getNodeName(v_xml_root_node), 'nullNodeNameR') VALUE v_node_text);

      -- Remove root node name
      v_pos := INSTR(v_result, '{');
      v_result := substr(v_result, v_pos, length(v_result));
      
      RETURN v_result;
   END XML_TO_JSON;

   FUNCTION GET_CLOB_FROM_URL (p_URL IN VARCHAR2) RETURN CLOB AS
      v_url            VARCHAR2(2000 CHAR);
      l_http_request   UTL_HTTP.req;
      l_http_response  UTL_HTTP.resp;
      l_blob           BLOB;
      l_raw            RAW(32767);
      v_err_msg        VARCHAR2(2000 CHAR);
      v_result         CLOB;
   BEGIN
      -- Check URL provided
      v_url := TRIM(p_URL);
      IF v_url IS NULL THEN
         RAISE_APPLICATION_ERROR (k_EX_MISSING_PARAMETERS, 'GET_CLOB_FROM_URL: No URL provided!');
      END IF;

      -- Initialize the BLOB.
      DBMS_LOB.createtemporary(l_blob, FALSE);

      -- Make a HTTP request and get the response.
      l_http_request  := UTL_HTTP.begin_request(p_url);
      l_http_response := UTL_HTTP.get_response(l_http_request);

      -- Copy the response into the BLOB.
      BEGIN
         LOOP
            UTL_HTTP.read_raw(l_http_response, l_raw, 32767);
            DBMS_LOB.writeappend (l_blob, UTL_RAW.length(l_raw), l_raw);
         END LOOP;
      EXCEPTION
         WHEN UTL_HTTP.end_of_body THEN
            UTL_HTTP.end_response(l_http_response);
      END;

      v_result := to_clob(l_blob);

      -- Relase the resources associated with the temporary LOB.
      DBMS_LOB.freetemporary(l_blob);

      RETURN v_result;

   EXCEPTION
      WHEN OTHERS THEN
         UTL_HTTP.end_response(l_http_response);
         DBMS_LOB.freetemporary(l_blob);
         v_err_msg := SQLERRM || CHR(13) || CHR(10) || DBMS_UTILITY.FORMAT_ERROR_BACKTRACE;
         WRITE_LOG (k_MODULE_NAME, k_PACKAGE_NAME, 'GET_CLOB_FROM_URL', HALO_DB_LOGGER.K_LL_WARN, 'GET_CLOB_FROM_URL: Exception - ' || v_err_msg);
         RAISE;
   END GET_CLOB_FROM_URL;

   FUNCTION GET_REMOTE_CLOB
   (
      p_dblink       IN VARCHAR2,
      p_clob_col     IN VARCHAR2,
      p_pk_col       IN VARCHAR2,
      p_table_name   IN VARCHAR2,
      p_pk           IN NUMBER,
      p_pk_col2      IN VARCHAR2 DEFAULT NULL,
      p_pk2          IN NUMBER DEFAULT NULL
   ) RETURN CLOB
   IS
      -- Parameters
      v_dblink       VARCHAR2(2000 CHAR) := TRIM(p_dblink);
      v_clob_col     VARCHAR2(2000 CHAR) := TRIM(p_clob_col);
      v_pk_col       VARCHAR2(2000 CHAR) := TRIM(p_pk_col);
      v_table_name   VARCHAR2(2000 CHAR) := TRIM(p_table_name);
      v_pk_col2      VARCHAR2(2000 CHAR) := TRIM(p_pk_col2);

      -- Vars
      c_chunk_size     CONSTANT PLS_INTEGER := 1000;
      v_chunk          VARCHAR2 (4000 CHAR);
      v_remote_table   VARCHAR2 (128 CHAR);
      v_clob           CLOB;
      v_pos            PLS_INTEGER := 1;
   BEGIN
      DBMS_LOB.createtemporary (v_clob, TRUE, DBMS_LOB.call);
      v_remote_table := v_table_name;

      LOOP
         -- HALO_DB_LOGGER.WRITE_LOG ('TESTING','Unspecified','GET_CLOB','GET_CLOB',3,'ROWID: ' || p_rid);
         -- HALO_DB_LOGGER.WRITE_LOG ('TESTING','Unspecified','GET_CLOB','GET_CLOB',3,'v_chunk: ' || v_chunk);
         IF v_pk_col2 IS NULL THEN
            EXECUTE IMMEDIATE
            (
               'select dbms_lob.substr@'
               || v_dblink
               || '('
               || v_clob_col
               || ', '
               || c_chunk_size
               || ', '
               || v_pos
               || ') from '
               || v_remote_table
               || '@'
               || v_dblink
               || ' where '
               || v_pk_col
               || ' = :p_pk'
            )
            INTO  v_chunk
            USING p_pk;
         ELSE
            EXECUTE IMMEDIATE
            (
               'select dbms_lob.substr@'
               || v_dblink
               || '('
               || v_clob_col
               || ', '
               || c_chunk_size
               || ', '
               || v_pos
               || ') from '
               || v_remote_table
               || '@'
               || v_dblink
               || ' where '
               || p_pk_col
               || ' = :p_pk and '
               || p_pk_col2
               || ' = :p_pk2'
            )
            INTO v_chunk
            USING p_pk, p_pk2;
         END IF;

         BEGIN
            DBMS_LOB.append (v_clob, v_chunk);
         EXCEPTION
            WHEN OTHERS THEN
               IF SQLCODE = -6502 THEN
                  v_clob := NULL;
                  EXIT;
               ELSE
                  RAISE;
               END IF;
         END;

         IF LENGTH (v_chunk) < c_chunk_size THEN
            EXIT;
         END IF;

         v_pos := v_pos + c_chunk_size;
      END LOOP;

      RETURN v_clob;
   END GET_REMOTE_CLOB;

   FUNCTION GET_REMOTE_CLOB
   (
      p_dblink         IN VARCHAR2,
      p_clob_col       IN VARCHAR2,
      p_table_name     IN VARCHAR2,
      p_where_clause   IN VARCHAR2
   ) RETURN CLOB
   IS
      -- Parameters
      v_dblink         VARCHAR2(2000 CHAR) := TRIM(p_dblink);
      v_clob_col       VARCHAR2(2000 CHAR) := TRIM(p_clob_col);
      v_table_name     VARCHAR2(2000 CHAR) := TRIM(p_table_name);
      v_where_clause   VARCHAR2(2000 CHAR) := TRIM(p_where_clause);

      -- Vars
      c_chunk_size     CONSTANT PLS_INTEGER := 1000;
      v_chunk          VARCHAR2 (4000 CHAR);
      v_remote_table   VARCHAR2 (128 CHAR);
      v_clob           CLOB;
      v_pos            PLS_INTEGER := 1;
   BEGIN
      DBMS_LOB.createtemporary (v_clob, TRUE, DBMS_LOB.call);
      v_remote_table := v_table_name;

      LOOP
         EXECUTE IMMEDIATE
         (
            'select dbms_lob.substr@'
            || v_dblink
            || '('
            || v_clob_col
            || ', '
            || c_chunk_size
            || ', '
            || v_pos
            || ') from '
            || v_remote_table
            || '@'
            || v_dblink
            || ' where '
            || v_where_clause
         )
         INTO  v_chunk;

         BEGIN
            DBMS_LOB.append (v_clob, v_chunk);
         EXCEPTION
            WHEN OTHERS THEN
               IF SQLCODE = -6502 THEN
                  v_clob := NULL;
                  EXIT;
               ELSE
                  RAISE;
               END IF;
         END;

         IF LENGTH (v_chunk) < c_chunk_size THEN
            EXIT;
         END IF;

         v_pos := v_pos + c_chunk_size;
      END LOOP;

      RETURN v_clob;
   END GET_REMOTE_CLOB;

   FUNCTION GET_JSON_VALUE (p_JSON IN VARCHAR2, p_Tag_Name IN VARCHAR2) RETURN VARCHAR2 IS
      v_tag_name   VARCHAR2(100 CHAR);
      v_result     VARCHAR2(2000 CHAR);
   BEGIN
      LOG_DEBUG ('GET_JSON_VALUE', 'BEGIN, p_JSON=' || p_JSON || ', p_Tag_Name=' || p_Tag_Name);
      
      -- Create the tag name as a variable, because we can't do concatenation below
      v_tag_name := '$.' || p_Tag_Name;
      
      -- Get top level value from JSON
      v_result := json_value(p_JSON, v_tag_name
                     RETURNING VARCHAR2
                     ERROR ON ERROR);

      RETURN v_result;
      
   EXCEPTION
      WHEN OTHERS THEN
         -- Log Error
         LOG_ERROR ('GET_JSON_VALUE', 'Unhandled exception: ' || SQLERRM || CHR (13) || CHR (10) || DBMS_UTILITY.FORMAT_ERROR_BACKTRACE());

         -- Make the caller aware
         RAISE;
   END GET_JSON_VALUE;

   FUNCTION LIST_TO_TABLE (p_list IN VARCHAR2) RETURN GENERIC_SHORT_TYPE AS
     l_string       VARCHAR2(32767 CHAR) := p_list || ',';
     l_comma_index  PLS_INTEGER;
     l_index        PLS_INTEGER := 1;
     l_tab          GENERIC_SHORT_TYPE := GENERIC_SHORT_TYPE();
   BEGIN
      LOOP
         l_comma_index := INSTR(l_string, ',', l_index);
         EXIT WHEN l_comma_index = 0;
         l_tab.EXTEND;
         l_tab(l_tab.COUNT) := TRIM(SUBSTR(l_string, l_index, l_comma_index - l_index));
         l_index := l_comma_index + 1;
      END LOOP;
      
      RETURN l_tab;
   END LIST_TO_TABLE;

   FUNCTION GET_FLAG_VALUE (p_String IN VARCHAR2) RETURN INTEGER DETERMINISTIC IS

      v_input    VARCHAR2(2000 CHAR) := UPPER(TRIM(p_String));
      v_result   INTEGER := k_Unknown;   -- Default to unknown

   BEGIN
      -- Check for No/False
      IF (v_input LIKE 'N%' ESCAPE '\') OR (v_input LIKE 'F%' ESCAPE '\') OR (v_input = '1') THEN
         v_result := k_No;
      END IF;

      -- Check for Yes/True
      IF (v_input LIKE 'Y%' ESCAPE '\') OR (v_input LIKE 'T%' ESCAPE '\') OR (v_input = '0') THEN
         v_result := k_Yes;
      END IF;

      -- Check for Unknown
      IF (v_input LIKE 'U%' ESCAPE '\') THEN
         v_result := k_Unknown;
      END IF;

      RETURN v_result;
   END GET_FLAG_VALUE;

   FUNCTION GET_FLAG_CODE (p_Value IN INTEGER) RETURN VARCHAR2 DETERMINISTIC IS

      v_result   VARCHAR2(2000 CHAR) := 'Unknown';   -- Default to unknown

   BEGIN
      -- Check for No/False
      CASE p_Value
         WHEN k_No THEN v_result := 'No';
         WHEN k_Yes THEN v_result := 'Yes';
         ELSE v_result := 'Unknown';
      END CASE;

      RETURN v_result;
   END GET_FLAG_CODE;

   FUNCTION BOOLEAN_TO_CHAR (p_Value IN BOOLEAN) RETURN VARCHAR2 DETERMINISTIC IS
   BEGIN
      IF p_Value THEN
         RETURN 'TRUE';
      END IF;
      RETURN 'FALSE';
   END BOOLEAN_TO_CHAR;

   FUNCTION BOOLEAN_TO_NUMBER (p_Value IN BOOLEAN) RETURN NUMBER DETERMINISTIC IS
   BEGIN
      IF p_Value THEN
         RETURN 1;
      END IF;
      RETURN 0;
   END BOOLEAN_TO_NUMBER;

   FUNCTION NUMBER_TO_BOOLEAN (p_Value IN NUMBER) RETURN BOOLEAN DETERMINISTIC IS
   BEGIN
      IF p_Value = 1 THEN
         RETURN TRUE;
      END IF;
      RETURN FALSE;
   END NUMBER_TO_BOOLEAN;

   FUNCTION CHAR_TO_BOOLEAN (p_Value IN VARCHAR2) RETURN BOOLEAN DETERMINISTIC IS
   BEGIN
      IF UPPER(SUBSTR(TRIM(p_Value), 1, 1)) IN ('Y', 'T', '1') THEN
         RETURN TRUE;
      END IF;
      RETURN FALSE;
   END CHAR_TO_BOOLEAN;

   PROCEDURE PRINT_QUERY (p_SQL IN VARCHAR2) IS
      l_theCursor     integer default dbms_sql.open_cursor;
      l_columnValue   varchar2(32767);
      l_status        integer;
      l_descTbl       dbms_sql.desc_tab;
      l_colCnt        number;
      v_row_out       VARCHAR2(32767 CHAR);
   BEGIN
      dbms_sql.parse(l_theCursor,p_SQL,dbms_sql.native);
      dbms_sql.describe_columns( l_theCursor, l_colCnt, l_descTbl);
      FOR i IN 1 .. l_colCnt
      LOOP
         dbms_sql.define_column(l_theCursor, i, l_columnValue, 32767);
      END LOOP;
      l_status := dbms_sql.execute(l_theCursor);

      WHILE ( dbms_sql.fetch_rows(l_theCursor) > 0 )
      LOOP
         v_row_out := NULL;
         FOR i IN 1 .. l_colCnt
         LOOP
            dbms_sql.column_value( l_theCursor, i, l_columnValue );
            v_row_out := v_row_out || l_descTbl(i).col_name || '="' || l_columnValue || '", ';
            --dbms_output.put_line(l_descTbl(i).col_name || '="' || l_columnValue || '", ');
         END LOOP;
         dbms_output.put_line(v_row_out);
         LOG_DEBUG (p_Procname => 'PRINT_QUERY', p_LogText => v_row_out);
      END LOOP;
   EXCEPTION
      WHEN OTHERS THEN
         dbms_sql.close_cursor( l_theCursor );
         RAISE;
   END PRINT_QUERY;   

   FUNCTION LIMIT_LENGTH (p_Value IN VARCHAR2, p_Length IN NUMBER) RETURN VARCHAR2 DETERMINISTIC IS

      v_result   VARCHAR2(32767 CHAR);

   BEGIN
      v_result := TRIM(p_Value);

      IF LENGTH (v_result) > p_Length THEN
         v_result := SUBSTR(TRIM(p_Value), 1, p_Length-3) || '...';
      END IF;

      RETURN v_result;
   END LIMIT_LENGTH;

   FUNCTION LIMIT_LENGTH (p_Value IN CLOB, p_Length IN NUMBER) RETURN VARCHAR2 DETERMINISTIC IS

      v_result   VARCHAR2(32767 CHAR);

   BEGIN
      v_result := SUBSTR(TRIM(p_Value), 1, 32767);

      IF LENGTH (v_result) > p_Length THEN
         v_result := SUBSTR(TRIM(p_Value), 1, p_Length-3) || '...';
      END IF;

      RETURN v_result;
   END LIMIT_LENGTH;

   FUNCTION ESCAPE_REGEX_CHARS (p_Expression IN VARCHAR2) RETURN VARCHAR2 DETERMINISTIC IS

      v_result   VARCHAR2(32767 CHAR);

   BEGIN

      v_result := p_Expression;
      v_result := REPLACE(v_result, '\', '\\');  -- Keep \ replacement 1st
      v_result := REPLACE(v_result, '[', '\[');
      v_result := REPLACE(v_result, ']', '\]');
      v_result := REPLACE(v_result, '(', '\(');
      v_result := REPLACE(v_result, ')', '\)');
      v_result := REPLACE(v_result, '{', '\{');
      v_result := REPLACE(v_result, '}', '\}');
      v_result := REPLACE(v_result, '*', '\*');
      v_result := REPLACE(v_result, '+', '\+');
      v_result := REPLACE(v_result, '?', '\?');
      v_result := REPLACE(v_result, '|', '\|');
      v_result := REPLACE(v_result, '^', '\^');
      v_result := REPLACE(v_result, '$', '\$');
      v_result := REPLACE(v_result, '.', '\.');

      RETURN v_result;
   END ESCAPE_REGEX_CHARS;

   FUNCTION ESCAPE_SGML_CHARS (p_Expression IN VARCHAR2) RETURN VARCHAR2 DETERMINISTIC IS

      v_result   VARCHAR2(32767 CHAR);

   BEGIN

      v_result := p_Expression;
      v_result := REPLACE(v_result, '&', '&amp;');  -- Keep & replacement 1st
      v_result := REPLACE(v_result, '''', '&apos;');
      v_result := REPLACE(v_result, '"', '&quot;');
      v_result := REPLACE(v_result, '<', '&lt;');
      v_result := REPLACE(v_result, '>', '&gt;');

      RETURN v_result;
   END ESCAPE_SGML_CHARS;

   FUNCTION SGML_TO_CHARS (p_Expression IN VARCHAR2) RETURN VARCHAR2 DETERMINISTIC IS

      v_result   VARCHAR2(32767 CHAR);

   BEGIN

      v_result := p_Expression;
      v_result := REPLACE(v_result, '&apos;', '''');
      v_result := REPLACE(v_result, '&quot;', '"');
      v_result := REPLACE(v_result, '&lt;', '<');
      v_result := REPLACE(v_result, '&gt;', '>');
      v_result := REPLACE(v_result, '&amp;', '&');  -- Keep & replacement last

      RETURN v_result;
   END SGML_TO_CHARS;


   FUNCTION REMOVE_DUP_DELIMITERS (p_Term IN VARCHAR2, p_Delimiter IN VARCHAR2) RETURN VARCHAR2 DETERMINISTIC IS

      v_Term        VARCHAR2(32767 CHAR) := p_Term;
      v_delimiter   VARCHAR2(10 CHAR) := NVL(UPPER(TRIM(p_Delimiter)), ' ');

   BEGIN
      -- Remove consecutive duplicate delimiters
      CASE v_delimiter
         WHEN ' ' THEN
            v_Term := REGEXP_REPLACE(v_Term, '\s+', ' ');
         ELSE
            v_Term := REGEXP_REPLACE(v_Term, '(' || HALO_DB_UTIL.ESCAPE_REGEX_CHARS(p_Expression => v_delimiter) || ')+', v_delimiter);
      END CASE;

      RETURN v_Term;
   END REMOVE_DUP_DELIMITERS;

   FUNCTION ORATEXT_SEARCH_TERM (p_Term IN VARCHAR2, p_Delimiter IN VARCHAR2, p_Mode IN NUMBER) RETURN VARCHAR2 DETERMINISTIC IS

      v_Term        VARCHAR2(32767 CHAR) := TRIM(REGEXP_REPLACE(UPPER(p_Term), '\s+', ' '));
      v_Delimiter   VARCHAR2(10 CHAR) := NVL(UPPER(TRIM(p_Delimiter)), ' ');

   BEGIN
      -- Replace Delimiter (pipe?) with ACCUM keyword
      -- See: https://docs.oracle.com/en/database/oracle/oracle-database/19/ccref/oracle-text-CONTAINS-query-operators.html#GUID-65E581D8-41CD-4370-8EB5-EBC6FD81464D
      LOG_DEBUG ('ORATEXT_SEARCH_TERM', 'BEGIN p_Term=' || p_Term || ', p_Delimiter=' || p_Delimiter || ', p_Mode=' || p_Mode);

      -- Replace any duplicate Delimiters
      v_Term := REMOVE_DUP_DELIMITERS (p_Term => v_Term, p_Delimiter => v_Delimiter);

      -- Escape any close braces } or backslashes \ 
      --v_Term := ESCAPE_ORATEXT_CHARS (p_Expression => v_Term, p_DontEscapeChar => '"');   -- This puts curlies on the outside, but we actually want to put our own on in the next step
      v_Term := REPLACE(v_Term, '}', '}}');
      v_Term := REPLACE(v_Term, '\', '\\');

      -- Options:
      -- 1: Tokenise:              BOOTS|PARACETAMOL & CAFFEINE|500mg|TABLETS  -->  {BOOTS},{PARACETAMOL},{&},{CAFFEINE},{500mg},{TABLETS}
      -- 2: Keep separate fields:  BOOTS|PARACETAMOL & CAFFEINE|500mg|TABLETS  -->  {BOOTS},{PARACETAMOL & CAFFEINE},{500mg},{TABLETS}
      -- 3: Entire expression      BOOTS|PARACETAMOL & CAFFEINE|500mg|TABLETS  -->  {BOOTS,PARACETAMOL,&,CAFFEINE,500mg,TABLETS}
      CASE NVL(p_Mode, 1)
         WHEN 2 THEN
            -- Mode 2 = Keep separate fields
            -- Simply replace delimiter with OraText token delimiters
            v_Term := '{' || REPLACE(v_Term, v_Delimiter, '},{') || '}';
         WHEN 3 THEN
            -- Mode 3 = Entire expression
            -- Remove delimiters, and enclose everything in a single OraText token delimiter
            v_Term := '{' || REPLACE(v_Term, v_Delimiter, ' ') || '}';
         ELSE
            -- Mode 1 (Default)
            -- Tokenise all
            v_Term := REPLACE(v_Term, v_Delimiter, ' ');
            v_Term := '{' || REPLACE(v_Term, ' ', '},{') || '}';
      END CASE;

      -- Finished!
      LOG_DEBUG ('ORATEXT_SEARCH_TERM', 'END Result=' || v_Term);
      RETURN v_Term;
   END ORATEXT_SEARCH_TERM;

   -- Wrapper without Combine mode
   FUNCTION ORATEXT_SEARCH_TERM (p_Term IN VARCHAR2, p_Delimiter IN VARCHAR2) RETURN VARCHAR2 DETERMINISTIC IS
   BEGIN
      RETURN ORATEXT_SEARCH_TERM (p_Term => p_Term, p_Delimiter => p_Delimiter, p_Mode => NULL);
   END ORATEXT_SEARCH_TERM;

   FUNCTION ESCAPE_ORATEXT_CHARS (p_Expression IN VARCHAR2, p_DontEscapeChar IN VARCHAR2) RETURN VARCHAR2 DETERMINISTIC IS

      v_DontEscape   VARCHAR2(32767 CHAR) := NVL(p_DontEscapeChar, 'A');
      v_Term         VARCHAR2(32767 CHAR) := p_Expression;

   BEGIN
      -- Deal with reserved characters: https://docs.oracle.com/en/database/oracle/oracle-database/21/ccref/special-characters-in-oracle-text-queries.html#GUID-4639581C-7F65-4C9E-96CE-0A7EAA10086F
      -- Method 1: Escape the entire expression with curlies { }

      -- Always Escape the Escape-character first! - any close braces } and backslashes \ 
      IF v_DontEscape <> '\' THEN
         v_Term := REPLACE(v_Term, '\', '\\');
      END IF;
      IF v_DontEscape <> '}' THEN
         v_Term := REPLACE(v_Term, '}', '}}');
      END IF;

      -- Escape the whole expression
      v_Term := '{' || v_Term || '}';

      RETURN v_Term;
   END ESCAPE_ORATEXT_CHARS;

   FUNCTION ESCAPE_ORATEXT_CHARS2 (p_Expression IN VARCHAR2, p_DontEscapeChar IN VARCHAR2) RETURN VARCHAR2 DETERMINISTIC IS

      v_DontEscape   VARCHAR2(32767 CHAR) := NVL(p_DontEscapeChar, 'A');
      v_Term         VARCHAR2(32767 CHAR) := p_Expression;

   BEGIN
      -- Deal with reserved characters: https://docs.oracle.com/en/database/oracle/oracle-database/21/ccref/special-characters-in-oracle-text-queries.html#GUID-4639581C-7F65-4C9E-96CE-0A7EAA10086F
      -- Method 2: Escape individual characters with backslash \

      -- Always Escape the Escape-character first! 
      IF v_DontEscape <> '\' THEN
         v_Term := REPLACE(v_Term, '\', '\\');
      END IF;

      -- Other characters which need to be escaped for Oracle Text searching
      IF v_DontEscape <> '{' THEN
         v_Term := REPLACE(v_Term, '{', '\{');
      END IF;
      IF v_DontEscape <> '}' THEN
         v_Term := REPLACE(v_Term, '}', '\}');
      END IF;
      IF v_DontEscape <> ',' THEN
         v_Term := REPLACE(v_Term, ',', '\,');
      END IF;
      IF v_DontEscape <> '|' THEN
         v_Term := REPLACE(v_Term, '|', '\|');
      END IF;
      IF v_DontEscape <> '!' THEN
         v_Term := REPLACE(v_Term, '!', '\!');
      END IF;
      IF v_DontEscape <> '&' THEN
         v_Term := REPLACE(v_Term, '&', '\&');
      END IF;
      IF v_DontEscape <> '-' THEN
         v_Term := REPLACE(v_Term, '-', '\-');
      END IF;
      IF v_DontEscape <> '~' THEN
         v_Term := REPLACE(v_Term, '~', '\~');
      END IF;
      IF v_DontEscape <> '$' THEN
         v_Term := REPLACE(v_Term, '$', '\$');
      END IF;
      IF v_DontEscape <> '*' THEN
         v_Term := REPLACE(v_Term, '*', '\*');
      END IF;
      IF v_DontEscape <> '%' THEN
         v_Term := REPLACE(v_Term, '%', '\%');
      END IF;      
      IF v_DontEscape <> '"' THEN
         v_Term := REPLACE(v_Term, '"', '\"');
      END IF;
      IF v_DontEscape <> ':' THEN
         v_Term := REPLACE(v_Term, ':', '\:');
      END IF;
      IF v_DontEscape <> ';' THEN
         v_Term := REPLACE(v_Term, ';', '\;');
      END IF;

      RETURN v_Term;

   END ESCAPE_ORATEXT_CHARS2;

   -- See: https://docs.oracle.com/database/121/CCREF/cqspcl.htm#CCREF2093
   FUNCTION ESCAPE_ORATEXT_WORDS (p_Input IN VARCHAR2) RETURN VARCHAR2 IS
      v_Result   VARCHAR2(4000 CHAR) := p_Input;
   BEGIN
      v_Result := REGEXP_REPLACE(v_Result, '(^|\W)(ABOUT)($|\W)', '\1{\2}\3', 1, 1, 'i');
      v_Result := REGEXP_REPLACE(v_Result, '(^|\W)(ACCUM)($|\W)', '\1{\2}\3', 1, 1, 'i');
      v_Result := REGEXP_REPLACE(v_Result, '(^|\W)(AND)($|\W)', '\1{\2}\3', 1, 1, 'i');
      v_Result := REGEXP_REPLACE(v_Result, '(^|\W)(BT)($|\W)', '\1{\2}\3', 1, 1, 'i');
      v_Result := REGEXP_REPLACE(v_Result, '(^|\W)(BTG)($|\W)', '\1{\2}\3', 1, 1, 'i');
      v_Result := REGEXP_REPLACE(v_Result, '(^|\W)(BTI)($|\W)', '\1{\2}\3', 1, 1, 'i');
      v_Result := REGEXP_REPLACE(v_Result, '(^|\W)(BTP)($|\W)', '\1{\2}\3', 1, 1, 'i');
      v_Result := REGEXP_REPLACE(v_Result, '(^|\W)(EQUIV)($|\W)', '\1{\2}\3', 1, 1, 'i');
      v_Result := REGEXP_REPLACE(v_Result, '(^|\W)(FUZZY)($|\W)', '\1{\2}\3', 1, 1, 'i');
      v_Result := REGEXP_REPLACE(v_Result, '(^|\W)(HASPATH)($|\W)', '\1{\2}\3', 1, 1, 'i');
      v_Result := REGEXP_REPLACE(v_Result, '(^|\W)(INPATH)($|\W)', '\1{\2}\3', 1, 1, 'i');
      v_Result := REGEXP_REPLACE(v_Result, '(^|\W)(MDATA)($|\W)', '\1{\2}\3', 1, 1, 'i');
      v_Result := REGEXP_REPLACE(v_Result, '(^|\W)(MINUS)($|\W)', '\1{\2}\3', 1, 1, 'i');
      v_Result := REGEXP_REPLACE(v_Result, '(^|\W)(NEAR)($|\W)', '\1{\2}\3', 1, 1, 'i');
      v_Result := REGEXP_REPLACE(v_Result, '(^|\W)(NOT)($|\W)', '\1{\2}\3', 1, 1, 'i');
      v_Result := REGEXP_REPLACE(v_Result, '(^|\W)(NT)($|\W)', '\1{\2}\3', 1, 1, 'i');
      v_Result := REGEXP_REPLACE(v_Result, '(^|\W)(NTG)($|\W)', '\1{\2}\3', 1, 1, 'i');
      v_Result := REGEXP_REPLACE(v_Result, '(^|\W)(NTI)($|\W)', '\1{\2}\3', 1, 1, 'i');
      v_Result := REGEXP_REPLACE(v_Result, '(^|\W)(NTP)($|\W)', '\1{\2}\3', 1, 1, 'i');
      v_Result := REGEXP_REPLACE(v_Result, '(^|\W)(OR)($|\W)', '\1{\2}\3', 1, 1, 'i');
      v_Result := REGEXP_REPLACE(v_Result, '(^|\W)(PT)($|\W)', '\1{\2}\3', 1, 1, 'i');
      v_Result := REGEXP_REPLACE(v_Result, '(^|\W)(RT)($|\W)', '\1{\2}\3', 1, 1, 'i');
      v_Result := REGEXP_REPLACE(v_Result, '(^|\W)(SQE)($|\W)', '\1{\2}\3', 1, 1, 'i');
      v_Result := REGEXP_REPLACE(v_Result, '(^|\W)(SYN)($|\W)', '\1{\2}\3', 1, 1, 'i');
      v_Result := REGEXP_REPLACE(v_Result, '(^|\W)(TR)($|\W)', '\1{\2}\3', 1, 1, 'i');
      v_Result := REGEXP_REPLACE(v_Result, '(^|\W)(TRSYN)($|\W)', '\1{\2}\3', 1, 1, 'i');
      v_Result := REGEXP_REPLACE(v_Result, '(^|\W)(TT)($|\W)', '\1{\2}\3', 1, 1, 'i');
      v_Result := REGEXP_REPLACE(v_Result, '(^|\W)(WITHIN)($|\W)', '\1{\2}\3', 1, 1, 'i');

      RETURN v_Result;
   END ESCAPE_ORATEXT_WORDS;

   FUNCTION ESCAPE_SQL (p_Input IN VARCHAR2) RETURN VARCHAR2 IS
      v_Result   VARCHAR2(4000 CHAR) := TRIM(p_Input);
   BEGIN
      --v_Result := REGEXP_REPLACE (k_Reserved_Words, '\1);  -- IS_RESERVED (p_Word
      v_Result := REPLACE(v_Result, '''', '''''');
      RETURN v_Result;
   END ESCAPE_SQL;

   FUNCTION CLOB_TO_BLOB (p_In_CLOB IN CLOB) RETURN BLOB IS
      v_result   BLOB;
   BEGIN
      v_result := to_blob (utl_raw.cast_to_raw(p_In_CLOB));
      RETURN v_result;
   EXCEPTION
      WHEN OTHERS THEN
         WRITE_LOG ('CLOB_TO_BLOB', HALO_DB_LOGGER.K_LL_ERROR, 'Unhandled exception: ' || SQLERRM || CHR(13) || CHR(10) || DBMS_UTILITY.FORMAT_ERROR_BACKTRACE);
         RETURN NULL;
   END CLOB_TO_BLOB;

   FUNCTION CLOB_TO_BLOB2 (p_In_CLOB IN CLOB) RETURN BLOB IS
      v_result         BLOB;
      v_tgt_offset     INTEGER := 1;
      v_src_offset     INTEGER := 1;
      v_lang_context   INTEGER := 0;
      v_warning        INTEGER;
   BEGIN
      dbms_lob.createtemporary (v_result, FALSE);
      dbms_lob.converttoblob (dest_lob => v_result, src_clob => p_In_CLOB, amount => dbms_lob.getLength(p_In_CLOB), dest_offset => v_tgt_offset, src_offset => v_src_offset, blob_csid => 0, lang_context => v_lang_context, warning => v_warning);
      RETURN v_result;
   EXCEPTION
      WHEN OTHERS THEN
         WRITE_LOG ('CLOB_TO_BLOB2', HALO_DB_LOGGER.K_LL_ERROR, 'Unhandled exception: ' || SQLERRM || CHR(13) || CHR(10) || DBMS_UTILITY.FORMAT_ERROR_BACKTRACE);
         RETURN NULL;
   END CLOB_TO_BLOB2;

   FUNCTION VARCHAR2_TO_BLOB (p_In_Str IN VARCHAR2) RETURN BLOB IS
      v_result   BLOB;
   BEGIN
      v_result := to_blob (utl_raw.cast_to_raw(p_In_Str));
      RETURN v_result;
   EXCEPTION
      WHEN OTHERS THEN
         WRITE_LOG ('VARCHAR2_TO_BLOB', HALO_DB_LOGGER.K_LL_ERROR, 'Unhandled exception: ' || SQLERRM || CHR(13) || CHR(10) || DBMS_UTILITY.FORMAT_ERROR_BACKTRACE);
         RETURN NULL;
   END VARCHAR2_TO_BLOB;

   FUNCTION COMPRESS_BLOB (p_In_BLOB IN BLOB) RETURN BLOB IS
      v_result   BLOB;
   BEGIN
      v_result := utl_compress.lz_compress (src => p_In_BLOB, quality => 9);
      dbms_output.put_line('Original Length    : ' || length(p_In_BLOB));
      dbms_output.put_line('Compressed Length  : ' || length(v_result));
      RETURN v_result;
   EXCEPTION
      WHEN OTHERS THEN
         WRITE_LOG ('COMPRESS_BLOB', HALO_DB_LOGGER.K_LL_ERROR, 'Unhandled exception: ' || SQLERRM || CHR(13) || CHR(10) || DBMS_UTILITY.FORMAT_ERROR_BACKTRACE);
         RETURN NULL;
   END COMPRESS_BLOB;

   FUNCTION DECOMPRESS_BLOB (p_In_BLOB IN BLOB) RETURN BLOB IS
      v_result   BLOB;
   BEGIN
      v_result := utl_compress.lz_uncompress (src => p_In_BLOB);
      dbms_output.put_line('Original Length    : ' || length(p_In_BLOB));
      dbms_output.put_line('Uncompressed Length: ' || length(v_result));
      RETURN v_result;
   EXCEPTION
      WHEN OTHERS THEN
         WRITE_LOG ('DECOMPRESS_BLOB', HALO_DB_LOGGER.K_LL_ERROR, 'Unhandled exception: ' || SQLERRM || CHR(13) || CHR(10) || DBMS_UTILITY.FORMAT_ERROR_BACKTRACE);
         RETURN NULL;
   END DECOMPRESS_BLOB;

   FUNCTION COMPRESS_CLOB (p_In_CLOB IN CLOB) RETURN BLOB IS
      v_input    BLOB;
      v_result   BLOB;
   BEGIN
      v_input := CLOB_TO_BLOB2 (p_In_CLOB);
      v_result := COMPRESS_BLOB (p_In_BLOB => v_input);
      RETURN v_result;
   EXCEPTION
      WHEN OTHERS THEN
         WRITE_LOG ('COMPRESS_CLOB', HALO_DB_LOGGER.K_LL_ERROR, 'Unhandled exception: ' || SQLERRM || CHR(13) || CHR(10) || DBMS_UTILITY.FORMAT_ERROR_BACKTRACE);
         RETURN NULL;
   END COMPRESS_CLOB;

   FUNCTION DECOMPRESS_CLOB (p_In_BLOB IN BLOB) RETURN CLOB IS
      v_blob     BLOB;
      v_result   CLOB;
   BEGIN
      v_blob := DECOMPRESS_BLOB (p_In_BLOB => p_In_BLOB);
      v_result := to_clob(v_blob);
      RETURN v_result;
   EXCEPTION
      WHEN OTHERS THEN
         WRITE_LOG ('DECOMPRESS_CLOB', HALO_DB_LOGGER.K_LL_ERROR, 'Unhandled exception: ' || SQLERRM || CHR(13) || CHR(10) || DBMS_UTILITY.FORMAT_ERROR_BACKTRACE);
         RETURN NULL;
   END DECOMPRESS_CLOB;

   FUNCTION COMPRESS_VARCHAR2 (p_In_Str IN VARCHAR2) RETURN BLOB IS
      v_input    CLOB;
      v_result   BLOB;
   BEGIN
      v_input := to_clob (p_In_Str);
      v_result := COMPRESS_CLOB (p_In_CLOB => v_input);
      RETURN v_result;
   EXCEPTION
      WHEN OTHERS THEN
         WRITE_LOG ('COMPRESS_VARCHAR2', HALO_DB_LOGGER.K_LL_ERROR, 'Unhandled exception: ' || SQLERRM || CHR(13) || CHR(10) || DBMS_UTILITY.FORMAT_ERROR_BACKTRACE);
         RETURN NULL;
   END COMPRESS_VARCHAR2;

   FUNCTION DECOMPRESS_VARCHAR2 (p_In_BLOB IN BLOB) RETURN VARCHAR2 IS
      v_clob     CLOB;
      v_result   VARCHAR2(32767 CHAR);
   BEGIN
      v_clob := DECOMPRESS_CLOB (p_In_BLOB => p_In_BLOB);
      v_result := substr(v_clob, 1, 32767);
      RETURN v_result;
   EXCEPTION
      WHEN OTHERS THEN
         WRITE_LOG ('DECOMPRESS_VARCHAR2', HALO_DB_LOGGER.K_LL_ERROR, 'Unhandled exception: ' || SQLERRM || CHR(13) || CHR(10) || DBMS_UTILITY.FORMAT_ERROR_BACKTRACE);
         RETURN NULL;
   END DECOMPRESS_VARCHAR2;

   -- DETERMINISTIC
   FUNCTION NVL2_STR (p_Expression IN VARCHAR2, p_Val_If_Not_Null IN VARCHAR2, p_Val_If_Null IN VARCHAR2) RETURN VARCHAR2 DETERMINISTIC IS
   BEGIN
      IF p_Expression IS NOT NULL THEN
         RETURN p_Val_If_Not_Null;
      ELSE
         RETURN p_Val_If_Null;
      END IF;
   END NVL2_STR;

   -- DETERMINISTIC
   FUNCTION NVL3_PS (p_Expression IN VARCHAR2, p_Prefix_If_Not_Null IN VARCHAR2, p_Suffix_If_Not_Null IN VARCHAR2) RETURN VARCHAR2 DETERMINISTIC IS
   BEGIN
      IF p_Expression IS NOT NULL THEN
         RETURN p_Prefix_If_Not_Null || p_Expression || p_Suffix_If_Not_Null;
      ELSE
         RETURN p_Expression;
      END IF;
   END NVL3_PS;

   -- DETERMINISTIC
   FUNCTION GREATEST_NUMBER_IGNORE_NULL(p_Num1 IN NUMBER, p_Num2 IN NUMBER, p_Num3 IN NUMBER DEFAULT NULL, p_Num4 IN NUMBER DEFAULT NULL) RETURN NUMBER IS
      v_result NUMBER := COALESCE(p_Num1, p_Num2, p_Num3, p_Num4);
   BEGIN
      IF p_Num2 > v_result THEN v_result := p_Num2; END IF;
      IF p_Num3 > v_result THEN v_result := p_Num3; END IF;
      IF p_Num4 > v_result THEN v_result := p_Num4; END IF;
      RETURN v_result;
   END GREATEST_NUMBER_IGNORE_NULL;

   -- DETERMINISTIC
   FUNCTION GREATEST_DATE_IGNORE_NULL(p_Date1 IN DATE, p_Date2 IN DATE, p_Date3 IN DATE DEFAULT NULL, p_Date4 IN DATE DEFAULT NULL) RETURN DATE IS
      v_result DATE := COALESCE(p_Date1, p_Date2, p_Date3, p_Date4);
   BEGIN
      IF p_Date2 > v_result THEN v_result := p_Date2; END IF;
      IF p_Date3 > v_result THEN v_result := p_Date3; END IF;
      IF p_Date4 > v_result THEN v_result := p_Date4; END IF;
      RETURN v_result;
   END GREATEST_DATE_IGNORE_NULL;

   -- DETERMINISTIC
   FUNCTION GREATEST_TIMESTAMP_IGNORE_NULL(p_TS1 IN TIMESTAMP, p_TS2 IN TIMESTAMP, p_TS3 IN TIMESTAMP DEFAULT NULL, p_TS4 IN TIMESTAMP DEFAULT NULL) RETURN TIMESTAMP IS
      v_result TIMESTAMP := COALESCE(p_TS1, p_TS2, p_TS3, p_TS4);
   BEGIN
      IF p_TS2 > v_result THEN v_result := p_TS2; END IF;
      IF p_TS3 > v_result THEN v_result := p_TS3; END IF;
      IF p_TS4 > v_result THEN v_result := p_TS4; END IF;
      RETURN v_result;
   END GREATEST_TIMESTAMP_IGNORE_NULL;

   -- DETERMINISTIC
   FUNCTION LEAST_NUMBER_IGNORE_NULL(p_Num1 IN NUMBER, p_Num2 IN NUMBER, p_Num3 IN NUMBER DEFAULT NULL, p_Num4 IN NUMBER DEFAULT NULL) RETURN NUMBER IS
      v_result NUMBER := COALESCE(p_Num1, p_Num2, p_Num3, p_Num4);
   BEGIN
      IF p_Num2 < v_result THEN v_result := p_Num2; END IF;
      IF p_Num3 < v_result THEN v_result := p_Num3; END IF;
      IF p_Num4 < v_result THEN v_result := p_Num4; END IF;
      RETURN v_result;
   END LEAST_NUMBER_IGNORE_NULL;

   -- DETERMINISTIC
   FUNCTION LEAST_DATE_IGNORE_NULL(p_Date1 IN DATE, p_Date2 IN DATE, p_Date3 IN DATE DEFAULT NULL, p_Date4 IN DATE DEFAULT NULL) RETURN DATE IS
      v_result DATE := COALESCE(p_Date1, p_Date2, p_Date3, p_Date4);
   BEGIN
      IF p_Date2 < v_result THEN v_result := p_Date2; END IF;
      IF p_Date3 < v_result THEN v_result := p_Date3; END IF;
      IF p_Date4 < v_result THEN v_result := p_Date4; END IF;
      RETURN v_result;
   END LEAST_DATE_IGNORE_NULL;

   -- DETERMINISTIC
   FUNCTION LEAST_TIMESTAMP_IGNORE_NULL(p_TS1 IN TIMESTAMP, p_TS2 IN TIMESTAMP, p_TS3 IN TIMESTAMP DEFAULT NULL, p_TS4 IN TIMESTAMP DEFAULT NULL) RETURN TIMESTAMP IS
      v_result TIMESTAMP := COALESCE(p_TS1, p_TS2, p_TS3, p_TS4);
   BEGIN
      IF p_TS2 < v_result THEN v_result := p_TS2; END IF;
      IF p_TS3 < v_result THEN v_result := p_TS3; END IF;
      IF p_TS4 < v_result THEN v_result := p_TS4; END IF;
      RETURN v_result;
   END LEAST_TIMESTAMP_IGNORE_NULL;

   -- DETERMINISTIC
   FUNCTION REPEAT_CHR (p_Str IN VARCHAR2, p_Times IN NUMBER) RETURN VARCHAR2 DETERMINISTIC IS

   BEGIN
      RETURN SUBSTR(RPAD('_', p_Times+1, p_Str), 2);
   END REPEAT_CHR;

   FUNCTION CRLF (p_Use_Spaces_Instead IN BOOLEAN, p_Indent_Spaces IN NUMBER) RETURN VARCHAR2 DETERMINISTIC IS
   BEGIN
      IF p_Use_Spaces_Instead THEN
         RETURN ' ';
      ELSE
         RETURN CHR(13) || CHR(10) || REPEAT_CHR(' ', p_Indent_Spaces);
      END IF;
   END CRLF;

   FUNCTION CRLF (p_Use_Spaces_Instead IN BOOLEAN) RETURN VARCHAR2 DETERMINISTIC IS
   BEGIN
      RETURN CRLF (p_Use_Spaces_Instead => p_Use_Spaces_Instead, p_Indent_Spaces => 1);
   END CRLF;

   -- Must not be DETERMINISTIC
   FUNCTION OBFUSCATE (p_Input IN VARCHAR2) RETURN VARCHAR2 IS

      v_input   VARCHAR2(32767 CHAR) := p_Input;
      v_rnd     NUMBER;
      v_nums    VARCHAR2(20 CHAR) := '7418520963';
      v_lc      VARCHAR2(60 CHAR) := 'qazwsxedcrfvtgbyhnujmikolp';
      v_uc      VARCHAR2(60 CHAR) := 'ZAQXSWCFEVDRBGTNHYMJUKILOP';

   BEGIN
      -- Obfuscate numbers
      v_rnd := round(DBMS_RANDOM.VALUE(0,9));
      v_nums := substr(v_nums, v_rnd) || substr(v_nums, 1, v_rnd-1);
      v_input := translate(v_input, '0123456789', v_nums);

      -- Obfuscate alpha lc
      v_rnd := round(DBMS_RANDOM.VALUE(0,25));
      v_lc := substr(v_lc, v_rnd) || substr(v_lc, 1, v_rnd-1);
      v_input := translate(v_input, 'abcdefghijklmnopqrstuvwxyz', v_lc);

      -- Obfuscate alpha uc
      v_rnd := round(DBMS_RANDOM.VALUE(0,25));
      v_uc := substr(v_uc, v_rnd) || substr(v_uc, 1, v_rnd-1);
      v_input := translate(v_input, 'ABCDEFGHIJKLMNOPQRSTUVWXYZ', v_uc);

      RETURN v_input;
   END OBFUSCATE;

   -- DETERMINISTIC
   FUNCTION OBFUSCATE_CHR (p_Input IN VARCHAR2, p_Chr_Mask IN VARCHAR2, p_Num_Mask IN VARCHAR2) RETURN VARCHAR2 DETERMINISTIC IS

      v_input   VARCHAR2(32767 CHAR) := p_Input;
      v_nums    VARCHAR2(20 CHAR) := REPEAT_CHR(p_Num_Mask, 10);
      v_lc      VARCHAR2(60 CHAR) := REPEAT_CHR(LOWER(p_Chr_Mask), 26);
      v_uc      VARCHAR2(60 CHAR) := REPEAT_CHR(UPPER(p_Chr_Mask), 26);

   BEGIN
      -- Obfuscate numbers
      --dbms_output.put_line (v_nums);
      v_input := translate(v_input, '0123456789', v_nums);
      --dbms_output.put_line (v_input);

      -- Obfuscate alpha lc
      --dbms_output.put_line (v_lc);
      v_input := translate(v_input, 'abcdefghijklmnopqrstuvwxyz', v_lc);
      --dbms_output.put_line (v_input);

      -- Obfuscate alpha uc
      --dbms_output.put_line (v_uc);
      v_input := translate(v_input, 'ABCDEFGHIJKLMNOPQRSTUVWXYZ', v_uc);
      --dbms_output.put_line (v_input);

      RETURN v_input;
   END OBFUSCATE_CHR;

   -- DETERMINISTIC
   FUNCTION OBFUSCATE_WORD (p_Input IN VARCHAR2, p_Keyword IN VARCHAR2) RETURN VARCHAR2 DETERMINISTIC IS
   BEGIN
      RETURN NVL2_STR(p_Input, p_Keyword, NULL);
   END OBFUSCATE_WORD;

   -- Timeboxed gathering of stats
   PROCEDURE GATHER_STATS_TIMEBOXED IS

      v_count      NUMBER;
      v_time_now   NUMBER;

   BEGIN
      -- First, Fix any unusable indexes, Gather stats for stale objects, Enable Parallel, Disable Trace
      -- Dont gather stats as part of this call;  we're handling the stats gathering better in this proc.
      PERFORMANCE_FIXES_BEFORE (p_Parallel => TRUE, p_Gather_Stats => FALSE);

      -- Defrag bad tables
      IF k_DO_TIMEBOXED_TBL_DEFRAG THEN
         v_count := 0;
         WRITE_LOG (k_MODULE_NAME, k_PACKAGE_NAME, 'GATHER_STATS_TIMEBOXED', HALO_DB_LOGGER.K_LL_INFO, 'Starting timeboxed table defragmentation...');
         FOR c_tbl IN
         (
            -- Process tables in order of desperation
            SELECT T.TABLE_NAME
            FROM   USER_TABLES T
            WHERE  T.BLOCKS > 0
            AND    T.TABLE_NAME NOT LIKE 'HALO\_DB\_LOG%' ESCAPE '\'
            AND    T.TABLE_NAME NOT LIKE '%$%' ESCAPE '\'
            AND    T.LOGGING = 'YES'
            AND    (ROUND(((BLOCKS*16/1024)-(T.NUM_ROWS*T.AVG_ROW_LEN/1024/1024)),2)) >= k_DEFRAG_SPACE_THRESHOLD_MB
            ORDER BY (ROUND(((BLOCKS*16/1024)-(T.NUM_ROWS*T.AVG_ROW_LEN/1024/1024)),2)) DESC
         )
         LOOP
            v_time_now := TO_NUMBER(TO_CHAR(CURRENT_DATE, 'HH24MI'));
            WRITE_LOG (k_MODULE_NAME, k_PACKAGE_NAME, 'GATHER_STATS_TIMEBOXED', HALO_DB_LOGGER.K_LL_DEBUG, 'Continuing timeboxed table defragmentation at: ' || to_char(v_time_now));
            IF (v_time_now NOT BETWEEN k_QUIET_HOURS_FROM AND 2400) AND (v_time_now NOT BETWEEN 0000 AND k_QUIET_HOURS_TO) THEN
               WRITE_LOG (k_MODULE_NAME, k_PACKAGE_NAME, 'GATHER_STATS_TIMEBOXED', HALO_DB_LOGGER.K_LL_DEBUG, 'Timebox ended, exiting at: ' || to_char(v_time_now));
               EXIT;   
            END IF;
            DEFRAG_TBL (c_tbl.TABLE_NAME, k_DEFRAG_ANALYSIS_PERCENT);
            v_count := v_count + 1;
         END LOOP;
         WRITE_LOG (k_MODULE_NAME, k_PACKAGE_NAME, 'GATHER_STATS_TIMEBOXED', HALO_DB_LOGGER.K_LL_INFO, 'Finished defragmentation of ' || to_char(v_count) || ' tables, at: ' || to_char(v_time_now));
      END IF;

      -- Analyze statistics
      IF k_DO_TIMEBOXED_TBL_ANALYSIS THEN
         v_count := 0;
         WRITE_LOG (k_MODULE_NAME, k_PACKAGE_NAME, 'GATHER_STATS_TIMEBOXED', HALO_DB_LOGGER.K_LL_INFO, 'Starting timeboxed table analysis...');
         FOR c_tbl IN
         (
            -- Process tables in order of desperation
            SELECT I.TABLE_NAME,
                   LEAST(MIN(NVL(T.LAST_ANALYZED, k_BEGINNING_OF_TIME)), MIN(NVL(I.LAST_ANALYZED, k_BEGINNING_OF_TIME))) AS LAST_ANALYZED,
                   NVL(GREATEST(CASE MIN(T.STALE_STATS) WHEN 'YES' THEN 1 ELSE 0 END, MAX(CASE I.STALE_STATS WHEN 'YES' THEN 1 ELSE 0 END)), 0) AS STALE_STATS
            FROM   USER_IND_STATISTICS I
            JOIN   USER_TAB_STATISTICS T ON I.TABLE_NAME = T.TABLE_NAME
            WHERE  T.TABLE_NAME NOT LIKE '%$%' ESCAPE '\'
            AND    T.TABLE_NAME NOT LIKE 'HALO\_DB\_LOG%' ESCAPE '\'
            GROUP BY I.TABLE_NAME, T.SAMPLE_SIZE, T.NUM_ROWS
            ORDER BY 3 DESC, 2, CASE WHEN T.SAMPLE_SIZE > 0 THEN T.NUM_ROWS/T.SAMPLE_SIZE END DESC NULLS LAST, T.NUM_ROWS DESC
         )
         LOOP
            v_time_now := TO_NUMBER(TO_CHAR(CURRENT_DATE, 'HH24MI'));
            WRITE_LOG (k_MODULE_NAME, k_PACKAGE_NAME, 'GATHER_STATS_TIMEBOXED', HALO_DB_LOGGER.K_LL_DEBUG, 'Continuing timeboxed table analysis at: ' || to_char(v_time_now));
            IF (v_time_now NOT BETWEEN k_QUIET_HOURS_FROM AND 2400) AND (v_time_now NOT BETWEEN 0000 AND k_QUIET_HOURS_TO) THEN
               WRITE_LOG (k_MODULE_NAME, k_PACKAGE_NAME, 'GATHER_STATS_TIMEBOXED', HALO_DB_LOGGER.K_LL_DEBUG, 'Timebox ended, exiting at: ' || to_char(v_time_now));
               EXIT;   
            END IF;

            -- Full analysis, inc. domain indexes
            ANALYZE_TABLE
            (
               p_Tablename => c_tbl.TABLE_NAME,
               p_Estimate_Percent => k_STALE_STATS_ANALYSIS_PERCENT,
               p_Analyze_Locked => TRUE,
               p_Analyze_Domain_Indexes => TRUE
            );
            v_count := v_count + 1;
         END LOOP;
         WRITE_LOG (k_MODULE_NAME, k_PACKAGE_NAME, 'GATHER_STATS_TIMEBOXED', HALO_DB_LOGGER.K_LL_INFO, 'Finished analyzing all ' || to_char(v_count) || ' stale tables, at: ' || to_char(v_time_now));
      END IF;

      -- Finally, Disable Parallel, Enable Trace
      PERFORMANCE_FIXES_AFTER (p_Parallel => FALSE);

   EXCEPTION
      WHEN OTHERS THEN
         WRITE_LOG (k_MODULE_NAME, k_PACKAGE_NAME, 'GATHER_STATS_TIMEBOXED', HALO_DB_LOGGER.K_LL_ERROR, 'Unhandled exception: ' || SQLERRM || CHR(13) || CHR(10) || DBMS_UTILITY.FORMAT_ERROR_BACKTRACE);
         RAISE;
   END GATHER_STATS_TIMEBOXED;

   PROCEDURE CREATE_GATHER_STATS_TIMEBOXED_SCHEDULE IS

      v_start_time   VARCHAR2(100 CHAR);

   BEGIN
      DROP_SCHEDULED_JOB (k_JOB_NAME_GATHER_STATS);

      v_start_time :=  SUBSTR(LPAD(TO_CHAR(k_QUIET_HOURS_FROM), 4, '0'), 1, 2) || ':' || SUBSTR(LPAD(TO_CHAR(k_QUIET_HOURS_FROM), 4, '0'), 3, 2);

      WRITE_LOG ('CREATE_GATHER_STATS_TIMEBOXED_SCHEDULE', HALO_DB_LOGGER.K_LL_DEBUG, 'Creating job: ' || k_JOB_NAME_GATHER_STATS || '...');
      DBMS_SCHEDULER.CREATE_JOB
      (
         job_name             => k_JOB_NAME_GATHER_STATS,
         repeat_interval      => 'FREQ=DAILY;INTERVAL=1',
         job_type             => 'PLSQL_BLOCK',
         job_action           => 'HALO_DB_UTIL.GATHER_STATS_TIMEBOXED;',
         start_date           => TO_TIMESTAMP(TO_CHAR(CURRENT_TIMESTAMP, 'RRRR/MM/DD') || ' ' || v_start_time, 'yyyy/mm/dd hh24:mi'),
         end_date             => NULL,
         auto_drop            => FALSE,
         enabled              => FALSE,
         comments             => 'Job created by CREATE_GATHER_STATS_TIMEBOXED_SCHEDULE procedure on ' || to_char(current_timestamp, 'rrrrmmddhh24miss')  --v1.10
      );

      ENABLE_SCHEDULED_JOB (k_JOB_NAME_GATHER_STATS);

   END CREATE_GATHER_STATS_TIMEBOXED_SCHEDULE;

   PROCEDURE GATHER_STATS_TIMEBOXED_SCHEDULE_START IS

   BEGIN
      START_SCHEDULED_JOB (k_JOB_NAME_GATHER_STATS);
   END GATHER_STATS_TIMEBOXED_SCHEDULE_START;

   PROCEDURE GATHER_STATS_TIMEBOXED_SCHEDULE_STOP IS

   BEGIN
      STOP_SCHEDULED_JOB (k_JOB_NAME_GATHER_STATS);
   END GATHER_STATS_TIMEBOXED_SCHEDULE_STOP;

     
   PROCEDURE CREATE_START_GATHER_STATS_TIMEBOXED_SCHEDULE IS

   BEGIN
      CREATE_GATHER_STATS_TIMEBOXED_SCHEDULE;
      GATHER_STATS_TIMEBOXED_SCHEDULE_START;
   END CREATE_START_GATHER_STATS_TIMEBOXED_SCHEDULE;

   FUNCTION TO_BASE_N_STRING (p_Num IN NUMBER, p_Base IN NUMBER) RETURN VARCHAR2 DETERMINISTIC IS
      v_result   VARCHAR2(64 CHAR);
      v_tmp      NUMBER := p_Num;
   BEGIN
      WHILE v_tmp > 0
      LOOP
         v_result := MOD(v_tmp, p_Base) || v_result;
         v_tmp := TRUNC(v_tmp / p_Base);
      END LOOP;

      RETURN NVL(v_result, '0');
   END TO_BASE_N_STRING;

   FUNCTION TO_BINARY_STRING (p_Num IN NUMBER) RETURN VARCHAR2 DETERMINISTIC IS
   BEGIN
      RETURN TO_BASE_N_STRING (p_Num => p_Num, p_Base => 2);
   END TO_BINARY_STRING;

   FUNCTION HASH_SHA256 (p_In IN VARCHAR2) RETURN RAW DETERMINISTIC IS
   BEGIN
      RETURN SYS.DBMS_CRYPTO.HASH (UTL_RAW.CAST_TO_RAW (p_In), DBMS_CRYPTO.HASH_SH256);
   END HASH_SHA256;
   
   FUNCTION BASE64 (p_In IN RAW) RETURN VARCHAR2 DETERMINISTIC IS
      v_result   VARCHAR2(32767 CHAR);
   BEGIN
      IF p_In IS NOT NULL THEN
         v_result := UTL_RAW.CAST_TO_VARCHAR2 (UTL_ENCODE.BASE64_ENCODE(p_In));
      END IF;

      RETURN v_result;
   EXCEPTION
      WHEN OTHERS THEN
         WRITE_LOG ('BASE64', HALO_DB_LOGGER.K_LL_ERROR, 'Unhandled exception: ' || SQLERRM || CHR(13) || CHR(10) || DBMS_UTILITY.FORMAT_ERROR_BACKTRACE);
   END BASE64;

   FUNCTION BASE64_ENCODE (p_In_Blob IN BLOB) RETURN CLOB DETERMINISTIC IS
      v_result   CLOB;
      v_step   PLS_INTEGER := 12000; -- make sure you set a multiple of 3 not higher than 24573
   BEGIN
      FOR i IN 0 .. TRUNC((DBMS_LOB.GETLENGTH(p_In_Blob) - 1 )/v_step)
      LOOP
         v_result := v_result || UTL_RAW.CAST_TO_VARCHAR2 (UTL_ENCODE.BASE64_ENCODE (DBMS_LOB.SUBSTR (p_In_Blob, v_step, i * v_step + 1)));
      END LOOP;

      RETURN v_result;
   EXCEPTION
      WHEN OTHERS THEN
         WRITE_LOG ('BASE64_ENCODE', HALO_DB_LOGGER.K_LL_ERROR, 'Unhandled exception: ' || SQLERRM || CHR(13) || CHR(10) || DBMS_UTILITY.FORMAT_ERROR_BACKTRACE);
         RETURN NULL;
   END BASE64_ENCODE;

   FUNCTION BASE64_ENCODE (p_In_Clob IN BLOB) RETURN CLOB DETERMINISTIC IS
      v_result   CLOB;
      v_step     PLS_INTEGER := 12000; -- make sure you set a multiple of 3 not higher than 24573
   BEGIN
      FOR i IN 0 .. TRUNC((DBMS_LOB.GETLENGTH(p_In_Clob) - 1 )/v_step)
      LOOP
         v_result := v_result || UTL_RAW.CAST_TO_VARCHAR2 (UTL_ENCODE.BASE64_ENCODE (DBMS_LOB.SUBSTR (p_In_Clob, v_step, i * v_step + 1)));
      END LOOP;

      RETURN v_result;
   EXCEPTION
      WHEN OTHERS THEN
         WRITE_LOG ('BASE64_ENCODE', HALO_DB_LOGGER.K_LL_ERROR, 'Unhandled exception: ' || SQLERRM || CHR(13) || CHR(10) || DBMS_UTILITY.FORMAT_ERROR_BACKTRACE);
         RETURN NULL;
   END BASE64_ENCODE;

   FUNCTION BASE64_ENCODE (p_In_Str IN VARCHAR2) RETURN VARCHAR2 DETERMINISTIC IS
   BEGIN
      RETURN BASE64 (p_In => UTL_RAW.CAST_TO_RAW(p_In_Str));
   EXCEPTION
      WHEN OTHERS THEN
         WRITE_LOG ('BASE64_ENCODE', HALO_DB_LOGGER.K_LL_ERROR, 'Unhandled exception: ' || SQLERRM || CHR(13) || CHR(10) || DBMS_UTILITY.FORMAT_ERROR_BACKTRACE);
         RETURN NULL;
   END BASE64_ENCODE;

   FUNCTION BASE64_DECODE (p_In_Clob CLOB) RETURN BLOB DETERMINISTIC IS
      l_blob    BLOB;
      l_raw     RAW(32767);
      l_amt     NUMBER := 7700;
      l_offset  NUMBER := 1;
      l_temp    VARCHAR2(32767);
   BEGIN
      BEGIN
         DBMS_LOB.createtemporary (l_blob, FALSE, DBMS_LOB.CALL);
         LOOP
            DBMS_LOB.read (p_In_Clob, l_amt, l_offset, l_temp);
            l_offset := l_offset + l_amt;
            l_raw    := UTL_ENCODE.base64_decode (UTL_RAW.cast_to_raw (l_temp));
            DBMS_LOB.append (l_blob, TO_BLOB(l_raw));
         END LOOP;
      EXCEPTION
         WHEN NO_DATA_FOUND THEN
            NULL;
         WHEN OTHERS THEN
            RAISE;
      END;
      RETURN l_blob;
   EXCEPTION
      WHEN OTHERS THEN
         WRITE_LOG ('BASE64_DECODE', HALO_DB_LOGGER.K_LL_ERROR, 'Unhandled exception: ' || SQLERRM || CHR(13) || CHR(10) || DBMS_UTILITY.FORMAT_ERROR_BACKTRACE);
         RETURN NULL;
   END BASE64_DECODE;

   FUNCTION SGML_DECODE (p_Input IN VARCHAR2) RETURN VARCHAR2 DETERMINISTIC IS
      v_Result   VARCHAR2(32767 CHAR);
   BEGIN
      v_Result := DBMS_XMLGEN.convert(p_Input, DBMS_XMLGEN.ENTITY_DECODE);
      RETURN v_Result;
   END SGML_DECODE;

   FUNCTION SGML_DECODE (p_Input_CLOB IN CLOB) RETURN CLOB DETERMINISTIC IS
      v_Result   CLOB;
   BEGIN
      v_Result := DBMS_XMLGEN.convert(p_Input_CLOB, DBMS_XMLGEN.ENTITY_DECODE);
      RETURN v_Result;
   END SGML_DECODE;

   FUNCTION SGML_ENCODE (p_Input IN VARCHAR2) RETURN VARCHAR2 DETERMINISTIC IS
      v_Result   VARCHAR2(32767 CHAR);
   BEGIN
      v_Result := DBMS_XMLGEN.convert(p_Input, DBMS_XMLGEN.ENTITY_ENCODE);
      RETURN v_Result;
   END SGML_ENCODE;

   FUNCTION SGML_ENCODE (p_Input_CLOB IN CLOB) RETURN CLOB DETERMINISTIC IS
      v_Result   CLOB;
   BEGIN
      v_Result := DBMS_XMLGEN.convert(p_Input_CLOB, DBMS_XMLGEN.ENTITY_ENCODE);
      RETURN v_Result;
   END SGML_ENCODE;

   FUNCTION URL_UNESCAPE (p_Input IN VARCHAR2) RETURN VARCHAR2 DETERMINISTIC IS
      v_Result   VARCHAR2(32767 CHAR);
   BEGIN
      v_Result := utl_url.unescape(p_Input);
      RETURN v_Result;
   END URL_UNESCAPE;

   FUNCTION URL_ESCAPE (p_Input IN VARCHAR2) RETURN VARCHAR2 DETERMINISTIC IS
      v_Result   VARCHAR2(32767 CHAR);
   BEGIN
      v_Result := utl_url.escape(p_Input);
      RETURN v_Result;
   END URL_ESCAPE;

   FUNCTION SHORT_HASH (p_In IN VARCHAR2) RETURN VARCHAR2 DETERMINISTIC IS
   BEGIN
      IF LENGTH(p_In) < 90 THEN
         -- Return string directly
         RETURN p_In;
      ELSE
         -- Return Base64(SHA256(p_In))
         RETURN BASE64(HASH_SHA256(p_In));
      END IF;
   END SHORT_HASH;

   FUNCTION LONG_HASH (p_Input CLOB) RETURN VARCHAR2 DETERMINISTIC IS
       v_part            VARCHAR2(4000 CHAR);
       v_offset          PLS_INTEGER := 1;
       v_combined_hash   VARCHAR2(4000 CHAR) := '';
   BEGIN
       LOOP
           v_part := DBMS_LOB.SUBSTR(p_Input, 4000, v_offset);
           EXIT WHEN v_part IS NULL;
           v_combined_hash := v_combined_hash || BASE64(HASH_SHA256(v_part));
           v_offset := v_offset + 4000;
       END LOOP;
       
       --RETURN STANDARD_HASH(v_combined_hash, 'SHA256');
      RETURN v_combined_hash;
   END LONG_HASH;

   FUNCTION BUILD_HTML_TABLE_old (p_SQL IN VARCHAR2) RETURN VARCHAR2 IS

      v_SQL        VARCHAR2(32767 CHAR);
      v_SELECT     VARCHAR2(32767 CHAR);
      v_SELECT_TH  VARCHAR2(32767 CHAR);
      v_SELECT_TR  VARCHAR2(32767 CHAR);
      v_html       CLOB;

   BEGIN
      -- Prep incoming SQL
      v_SQL := TRIM(p_SQL);
      v_SQL := REPLACE(v_SQL, CHR(10), ' ');
      v_SQL := REPLACE(v_SQL, CHR(13), ' ');
      v_SQL := REPLACE(v_SQL, '"', '');
      v_SQL := TRIM(REGEXP_REPLACE(v_SQL, '\s+', ' '));

      -- Get the select fields
      v_SELECT := REGEXP_SUBSTR(v_SQL, 'SELECT\s+(.*)\s+FROM', 1, 1, 'i', 1);
      v_SELECT_TH := '''$PREROW$' || REGEXP_REPLACE(v_SELECT, '([A-Za-z]*\.)?([A-Za-z\_\(\)]+),?\s*', '$PREFIELD$\2$POSTFIELD$') || '$POSTROW$''';   -- Works
      v_SELECT_TR := '''$PREROW$'' || ' || REGEXP_REPLACE(v_SELECT, '([A-Za-z]*\.)?([A-Za-z\_\(\)]+),?\s*', '''$PREFIELD$'' || to_char(\2) || ''$POSTFIELD$'' || ') || '''$POSTROW$''';

      -- Substitute
      v_SELECT_TH := REPLACE(v_SELECT_TH, '$PREFIELD$', '<td>');
      v_SELECT_TH := REPLACE(v_SELECT_TH, '$POSTFIELD$', '</td>');
      v_SELECT_TH := REPLACE(v_SELECT_TH, '$PREROW$', '<th>');
      v_SELECT_TH := REPLACE(v_SELECT_TH, '$POSTROW$', '</th>');

      -- Substitute
      v_SELECT_TR := REPLACE(v_SELECT_TR, '$PREFIELD$', '<td>');
      v_SELECT_TR := REPLACE(v_SELECT_TR, '$POSTFIELD$', '</td>');
      v_SELECT_TR := REPLACE(v_SELECT_TR, '$PREROW$', '<tr>');
      v_SELECT_TR := REPLACE(v_SELECT_TR, '$POSTROW$', '</tr>');

      -- Replace the SELECT clause in the SQL
      v_SQL := REGEXP_REPLACE(v_SQL, 'SELECT\s+(.*)\s+FROM', 'SELECT ' || v_SELECT_TR || ' HTML_ROW FROM', 1, 1, 'i');

--      v_html := v_html || '<table>' || chr(10) || chr(13);
--      v_html := v_html || v_SELECT_TH || chr(13) || chr(10);
--      FOR c_log IN
--      (
--         SELECT /*+ NO_CPU_COSTING NOPARALLEL NO_STATEMENT_QUEUING */
--                LOG_TIMESTAMP, PROCEDURE_NAME, LOG_LEVEL, LOG_TEXT
--         FROM   HALO_DB_LOG_TBL
--         WHERE  LOG_TIMESTAMP BETWEEN p_start_date AND p_end_date
--         AND    USER_NAME = k_USER_NAME
--         AND    MODULE_NAME = k_MODULE_NAME
--         AND    PACKAGE_NAME = k_PACKAGE_NAME
--         AND    LOG_LEVEL >= decode(p_Succeeded, 1, HALO_DB_LOGGER.K_LL_INFO, HALO_DB_LOGGER.K_LL_DEBUG)   -- Info level only if succeeded!
--         AND    (((LOG_LEVEL <= HALO_DB_LOGGER.K_LL_WARN) AND (LOG_TEXT NOT LIKE '%ORA-00955%')) OR (LOG_LEVEL = HALO_DB_LOGGER.K_LL_ERROR) OR (p_Succeeded=0))
--         AND    (((LOG_LEVEL <= HALO_DB_LOGGER.K_LL_WARN) AND (LOG_TEXT NOT LIKE '%ORA-06512%')) OR (LOG_LEVEL = HALO_DB_LOGGER.K_LL_ERROR) OR (p_Succeeded=0))
--         AND    (((LOG_LEVEL <= HALO_DB_LOGGER.K_LL_WARN) AND (LOG_TEXT NOT LIKE '%$%')) OR (LOG_LEVEL = HALO_DB_LOGGER.K_LL_ERROR) OR (p_Succeeded=0))
--         ORDER BY PK DESC
--      )
--      LOOP
--         v_html := v_html
--           || v_SELECT_TR || chr(10) || chr(13);
--      END LOOP;
--      v_html := v_html || '</table>' || chr(10) || chr(13);

      RETURN v_SQL;

   END BUILD_HTML_TABLE_old;

   FUNCTION GET_ORACLE_COL_TYPE (p_Num IN NUMBER) RETURN VARCHAR2 DETERMINISTIC IS

   BEGIN
      --  SUCCESS                  PLS_INTEGER :=   0;
      --  TYPECODE_VARCHAR         PLS_INTEGER :=   1;
      --  TYPECODE_NUMBER          PLS_INTEGER :=   2;
      --  TYPECODE_VARCHAR2        PLS_INTEGER :=   9;
      --  TYPECODE_DATE            PLS_INTEGER :=  12;
      --  TYPECODE_OPAQUE          PLS_INTEGER :=  58;   /* OPAQUE TYPE */
      --  TYPECODE_RAW             PLS_INTEGER :=  95;
      --  TYPECODE_CHAR            PLS_INTEGER :=  96;
      --  TYPECODE_BFLOAT          PLS_INTEGER := 100;
      --  NO_DATA                  PLS_INTEGER := 100;
      --  TYPECODE_BDOUBLE         PLS_INTEGER := 101;
      --  TYPECODE_UROWID          PLS_INTEGER := 104;
      --  TYPECODE_MLSLABEL        PLS_INTEGER := 105;
      --  TYPECODE_OBJECT          PLS_INTEGER := 108;
      --  TYPECODE_REF             PLS_INTEGER := 110;
      --  TYPECODE_CLOB            PLS_INTEGER := 112;
      --  TYPECODE_BLOB            PLS_INTEGER := 113;
      --  TYPECODE_BFILE           PLS_INTEGER := 114;
      --  TYPECODE_CFILE           PLS_INTEGER := 115;
      --  TYPECODE_NAMEDCOLLECTION PLS_INTEGER := 122;
      --  TYPECODE_TIMESTAMP       PLS_INTEGER := 187;
      --  TYPECODE_TIMESTAMP_TZ    PLS_INTEGER := 188;
      --  TYPECODE_INTERVAL_YM     PLS_INTEGER := 189;
      --  TYPECODE_INTERVAL_DS     PLS_INTEGER := 190;
      --  TYPECODE_TIMESTAMP_LTZ   PLS_INTEGER := 232;
      --  TYPECODE_VARRAY          PLS_INTEGER := 247;   /* COLLECTION TYPE */
      --  TYPECODE_TABLE           PLS_INTEGER := 248;   /* COLLECTION TYPE */
      --  TYPECODE_NCHAR           PLS_INTEGER := 286;
      --  TYPECODE_NVARCHAR2       PLS_INTEGER := 287;
      --  TYPECODE_NCLOB           PLS_INTEGER := 288;

      RETURN
      CASE p_Num
         WHEN dbms_types.TYPECODE_VARCHAR then 'VARCHAR'                   --   1  
         WHEN dbms_types.TYPECODE_NUMBER then 'NUMBER'                     --   2  
         WHEN dbms_types.TYPECODE_VARCHAR2 then 'VARCHAR2'                 --   9         
         WHEN dbms_types.TYPECODE_DATE then 'DATE'                         --  12             
         WHEN dbms_types.TYPECODE_OPAQUE then 'OPAQUE'                     --  58                     
         WHEN dbms_types.TYPECODE_RAW then 'RAW'                           --  95     
         WHEN dbms_types.TYPECODE_CHAR then 'CHAR'                         --  96     
         WHEN dbms_types.TYPECODE_BFLOAT then 'BFLOAT'                     -- 100      
         WHEN dbms_types.TYPECODE_BDOUBLE then 'BDOUBLE'                   -- 101  
         WHEN dbms_types.TYPECODE_UROWID then 'UROWID'                     -- 104
         WHEN dbms_types.TYPECODE_MLSLABEL then 'MLSLABEL'                 -- 105  
         WHEN dbms_types.TYPECODE_OBJECT then 'OBJECT'                     -- 108     
         WHEN dbms_types.TYPECODE_REF then 'REF'                           -- 110         
         WHEN dbms_types.TYPECODE_CLOB then 'CLOB'                         -- 112          
         WHEN dbms_types.TYPECODE_BLOB then 'BLOB'                         -- 113     
         WHEN dbms_types.TYPECODE_BFILE then 'BFILE'                       -- 114   
         WHEN dbms_types.TYPECODE_CFILE then 'CFILE'                       -- 115   
         WHEN dbms_types.TYPECODE_NAMEDCOLLECTION then 'NAMEDCOLLECTION'   -- 122
         WHEN 180 THEN 'TIMESTAMP'  -- TIMESTAMP(6)                        -- 180
         WHEN dbms_types.TYPECODE_TIMESTAMP then 'TIMESTAMP'               -- 187  
         WHEN dbms_types.TYPECODE_TIMESTAMP_TZ then 'TIMESTAMP_TZ'         -- 188
         WHEN dbms_types.TYPECODE_INTERVAL_YM then 'INTERVAL_YM'           -- 189 
         WHEN dbms_types.TYPECODE_INTERVAL_DS then 'INTERVAL_DS'           -- 190
         WHEN dbms_types.TYPECODE_TIMESTAMP_LTZ then 'TIMESTAMP_LTZ'       -- 232
         WHEN dbms_types.TYPECODE_VARRAY then 'VARRAY'                     -- 247               
         WHEN dbms_types.TYPECODE_TABLE then 'TABLE'                       -- 248               
         WHEN dbms_types.TYPECODE_NCHAR then 'NCHAR'                       -- 286      
         WHEN dbms_types.TYPECODE_NVARCHAR2 then 'NVARCHAR2'               -- 287
         WHEN dbms_types.TYPECODE_NCLOB then 'NCLOB'                       -- 288         
      END;

   END GET_ORACLE_COL_TYPE;

   FUNCTION GET_RENDER_TYPE (p_Type IN VARCHAR2) RETURN VARCHAR2 DETERMINISTIC IS
      v_type NUMBER := UPPER(TRIM(p_Type));
   BEGIN
      RETURN
      CASE v_type
         -- Numeric types
         WHEN 'NUMBER' THEN 'NUMBER'
         WHEN 'BFLOAT' THEN 'NUMBER'
         WHEN 'BDOUBLE' THEN 'NUMBER'
         -- Date types
         WHEN 'DATE'   THEN 'DATE'
         WHEN 'TIMESTAMP' THEN 'DATE' 
         WHEN 'TIMESTAMP_TZ' THEN 'DATE' 
         WHEN 'TIMESTAMP_LTZ' THEN 'DATE'
         -- Text types
         WHEN 'VARCHAR' THEN 'VARCHAR2'
         WHEN 'VARCHAR2' THEN 'VARCHAR2'
         WHEN 'NVARCHAR2' THEN 'VARCHAR2'
         WHEN 'CHAR' THEN 'VARCHAR2'
         WHEN 'NCHAR' THEN 'VARCHAR2'
         WHEN 'CLOB' THEN 'VARCHAR2'
         WHEN 'NCLOB' THEN 'VARCHAR2'
         ELSE v_type
      END;
   END GET_RENDER_TYPE;

   FUNCTION BUILD_HTML_TABLE (p_SQL IN VARCHAR2, p_Limit_Rows IN NUMBER) RETURN CLOB IS

      TYPE curtype IS REF CURSOR;
      src_cur      curtype;
      curid        NUMBER;
      namevar      VARCHAR2(32767 CHAR);
      clobvar      CLOB;
      numvar       NUMBER;
      datevar      DATE;
      tsvar        TIMESTAMP;
      desctab      DBMS_SQL.DESC_TAB;
      colcnt       NUMBER;

      v_colval     VARCHAR2(32767 CHAR);
      v_html       CLOB := '';
      v_SQL        VARCHAR2(32767 CHAR);
      v_rows       NUMBER := 0;

      v_bgcolor1   CONSTANT VARCHAR2(30 CHAR) := '#FFFFFF';
      v_bgcolor2   CONSTANT VARCHAR2(30 CHAR) := '#DDDDFF';

   BEGIN
      v_SQL := TRIM(RTRIM(TRIM(p_SQL), ';'));
      WRITE_LOG (k_MODULE_NAME, k_PACKAGE_NAME, 'BUILD_HTML_TABLE', HALO_DB_LOGGER.K_LL_DEBUG, 'Build HTML Table for SQL: ' || v_SQL);

      OPEN src_cur FOR v_SQL;

      v_html := '<table border="1" cellspacing="0" cellpadding="5">' || chr(13) || chr(10);   --  align="left" valign="top"

      -- Switch from native dynamic SQL to DBMS_SQL package.
      curid := DBMS_SQL.TO_CURSOR_NUMBER(src_cur);
      DBMS_SQL.DESCRIBE_COLUMNS(curid, colcnt, desctab);

      -- Define columns.
      v_html := v_html || '<tr bgcolor="#AAAAFF#">';
      FOR i IN 1 .. colcnt
      LOOP
         CASE GET_ORACLE_COL_TYPE(desctab(i).col_type)
            WHEN 'VARCHAR' THEN DBMS_SQL.DEFINE_COLUMN(curid, i, namevar, 32767);    --   1
            WHEN 'NUMBER' THEN DBMS_SQL.DEFINE_COLUMN(curid, i, numvar);            --   2
            WHEN 'VARCHAR2' THEN DBMS_SQL.DEFINE_COLUMN(curid, i, namevar, 32767);   --   9
            WHEN 'DATE' THEN DBMS_SQL.DEFINE_COLUMN(curid, i, datevar);             --  12
            -- dbms_types.TYPECODE_OPAQUE then 'OPAQUE'                             --  58
            -- dbms_types.TYPECODE_RAW then 'RAW'                                   --  95     
            WHEN 'CHAR' THEN DBMS_SQL.DEFINE_COLUMN(curid, i, namevar, 32767);       --  96
            WHEN 'BFLOAT' THEN DBMS_SQL.DEFINE_COLUMN(curid, i, numvar);            -- 100
            WHEN 'BDOUBLE' THEN DBMS_SQL.DEFINE_COLUMN(curid, i, numvar);           -- 101
            -- dbms_types.TYPECODE_UROWID then 'UROWID'                             -- 104
            -- dbms_types.TYPECODE_MLSLABEL then 'MLSLABEL'                         -- 105  
            -- dbms_types.TYPECODE_OBJECT then 'OBJECT'                             -- 108     
            -- dbms_types.TYPECODE_REF then 'REF'                                   -- 110         
            WHEN 'CLOB' THEN DBMS_SQL.DEFINE_COLUMN(curid, i, clobvar);             -- 112
            -- dbms_types.TYPECODE_BLOB then 'BLOB'                                 -- 113     
            -- dbms_types.TYPECODE_BFILE then 'BFILE'                               -- 114   
            -- dbms_types.TYPECODE_CFILE then 'CFILE'                               -- 115   
            -- dbms_types.TYPECODE_NAMEDCOLLECTION then 'NAMEDCOLLECTION'           -- 122
            WHEN 'TIMESTAMP' THEN DBMS_SQL.DEFINE_COLUMN(curid, i, tsvar);          -- 180 / 187
            WHEN 'TIMESTAMP_TZ' THEN DBMS_SQL.DEFINE_COLUMN(curid, i, tsvar);       -- 188
            WHEN 'INTERVAL_YM' THEN DBMS_SQL.DEFINE_COLUMN(curid, i, tsvar);        -- 189
            WHEN 'INTERVAL_DS' THEN DBMS_SQL.DEFINE_COLUMN(curid, i, tsvar);        -- 190
            -- dbms_types.TYPECODE_VARRAY then 'VARRAY'                             -- 247               
            -- dbms_types.TYPECODE_TABLE then 'TABLE'                               -- 248               
            WHEN 'NCHAR' THEN DBMS_SQL.DEFINE_COLUMN(curid, i, namevar, 32767);      --  96
            WHEN 'NVARCHAR2' THEN DBMS_SQL.DEFINE_COLUMN(curid, i, namevar, 32767);  --  96
            WHEN 'NCLOB' THEN DBMS_SQL.DEFINE_COLUMN(curid, i, namevar, 32767);      --  96
            WHEN 'TIMESTAMP_LTZ' THEN DBMS_SQL.DEFINE_COLUMN(curid, i, tsvar);      -- 232
         ELSE
            DBMS_SQL.DEFINE_COLUMN(curid, i, namevar, 32767);
         END CASE;
         v_html := v_html || '<th>' || desctab(i).col_name || '</th>';
      END LOOP;
      v_html := v_html || '</tr>' || chr(13) || chr(10);

      -- Fetch rows with DBMS_SQL package.
      WHILE DBMS_SQL.FETCH_ROWS(curid) > 0
      LOOP
         v_rows := v_rows + 1;
         v_html := v_html || '<tr bgcolor="' || CASE v_rows MOD 2 WHEN 0 THEN v_bgcolor1 ELSE v_bgcolor2 END || '">';
         FOR i IN 1 .. colcnt
         LOOP
            namevar := NULL;
            datevar := NULL;
            numvar := NULL;
            tsvar := NULL;
            clobvar := NULL;
            v_colval := '';
            CASE GET_ORACLE_COL_TYPE(desctab(i).col_type)
               WHEN 'VARCHAR' THEN DBMS_SQL.COLUMN_VALUE(curid, i, namevar);       v_colval := namevar;                                     --   1
               WHEN 'NUMBER' THEN DBMS_SQL.COLUMN_VALUE(curid, i, numvar);         v_colval := FORMAT_NUMBER(numvar);                       --   2
               WHEN 'VARCHAR2' THEN DBMS_SQL.COLUMN_VALUE(curid, i, namevar);      v_colval := namevar;                                     --   9
               WHEN 'DATE' THEN DBMS_SQL.COLUMN_VALUE(curid, i, datevar);          v_colval := to_char(datevar, 'rrrr-mm-dd hh24:mi:ss');   --  12
               -- dbms_types.TYPECODE_OPAQUE then 'OPAQUE'                                                                                  --  58                     
               -- dbms_types.TYPECODE_RAW then 'RAW'                                                                                        --  95     
               WHEN 'CHAR' THEN DBMS_SQL.COLUMN_VALUE(curid, i, namevar);          v_colval := namevar;                                     --  96
               WHEN 'BFLOAT' THEN DBMS_SQL.COLUMN_VALUE(curid, i, numvar);         v_colval := FORMAT_NUMBER(numvar);                       -- 100
               WHEN 'BDOUBLE' THEN DBMS_SQL.COLUMN_VALUE(curid, i, numvar);        v_colval := FORMAT_NUMBER(numvar);                       -- 101
               -- dbms_types.TYPECODE_UROWID then 'UROWID'                                                                                  -- 104
               -- dbms_types.TYPECODE_MLSLABEL then 'MLSLABEL'                                                                              -- 105  
               -- dbms_types.TYPECODE_OBJECT then 'OBJECT'                                                                                  -- 108     
               -- dbms_types.TYPECODE_REF then 'REF'                                                                                        -- 110         
               WHEN 'CLOB' THEN DBMS_SQL.COLUMN_VALUE(curid, i, clobvar);          v_colval := namevar;                                     -- 112
               -- dbms_types.TYPECODE_BLOB then 'BLOB'                                                                                      -- 113     
               -- dbms_types.TYPECODE_BFILE then 'BFILE'                                                                                    -- 114   
               -- dbms_types.TYPECODE_CFILE then 'CFILE'                                                                                    -- 115   
               -- dbms_types.TYPECODE_NAMEDCOLLECTION then 'NAMEDCOLLECTION'                                                                -- 122
               WHEN 'TIMESTAMP' THEN DBMS_SQL.COLUMN_VALUE(curid, i, tsvar);       v_colval := to_char(tsvar, 'rrrr-mm-dd hh24:mi:ss');     -- 180 / 187
               WHEN 'TIMESTAMP_TZ' THEN DBMS_SQL.COLUMN_VALUE(curid, i, tsvar);    v_colval := to_char(tsvar, 'rrrr-mm-dd hh24:mi:ss');     -- 188
               WHEN 'INTERVAL_YM' THEN DBMS_SQL.COLUMN_VALUE(curid, i, tsvar);     v_colval := to_char(tsvar, 'rrrr-mm-dd hh24:mi:ss');     -- 189
               WHEN 'INTERVAL_DS' THEN DBMS_SQL.COLUMN_VALUE(curid, i, tsvar);     v_colval := to_char(tsvar, 'rrrr-mm-dd hh24:mi:ss');     -- 190
               WHEN 'TIMESTAMP_LTZ' THEN DBMS_SQL.COLUMN_VALUE(curid, i, tsvar);   v_colval := to_char(tsvar, 'rrrr-mm-dd hh24:mi:ss');     -- 232
               -- dbms_types.TYPECODE_VARRAY then 'VARRAY'                                                                                  -- 247               
               -- dbms_types.TYPECODE_TABLE then 'TABLE'                                                                                    -- 248               
               WHEN 'NCHAR' THEN DBMS_SQL.COLUMN_VALUE(curid, i, namevar);         v_colval := namevar;                                     -- 286
               WHEN 'NVARCHAR2' THEN DBMS_SQL.COLUMN_VALUE(curid, i, namevar);     v_colval := namevar;                                     -- 287
               WHEN 'NCLOB' THEN DBMS_SQL.COLUMN_VALUE(curid, i, clobvar);         v_colval := namevar;                                     -- 288
               ELSE
                  DBMS_SQL.COLUMN_VALUE(curid, i, v_colval);
                  v_colval := v_colval || ' (Other OraType ' || to_char(desctab(i).col_type) || ')';
            END CASE;
            v_html := v_html || '<td>' || v_colval || '</td>';
         END LOOP;
         v_html := v_html || '</tr>' || chr(13) || chr(10);
         -- Row limiter (for too many results)
         IF (NVL(p_Limit_Rows, 0) > 0) AND (v_rows >= p_Limit_Rows) THEN
            v_html := v_html || '<tr><td colspan="*">More rows exist.  Results limited to ' || FORMAT_NUMBER(p_Limit_Rows) || ' rows.</td></tr>' || chr(13) || chr(10);
            EXIT;
         END IF;
      END LOOP;

      v_html := v_html || '</table>' || chr(13) || chr(10);

      DBMS_SQL.CLOSE_CURSOR(curid);
      --dbms_output.put_line (SUBSTR(v_html, 1, 32767));

      RETURN v_html;

   EXCEPTION
      WHEN OTHERS THEN
         WRITE_LOG (k_MODULE_NAME, k_PACKAGE_NAME, 'BUILD_HTML_TABLE', HALO_DB_LOGGER.K_LL_ERROR, 'Unhandled exception: ' || SQLERRM || CHR(13) || CHR(10) || DBMS_UTILITY.FORMAT_ERROR_BACKTRACE);
         --RETURN v_html || '</table>' || chr(13) || chr(10) || '<table border="1" cellspacing="0" cellpadding="5">' || chr(13) || chr(10) || '<tr bgcolor="#FFDDDD"><td>Error executing query</td><td>' || 'Unhandled exception: ' || SQLERRM || CHR(13) || CHR(10) || DBMS_UTILITY.FORMAT_ERROR_BACKTRACE || chr(13) || chr(10) || '</td></tr>' || chr(13) || chr(10) || '</table>';
         RETURN '<table border="1" cellspacing="0" cellpadding="5">' || chr(13) || chr(10) || '<tr bgcolor="#FFDDDD"><td>Error executing query</td><td>' || 'Unhandled exception: ' || SQLERRM || CHR(13) || CHR(10) || DBMS_UTILITY.FORMAT_ERROR_BACKTRACE || chr(13) || chr(10) || '</td></tr>' || chr(13) || chr(10) || '</table>';
   END BUILD_HTML_TABLE;

   FUNCTION BUILD_HTML_TABLE (p_SQL IN VARCHAR2) RETURN CLOB IS
   BEGIN
      RETURN BUILD_HTML_TABLE (p_SQL => p_SQL, p_Limit_Rows => NULL);
   END BUILD_HTML_TABLE;

   FUNCTION PRETTIFY_JSON (p_Msg IN CLOB) RETURN CLOB IS
      v_msg_pretty   CLOB;
   BEGIN

      -- Prettify inbound message (helps when debugging msgs)
      BEGIN
         v_msg_pretty := JSON_QUERY(p_Msg, '$' RETURNING CLOB PRETTY);
      EXCEPTION
         WHEN OTHERS THEN
            LOG_ERROR ('PRETTIFY_JSON', 'Error formatting inbound message: ' || SQLERRM);      
      END;

      -- If NOT NULL, it worked
      IF v_msg_pretty IS NOT NULL THEN
         RETURN v_msg_pretty;
      END IF;

      -- In case of error, just return original
      RETURN p_Msg;

   END PRETTIFY_JSON;

   FUNCTION PRETTIFY_JSON2 (p_CLOB IN CLOB) RETURN CLOB IS
      l_blob BLOB;
      l_clob CLOB;
      FUNCTION CLOB_TO_BLOB(p_CLOB CLOB) RETURN BLOB IS
         l_blob BLOB;
         o1 INTEGER := 1;
         o2 INTEGER := 1;
         c INTEGER := 0;
         w INTEGER := 0;
      BEGIN
         SYS.DBMS_LOB.CREATETEMPORARY(l_blob, TRUE);
         SYS.DBMS_LOB.CONVERTTOBLOB(l_blob, p_CLOB, LENGTH(p_CLOB), o1, o2, 0, c, w);
         RETURN l_blob;
      END CLOB_TO_BLOB;
   BEGIN
      l_blob := CLOB_TO_BLOB(p_CLOB);
      SELECT JSON_SERIALIZE(l_blob RETURNING CLOB PRETTY)
      INTO   l_clob
      FROM   DUAL;

      RETURN l_clob;
   END PRETTIFY_JSON2;

/*  -- HLP-8176
   PROCEDURE GRANT_ALL (p_Target_Schema IN VARCHAR2) IS
   BEGIN
      LOG_DEBUG('GRANT_ALL', 'BEGIN');

      -- Grant SELECT on all my objects to target schema
      LOG_DEBUG('GRANT_ALL', 'Granting SELECT on ' || k_USER_NAME || ' objects to ' || p_Target_Schema || '...');
      FOR c_obj IN
      (
         SELECT O.OBJECT_NAME, 'GRANT SELECT ON "' || k_USER_NAME || '"."' || O.OBJECT_NAME || '" TO "' || p_Target_Schema || '"' SQUIRREL
         FROM   USER_OBJECTS O
         WHERE  O.OBJECT_TYPE IN ('TABLE', 'VIEW', 'SEQUENCE', 'MATERIALIZED VIEW')
         ORDER BY TO_CHAR(DECODE(O.OBJECT_TYPE, 'TABLE', 1, 'VIEW', 2, 'SEQUENCE', 3, 'MATERIALIZED VIEW', 4, 5)), O.OBJECT_NAME
      )
      LOOP
         HALO_DB_UTIL.EXEC_NO_ERR (k_MODULE_NAME, k_PACKAGE_NAME, 'GRANT_ALL', c_obj.SQUIRREL);
      END LOOP;
      LOG_INFO('GRANT_ALL', 'Granting SELECT on ' || k_USER_NAME || ' objects to ' || p_Target_Schema || '...   ...done!');

      -- Grant EXECUTE on all my objects to target schema
      LOG_DEBUG('GRANT_ALL', 'Granting EXECUTE on ' || k_USER_NAME || ' objects to ' || p_Target_Schema || '...');
      FOR c_obj IN
      (
         SELECT O.OBJECT_NAME, 'GRANT EXECUTE ON "' || k_USER_NAME || '"."' || O.OBJECT_NAME || '" TO "' || p_Target_Schema || '"' SQUIRREL
         FROM   USER_OBJECTS O
         WHERE  O.OBJECT_TYPE IN ('TYPE', 'FUNCTION', 'PROCEDURE', 'PACKAGE', 'LIBRARY', 'OPERATOR', 'INDEXTYPE')
         ORDER BY TO_CHAR(DECODE(O.OBJECT_TYPE, 'TYPE', 1, 'FUNCTION', 2, 'PROCEDURE', 3, 'PACKAGE', 4, 'LIBRARY', 5, 'OPERATOR', 6, 'INDEXTYPE', 7, 8)), O.OBJECT_NAME
      )
      LOOP
         HALO_DB_UTIL.EXEC_NO_ERR (k_MODULE_NAME, k_PACKAGE_NAME, 'GRANT_ALL', c_obj.SQUIRREL);
      END LOOP;
      LOG_INFO('GRANT_ALL', 'Granting EXECUTE on ' || k_USER_NAME || ' objects to ' || p_Target_Schema || '...   ...done!');

      LOG_DEBUG('GRANT_ALL', 'END');

   EXCEPTION
      WHEN OTHERS THEN
         -- Log Error
         LOG_ERROR ('GRANT_ALL', 'Unhandled exception: ' || SQLERRM || CHR (13) || CHR (10) || DBMS_UTILITY.FORMAT_ERROR_BACKTRACE());
         RAISE;  
   END GRANT_ALL;
*/

   PROCEDURE INITCURSOR_LONGSQL (PSQL IN CLOB CHARACTER SET ANY_CS, PCURSORID OUT INTEGER) IS
      MAX_CHUNK_SIZE CONSTANT INTEGER := 32767 - 2;  -- Max PL/SQL less 2 bytes as some Oracle versions have 32767 byte bug
      VLEN PLS_INTEGER;
      VVARCHAR2A DBMS_SQL.VARCHAR2A;
      VCNT PLS_INTEGER;
   BEGIN
      VLEN := DBMS_LOB.GETLENGTH(PSQL);       -- Parse the query that will be used to fetch all the data to be written out...
      PCURSORID := DBMS_SQL.OPEN_CURSOR;
      IF VLEN <= MAX_CHUNK_SIZE THEN
         DBMS_SQL.PARSE(PCURSORID, PSQL, DBMS_SQL.NATIVE);
      ELSE
         VCNT := CEIL(VLEN / MAX_CHUNK_SIZE);  -- For large SQL, we need to chunk it
         FOR I IN 1..VCNT
         LOOP
            VVARCHAR2A(I) := DBMS_LOB.SUBSTR(PSQL, MAX_CHUNK_SIZE, (I-1) * MAX_CHUNK_SIZE + 1);
         END LOOP;
         DBMS_SQL.PARSE(PCURSORID, VVARCHAR2A, 1, VCNT, FALSE, DBMS_SQL.NATIVE);
      END IF;
   END INITCURSOR_LONGSQL;

   PROCEDURE JOB_SCHEDULE IS
   BEGIN
      HALO_DB_UTIL.JOB_SCHEDULE (k_JOB_NAME, k_JOB_STR, 'PLSQL_BLOCK');
   END JOB_SCHEDULE;

   PROCEDURE START_SCHEDULED_JOB IS
   BEGIN
      HALO_DB_UTIL.START_SCHEDULED_JOB (k_JOB_NAME);
   END START_SCHEDULED_JOB;

   PROCEDURE STOP_SCHEDULED_JOB IS
   BEGIN
      HALO_DB_UTIL.STOP_SCHEDULED_JOB (k_JOB_NAME);
   END STOP_SCHEDULED_JOB;
      
   PROCEDURE DO_SPECIAL_BACKGROUND IS
   BEGIN
      LOG_DEBUG ('DO_SPECIAL_BACKGROUND', 'BEGIN');

      JOB_SCHEDULE;
      START_SCHEDULED_JOB;

      LOG_DEBUG ('DO_SPECIAL_BACKGROUND', 'END');
   END DO_SPECIAL_BACKGROUND;

   PROCEDURE DO_SPECIAL IS
   BEGIN
      LOG_DEBUG ('DO_SPECIAL', 'BEGIN');

      MOVE_OBJECTS_TABLESPACE (p_Pattern => '%', p_Old_Tablespace => 'TS_USERS_OLD', p_New_Tablespace => 'USERS');

      LOG_DEBUG ('DO_SPECIAL', 'END');
   END DO_SPECIAL;

   PROCEDURE RECOMPILE_ME IS
   BEGIN
      LOG_DEBUG (p_Procname => 'RECOMPILE_ME', p_LogText => 'Dummy log entry.  Ignore.');
   END RECOMPILE_ME;

END HALO_DB_UTIL;
/

