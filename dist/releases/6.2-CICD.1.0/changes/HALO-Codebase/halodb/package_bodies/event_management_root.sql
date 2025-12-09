-- liquibase formatted sql
-- changeset HALODB:1764325039588 stripComments:false  logicalFilePath:HALO-Codebase\halodb\package_bodies\event_management_root.sql
-- sqlcl_snapshot src/database/halodb/package_bodies/event_management_root.sql:null:160d3448791f2aa3c6a9ec5536403a755f453772:create

create or replace package body halodb.event_management_root is
/******************************************************************************
   NAME:       EVENT_MANAGEMENT_ROOT
   PURPOSE:    Bridges events in the Incident/Case vs. Product dictionary worlds.  Triggers for coding, etc.
               Also handle events from the front-end application.  Do not raise exceptions. 
               The idea of this package is to trigger knock-on effects based on events-raised.
               This package shouldn't contain logic in itself.  It's job is to just trigger and delegate.
   AUTHOR:     David Lomax
   
   Ver        Date        Author     Description
   ---------  ----------  ---------  ------------------------------------
   1.0        2024/02/26  lomaxd     1. Created this package
******************************************************************************/

   -- *************************************************** UTILITY CODE ***************************************************

    procedure write_log (
        p_procedurename in varchar2,
        p_loglevel      in number,
        p_text          in varchar2
    ) is
    begin
        halo_db_logger.write_log(k_module_name, k_user_name, k_package_name, p_procedurename, p_loglevel,
                                 p_text);
    end write_log;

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

    procedure recompile_me is
    begin
        log_debug(
            p_procname => 'RECOMPILE_ME',
            p_logtext  => 'Dummy log entry.  Ignore.'
        );
    end recompile_me;

   -- ******************************************************** NEW QUEUE STUFF FOR RUNNING KNOCK-ON UPDATES ASYNCHRONOUSLY (One by one) FROM A QUEUE *******************************************************

    procedure enable_job is
    begin
        halo_db_util.enable_scheduled_job(p_job_name => k_job_name);
    exception
        when others then
            log_error('ENABLE_JOB',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());
    end enable_job;

   -- Sets up the Oracle Scheduled job for the MPD Event Queue processor
    procedure create_job is
    begin
      --HALO_DB_UTIL.JOB_SCHEDULE (k_JOB_NAME, k_JOB_STR, 'PLSQL_BLOCK');

        halo_db_util.drop_scheduled_job(k_job_name);
        write_log('CREATE_JOB', halo_db_logger.k_ll_debug, 'Creating job: '
                                                           || k_job_name
                                                           || '...');
        dbms_scheduler.create_job(
            job_name        => k_job_name,
            job_type        => 'PLSQL_BLOCK',
            job_action      => k_job_str,
            repeat_interval => 'FREQ=DAILY;BYHOUR=7,8,9,10,11,12,13,14,15,16,17,18,19,20,21;BYMINUTE=0,5,10,15,20,25,30,35,40,45,50,55'
            ,
            end_date        => null,
            auto_drop       => false,
            enabled         => true,
            comments        => 'Job created by procedure EVENT_MANAGEMENT_ROOT.CREATE_JOB on ' || to_char(current_timestamp, 'rrrrmmddhh24miss'
            )
        );

    end create_job;

   -- Start the scheduled job
    procedure start_job is
        v_count number;
    begin
        log_debug(
            p_procname => 'START_JOB',
            p_logtext  => 'BEGIN'
        );

      -- Check if the job exists
        select
            count(1)
        into v_count
        from
            user_scheduler_jobs a
        where
            a.job_name = k_job_name;
      
      -- Job does not exist - create it!
        if v_count < 1 then
            log_info(
                p_procname => 'START_JOB',
                p_logtext  => 'MPD Events Scheduled job is missing - creating...'
            );
            create_job;
        end if;

      -- Check if the job is disabled - if so dont run
      -- Also dont run if its already running (next scheduled run will pick up the new record)
      -- Only start now if enabled and idle
        select
            count(1)
        into v_count
        from
            user_scheduler_jobs a
        where
                a.job_name = k_job_name
            and a.state = 'SCHEDULED';

      -- Safe to start the job?
        if v_count = 1 then
         -- Oracle (hopefully) prevents two instances running simultaneously.
         -- (It throws an exception when if its already running!)
            log_info(
                p_procname => 'START_JOB',
                p_logtext  => 'Triggering MPD Event Queue collection job!'
            );
            halo_db_util.start_scheduled_job(
                p_job_name         => k_job_name,
                p_raise_exceptions => false
            );
        else
            log_info(
                p_procname => 'START_JOB',
                p_logtext  => 'Skipping the MPD Event Queue collection job!  (Already running or disabled)'
            );
        end if;

        log_debug(
            p_procname => 'START_JOB',
            p_logtext  => 'END'
        );
    exception
        when others then
            log_error('START_JOB',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());
    end start_job;

   -- Stops a running job.
    procedure stop_job is
    begin
      --DBMS_SCHEDULER.STOP_JOB (JOB_NAME => k_JOB_NAME, FORCE => FALSE);
        halo_db_util.stop_scheduled_job(p_job_name => k_job_name);
    exception
        when others then
            log_error('STOP_JOB',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());
    end stop_job;

   -- Disabling disabled the scheduled nature of the job.  It can still be run manually.
    procedure disable_job is
    begin
        halo_db_util.disable_scheduled_job(p_job_name => k_job_name);
    exception
        when others then
            log_error('DISABLE_JOB',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());
    end disable_job;

   -- Disabled the scheduled job and stops the currently running one.
    procedure disable_and_stop_job is
    begin
        disable_job;
        stop_job;
    end disable_and_stop_job;

   -- Marks all unprocessed records as skip - so they will not be processed.
   -- This makes sense if bulk coding or other bulk activities are being done which supersede the event-driven ones.
    procedure clear_queue is
    begin
        update mpd_event_queue tgt
        set
            tgt.status = halo.event_management.k_queue_skipped
        where
            tgt.status = halo.event_management.k_queue_added;

        commit;
    exception
        when others then
            log_error('CLEAR_QUEUE',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());
    end clear_queue;

    procedure reprocess_failed as
        v_rows_affected number;
    begin
        log_debug(
            p_procname => 'REPROCESS_FAILED',
            p_logtext  => 'BEGIN Reprocess failed in queue'
        );

      -- Mark abandoned jobs as killed
        update mpd_event_queue tgt
        set
            tgt.status = halo.event_management.k_queue_added,
            tgt.start_date = null,
            tgt.end_date = null,
            tgt.result_code = null,
            tgt.result_msg = null
        where
            tgt.status in ( halo.event_management.k_queue_failed, halo.event_management.k_queue_skipped, halo.event_management.k_queue_killed
            );

        v_rows_affected := sql%rowcount;
        commit;
        if v_rows_affected > 0 then
            log_info(
                p_procname => 'REPROCESS_FAILED',
                p_logtext  => 'Marked '
                             || to_char(v_rows_affected)
                             || ' job for seemingly abandoned jobs as killed in the MPD_EVENT_QUEUE.'
            );
        end if;

      -- If the job is not running, we can start it immediately.
        start_job;
    end reprocess_failed;

    procedure force_reset as
        v_rows_affected number;
    begin
        log_debug(
            p_procname => 'FORCE_RESET',
            p_logtext  => 'BEGIN'
        );

      -- Stop and disable the job
        log_debug(
            p_procname => 'FORCE_RESET',
            p_logtext  => 'Stopping and disabling job...'
        );
        disable_job;
        stop_job;
        disable_job;
        log_info(
            p_procname => 'FORCE_RESET',
            p_logtext  => 'Stopping and disabling job...   ...done!'
        );

      -- Mark abandoned jobs as killed
        log_debug(
            p_procname => 'FORCE_RESET',
            p_logtext  => 'Resetting jobs...'
        );
        update mpd_event_queue tgt
        set
            tgt.status = halo.event_management.k_queue_added,
            tgt.start_date = null,
            tgt.end_date = null,
            tgt.result_code = null,
            tgt.result_msg = null
        where
            tgt.status in ( halo.event_management.k_queue_failed, halo.event_management.k_queue_skipped, halo.event_management.k_queue_killed
            , halo.event_management.k_queue_processing );  -- N.B. Resets processing as well
        v_rows_affected := sql%rowcount;
        commit;
        if v_rows_affected > 0 then
            log_info(
                p_procname => 'FORCE_RESET',
                p_logtext  => 'Reset '
                             || to_char(v_rows_affected)
                             || ' jobs in the MPD_EVENT_QUEUE.'
            );
        end if;

      -- If the job is not running, we can start it immediately.
        log_debug(
            p_procname => 'FORCE_RESET',
            p_logtext  => 'Renabling job...'
        );
        enable_job;
        log_debug(
            p_procname => 'FORCE_RESET',
            p_logtext  => 'Starting job...'
        );
        start_job;
    end force_reset;

   -- Process records sitting in the queue.  Single pass only.
   -- Intended to be called from the scheduled job only - so only ever one thread.
    procedure process_queue as
        v_count number;
    begin
        log_debug(
            p_procname => 'PROCESS_QUEUE',
            p_logtext  => 'BEGIN Polling queue'
        );

      -- While there is work to do...
        loop

         -- Check if there is anything in the queue
            select
                count(1)
            into v_count
            from
                mpd_event_queue q
            where
                q.status = halo.event_management.k_queue_added;

            exit when v_count = 0;

         -- Process per Tenant
            for c_ten in (
                select
                    q.entity_id,
                    min(q.added_date) as added_date
                from
                    mpd_event_queue q
                where
                    q.status = halo.event_management.k_queue_added
                group by
                    q.entity_id
                order by
                    min(q.added_date)
            ) loop
                log_debug(
                    p_procname => 'PROCESS_QUEUE',
                    p_logtext  => 'Processing Queue for Tenant '
                                 || to_char(c_ten.entity_id)
                                 || '...'
                );

            -- Switch to this Tenant
                prohalo_root.set_halo_entity_id(c_ten.entity_id);

            -- Process queue for this Tenant under HALO
                halo.event_management.process_queue;
                log_info(
                    p_procname => 'PROCESS_QUEUE',
                    p_logtext  => 'Processing Queue for Tenant '
                                 || to_char(c_ten.entity_id)
                                 || '...   ...done!'
                );

            end loop;   -- Each Tenant

         -- Free CPU a bit
            halo_db_util.sleep(10);
        end loop;

        log_debug(
            p_procname => 'PROCESS_QUEUE',
            p_logtext  => 'END Polling queue'
        );
    end process_queue;

end event_management_root;
/

