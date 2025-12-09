-- liquibase formatted sql
-- changeset HALODB:1764325030486 stripComments:false  logicalFilePath:HALO-Codebase\halodb\package_bodies\apex_db_util.sql
-- sqlcl_snapshot src/database/halodb/package_bodies/apex_db_util.sql:null:01bcee4cee799232323b2fab082db5cf415fd52b:create

create or replace package body halodb.apex_db_util as
/******************************************************************************
   NAME:       APEX_DB_UTIL
   PURPOSE:    Provides helper and utility functions, specific to using AWS/RDS/Apex

   REVISIONS:
   Ver   Date        Author   Description
   ----  ----------  -------  ------------------------------------
   1.0   2014/07/11  lomaxd   Created this package body
******************************************************************************/

   -- Write any log with Module, Package and Procedure names (PRIVATE)
    procedure write_log (
        p_modulename  in varchar2,
        p_packagename in varchar2,
        p_procname    in varchar2,
        p_loglevel    in number,
        p_logtext     varchar2
    ) is
    begin
        if k_disable_all_logging then
            if p_loglevel >= 4 then
                dbms_output.put_line('Module: '
                                     || p_modulename
                                     || ', Package: '
                                     || p_packagename
                                     || ', Procedure: '
                                     || p_procname
                                     || ', Level: '
                                     || to_char(p_loglevel)
                                     || ', Text: ' || p_logtext);

            end if;

        else
            halo_db_logger.write_log(p_modulename, k_user_name, p_packagename, p_procname, p_loglevel,
                                     p_logtext);
        end if;
    end write_log;

   -- Write any log with Package and Procedure names (PRIVATE)
    procedure write_log (
        p_packagename in varchar2,
        p_procname    in varchar2,
        p_loglevel    in number,
        p_logtext     varchar2
    ) is
    begin
        write_log(k_module_name, p_packagename, p_procname, p_loglevel, p_logtext);
    end write_log;

   -- Write any log with Procedure names (PRIVATE)
    procedure write_log (
        p_procname in varchar2,
        p_loglevel in number,
        p_logtext  varchar2
    ) is
    begin
        write_log(k_module_name, k_package_name, p_procname, p_loglevel, p_logtext);
    end write_log;
   
   -- ******************************************************************************/

    procedure log_error (
        p_procname in varchar2,
        p_logtext  varchar2
    ) is
    begin
        write_log(p_procname, halo_db_logger.k_ll_error, p_logtext);
    end log_error;

    procedure log_warn (
        p_procname in varchar2,
        p_logtext  varchar2
    ) is
    begin
        write_log(p_procname, halo_db_logger.k_ll_warn, p_logtext);
    end log_warn;

    procedure log_info (
        p_procname in varchar2,
        p_logtext  varchar2
    ) is
    begin
        write_log(p_procname, halo_db_logger.k_ll_info, p_logtext);
    end log_info;

    procedure log_debug (
        p_procname in varchar2,
        p_logtext  varchar2
    ) is
    begin
        write_log(p_procname, halo_db_logger.k_ll_debug, p_logtext);
    end log_debug;   

   -- ******************************************************************************/

    procedure disable_scheduler is
    begin
        write_log('DISABLE_SCHEDULER', halo_db_logger.k_ll_debug, 'Disabling Oracle Scheduler...');
        halo_db_util.exec_no_err(k_module_name, k_package_name, 'DISABLE_SCHEDULER', 'BEGIN SYS.DBMS_SCHEDULER.SET_SCHEDULER_ATTRIBUTE(''SCHEDULER_DISABLED'', ''TRUE''); END;;'
        );
      --HALO_DB_UTIL.EXEC_NO_ERR (k_MODULE_NAME, k_PACKAGE_NAME, 'DISABLE_SCHEDULER', 'ALTER SYSTEM SET JOB_QUEUE_PROCESSES=0;');  -- Not on RDS
      --HALO_DB_UTIL.EXEC_NO_ERR (k_MODULE_NAME, k_PACKAGE_NAME, 'DISABLE_SCHEDULER', 'BEGIN SYS.DBMS_JOB.SET_ENABLED(FALSE); END;;');  -- Not on RDS
    end disable_scheduler;

    procedure enable_scheduler is
    begin
        write_log('ENABLE_SCHEDULER', halo_db_logger.k_ll_debug, 'Enabling Oracle Scheduler...');
      --HALO_DB_UTIL.EXEC_NO_ERR (k_MODULE_NAME, k_PACKAGE_NAME, 'ENABLE_SCHEDULER', 'BEGIN SYS.DBMS_JOB.SET_ENABLED(TRUE); END;;');  -- Not on RDS
      --HALO_DB_UTIL.EXEC_NO_ERR (k_MODULE_NAME, k_PACKAGE_NAME, 'ENABLE_SCHEDULER', 'ALTER SYSTEM SET JOB_QUEUE_PROCESSES=2000;');  -- Not on RDS
        halo_db_util.exec_no_err(k_module_name, k_package_name, 'ENABLE_SCHEDULER', 'BEGIN SYS.DBMS_SCHEDULER.SET_SCHEDULER_ATTRIBUTE(''SCHEDULER_DISABLED'', ''FALSE''); END;;'
        );
    end enable_scheduler;

   -- APEX Version
    function get_clob_from_url (
        p_url varchar2
    ) return clob is
        l_response    clob;
        v_url         varchar2(2000 char);
        v_err_msg     varchar2(2000 char);
        v_result_code number;
    begin
      -- Check URL provided
        v_url := trim(p_url);
        if v_url is null then
            raise_application_error(k_ex_missing_parameters, 'GET_CLOB_FROM_URL: No URL provided!');
        end if;
      
      -- Clear any existing headers (headers are cached within the same session)
        apex_web_service.g_request_headers.delete();

      -- Make http request   
        l_response := apex_web_service.make_rest_request(
            p_url         => v_url,
            p_http_method => 'GET'
        );
        v_result_code := apex_web_service.g_status_code;
        if v_result_code <> 200 then
            raise_application_error(k_ex_missing_parameters - v_result_code,
                                    'GET_CLOB_FROM_URL: HTTP Code ('
                                    || to_char(v_result_code)
                                    || ') not OK: '
                                    || l_response);
        end if;

    exception
        when others then
            v_err_msg := sqlerrm
                         || chr(13)
                         || chr(10)
                         || dbms_utility.format_error_backtrace;

            write_log(k_module_name, k_package_name, 'GET_CLOB_FROM_URL', halo_db_logger.k_ll_warn, 'GET_CLOB_FROM_URL: Exception - ' || v_err_msg
            );
            raise;
    end get_clob_from_url;

   -- Requires Grant:   GRANT EXECUTE ON RDSADMIN.RDSADMIN_UTIL TO HALODB;
    procedure kill_session (
        p_sid    in number,
        p_serial in number
    ) is
        v_sql varchar2(32767 char);
    begin
        begin
            rdsadmin.rdsadmin_util.kill(
                sid    => p_sid,
                serial => p_serial,
                method => 'IMMEDIATE'
            );
         --v_sql := 'RDSADMIN.RDSADMIN_UTIL.KILL (SID => :1, SERIAL => :2, METHOD => ''IMMEDIATE'')';
         --EXECUTE IMMEDIATE v_sql USING p_SID, p_Serial;
        exception
            when others then
                write_log('KILL_SESSION',
                          halo_db_logger.k_ll_error,
                          'Error killing session using command: "'
                          || v_sql
                          || '" (IMMEDIATE); Exception occurred: '
                          || sqlerrm
                          || chr(13)
                          || chr(10)
                          || dbms_utility.format_error_backtrace);
        end;

        begin
            rdsadmin.rdsadmin_util.kill(
                sid    => p_sid,
                serial => p_serial,
                method => 'PROCESS'
            );
         --v_sql := 'RDSADMIN.RDSADMIN_UTIL.KILL (SID => :1, SERIAL => :2, METHOD => ''PROCESS'')';
         --EXECUTE IMMEDIATE v_sql USING p_SID, p_Serial;
        exception
            when others then
                write_log('KILL_SESSION',
                          halo_db_logger.k_ll_error,
                          'Error killing session using command: "'
                          || v_sql
                          || '" (PROCESS); Exception occurred: '
                          || sqlerrm
                          || chr(13)
                          || chr(10)
                          || dbms_utility.format_error_backtrace);
        end;

    end kill_session;

    procedure kill_all_sessions is

        v_my_sid    number;
        v_my_serial number;
        c_sess      sys_refcursor;
        type t_sess_rec is record (
                the_sid    number,
                the_serial number
        );
        v_sess_rec  t_sess_rec;
    begin
      -- Get My SID and My Serial#
        v_my_sid := halo_db_util.get_my_sid;
        v_my_serial := halo_db_util.get_my_serial;

      -- GRANT SELECT ON SYS.GV_$SESSION TO HALO;
      --S.SID || '','' || S.SERIAL# AS KILL_THIS
        open c_sess for '   SELECT S.SID AS THE_SID, S.SERIAL# AS THE_SERIAL'
                        || '   FROM   SYS.GV_$SESSION S'
                        || '   WHERE  S.TYPE != ''BACKGROUND'''
                        || '   AND (S.SID, S.SERIAL#) NOT IN (('
                        || to_char(v_my_sid)
                        || ', '
                        || to_char(v_my_serial)
                        || '))'
                        || '   ORDER BY'
                        || '      CASE USERNAME'
                        || '         WHEN ''HALO'' THEN ''1'''
                        || '         WHEN ''RDSADMIN'' THEN ''3'''
                        || '         WHEN ''INSIFEROOT'' THEN ''4'''
                        || '         WHEN ''SYSTEM'' THEN ''5'''
                        || '         WHEN ''SYS'' THEN ''6'''
                        || '         ELSE ''2:'' || USERNAME'
                        || '      END,'
                        || '      S.SQL_ID NULLS LAST';

      -- Kill ALL Sessions
        loop
            fetch c_sess into v_sess_rec;
            exit when c_sess%notfound;
            kill_session(
                p_sid    => v_sess_rec.the_sid,
                p_serial => v_sess_rec.the_serial
            );
        end loop;

        close c_sess;
    end kill_all_sessions;

    procedure unlock_page (
        p_num in number
    ) is
    begin
        halo_db_util.exec_no_err_commit(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'UNLOCK_PAGE',
            p_cmd         => 'DELETE FROM APEX_220200.WWV_FLOW_LOCK_PAGE WHERE OBJECT_ID = '
                     || to_char(p_num)
                     || ';'
        );
    end unlock_page;

    procedure recompile_me is
    begin
        log_debug(
            p_procname => 'RECOMPILE_ME',
            p_logtext  => 'Dummy log entry.  Ignore.'
        );
    end recompile_me;

end apex_db_util;
/

