-- liquibase formatted sql
-- changeset HALODB:1764325192972 stripComments:false  logicalFilePath:HALO-Codebase\halodb\procedures\job_nightly.sql
-- sqlcl_snapshot src/database/halodb/procedures/job_nightly.sql:null:72257030a3142a73297e2445e624489adc4a73a4:create

create or replace procedure halodb.job_nightly is
/******************************************************************************
   NAME:       JOB_NIGHTLY
   PURPOSE:    Scheduled job to run jobs synchronously, one after another.

   REVISIONS:
   Ver        Date        Author           Description
   ---------  ----------  ---------------  ------------------------------------
   2.1		  2025/06/26  DH               CUST-839 backport
   2.0        2025/04/08  lomaxd           Call DDL_UTIL only in DSQL, for Gold/Val envs.
   1.9        2023/11/27  lomaxd           Added disabling of other jobs (HALOBOT).
   1.8        2023/10/03  lomaxd           ProHalo version.
   1.7        2023/08/22  lomaxd           Re-added Log Rotate before and after. 
   1.6        2023/07/14  lomaxd           Added DDL report.
   1.5        2023/04/20  lomaxd           Added Log rotation at both the beginning and end. 
   1.4        2023/04/17  lomaxd           Added Top Suggestions for MIR/Devices too. 
   1.3        2023/04/17  lomaxd           Added quick context index refresh. 
   1.2        2023/04/10  lomaxd           Added Top Suggestions as seperate task.
   1.1        2023/04/08  lomaxd           Added performance tweaks switch to turn off tweaks and indexes whilst data migration is underway
   1.0        2013/12/03  lomaxd           New nightly job to run jobs synchronously
******************************************************************************/

    k_disable_other_jobs_before constant boolean := true;
    k_run_db_log_rotate_before  constant boolean := true;
    k_run_performance_tweaks    constant boolean := true;
    k_parallel_enabled          constant boolean := false;
    k_run_ooh_meddra_load       constant boolean := false;
    k_run_ooh_whodd_load        constant boolean := false;
    k_run_pisp_rebuild          constant boolean := false;
    k_run_icsr_coding           constant boolean := false;
    k_run_icsr_top_suggestions  constant boolean := true;
    k_run_mir_top_suggestions   constant boolean := true;
    k_run_mir_coding            constant boolean := false;
    k_run_timeboxed_stats       constant boolean := true;
    k_run_etl_to_mart           constant boolean := false;
    k_run_ddl_report            constant boolean := true;
    k_run_db_log_rotate_after   constant boolean := true;
    k_enable_other_jobs_after   constant boolean := true;
    k_run_coding_every_day      constant boolean := true;
    k_run_coding_which_day      constant varchar2(10 char) := 'SAT';
    v_run_coding_today          boolean := false;

   -- *************************************************** UTILITY CODE ***************************************************

    procedure write_log (
        p_loglevel in number,
        p_text     in varchar2
    ) is
    begin
        halo_db_logger.write_log(null, 'HALO', null, 'JOB_NIGHTLY', p_loglevel,
                                 p_text);
    end write_log;

    procedure log_error (
        p_logtext varchar2
    ) is
    begin
        write_log(halo_db_logger.k_ll_error, p_logtext);
    end log_error;

    procedure log_warn (
        p_logtext varchar2
    ) is
    begin
        write_log(halo_db_logger.k_ll_warn, p_logtext);
    end log_warn;

    procedure log_info (
        p_logtext varchar2
    ) is
    begin
        write_log(halo_db_logger.k_ll_info, p_logtext);
    end log_info;

    procedure log_debug (
        p_logtext varchar2
    ) is
    begin
        write_log(halo_db_logger.k_ll_debug, p_logtext);
    end log_debug;

    procedure disable_other_jobs is
    begin
        log_debug('Disabling Scheduled jobs...');
        halo_db_util.disable_scheduled_jobs(
            p_pattern => null,
            p_force   => false,
            p_except  => 'SCHEDULE_JOB_NIGHTLY'
        );

        halo.halo_db_util.disable_scheduled_jobs(
            p_pattern => null,
            p_force   => false,
            p_except  => null
        );

        log_debug('Disabling Scheduled jobs...   ...done!');
    end disable_other_jobs;

    procedure enable_other_jobs is
    begin
        log_debug('Enabling Scheduled jobs...');
        halo.halo_db_util.enable_scheduled_job('AUTO_ASSIGN_CASES_JOB');
        halo.halo_db_util.enable_scheduled_job('CUSTOM_NOTIFICATIONS_BACKEND_JOB');
        halo.halo_db_util.enable_scheduled_job('GOM_CALCULATE_PRIORITY_JOB');
        halo.halo_db_util.enable_scheduled_job('GOM_CHECK_HALO_BOT_JOB_HEALTH_JOB');
        halo.halo_db_util.enable_scheduled_job('GOM_GET_TEXTRACT_FILES_JOB');
        halo.halo_db_util.enable_scheduled_job('GOM_IMPORT_E2B_JOB');
        halo.halo_db_util.enable_scheduled_job('GOM_REMOVE_EXPIRED_CASE_LOCKS_JOB');
        halo.halo_db_util.enable_scheduled_job('GOM_SCHEDULE_START_WORKFLOWS_JOB');
        halo.halo_db_util.enable_scheduled_job('HALOBOT');
        halo.halo_db_util.enable_scheduled_job('HALOBOT_PARALLEL');
        halo.halo_db_util.enable_scheduled_job('HALODUESOONTASKS');
        halo.halo_db_util.enable_scheduled_job('HALOESCALATIONMAILS');
        halo.halo_db_util.enable_scheduled_job('HALOMAIL');
        halo.halo_db_util.enable_scheduled_job('HALO_BACKEND_AUDIT_LOG_PROC');
        halo.halo_db_util.enable_scheduled_job('LITERATURE_SEARCH_GET_RESULTS');
        halo.halo_db_util.enable_scheduled_job('SDB_GET_ACTIONS_STATUS_JOB');
        halo.halo_db_util.enable_scheduled_job('SDB_GET_SUBMISSION_STATUS_JOB');
        halo.halo_db_util.enable_scheduled_job('SDB_TRANSFER_ATTACHMENTS_JOB');
        log_debug('Enabling Scheduled jobs...   ...done!');
    end enable_other_jobs;

   -- *************************************************** MAIN CODE ***************************************************
begin
    log_debug('BEGIN');

   -- Disabling other jobs helps reduce contention locking trouble
    if k_disable_other_jobs_before then
        disable_other_jobs;
    end if;

   -- Rotating the DB Log before starting the job helps keep logging together in the same partition/table
    if k_run_db_log_rotate_before then
        log_debug('Rotating DB log before starting nightly job (just in case)...');
        halo_db_logrotate.clean;
        log_info('Rotating DB log before starting nightly job (just in case)...   ...done!');
    end if;
   
   -- Do performance fixes beforehand (force parallel etc.)
    if k_run_performance_tweaks then
        log_info('Starting generic performance fixes HALO_DB_UTIL.PERFORMANCE_FIXES_BEFORE...');
        begin
            halo_db_util.refresh_tbl_domain_indexes(p_tablename => 'GOM_PROCESS_MASTER');   -- CUST-839
            halo_db_util.performance_fixes_before(true);
        exception
            when others then
                log_error('Unhandled Exception in HALO_DB_UTIL.PERFORMANCE_FIXES_BEFORE- '
                          || sqlerrm
                          || chr(13)
                          || chr(10) || dbms_utility.format_error_backtrace());
        end;

    end if;

   -- Out of Hours WHODD Load
    if k_run_ooh_whodd_load then
        log_info('Launching OOH MedDRA Load WHODD_LOAD_ROOT.DO_ALL...');
        begin
            whodd_load_root.do_all;
        exception
            when others then
                log_error('Unhandled Exception in OOH WHODD Load: '
                          || sqlerrm
                          || chr(13)
                          || chr(10) || dbms_utility.format_error_backtrace());
        end;

    end if;

   -- PI/SP Rebuild
    if k_run_pisp_rebuild then
        log_info('Launching PI/SP Rebuild procedure MPD_PI_SP_BULK.DO_ALL...');
        begin
            mpd_pi_sp_bulk.do_all;
        exception
            when others then
                log_error('Unhandled Exception in PI/SP Rebuild: '
                          || sqlerrm
                          || chr(13)
                          || chr(10) || dbms_utility.format_error_backtrace());

                raise;   -- If no PI/SP, we cannot code
        end;

    end if;

   -- Create any missing indexes
    if k_run_performance_tweaks then
        product_management_bulk.do_all_indexes;
        mpd_pi_sp_bulk.do_all_indexes;
    end if;
   
   -- Refresh PI/SP Indexes
    if ( not k_run_pisp_rebuild )
    or ( not k_run_performance_tweaks ) then
        log_info('Invoking quick refresh of PI Context Index...');
        mpd_pi_sp_bulk.do_idx_mpd_pi_ctx_refresh;
    end if;

   -- Should we run today?
    if k_run_coding_every_day then
        v_run_coding_today := true;
    else
        if to_char(current_date, 'DY') = k_run_coding_which_day then
            v_run_coding_today := true;
        end if;
    end if;

   -- Out of Hours MedDRA Load
    if k_run_ooh_meddra_load then
        log_info('Launching OOH MedDRA Load MEDDRA_LOAD_ROOT.DO_ALL...');
        begin
            meddra_load_root.do_all;
        exception
            when others then
                log_error('Unhandled Exception in OOH MedDRA Load: '
                          || sqlerrm
                          || chr(13)
                          || chr(10) || dbms_utility.format_error_backtrace());
        end;

    else
        log_info('Invoking quick refresh of MedDRA Context Index...');
        meddra_load_root.do_idx_refresh;
    end if;

   -- Do Coding - DWH blocked with Semaphore during this job
    if v_run_coding_today then

      -- Set semaphore
      -- TODO!

      -- ICSR Coding
        if k_run_icsr_coding then
            log_info('Launching ICSR Coding procedure ICSR_CODING_BULK.DO_ALL...');
            begin
                icsr_coding_bulk.do_all;
            exception
                when others then
                    log_error('Unhandled Exception in ICSR Coding: '
                              || sqlerrm
                              || chr(13)
                              || chr(10) || dbms_utility.format_error_backtrace());
            end;

        end if;

      -- MIR Coding
        if k_run_mir_coding then
            log_info('Launching MIR Coding procedure MIR_CODING_BULK.DO_ALL...');
            begin
                mir_coding_bulk.do_all;
            exception
                when others then
                    log_error('Unhandled Exception in MIR Coding: '
                              || sqlerrm
                              || chr(13)
                              || chr(10) || dbms_utility.format_error_backtrace());
            end;

        end if;

    end if;  -- Run Recoding today
   
   -- Timeboxed statistics
    if k_run_timeboxed_stats then
        log_info('Launching Gather Stats Timeboxed job HALO_DB_UTIL.GATHER_STATS_TIMEBOXED...');
        begin
            halo_db_util.gather_stats_timeboxed;
        exception
            when others then
                log_error('Unhandled Exception in Gather Stats Timeboxed job: '
                          || sqlerrm
                          || chr(13)
                          || chr(10) || dbms_utility.format_error_backtrace());
        end;

    end if;
   
   -- Do performance fixes afterwards (enable parallel etc.)
    if k_run_performance_tweaks then
        log_info('Starting generic performance fixes HALO_DB_UTIL.PERFORMANCE_FIXES_AFTER...');
        begin
            halo_db_util.performance_fixes_after(k_parallel_enabled);
        exception
            when others then
                log_error('Unhandled Exception in HALO_DB_UTIL.PERFORMANCE_FIXES_AFTER- '
                          || sqlerrm
                          || chr(13)
                          || chr(10) || dbms_utility.format_error_backtrace());
        end;

    end if;
      
   -- Run ETL
    if k_run_etl_to_mart then
        log_info('Launching ETL to Mart job xxx.DO_ALL...');
        begin
         -- TODO!
            null;
        exception
            when others then
                log_error('Unhandled Exception in ETL to Mart: '
                          || sqlerrm
                          || chr(13)
                          || chr(10) || dbms_utility.format_error_backtrace());
        end;

    end if;

   -- Process ICSR Top Suggestions
    if k_run_icsr_top_suggestions then
        log_info('Launching ICSR_CODING_BULK.DO_TOP_SUGGESTIONS...');
        begin
            icsr_coding_bulk.do_top_suggestions_substance;
            icsr_coding_bulk.do_top_suggestions_drug;
        exception
            when others then
                log_error('Unhandled Exception in ICSR_CODING_BULK.DO_TOP_SUGGESTIONS to Mart: '
                          || sqlerrm
                          || chr(13)
                          || chr(10) || dbms_utility.format_error_backtrace());
        end;

    end if;

   -- Process MIR Top Suggestions
    if k_run_mir_top_suggestions then
        log_info('Launching MIR_CODING_BULK.DO_TOP_SUGGESTIONS...');
        begin
            mir_coding_bulk.do_top_suggestions;
        exception
            when others then
                log_error('Unhandled Exception in MIR_CODING_BULK.DO_TOP_SUGGESTIONS to Mart: '
                          || sqlerrm
                          || chr(13)
                          || chr(10) || dbms_utility.format_error_backtrace());
        end;

    end if;

   -- Send DDL report
    if k_run_ddl_report then
      --DDL_UTIL.DO_REPORT;
        halo_db_util.exec_no_err(
            p_modulename  => null,
            p_packagename => null,
            p_procname    => 'JOB_NIGHTLY',
            p_cmd         => 'DDL_UTIL.DO_REPORT;'
        );
    end if;

   -- Rotating the DB Log after completing the job helps keep logging together in the same partition/table
    if k_run_db_log_rotate_after then
        log_debug('Rotating DB log after completion of nightly job...');
        halo_db_logrotate.clean;
        log_info('Rotating DB log after completion of nightly job...   ...done!');
    end if;

   -- Disabling other jobs helps reduce contention locking trouble - but reenable them afterwards!
    if k_enable_other_jobs_after then
        enable_other_jobs;
    end if;
    log_debug('END');
exception
    when others then
         -- Consider logging the error and then re-raise
        log_error('Unhandled Exception '
                  || sqlerrm
                  || chr(13)
                  || chr(10) || dbms_utility.format_error_backtrace());

         -- Disabling other jobs helps reduce contention locking trouble - but reenable them afterwards!
        if k_enable_other_jobs_after then
            enable_other_jobs;
        end if;
        raise;
end job_nightly;
/

