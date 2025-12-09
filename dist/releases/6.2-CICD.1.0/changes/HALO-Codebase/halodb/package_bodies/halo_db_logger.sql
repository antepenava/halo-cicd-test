-- liquibase formatted sql
-- changeset HALODB:1764246618743 stripComments:false  logicalFilePath:HALO-Codebase\halodb\package_bodies\halo_db_logger.sql
-- sqlcl_snapshot src/database/halodb/package_bodies/halo_db_logger.sql:null:dc9a4e0fa2d849ed2812930a3730d49542a01bc0:create

create or replace package body halodb.halo_db_logger as
/******************************************************************************
   NAME:       HALO_DB_LOGGER OLTP branch
   AUTHOR:     David Lomax
   PURPOSE:    Write logging calls to the HALODB Back-end/Job log, in the HALODB Schema.
               Keep synchronised with the copy in HALO;
               -===*** except that this writes to HALODB_DB_LOG_SYN instead of HALO_DB_LOG_SYN ***===- 

   REVISIONS:
   Ver        Date        Author           Description
   ---------  ----------  ---------------  ------------------------------------
   3.0        2025/08/01  lomaxd           4. HLP-14614: Split out log rotation.  This pkg should be same as the HALO one now.
   2.2        2023/12/28  lomaxd           3. Added K_MAX_LOG_TEXT_LENGTH, and use TRIM_ELIPSIS to avoid crashing due to text too long
   2.1        2023/12/20  lomaxd           2. HLP-7521: Fix cause of hanging - revert config lookup for System Log Level - use constant it's safer and faster.
   2.0        2023/10/03  lomaxd           1. ProHalo cut-down version + naming fix.
******************************************************************************/

-- Copy into consuming code Package Specification:
--   -- Other
--   k_USER_NAME                   CONSTANT VARCHAR2(50 CHAR) := 'HALO';
--   k_MODULE_NAME                 CONSTANT VARCHAR2(50 CHAR) := 'MyModule';
--   k_PACKAGE_NAME                CONSTANT VARCHAR2(50 CHAR) := 'MYPACKAGE';

-- Copy into consuming code Package Body:
--
--   PROCEDURE LOG_ERROR (p_Procname IN VARCHAR2, p_LogText VARCHAR2) IS
--   BEGIN
--      HALO.HALO_DB_LOGGER.WRITE_LOG (k_MODULE_NAME, k_USER_NAME, k_PACKAGE_NAME, p_Procname, HALO.HALO_DB_LOGGER.K_LL_ERROR, p_LogText);
--   END LOG_ERROR;
--
--   PROCEDURE LOG_WARN (p_Procname IN VARCHAR2, p_LogText VARCHAR2) IS
--   BEGIN
--      HALO.HALO_DB_LOGGER.WRITE_LOG (k_MODULE_NAME, k_USER_NAME, k_PACKAGE_NAME, p_Procname, HALO.HALO_DB_LOGGER.K_LL_WARN, p_LogText);
--   END LOG_WARN;
--
--   PROCEDURE LOG_INFO (p_Procname IN VARCHAR2, p_LogText VARCHAR2) IS
--   BEGIN
--      HALO.HALO_DB_LOGGER.WRITE_LOG (k_MODULE_NAME, k_USER_NAME, k_PACKAGE_NAME, p_Procname, HALO.HALO_DB_LOGGER.K_LL_INFO, p_LogText);
--   END LOG_INFO;
--
--   PROCEDURE LOG_DEBUG (p_Procname IN VARCHAR2, p_LogText VARCHAR2) IS
--   BEGIN
--      HALO.HALO_DB_LOGGER.WRITE_LOG (k_MODULE_NAME, k_USER_NAME, k_PACKAGE_NAME, p_Procname, HALO.HALO_DB_LOGGER.K_LL_DEBUG, p_LogText);
--   END LOG_DEBUG;

    procedure recompile_me is
    begin
      -- Don't call other log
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

         -- === NOTE Use HALODB synonym for back-end job logging === --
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
        write_log(k_module_name,
                  k_user_name,
                  k_package_name,
                  'TEST',
                  halo.halo_db_logger.k_ll_debug,
                  'Test logging');
    end test;

end halo_db_logger;
/

