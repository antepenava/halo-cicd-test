-- liquibase formatted sql
-- changeset HALODB:1764246619752 stripComments:false  logicalFilePath:HALO-Codebase\halodb\package_bodies\halo_db_logrotate.sql
-- sqlcl_snapshot src/database/halodb/package_bodies/halo_db_logrotate.sql:null:78c507b5be7559468b7d0295ba24be000e855826:create

create or replace package body halodb.halo_db_logrotate as
/******************************************************************************
   NAME:       HALO_DB_LOGROTATE OLTP branch
   PURPOSE:    I rotate the log tables.

   REVISIONS:
   Ver        Date        Author           Description
   ---------  ----------  ---------------  ------------------------------------
   2.02       2024/11/22  lomaxd           15. Tweak REBUILD_INVALID_INDEXES.
   2.01       2024/03/04  lomaxd           14. Fix for dropping old views.
   2.0        2024/02/26  lomaxd           13. Added Views per date.
   1.9        2023/12/28  lomaxd           12. Added K_MAX_LOG_TEXT_LENGTH, and use TRIM_ELIPSIS to avoid crashing due to text too long
   1.8        2023/12/20  lomaxd           11. HLP-7521: Fix cause of hanging - revert config lookup for System Log Level - use constant it's safer and faster.
   1.7        2023/11/27  lomaxd           10. Disable parallel, add lock timeout and commit.  Skip creating synonym of exists and correct.  (Reduce hanging).
   1.6        2023/10/05  lomaxd           9. Fixes for naming to avoid cross-schema ambiguity with Synonyms and views.
   1.5        2023/10/03  lomaxd           8. ProHalo version.
   1.4        2023/04/20  lomaxd           7. Fixed username fallback.  Added Apex user.  Added Trace.
   1.31       2023/04/17  lomaxd           6. Fixed procedure names in debug logs.
   1.3        2023/04/07  lomaxd           5. Fix to roll new log table to tomorrows date if rotation is triggerered in the evening (Working hours end until midnight)
   1.2        2023/02/27  lomaxd           4. Added missing not null constraints.
   1.1        2022/10/10  lomaxd           3. Added defaults to handle NULL Module, User, Package, Procedure.  Detect User.
   1.01       2022/06/23  lomaxd           2. Dont write to log whilst cleaning log!  Doh.
   1.0        2021/08/16  lomaxd           1. Created this package body.
******************************************************************************/

    procedure recompile_me is
    begin
        null;
    end recompile_me;

    procedure exec_no_err (
        p_proc in varchar2,
        p_cmd  in varchar2
    ) is
    begin
        execute immediate ( p_cmd );
    exception
        when others then
            dbms_output.put_line('Error executing SQL '
                                 || p_cmd
                                 || ': '
                                 || sqlerrm
                                 || ' ' || dbms_utility.format_error_backtrace);
    end exec_no_err;

    procedure exec_no_err_commit (
        p_proc in varchar2,
        p_cmd  in varchar2
    ) is
    begin
        execute immediate ( p_cmd );
        commit;
    exception
        when others then
            dbms_output.put_line('Error executing SQL '
                                 || p_cmd
                                 || ': '
                                 || sqlerrm
                                 || ' ' || dbms_utility.format_error_backtrace);
    end exec_no_err_commit;

   -- Internal use only
    procedure write_log (
        p_modulename    in varchar2,
        p_username      in varchar2,
        p_packagename   in varchar2,
        p_procedurename in varchar2,
        p_loglevel      in number,
        p_text          in varchar2
    ) is

        pragma autonomous_transaction;
        v_modulename    varchar(200 char) := nvl(
            trim(p_modulename),
            k_default_module_name
        );             -- Length: 100 CHAR.  Defaults to K_DEFAULT_MODULE_NAME.
        v_username      varchar(200 char) := trim(p_username);                                           -- Length: 128 CHAR
        v_packagename   varchar(200 char) := nvl(
            trim(p_packagename),
            k_default_package_name
        );           -- Length: 128 CHAR.  Defaults to K_DEFAULT_PACKAGE_NAME.
        v_procedurename varchar(200 char) := nvl(
            trim(p_procedurename),
            k_default_procedure_name
        );       -- Length: 128 CHAR.  Defaults to K_DEFAULT_PROCEDURE_NAME.
        v_loglevel      number := nvl(p_loglevel, k_default_log_level);                       -- Number.  Defaults to K_DEFAULT_LOG_LEVEL.
        v_text          varchar(32767 char) := halo_db_util.trim_elipsis(p_text, k_max_log_text_length);
        v_sysloglevel   number;                                                                       -- Read from log below.  Defaults to K_DEFAULT_SYSTEM_LOG_LEVEL.
    begin
      -- Get logging level from config.  Or fallback to constant.
        v_sysloglevel := k_system_log_level;

      -- Should we log?
        if
            ( v_text is not null )
            and ( v_loglevel >= v_sysloglevel )
        then

         -- Need to get username?
            if v_username is null then
            -- Try to fetch the current username
                begin
                    execute immediate ( 'SELECT USERNAME FROM V$SESSION' )
                    into v_username;
               --v_UserName := HALO_DB_UTIL.SELECT_SCALAR_STR_NO_ERR_F (p_ModuleName IN VARCHAR2, p_PackageName IN VARCHAR2, p_Procname IN VARCHAR2, p_Cmd IN CLOB);
                exception
                    when others then
                        v_username := null;
                end;
            end if;

         -- Need to get username #2?
            if v_username is null then
            -- Try to fetch the current username
                begin
                    execute immediate ( 'SELECT SYS_CONTEXT(''USERENV'', ''CURRENT_USER'') FROM DUAL' )
                    into v_username;
               --v_UserName := HALO_DB_UTIL.SELECT_SCALAR_STR_NO_ERR_F (p_ModuleName IN VARCHAR2, p_PackageName IN VARCHAR2, p_Procname IN VARCHAR2, p_Cmd IN CLOB);
                exception
                    when others then
                        v_username := null;
                end;

            end if;

         -- Need to get username #3 - Apex user
            if v_username is null then
            -- Try to fetch the current username
                begin
                    execute immediate ( 'SELECT v(''APP_USER'') FROM DUAL' )
                    into v_username;
               --v_UserName := HALO_DB_UTIL.SELECT_SCALAR_STR_NO_ERR_F (p_ModuleName IN VARCHAR2, p_PackageName IN VARCHAR2, p_Procname IN VARCHAR2, p_Cmd IN CLOB);
                exception
                    when others then
                        v_username := 'Unspecified';
                end;
            end if;

         -- Also output with DBMS - but ONLY TRACE!
            if
                k_dbms_output
                and ( v_loglevel = k_ll_trace )
            then
                dbms_output.put_line('Module="'
                                     || v_modulename
                                     || '", Username="'
                                     || nvl(v_username, 'Unspecified')
                                     || '", Package="'
                                     || v_packagename
                                     || '", Procedure="'
                                     || v_procedurename
                                     || '", Text="'
                                     || v_text || '"');
            end if;

         -- Use synonym
            insert /*+ NOPARALLEL NO_CPU_COSTING NO_STATEMENT_QUEUING */ into halo_db_log_syn (
                pk,
                log_timestamp,
                module_name,
                user_name,
                package_name,
                procedure_name,
                log_level,
                log_text,
                session_id
            ) values ( halo.seq_halo_db_log.nextval,
                       current_timestamp,
                       v_modulename,
                       nvl(v_username, 'Unspecified'),
                       v_packagename,
                       v_procedurename,
                       nvl(v_loglevel, k_ll_trace),
                       v_text,
                       dbms_session.unique_session_id );

            commit;
        end if;

    exception
        when others then
            dbms_output.put_line('Module="'
                                 || v_modulename
                                 || '", Username="'
                                 || nvl(v_username, 'Unspecified')
                                 || '", Package="'
                                 || v_packagename
                                 || '", Procedure="'
                                 || v_procedurename
                                 || '", Text="'
                                 || v_text || '"');

            dbms_output.put_line('Error writing log!!!  Unhandled exception: '
                                 || sqlerrm
                                 || ' ' || dbms_utility.format_error_backtrace);
            raise;
    end write_log;

    procedure test is
    begin
        write_log(k_module_name, k_user_name, k_package_name, 'TEST', k_ll_debug,
                  'Test logging');
    end test;

    procedure create_views is
    begin
      -- Loop through the real log tables
        for c_tbl in (
            select
                t.table_name,
                k_view_base_name
                || '_'
                || replace(t.table_name, k_table_name || '_', '') as view_name
            from
                user_tables t
            where
                t.table_name like k_table_name || '_%'
                and not exists (
            -- Exclude views
                    select
                        1
                    from
                        user_views v
                    where
                        v.view_name = t.table_name
                )
            order by
                t.table_name desc
        ) loop
            begin
            -- Create a view
                execute immediate ( 'CREATE OR REPLACE FORCE VIEW '
                                    || c_tbl.view_name
                                    || ' 
               (
                  PK,
                  LOG_TIMESTAMP,
                  MODULE_NAME,
                  USER_NAME,
                  PACKAGE_NAME, 
                  PROCEDURE_NAME,
                  LOG_LEVEL,
                  LOG_TEXT,
                  DURATION,
                  SESSION_ID,
                  ENTITY_ID
               )
               AS 
               SELECT
                  PK,
                  LOG_TIMESTAMP,
                  MODULE_NAME,
                  USER_NAME,
                  PACKAGE_NAME,
                  PROCEDURE_NAME,
                  LOG_LEVEL,
                  LOG_TEXT,
                  LOG_TIMESTAMP - LAG(LOG_TIMESTAMP, 1, NULL) OVER (PARTITION BY ENTITY_ID, SESSION_ID, USER_NAME ORDER BY PK) AS DURATION,
                  SESSION_ID,
                  ENTITY_ID
               FROM   '
                                    || c_tbl.table_name || ' SRC
               WHERE  SRC.ENTITY_ID = sys_context(''halo_ctx'',''HALO_ENTITY_ID'')' );

            -- Grant select access to the table and view to HALO
                execute immediate ( 'GRANT SELECT ON '
                                    || c_tbl.table_name || ' TO HALO' );
                execute immediate ( 'GRANT SELECT ON '
                                    || c_tbl.view_name || ' TO HALO' );
            exception
                when others then
                    dbms_output.put_line('Error creating new View: '
                                         || k_user_name
                                         || '.'
                                         || c_tbl.view_name
                                         || ': '
                                         || sqlerrm
                                         || ' ' || dbms_utility.format_error_backtrace);
            end;
        end loop;
    end create_views;

    procedure rebuild_invalid_indexes is
    begin
        dbms_output.put_line('Rebuilding invalid indexes...');
        for c_idx in (
            select /*+ NO_STATEMENT_QUEUING NOPARALLEL */
                index_name
            from
                user_indexes a
            where
                    a.status <> 'VALID'
                and upper(a.table_name) like k_table_name || '%'
        ) loop
            dbms_output.put_line('Rebuilding index: '
                                 || k_user_name
                                 || '.' || c_idx.index_name);
            begin
                execute immediate ( 'ALTER /*+ NO_STATEMENT_QUEUING ENABLE_PARALLEL_DML */ INDEX '
                                    || k_user_name
                                    || '.'
                                    || c_idx.index_name || ' REBUILD ONLINE PARALLEL 24' );

            exception
                when others then
                    dbms_output.put_line('Error rebuilding index: '
                                         || k_user_name
                                         || '.'
                                         || c_idx.index_name
                                         || ': '
                                         || sqlerrm
                                         || ' ' || dbms_utility.format_error_backtrace);
            end;

            begin
                execute immediate ( 'ALTER /*+ NO_STATEMENT_QUEUING */ INDEX '
                                    || k_user_name
                                    || '.'
                                    || c_idx.index_name || ' NOPARALLEL' );
            exception
                when others then
                    dbms_output.put_line('Error setting index to NOPARALLEL: '
                                         || sqlerrm
                                         || ' ' || dbms_utility.format_error_backtrace);
            end;

        end loop;

        dbms_output.put_line('All invalid indexes rebuilt!');
    end rebuild_invalid_indexes;

    procedure drop_invalid_indexes is
    begin
      -- Drop all existing Indexes which are not valid
        dbms_output.put_line('Dropping invalid indexes...');
        for c_indx in (
            select /*+ NO_STATEMENT_QUEUING NOPARALLEL */
                'DROP INDEX "'
                || k_user_name
                || '"."'
                || a.index_name
                || '"' squirrel
            from
                user_indexes a
            where
                    a.status <> 'VALID'
                and upper(a.table_name) like k_table_name || '%'
        ) loop
            begin
                dbms_output.put_line('Dropping index (for table '
                                     || k_table_name
                                     || '): ' || c_indx.squirrel);
                execute immediate ( c_indx.squirrel );
            exception
                when others then
                    dbms_output.put_line('Error dropping Index: "'
                                         || c_indx.squirrel
                                         || '": ' || sqlerrm);
            end;
        end loop;

        dbms_output.put_line('Dropping invalid indexes...   ...done!');
    end drop_invalid_indexes;

    procedure drop_indexes_and_constraints is
    begin

      -- Drop Constraints and indexes
        write_log(k_module_name, k_user_name, k_package_name, 'DROP_INDEXES_AND_CONSTRAINTS', k_ll_info,
                  'Dropping Constraint and Indexes...');
        halo_db_util.drop_tbl_indexes(k_table_name, true);
        halo_db_util.drop_tbl_constraints(k_table_name);
    end drop_indexes_and_constraints;

    procedure create_indexes_and_constraints is
    begin

      -- Recreate Indexes and Constraints
        write_log(k_module_name, k_user_name, k_package_name, 'CREATE_INDEXES_AND_CONSTRAINTS', k_ll_info,
                  'Creating Indexes and Constraints...');
        exec_no_err('CREATE_INDEXES_AND_CONSTRAINTS', 'ALTER TABLE '
                                                      || k_user_name
                                                      || '.'
                                                      || k_table_name
                                                      || ' PARALLEL');

        exec_no_err('CREATE_INDEXES_AND_CONSTRAINTS', 'CREATE /*+ PARALLEL(L) */ UNIQUE INDEX '
                                                      || k_user_name
                                                      || '.IDXG_'
                                                      || k_table_name
                                                      || '_PK ON '
                                                      || k_user_name
                                                      || '.'
                                                      || k_table_name
                                                      || ' L (PK) LOGGING PARALLEL');

        exec_no_err('CREATE_INDEXES_AND_CONSTRAINTS', 'CREATE /*+ PARALLEL(L) */ INDEX '
                                                      || k_user_name
                                                      || '.IDX_'
                                                      || k_table_name
                                                      || '_LEVEL ON '
                                                      || k_user_name
                                                      || '.'
                                                      || k_table_name
                                                      || ' L (LOG_LEVEL) LOGGING PARALLEL');

        exec_no_err('CREATE_INDEXES_AND_CONSTRAINTS', 'CREATE /*+ PARALLEL(L) */ INDEX '
                                                      || k_user_name
                                                      || '.IDX_'
                                                      || k_table_name
                                                      || '_MODULE_NAME ON '
                                                      || k_user_name
                                                      || '.'
                                                      || k_table_name
                                                      || ' L (MODULE_NAME) LOGGING PARALLEL');

        exec_no_err('CREATE_INDEXES_AND_CONSTRAINTS', 'CREATE /*+ PARALLEL(L) */ INDEX '
                                                      || k_user_name
                                                      || '.IDX_'
                                                      || k_table_name
                                                      || '_MODULE_NAME_U ON '
                                                      || k_user_name
                                                      || '.'
                                                      || k_table_name
                                                      || ' L (UPPER("MODULE_NAME")) LOGGING PARALLEL');

        exec_no_err('CREATE_INDEXES_AND_CONSTRAINTS', 'CREATE /*+ PARALLEL(L) */ INDEX '
                                                      || k_user_name
                                                      || '.IDX_'
                                                      || k_table_name
                                                      || '_PACKAGE_NAME ON '
                                                      || k_user_name
                                                      || '.'
                                                      || k_table_name
                                                      || ' L (PACKAGE_NAME) LOGGING PARALLEL');

        exec_no_err('CREATE_INDEXES_AND_CONSTRAINTS', 'CREATE /*+ PARALLEL(L) */ INDEX '
                                                      || k_user_name
                                                      || '.IDX_'
                                                      || k_table_name
                                                      || '_PACKAGE_NAME_U ON '
                                                      || k_user_name
                                                      || '.'
                                                      || k_table_name
                                                      || ' L (UPPER("PACKAGE_NAME")) LOGGING PARALLEL');

        exec_no_err('CREATE_INDEXES_AND_CONSTRAINTS', 'CREATE /*+ PARALLEL(L) */ INDEX '
                                                      || k_user_name
                                                      || '.IDX_'
                                                      || k_table_name
                                                      || '_PROC_NAME ON '
                                                      || k_user_name
                                                      || '.'
                                                      || k_table_name
                                                      || ' L (PROCEDURE_NAME) LOGGING PARALLEL');

        exec_no_err('CREATE_INDEXES_AND_CONSTRAINTS', 'CREATE /*+ PARALLEL(L) */ INDEX '
                                                      || k_user_name
                                                      || '.IDX_'
                                                      || k_table_name
                                                      || '_PROC_NAME_U ON '
                                                      || k_user_name
                                                      || '.'
                                                      || k_table_name
                                                      || ' L (UPPER("PROCEDURE_NAME")) LOGGING PARALLEL');

        exec_no_err('CREATE_INDEXES_AND_CONSTRAINTS', 'CREATE /*+ PARALLEL(L) */ INDEX '
                                                      || k_user_name
                                                      || '.IDX_'
                                                      || k_table_name
                                                      || '_TEXT ON '
                                                      || k_user_name
                                                      || '.'
                                                      || k_table_name
                                                      || ' L (LOG_TEXT) LOGGING PARALLEL');

        exec_no_err('CREATE_INDEXES_AND_CONSTRAINTS', 'CREATE /*+ PARALLEL(L) */ INDEX '
                                                      || k_user_name
                                                      || '.IDX_'
                                                      || k_table_name
                                                      || '_TEXT_U ON '
                                                      || k_user_name
                                                      || '.'
                                                      || k_table_name
                                                      || ' L (UPPER("LOG_TEXT")) LOGGING PARALLEL');

        exec_no_err('CREATE_INDEXES_AND_CONSTRAINTS', 'CREATE /*+ PARALLEL(L) */ INDEX '
                                                      || k_user_name
                                                      || '.IDX_'
                                                      || k_table_name
                                                      || '_TIMESTAMP ON '
                                                      || k_user_name
                                                      || '.'
                                                      || k_table_name
                                                      || ' L (LOG_TIMESTAMP) LOGGING PARALLEL');

        exec_no_err('CREATE_INDEXES_AND_CONSTRAINTS', 'CREATE /*+ PARALLEL(L) */ INDEX '
                                                      || k_user_name
                                                      || '.IDX_'
                                                      || k_table_name
                                                      || '_USER_NAME ON '
                                                      || k_user_name
                                                      || '.'
                                                      || k_table_name
                                                      || ' L (USER_NAME) LOGGING PARALLEL');

        exec_no_err('CREATE_INDEXES_AND_CONSTRAINTS', 'CREATE /*+ PARALLEL(L) */ INDEX '
                                                      || k_user_name
                                                      || '.IDX_'
                                                      || k_table_name
                                                      || '_USER_NAME_U ON '
                                                      || k_user_name
                                                      || '.'
                                                      || k_table_name
                                                      || ' L (UPPER("USER_NAME")) LOGGING PARALLEL');

        exec_no_err('CREATE_INDEXES_AND_CONSTRAINTS', 'CREATE /*+ PARALLEL(L) */ INDEX '
                                                      || k_user_name
                                                      || '.IDX_'
                                                      || k_table_name
                                                      || '_LVL_TIME ON '
                                                      || k_user_name
                                                      || '.'
                                                      || k_table_name
                                                      || ' L (LOG_LEVEL, LOG_TIMESTAMP) LOGGING PARALLEL');

        exec_no_err('CREATE_INDEXES_AND_CONSTRAINTS', 'CREATE /*+ PARALLEL(L) */ INDEX '
                                                      || k_user_name
                                                      || '.IDX_'
                                                      || k_table_name
                                                      || '_ENTITY_ID ON '
                                                      || k_user_name
                                                      || '.'
                                                      || k_table_name
                                                      || ' L (ENTITY_ID) LOGGING PARALLEL');  -- Tenant ID
        exec_no_err('CREATE_INDEXES_AND_CONSTRAINTS', 'ALTER INDEX '
                                                      || k_user_name
                                                      || '.IDXG_'
                                                      || k_table_name
                                                      || '_PK NOPARALLEL');

        exec_no_err('CREATE_INDEXES_AND_CONSTRAINTS', 'ALTER INDEX '
                                                      || k_user_name
                                                      || '.IDX_'
                                                      || k_table_name
                                                      || '_LEVEL NOPARALLEL');

        exec_no_err('CREATE_INDEXES_AND_CONSTRAINTS', 'ALTER INDEX '
                                                      || k_user_name
                                                      || '.IDX_'
                                                      || k_table_name
                                                      || '_MODULE_NAME NOPARALLEL');

        exec_no_err('CREATE_INDEXES_AND_CONSTRAINTS', 'ALTER INDEX '
                                                      || k_user_name
                                                      || '.IDX_'
                                                      || k_table_name
                                                      || '_MODULE_NAME_U NOPARALLEL');

        exec_no_err('CREATE_INDEXES_AND_CONSTRAINTS', 'ALTER INDEX '
                                                      || k_user_name
                                                      || '.IDX_'
                                                      || k_table_name
                                                      || '_PACKAGE_NAME NOPARALLEL');

        exec_no_err('CREATE_INDEXES_AND_CONSTRAINTS', 'ALTER INDEX '
                                                      || k_user_name
                                                      || '.IDX_'
                                                      || k_table_name
                                                      || '_PACKAGE_NAME_U NOPARALLEL');

        exec_no_err('CREATE_INDEXES_AND_CONSTRAINTS', 'ALTER INDEX '
                                                      || k_user_name
                                                      || '.IDX_'
                                                      || k_table_name
                                                      || '_PROC_NAME NOPARALLEL');

        exec_no_err('CREATE_INDEXES_AND_CONSTRAINTS', 'ALTER INDEX '
                                                      || k_user_name
                                                      || '.IDX_'
                                                      || k_table_name
                                                      || '_PROC_NAME_U NOPARALLEL');

        exec_no_err('CREATE_INDEXES_AND_CONSTRAINTS', 'ALTER INDEX '
                                                      || k_user_name
                                                      || '.IDX_'
                                                      || k_table_name
                                                      || '_TEXT NOPARALLEL');

        exec_no_err('CREATE_INDEXES_AND_CONSTRAINTS', 'ALTER INDEX '
                                                      || k_user_name
                                                      || '.IDX_'
                                                      || k_table_name
                                                      || '_TEXT_U NOPARALLEL');

        exec_no_err('CREATE_INDEXES_AND_CONSTRAINTS', 'ALTER INDEX '
                                                      || k_user_name
                                                      || '.IDX_'
                                                      || k_table_name
                                                      || '_TIMESTAMP NOPARALLEL');

        exec_no_err('CREATE_INDEXES_AND_CONSTRAINTS', 'ALTER INDEX '
                                                      || k_user_name
                                                      || '.IDX_'
                                                      || k_table_name
                                                      || '_USER_NAME NOPARALLEL');

        exec_no_err('CREATE_INDEXES_AND_CONSTRAINTS', 'ALTER INDEX '
                                                      || k_user_name
                                                      || '.IDX_'
                                                      || k_table_name
                                                      || '_USER_NAME_U NOPARALLEL');

        exec_no_err('CREATE_INDEXES_AND_CONSTRAINTS', 'ALTER INDEX '
                                                      || k_user_name
                                                      || '.IDX_'
                                                      || k_table_name
                                                      || '_LVL_TIME NOPARALLEL');

        exec_no_err('CREATE_INDEXES_AND_CONSTRAINTS', 'ALTER INDEX '
                                                      || k_user_name
                                                      || '.IDX_'
                                                      || k_table_name
                                                      || '_ENTITY_ID NOPARALLEL');

        exec_no_err('CREATE_INDEXES_AND_CONSTRAINTS', 'ALTER TABLE '
                                                      || k_user_name
                                                      || '.'
                                                      || k_table_name
                                                      || ' ADD CONSTRAINT CNS_'
                                                      || k_table_name
                                                      || '_LEVEL_NN CHECK (LOG_LEVEL IS NOT NULL) DISABLE NOVALIDATE');

        exec_no_err('CREATE_INDEXES_AND_CONSTRAINTS', 'ALTER TABLE '
                                                      || k_user_name
                                                      || '.'
                                                      || k_table_name
                                                      || ' ADD CONSTRAINT CNS_'
                                                      || k_table_name
                                                      || '_MOD_NAME_NN CHECK (MODULE_NAME IS NOT NULL) DISABLE NOVALIDATE');

        exec_no_err('CREATE_INDEXES_AND_CONSTRAINTS', 'ALTER TABLE '
                                                      || k_user_name
                                                      || '.'
                                                      || k_table_name
                                                      || ' ADD CONSTRAINT CNS_'
                                                      || k_table_name
                                                      || '_TEXT_NN CHECK (LOG_TEXT IS NOT NULL) DISABLE NOVALIDATE');

        exec_no_err('CREATE_INDEXES_AND_CONSTRAINTS', 'ALTER TABLE '
                                                      || k_user_name
                                                      || '.'
                                                      || k_table_name
                                                      || ' ADD CONSTRAINT CNS_'
                                                      || k_table_name
                                                      || '_TIMESTAMP_NN CHECK (LOG_TIMESTAMP IS NOT NULL) DISABLE NOVALIDATE');

        exec_no_err('CREATE_INDEXES_AND_CONSTRAINTS', 'ALTER TABLE '
                                                      || k_user_name
                                                      || '.'
                                                      || k_table_name
                                                      || ' ADD CONSTRAINT CNS_'
                                                      || k_table_name
                                                      || '_USER_NN CHECK (USER_NAME IS NOT NULL) DISABLE NOVALIDATE');

        exec_no_err('CREATE_INDEXES_AND_CONSTRAINTS', 'ALTER TABLE '
                                                      || k_user_name
                                                      || '.'
                                                      || k_table_name
                                                      || ' ADD CONSTRAINT CNS_'
                                                      || k_table_name
                                                      || '_PROC_NN CHECK (PROCEDURE_NAME IS NOT NULL) DISABLE NOVALIDATE');

        exec_no_err('CREATE_INDEXES_AND_CONSTRAINTS', 'ALTER TABLE '
                                                      || k_user_name
                                                      || '.'
                                                      || k_table_name
                                                      || ' ADD CONSTRAINT CNS_'
                                                      || k_table_name
                                                      || '_SID_NN CHECK (SESSION_ID IS NOT NULL) DISABLE NOVALIDATE');

        exec_no_err('CREATE_INDEXES_AND_CONSTRAINTS', 'ALTER TABLE '
                                                      || k_user_name
                                                      || '.'
                                                      || k_table_name
                                                      || ' ADD CONSTRAINT CNS_'
                                                      || k_table_name
                                                      || '_PK PRIMARY KEY (PK) USING INDEX IDXG_'
                                                      || k_table_name
                                                      || '_PK DISABLE NOVALIDATE');

        exec_no_err('CREATE_INDEXES_AND_CONSTRAINTS', 'ALTER TABLE '
                                                      || k_user_name
                                                      || '.'
                                                      || k_table_name
                                                      || ' MODIFY CONSTRAINT CNS_'
                                                      || k_table_name
                                                      || '_LEVEL_NN ENABLE NOVALIDATE');

        exec_no_err('CREATE_INDEXES_AND_CONSTRAINTS', 'ALTER TABLE '
                                                      || k_user_name
                                                      || '.'
                                                      || k_table_name
                                                      || ' MODIFY CONSTRAINT CNS_'
                                                      || k_table_name
                                                      || '_MOD_NAME_NN ENABLE NOVALIDATE');

        exec_no_err('CREATE_INDEXES_AND_CONSTRAINTS', 'ALTER TABLE '
                                                      || k_user_name
                                                      || '.'
                                                      || k_table_name
                                                      || ' MODIFY CONSTRAINT CNS_'
                                                      || k_table_name
                                                      || '_TEXT_NN ENABLE NOVALIDATE');

        exec_no_err('CREATE_INDEXES_AND_CONSTRAINTS', 'ALTER TABLE '
                                                      || k_user_name
                                                      || '.'
                                                      || k_table_name
                                                      || ' MODIFY CONSTRAINT CNS_'
                                                      || k_table_name
                                                      || '_TIMESTAMP_NN ENABLE NOVALIDATE');

        exec_no_err('CREATE_INDEXES_AND_CONSTRAINTS', 'ALTER TABLE '
                                                      || k_user_name
                                                      || '.'
                                                      || k_table_name
                                                      || ' MODIFY CONSTRAINT CNS_'
                                                      || k_table_name
                                                      || '_USER_NN ENABLE NOVALIDATE');

        exec_no_err('CREATE_INDEXES_AND_CONSTRAINTS', 'ALTER TABLE '
                                                      || k_user_name
                                                      || '.'
                                                      || k_table_name
                                                      || ' MODIFY CONSTRAINT CNS_'
                                                      || k_table_name
                                                      || '_PROC_NN ENABLE NOVALIDATE');

        exec_no_err('CREATE_INDEXES_AND_CONSTRAINTS', 'ALTER TABLE '
                                                      || k_user_name
                                                      || '.'
                                                      || k_table_name
                                                      || ' MODIFY CONSTRAINT CNS_'
                                                      || k_table_name
                                                      || '_SID_NN ENABLE NOVALIDATE');

        exec_no_err('CREATE_INDEXES_AND_CONSTRAINTS', 'ALTER TABLE '
                                                      || k_user_name
                                                      || '.'
                                                      || k_table_name
                                                      || ' MODIFY CONSTRAINT CNS_'
                                                      || k_table_name
                                                      || '_PK ENABLE NOVALIDATE');

        exec_no_err('CREATE_INDEXES_AND_CONSTRAINTS', 'ALTER TABLE '
                                                      || k_user_name
                                                      || '.'
                                                      || k_table_name
                                                      || ' MODIFY CONSTRAINT CNS_'
                                                      || k_table_name
                                                      || '_LEVEL_NN VALIDATE');

        exec_no_err('CREATE_INDEXES_AND_CONSTRAINTS', 'ALTER TABLE '
                                                      || k_user_name
                                                      || '.'
                                                      || k_table_name
                                                      || ' MODIFY CONSTRAINT CNS_'
                                                      || k_table_name
                                                      || '_MOD_NAME_NN VALIDATE');

        exec_no_err('CREATE_INDEXES_AND_CONSTRAINTS', 'ALTER TABLE '
                                                      || k_user_name
                                                      || '.'
                                                      || k_table_name
                                                      || ' MODIFY CONSTRAINT CNS_'
                                                      || k_table_name
                                                      || '_TEXT_NN VALIDATE');

        exec_no_err('CREATE_INDEXES_AND_CONSTRAINTS', 'ALTER TABLE '
                                                      || k_user_name
                                                      || '.'
                                                      || k_table_name
                                                      || ' MODIFY CONSTRAINT CNS_'
                                                      || k_table_name
                                                      || '_TIMESTAMP_NN VALIDATE');

        exec_no_err('CREATE_INDEXES_AND_CONSTRAINTS', 'ALTER TABLE '
                                                      || k_user_name
                                                      || '.'
                                                      || k_table_name
                                                      || ' MODIFY CONSTRAINT CNS_'
                                                      || k_table_name
                                                      || '_USER_NN VALIDATE');

        exec_no_err('CREATE_INDEXES_AND_CONSTRAINTS', 'ALTER TABLE '
                                                      || k_user_name
                                                      || '.'
                                                      || k_table_name
                                                      || ' MODIFY CONSTRAINT CNS_'
                                                      || k_table_name
                                                      || '_PROC_NN VALIDATE');

        exec_no_err('CREATE_INDEXES_AND_CONSTRAINTS', 'ALTER TABLE '
                                                      || k_user_name
                                                      || '.'
                                                      || k_table_name
                                                      || ' MODIFY CONSTRAINT CNS_'
                                                      || k_table_name
                                                      || '_SID_NN VALIDATE');

        exec_no_err('CREATE_INDEXES_AND_CONSTRAINTS', 'ALTER TABLE '
                                                      || k_user_name
                                                      || '.'
                                                      || k_table_name
                                                      || ' MODIFY CONSTRAINT CNS_'
                                                      || k_table_name
                                                      || '_PK VALIDATE');

        exec_no_err('CREATE_INDEXES_AND_CONSTRAINTS', 'ALTER TABLE '
                                                      || k_user_name
                                                      || '.'
                                                      || k_table_name
                                                      || ' NOPARALLEL');

    end create_indexes_and_constraints;

    procedure create_tbl_for_date (
        p_date in date
    ) is
        v_table_name      varchar2(100 char);
        v_tbl_date_suffix varchar2(100 char);
        v_count           number;
    begin
      -- Calculate log table date suffix, e.g. 2000_01_01
      -- If the hour now is after K_WORKING_HOURS_TO (e.g. 18-24), then roll log to next day: 2000_01_02
      -- otherwise if its before the end of K_WORKING_HOURS_TO (e.g. 00-18), then use todays date for the log suffix 
        v_tbl_date_suffix := to_char(
            case
                when to_number(to_char(p_date, 'hh24')) >= k_working_hours_to then
                    p_date + 1
                else
                    p_date
            end,
            'rrrr_mm_dd');

        write_log(k_module_name, k_user_name, k_package_name, 'CREATE_TBL_FOR_DATE', k_ll_info,
                  'LOGROTATE: Creating new log table...');
        exec_no_err('CREATE_TBL_FOR_DATE', 'CREATE TABLE "'
                                           || k_table_name
                                           || '_'
                                           || v_tbl_date_suffix
                                           || '"
         (
            PK              NUMBER NOT NULL,
            LOG_TIMESTAMP   TIMESTAMP(6) NOT NULL,
            MODULE_NAME     VARCHAR2(100 CHAR) NOT NULL,
            USER_NAME       VARCHAR2(128 CHAR) NOT NULL,
            PACKAGE_NAME    VARCHAR2(128 CHAR),
            PROCEDURE_NAME  VARCHAR2(128 CHAR) NOT NULL,
            LOG_LEVEL       NUMBER NOT NULL,
            LOG_TEXT        VARCHAR2(4000 CHAR) NOT NULL,
            SESSION_ID      VARCHAR2(30 CHAR) NOT NULL,
            ENTITY_ID       NUMBER DEFAULT nvl(sys_context(''halo_ctx'',''HALO_ENTITY_ID''),0) NOT NULL, 
            CONSTRAINT PK_'
                                           || k_table_name
                                           || '_'
                                           || v_tbl_date_suffix
                                           || ' PRIMARY KEY(PK)
         )
         TABLESPACE USERS NOLOGGING NOCOMPRESS NOCACHE MONITORING');

        write_log(k_module_name, k_user_name, k_package_name, 'CREATE_TBL_FOR_DATE', k_ll_info,
                  'LOGROTATE: Applying Comments to new log table...');
        exec_no_err('CREATE_TBL_FOR_DATE', 'COMMENT ON TABLE '
                                           || k_table_name
                                           || '_'
                                           || v_tbl_date_suffix
                                           || ' IS ''This is the new unified log table, which contains logging at every level, for HALO'''
                                           );

        exec_no_err('CREATE_TBL_FOR_DATE', 'COMMENT ON COLUMN '
                                           || k_table_name
                                           || '_'
                                           || v_tbl_date_suffix
                                           || '.PK IS ''Primary Key, unique integer generated when row is inserted''');

        exec_no_err('CREATE_TBL_FOR_DATE', 'COMMENT ON COLUMN '
                                           || k_table_name
                                           || '_'
                                           || v_tbl_date_suffix
                                           || '.LOG_TIMESTAMP IS ''System (Local) Timestamp when row inserted''');

        exec_no_err('CREATE_TBL_FOR_DATE', 'COMMENT ON COLUMN '
                                           || k_table_name
                                           || '_'
                                           || v_tbl_date_suffix
                                           || '.MODULE_NAME IS ''Name of the system''s module/component''');

        exec_no_err('CREATE_TBL_FOR_DATE', 'COMMENT ON COLUMN '
                                           || k_table_name
                                           || '_'
                                           || v_tbl_date_suffix
                                           || '.USER_NAME IS ''User who executed the package/procedure/function.''');

        exec_no_err('CREATE_TBL_FOR_DATE', 'COMMENT ON COLUMN '
                                           || k_table_name
                                           || '_'
                                           || v_tbl_date_suffix
                                           || '.PACKAGE_NAME IS ''The name of the executed package.  NULL if a standalone procedure/function.'''
                                           );

        exec_no_err('CREATE_TBL_FOR_DATE', 'COMMENT ON COLUMN '
                                           || k_table_name
                                           || '_'
                                           || v_tbl_date_suffix
                                           || '.PROCEDURE_NAME IS ''The name of the executed child procedure/function.''');

        exec_no_err('CREATE_TBL_FOR_DATE', 'COMMENT ON COLUMN '
                                           || k_table_name
                                           || '_'
                                           || v_tbl_date_suffix
                                           || '.LOG_LEVEL IS ''The level of the information logged.  1=Debug, 2=Info, 3=Warn, 4=Error'''
                                           );

        exec_no_err('CREATE_TBL_FOR_DATE', 'COMMENT ON COLUMN '
                                           || k_table_name
                                           || '_'
                                           || v_tbl_date_suffix
                                           || '.LOG_TEXT IS ''Message or text information logged''');

        write_log(k_module_name, k_user_name, k_package_name, 'CREATE_TBL_FOR_DATE', k_ll_info,
                  'LOGROTATE: Creating Indexes on new log table...');
        exec_no_err('CREATE_TBL_FOR_DATE', 'CREATE INDEX IDX_HALO_DB_LOG_TIME_'
                                           || v_tbl_date_suffix
                                           || ' ON '
                                           || k_table_name
                                           || '_'
                                           || v_tbl_date_suffix
                                           || ' (LOG_TIMESTAMP) LOGGING TABLESPACE USERS');

        exec_no_err('CREATE_TBL_FOR_DATE', 'CREATE INDEX IDX_HALO_DB_LOG_MODULE_'
                                           || v_tbl_date_suffix
                                           || ' ON '
                                           || k_table_name
                                           || '_'
                                           || v_tbl_date_suffix
                                           || ' (MODULE_NAME) LOGGING TABLESPACE USERS');

        exec_no_err('CREATE_TBL_FOR_DATE', 'CREATE INDEX IDX_HALO_DB_LOG_USER_'
                                           || v_tbl_date_suffix
                                           || ' ON '
                                           || k_table_name
                                           || '_'
                                           || v_tbl_date_suffix
                                           || ' (USER_NAME) LOGGING TABLESPACE USERS');

        exec_no_err('CREATE_TBL_FOR_DATE', 'CREATE INDEX IDX_HALO_DB_LOG_PACKAGE_'
                                           || v_tbl_date_suffix
                                           || ' ON '
                                           || k_table_name
                                           || '_'
                                           || v_tbl_date_suffix
                                           || ' (PACKAGE_NAME) LOGGING TABLESPACE USERS');

        exec_no_err('CREATE_TBL_FOR_DATE', 'CREATE INDEX IDX_HALO_DB_LOG_PROCEDURE_'
                                           || v_tbl_date_suffix
                                           || ' ON '
                                           || k_table_name
                                           || '_'
                                           || v_tbl_date_suffix
                                           || ' (PROCEDURE_NAME) LOGGING TABLESPACE USERS');

        exec_no_err('CREATE_TBL_FOR_DATE', 'CREATE INDEX IDX_HALO_DB_LOG_LEVEL_'
                                           || v_tbl_date_suffix
                                           || ' ON '
                                           || k_table_name
                                           || '_'
                                           || v_tbl_date_suffix
                                           || ' (LOG_LEVEL) LOGGING TABLESPACE USERS');

        exec_no_err('CREATE_TBL_FOR_DATE', 'CREATE INDEX IDX_HALO_DB_LOG_TEXT_'
                                           || v_tbl_date_suffix
                                           || ' ON '
                                           || k_table_name
                                           || '_'
                                           || v_tbl_date_suffix
                                           || ' (LOG_TEXT) LOGGING TABLESPACE USERS');

        exec_no_err('CREATE_TBL_FOR_DATE', 'CREATE INDEX IDX_HALO_DB_LOG_SESSIONID_'
                                           || v_tbl_date_suffix
                                           || ' ON '
                                           || k_table_name
                                           || '_'
                                           || v_tbl_date_suffix
                                           || ' (SESSION_ID) LOGGING TABLESPACE USERS');

      -- Get latest valid table name - in case the above fails
        select
            t.table_name
        into v_table_name
        from
            user_tables t
        where
            t.table_name like k_table_name || '_%'
            and not exists (
         -- Is a real table, not a view
                select
                    1
                from
                    user_views v
                where
                    v.view_name = t.table_name
            )
        order by
            t.table_name desc
        fetch first 1 row only;

      -- Update synonym if safe
        if v_table_name is not null then

         -- Check if synonym already exists and points to this table
            select
                count(1)
            into v_count
            from
                user_synonyms s
            where
                    upper(synonym_name) = upper(k_synonym_name)
                and upper(table_name) = upper(v_table_name);

            if v_count > 0 then
            -- Found; skip!
                write_log(k_module_name, k_user_name, k_package_name, 'CREATE_TBL_FOR_DATE', k_ll_warn,
                          'LOGROTATE: Skipping create/replace Synonym for new log table, because it already exists!');
            else
            -- Need to create
                write_log(k_module_name, k_user_name, k_package_name, 'CREATE_TBL_FOR_DATE', k_ll_info,
                          'LOGROTATE: Creating/Replacing Synonym for new log table...');
                exec_no_err('CREATE_TBL_FOR_DATE', 'CREATE OR REPLACE SYNONYM '
                                                   || k_synonym_name
                                                   || ' FOR '
                                                   || v_table_name);
            end if;

        end if;

    end create_tbl_for_date;

    procedure clean_by_drop_old_table is

        k_keep_days     constant number := greatest(k_keep_debug_days, k_keep_info_days, k_keep_warn_days, k_keep_error_days);
        k_last_date     constant date := current_date - k_keep_days;
        k_last_date_str constant varchar2(50 char) := to_char(k_last_date, 'RRRR_MM_DD');
    begin
      -- Create table for today, using date/time now to decide on the log tbl suffix
        create_tbl_for_date(current_date);

      -- Drop tables which are too old
        for c_tbl in (
            select
                t.table_name
            from
                user_tables t
            where
                t.table_name like k_table_name || '_%'
                and t.table_name < k_table_name
                                   || '_'
                                   || k_last_date_str
                and not exists (
            -- Exclude views
                    select
                        1
                    from
                        user_views v
                    where
                        v.view_name = t.table_name
                )
            order by
                1
        ) loop
         -- Safety feature - would contain the millenium prefix _2
            if c_tbl.table_name like k_table_name || '_2%' then
            -- Don't write to log whilst cleaning!
            --WRITE_LOG (k_MODULE_NAME, K_USER_NAME, k_PACKAGE_NAME, 'CREATE_TBL_FOR_DATE', K_LL_INFO, 'LOGROTATE: Dropping old log table: ' || c_tbl.TABLE_NAME || '...');
                exec_no_err('CLEAN_BY_DROP_OLD_TABLE', 'DROP TABLE '
                                                       || c_tbl.table_name
                                                       || ' CASCADE CONSTRAINTS PURGE');
            end if;
        end loop;

      -- Drop views which are too old
        for c_vw in (
            select
                v.view_name
            from
                user_views v
            where
                v.view_name like k_view_base_name || '%'
                and v.view_name < k_view_base_name
                                  || '_'
                                  || k_last_date_str
                and exists (
            -- Broken views
                    select
                        1
                    from
                        user_objects o
                    where
                            o.object_name = v.view_name
                        and o.status <> 'VALID'
                )
                and not exists (
            -- Exclude tables
                    select
                        1
                    from
                        user_tables t
                    where
                        t.table_name = v.view_name
                )
            order by
                1
        ) loop
         -- Safety feature - would contain the millenium prefix _2
            if c_vw.view_name like k_view_base_name || '_2%' then
            -- Don't write to log whilst cleaning!
            --WRITE_LOG (k_MODULE_NAME, K_USER_NAME, k_PACKAGE_NAME, 'CREATE_TBL_FOR_DATE', K_LL_INFO, 'LOGROTATE: Dropping old log view: ' || c_vw.VIEW_NAME || '...');
                exec_no_err('CLEAN_BY_DROP_OLD_TABLE', 'DROP VIEW ' || c_vw.view_name);
            end if;
        end loop;

      -- Update metadata and create views for all log tables
      --DDL_UTIL.UPDATE_LOG_TBL_METADATA;
        create_views;
    end clean_by_drop_old_table;

    procedure clean_by_drop_partition is
        v_partitiondate date;
        v_partitionname varchar2(30 char);
        v_sql           varchar2(2000 char);
    begin
        drop_indexes_and_constraints;

      -- Only clean the log during non-working hours (in case the job is started during the day, or finishes late)
      -- The clean isn't important ... it can wait until the next day
        if to_number(to_char(current_timestamp, 'hh24')) between k_working_hours_from and k_working_hours_to then
            write_log(k_module_name, k_user_name, k_package_name, 'CLEAN_BY_DROP_PARTITION', k_ll_warn,
                      'Log cleaning skipped during working hours!');
        else

         -- Initialize
            write_log(k_module_name, k_user_name, k_package_name, 'CLEAN_BY_DROP_PARTITION', k_ll_info,
                      'Starting CLEAN of log table');

         -- Do everything in parallel
            halo_db_util.force_parallel;
            drop_indexes_and_constraints;

         -- Identify partitions holding logs older than K_KEEP_ERROR_DAYS - to be deleted
            write_log(k_module_name,
                      k_user_name,
                      k_package_name,
                      'CLEAN_BY_DROP_PARTITION',
                      k_ll_info,
                      'Dropping old partitions (older than '
                      || to_char(k_keep_error_days)
                      || ' days)...');

            for c_partition in (
                select
                    p.partition_name
                from
                    user_tab_partitions p  -- ALL_TAB_PARTITIONS
                where
                        p.table_name = k_table_name
                    and to_date(replace(p.partition_name, k_partition_prefix, ''),
        'YYYYMMDD') < trunc(current_timestamp) - k_keep_error_days
                order by
                    replace(p.partition_name, k_partition_prefix, '')
            ) loop
            -- Drop the old partition
                v_sql := 'ALTER TABLE '
                         || k_user_name
                         || '.'
                         || k_table_name
                         || ' DROP PARTITION '
                         || c_partition.partition_name;

                write_log(k_module_name, k_user_name, k_package_name, 'CLEAN_BY_DROP_PARTITION', k_ll_info,
                          'Dropping old partition: '
                          || c_partition.partition_name
                          || '...');

                exec_no_err('CLEAN_BY_DROP_PARTITION', v_sql);
            end loop;

         -- Identify partitions holding no data (empty) older than today - to be deleted
            write_log(k_module_name, k_user_name, k_package_name, 'CLEAN_BY_DROP_PARTITION', k_ll_info,
                      'Dropping unused partitions (older than today)...');
            for c_partition in (
                select
                    p.partition_name
                from
                    user_tab_partitions p  -- ALL_TAB_PARTITIONS
                where
                        p.table_name = k_table_name
                    and to_date(replace(p.partition_name, k_partition_prefix, ''),
        'YYYYMMDD') < trunc(current_timestamp)
                    and p.num_rows = 0
                    and p.last_analyzed > ( to_date(replace(p.partition_name, k_partition_prefix, ''),
        'YYYYMMDD') + 1 )  -- For safety, otherwise we can't rely on NUM_ROWS
                order by
                    replace(p.partition_name, k_partition_prefix, '')
            ) loop
            -- Drop the old partition
                v_sql := 'ALTER TABLE '
                         || k_user_name
                         || '.'
                         || k_table_name
                         || ' DROP PARTITION '
                         || c_partition.partition_name;

                write_log(k_module_name, k_user_name, k_package_name, 'CLEAN_BY_DROP_PARTITION', k_ll_info,
                          'Dropping unused partition: '
                          || c_partition.partition_name
                          || '..');

                exec_no_err('CLEAN_BY_DROP_PARTITION', v_sql);
            end loop;

         -- Get the latest (futurest) existing partition, then +1 to determine which to create next
            select
                max(to_date(replace(p.partition_name, k_partition_prefix, ''),
        'YYYYMMDD') + 1)
            into v_partitiondate
            from
                user_tab_partitions p   -- ALL_TAB_PARTITIONS
            where
                    p.table_name = k_table_name
                and p.partition_name <> k_partition_prefix || k_partition_name_default;

         -- If no partitions exist, start with the oldest data
            if v_partitiondate is null then
                select
                    trunc(min(log_timestamp))
                into v_partitiondate
                from
                    halo_db_log_syn;

            end if;

            v_partitionname := k_partition_prefix || to_char(v_partitiondate, 'YYYYMMDD');

         -- Create new partitions for future dates
            while v_partitiondate < trunc(current_timestamp) + k_keep_error_days loop
                v_sql := 'ALTER TABLE '
                         || k_user_name
                         || '.'
                         || k_table_name
                         || ' SPLIT PARTITION '
                         || k_partition_prefix
                         || k_partition_name_default
                         || ' AT (TO_DATE('''
                         || to_char(v_partitiondate, 'YYYY-MM-DD')
                         || ''', ''YYYY-MM-DD'')) INTO (PARTITION '
                         || v_partitionname
                         || ', PARTITION '
                         || k_partition_prefix
                         || k_partition_name_default
                         || ')';

                write_log(k_module_name, k_user_name, k_package_name, 'CLEAN_BY_DROP_PARTITION', k_ll_info,
                          'Creating new Partition '
                          || v_partitionname
                          || ' with SQL: '
                          || v_sql);

                exec_no_err('CLEAN_BY_DROP_PARTITION', v_sql);
                select
                    max(to_date(replace(partition_name, k_partition_prefix, ''),
        'YYYYMMDD') + 1),
                    k_partition_prefix
                    || to_char(
                        max(to_date(replace(partition_name, k_partition_prefix, ''),
                            'YYYYMMDD') + 1),
                        'YYYYMMDD'
                    )
                into
                    v_partitiondate,
                    v_partitionname
                from
                    user_tab_partitions p  -- ALL_TAB_PARTITIONS
                where
                        p.table_name = k_table_name
                    and p.partition_name <> k_partition_prefix || k_partition_name_default;

            end loop;

         -- Recreate Indexes and Constraints
            create_indexes_and_constraints;

         -- Analyze
            write_log(k_module_name, k_user_name, k_package_name, 'CLEAN_BY_DROP_PARTITION', k_ll_info,
                      'Analyzing log table...');
            halo_db_util.analyze_table(k_table_name);

         -- Finish
            write_log(k_module_name, k_user_name, k_package_name, 'CLEAN_BY_DROP_PARTITION', k_ll_info,
                      'Finished analyzing, all cleaning done!');
        end if;  -- Working hours check
    exception
        when others then
            write_log(k_module_name, k_user_name, k_package_name, 'CLEAN_BY_DROP_PARTITION', k_ll_error,
                      'Error cleaning log table: '
                      || sqlerrm
                      || ' '
                      || dbms_utility.format_error_backtrace);
    end clean_by_drop_partition;

    procedure clean_by_delete is
        v_rows_affected       number := 0;
        v_rows_affected_total number;
        k_block_size          constant number := 10000;
    begin
        drop_indexes_and_constraints;

         -- Delete in blocks: DEBUG level
        write_log(k_module_name, k_user_name, k_package_name, 'CLEAN_BY_DELETE', k_ll_info,
                  'Starting CLEAN of log table for DEBUG level...');
        v_rows_affected_total := 0;
        loop
            v_rows_affected := 0;
            delete /*+ PARALLEL(L) NO_CPU_COSTING NO_STATEMENT_QUEUING */ from halo_db_log_syn l
            where
                ( l.log_level = k_ll_debug )
                and ( l.log_timestamp <= ( current_timestamp - k_keep_debug_days ) )
                and rownum < k_block_size;

            v_rows_affected := v_rows_affected + sql%rowcount;
            commit;
            write_log(k_module_name,
                      k_user_name,
                      k_package_name,
                      'CLEAN_BY_DELETE',
                      k_ll_debug,
                      'Cleaned '
                      || to_char(v_rows_affected)
                      || ' rows in a block at DEBUG level');

            v_rows_affected_total := v_rows_affected_total + v_rows_affected;
            exit when v_rows_affected = 0;
        end loop;

        write_log(k_module_name,
                  k_user_name,
                  k_package_name,
                  'CLEAN_BY_DELETE',
                  k_ll_info,
                  'Cleaned a total of '
                  || to_char(v_rows_affected_total)
                  || ' rows at DEBUG level');

         -- Delete in blocks: INFO level
        write_log(k_module_name, k_user_name, k_package_name, 'CLEAN_BY_DELETE', k_ll_info,
                  'Starting CLEAN of log table for INFO level...');
        v_rows_affected_total := 0;
        loop
            v_rows_affected := 0;
            delete /*+ PARALLEL(L) NO_CPU_COSTING NO_STATEMENT_QUEUING */ from halo_db_log_syn l
            where
                ( l.log_level = k_ll_info )
                and ( l.log_timestamp <= ( current_timestamp - k_keep_info_days ) )
                and rownum < k_block_size;

            v_rows_affected := v_rows_affected + sql%rowcount;
            commit;
            write_log(k_module_name,
                      k_user_name,
                      k_package_name,
                      'CLEAN_BY_DELETE',
                      k_ll_debug,
                      'Cleaned '
                      || to_char(v_rows_affected)
                      || ' rows in a block at INFO level');

            v_rows_affected_total := v_rows_affected_total + v_rows_affected;
            exit when v_rows_affected = 0;
        end loop;

        write_log(k_module_name,
                  k_user_name,
                  k_package_name,
                  'CLEAN_BY_DELETE',
                  k_ll_info,
                  'Cleaned a total of '
                  || to_char(v_rows_affected_total)
                  || ' rows at INFO level');

         -- Delete in blocks: WARN level
        write_log(k_module_name, k_user_name, k_package_name, 'CLEAN_BY_DELETE', k_ll_info,
                  'Starting CLEAN of log table for WARN level...');
        v_rows_affected_total := 0;
        loop
            v_rows_affected := 0;
            delete /*+ PARALLEL(L) NO_CPU_COSTING NO_STATEMENT_QUEUING */ from halo_db_log_syn l
            where
                ( l.log_level = k_ll_warn )
                and ( l.log_timestamp <= ( current_timestamp - k_keep_warn_days ) )
                and rownum < k_block_size;

            v_rows_affected := v_rows_affected + sql%rowcount;
            commit;
            write_log(k_module_name,
                      k_user_name,
                      k_package_name,
                      'CLEAN_BY_DELETE',
                      k_ll_debug,
                      'Cleaned '
                      || to_char(v_rows_affected)
                      || ' rows in a block at WARN level');

            v_rows_affected_total := v_rows_affected_total + v_rows_affected;
            exit when v_rows_affected = 0;
        end loop;

        write_log(k_module_name,
                  k_user_name,
                  k_package_name,
                  'CLEAN_BY_DELETE',
                  k_ll_info,
                  'Cleaned a total of '
                  || to_char(v_rows_affected_total)
                  || ' rows at WARN level');

         -- Delete in blocks: ERROR level
        write_log(k_module_name, k_user_name, k_package_name, 'CLEAN_BY_DELETE', k_ll_info,
                  'Starting CLEAN of log table for ERROR level...');
        v_rows_affected_total := 0;
        loop
            v_rows_affected := 0;
            delete /*+ PARALLEL(L) NO_CPU_COSTING NO_STATEMENT_QUEUING */ from halo_db_log_syn l
            where
                ( l.log_level = k_ll_error )
                and ( l.log_timestamp <= ( current_timestamp - k_keep_error_days ) )
                and rownum < k_block_size;

            v_rows_affected := v_rows_affected + sql%rowcount;
            commit;
            write_log(k_module_name,
                      k_user_name,
                      k_package_name,
                      'CLEAN_BY_DELETE',
                      k_ll_debug,
                      'Cleaned '
                      || to_char(v_rows_affected)
                      || ' rows in a block at ERROR level');

            v_rows_affected_total := v_rows_affected_total + v_rows_affected;
            exit when v_rows_affected = 0;
        end loop;

        write_log(k_module_name,
                  k_user_name,
                  k_package_name,
                  'CLEAN_BY_DELETE',
                  k_ll_info,
                  'Cleaned a total of '
                  || to_char(v_rows_affected_total)
                  || ' rows at ERROR level');

         -- Recreate Indexes and Constraints
        create_indexes_and_constraints;

         -- Analyze
        write_log(k_module_name, k_user_name, k_package_name, 'CLEAN_BY_DELETE', k_ll_info,
                  'Analyzing log table...');
        halo_db_util.analyze_table(k_table_name);
    exception
        when others then
            write_log(k_module_name, k_user_name, k_package_name, 'CLEAN_BY_DELETE', k_ll_error,
                      'Error cleaning log table: '
                      || sqlerrm
                      || ' '
                      || dbms_utility.format_error_backtrace);
    end clean_by_delete;

    procedure truncate_all is
    begin
      -- Begin
        write_log(k_module_name, k_user_name, k_package_name, 'TRUNCATE_ALL', k_ll_info,
                  'BEGIN');

      -- Truncate
        halo_db_util.truncate_and_analyze(k_table_name);

      -- Finish
        write_log(k_module_name, k_user_name, k_package_name, 'TRUNCATE_ALL', k_ll_info,
                  'END');
    exception
        when others then
            write_log(k_module_name, k_user_name, k_package_name, 'TRUNCATE_ALL', k_ll_error,
                      'Error truncating log table: '
                      || sqlerrm
                      || ' '
                      || dbms_utility.format_error_backtrace);
    end truncate_all;

    procedure clean is
        v_proceed boolean := true;
    begin
      -- Perform outside-hours check only if set in config
        if k_only_outside_hours then
         -- Only clean the log during non-working hours (in case the job is started during the day, or finishes late)
         -- The clean isn't important ... it can wait until the next day
            v_proceed :=
                case
                    when to_number(to_char(current_timestamp, 'hh24')) between k_working_hours_from and k_working_hours_to then
                        false
                    else
                        true
                end;

            write_log(k_module_name, k_user_name, k_package_name, 'CLEAN', k_ll_warn,
                      'Log cleaning skipped during working hours!');
        end if;

        if v_proceed then
         -- Set lock timeout to 10 mins
            halo_db_util.set_lock_timeout(p_wait_duration => 600);

         -- Commit to release locks
            commit;

         -- Do everything in parallel
         --HALO_DB_UTIL.FORCE_PARALLEL;

         --CLEAN_BY_DROP_PARTITION;  -- Cant afford EE
         --CLEAN_BY_DELETE;   -- Too slow
            clean_by_drop_old_table;

         -- Finish
            write_log(k_module_name, k_user_name, k_package_name, 'CLEAN', k_ll_info,
                      'Finished analyzing, all cleaning done!');
        else
         -- Skip
            write_log(k_module_name, k_user_name, k_package_name, 'CLEAN', k_ll_warn,
                      'Log cleaning skipped during working hours!');
        end if;  -- Working hours check
    end clean;

    procedure job_schedule is
    begin
      --HALO_DB_UTIL.JOB_SCHEDULE (k_JOB_NAME, k_JOB_STR, 'PLSQL_BLOCK');

      -- Drop any old job / Clean up old jobs
        for c_job in (
            select
                j.owner,
                j.job_name
            from
                all_scheduler_jobs j
            where
                ( upper(j.job_name) like upper('%DB_LOG%') )
                or ( upper(j.job_name) like upper('%'
                                                  || k_job_name || '%') )
                or ( upper(j.job_action) like '%'
                                              || k_job_str
                                              || '%' )
            order by
                j.owner,
                j.job_name
        ) loop
            begin
                dbms_output.put_line('Dropping scheduled job '
                                     || c_job.owner
                                     || '.'
                                     || c_job.job_name || '...');

                sys.dbms_scheduler.drop_job(job_name => c_job.owner
                                                        || '.'
                                                        || c_job.job_name);

            exception
                when others then
                    dbms_output.put_line('Error dropping scheduled job '
                                         || c_job.owner
                                         || '.'
                                         || c_job.job_name
                                         || ': '
                                         || sqlerrm
                                         || ' ' || dbms_utility.format_error_backtrace);
            end;
        end loop;

      -- Create Scheduled Job
        sys.dbms_scheduler.create_job(
            job_name        => k_user_name
                        || '.'
                        || k_job_name,
            start_date      => to_timestamp(to_char(
                trunc(current_date + 1),
                'RRRR/MM/DD'
            )
                                       || ' 03:00',
             'rrrr/mm/dd hh24:mi'),
            repeat_interval => 'FREQ=DAILY; BYHOUR=03',
            end_date        => null,
            job_class       => 'DEFAULT_JOB_CLASS',
            job_type        => 'PLSQL_BLOCK',
            job_action      => k_package_name || '.CLEAN;',
            comments        => 'Job created by Package '
                        || k_package_name
                        || ' on '
                        || to_char(current_timestamp, 'rrrrmmdd hh24:mi:ss')
        );

      -- Set tge attributes properly
        sys.dbms_scheduler.set_attribute(
            name      => k_user_name
                    || '.'
                    || k_job_name,
            attribute => 'RESTARTABLE',
            value     => false
        );

        sys.dbms_scheduler.set_attribute(
            name      => k_user_name
                    || '.'
                    || k_job_name,
            attribute => 'LOGGING_LEVEL',
            value     => sys.dbms_scheduler.logging_off
        );

        sys.dbms_scheduler.set_attribute_null(
            name      => k_user_name
                    || '.'
                    || k_job_name,
            attribute => 'MAX_FAILURES'
        );

        sys.dbms_scheduler.set_attribute_null(
            name      => k_user_name
                    || '.'
                    || k_job_name,
            attribute => 'MAX_RUNS'
        );

        sys.dbms_scheduler.set_attribute(
            name      => k_user_name
                    || '.'
                    || k_job_name,
            attribute => 'STOP_ON_WINDOW_CLOSE',
            value     => false
        );

        sys.dbms_scheduler.set_attribute(
            name      => k_user_name
                    || '.'
                    || k_job_name,
            attribute => 'JOB_PRIORITY',
            value     => 3
        );

        sys.dbms_scheduler.set_attribute_null(
            name      => k_user_name
                    || '.'
                    || k_job_name,
            attribute => 'SCHEDULE_LIMIT'
        );

        sys.dbms_scheduler.set_attribute(
            name      => k_user_name
                    || '.'
                    || k_job_name,
            attribute => 'AUTO_DROP',
            value     => false
        );

        sys.dbms_scheduler.set_attribute(
            name      => k_user_name
                    || '.'
                    || k_job_name,
            attribute => 'RESTART_ON_RECOVERY',
            value     => false
        );

        sys.dbms_scheduler.set_attribute(
            name      => k_user_name
                    || '.'
                    || k_job_name,
            attribute => 'RESTART_ON_FAILURE',
            value     => false
        );

        sys.dbms_scheduler.set_attribute(
            name      => k_user_name
                    || '.'
                    || k_job_name,
            attribute => 'STORE_OUTPUT',
            value     => true
        );

        sys.dbms_scheduler.enable(name => k_user_name
                                          || '.'
                                          || k_job_name);
    end job_schedule;

    procedure start_scheduled_job is
    begin
      --HALO_DB_UTIL.START_SCHEDULED_JOB ();

        dbms_scheduler.run_job(
            job_name            => k_job_name,
            use_current_session => false
        );
    end start_scheduled_job;

    procedure stop_scheduled_job is
    begin
      --HALO_DB_UTIL.STOP_SCHEDULED_JOB (k_JOB_NAME);

        dbms_scheduler.stop_job(
            job_name => k_job_name,
            force    => false
        );
    end stop_scheduled_job;

    procedure clean_background is
    begin
        write_log(k_module_name, k_user_name, k_package_name, 'CLEAN_BACKGROUND', k_ll_info,
                  'BEGIN');
        job_schedule;
        start_scheduled_job;
        write_log(k_module_name, k_user_name, k_package_name, 'CLEAN_BACKGROUND', k_ll_info,
                  'END');
    end clean_background;

end halo_db_logrotate;
/

