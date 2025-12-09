-- liquibase formatted sql
-- changeset HALO:1764324678547 stripComments:false  logicalFilePath:HALO-Codebase\halo\package_bodies\event_management.sql
-- sqlcl_snapshot src/database/halo/package_bodies/event_management.sql:null:33750f1a83c8cf73a1e75b2cbe720899787701d0:create

create or replace package body halo.event_management is
/******************************************************************************
   NAME:       EVENT_MANAGEMENT
   PURPOSE:    Bridges events in the Incident/Case vs. Product dictionary worlds.  Triggers for coding, etc.
               Also handle events from the front-end application.  Do not raise exceptions. 
               The idea of this package is to trigger knock-on effects based on events-raised.
               This package shouldn't contain logic in itself.  It's job is to just trigger and delegate.
   AUTHOR:     David Lomax
   
   Ver        Date        Author     Description
   ---------  ----------  ---------  ------------------------------------
   3.6        2024/11/06  LM         21. HLP-10845: k_Do_Medicine_Case_Coding_Async initialized to FALSE, in else statements calling ICSR_CODING.CODE_ICSR. k_Do_Medicine_Case_Coding_Async initialized to FALSE, in else statements calling ICSR_CODING.CODE_MIR
   3.5        2024/05/24  jaina      20. HLP-8978 changed PRODUCT_NULLIFIED wrapper for Apex.
   3.4        2024/02/27  lomaxd     19. HLP-7957: Nullification fixes.
   3.3        2024/02/26  lomaxd     18. Moved Scheduling/Queue management to HALODB.EVENT_MANAGEMENT_ROOT.
   3.2        2024/02/26  lomaxd     17. Fix for missing MPD Events Scheduled job - auto creation.
   3.1        2023/09/13  lomaxd     16. Added MPD_Message_ID as parameter to inbound calls throughout.  Pass it on to queued calls.
   3.0        2023/09/11  lomaxd     15. Overhaul.  Moved event-based coding invokations here from PRODUCT_MANAGEMENT.
   2.3        2023/04/16  lomaxd     14. HLP-5970: Fix PBG / NPCG not created.
   2.2        2023/04/16  lomaxd     13. Added all-events switch throughout.
   2.1        2023/02/13  lomaxd     12. Added events for MedDRA synonym create/nullify/denullify
   2.0        2023/02/09  lomaxd     11. HLP-2099: Added procedures for Substance Group APIs
   1.9        2022/11/05  lomaxd     10. Added missing Substance Created/Updated/Nullified events.
   1.8        2022/11/04  lomaxd     9. Added overloads for NULLIFY_UNSPECIFIC_TERM + DENULLIFY_UNSPECIFIC_TERM
   1.7        2022/10/27  lomaxd     8. Added missing Substance Group events for missing Automators!
   1.6        2022/10/17  lomaxd     7. HLP-2405: Disable coding for case ingestion.  Added ICSR_CREATED + MIR_CREATED which don't call coding.
   1.5        2022/07/29  lomaxd     6. HLP-1864: Added wrappers with Master_ID + Revision as parameters, to aid calling from automator function.
   1.4        2022/07/05  lomaxd     5. HLP-1464: Added PRODUCT_GRP_UNLINKED + PRODUCT_GRP_LINKED
   1.3        2022/07/05  lomaxd     4. HLP-1465: Added MP_LICENSE_UNLINKED + MP_LICENSE_LINKED
   1.2        2022/06/14  lomaxd     3. Added wrappers for Product Events, to use Master_ID + Revision
   1.1        2021/10/12  lomaxd     2. Added exception handler and logging
   1.0        2021/08/12  lomaxd     1. Created this package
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

    procedure add_to_queue (
        p_sql            in varchar2,
        p_mpd_message_id in number
    ) as

        pragma autonomous_transaction;
        v_pk  number;
        v_sql varchar2(4000 char) := trim(rtrim(
            trim(p_sql),
            ';'
        ))
                                     || ';';
    begin
        log_debug(
            p_procname => 'ADD_TO_QUEUE',
            p_logtext  => 'BEGIN'
        );
        if k_use_async_job then
 
         -- Insert the job into the queue table
            v_pk := seq_mpd_event_queue.nextval;
            insert /*+ NO_CPU_COSTING NO_STATEMENT_QUEUING */ into mpd_event_queue q (
                mpd_event_queue_id,
                mpd_message_id,
                added_date,
                job_sql,
                status
            ) values ( v_pk,
                       p_mpd_message_id,
                       current_timestamp,
                       trim(v_sql),
                       k_queue_added );

            log_debug(
                p_procname => 'ADD_TO_QUEUE',
                p_logtext  => 'Enqueued job '
                             || to_char(v_pk)
                             || ': '
                             || v_sql
            );

            commit;
 
         -- If the job is not running (oracle handles that), we can start it immediately.
            halodb.cross_schema.event_management_start_job;
        else
            halo_db_util.exec_no_err(
                p_modulename  => k_module_name,
                p_packagename => k_package_name,
                p_procname    => 'ADD_TO_QUEUE',
                p_cmd         => p_sql
            );
        end if;

        log_debug(
            p_procname => 'ADD_TO_QUEUE',
            p_logtext  => 'END'
        );
    end add_to_queue;
 
   -- Process records sitting in the queue.  Single pass only.
   -- Intended to be called from the scheduled job only - so only ever one thread.
    procedure process_queue as
        pragma autonomous_transaction;
        v_rows_affected number;
        v_err_code      number;
        v_err_msg       varchar2(4000 char);
    begin
        log_debug(
            p_procname => 'PROCESS_QUEUE',
            p_logtext  => 'BEGIN Polling queue'
        );
 
      -- Mark abandoned jobs as killed
        update mpd_event_queue tgt
        set
            tgt.status = k_queue_killed
        where
            tgt.status = k_queue_processing;

        v_rows_affected := sql%rowcount;
        commit;
        if v_rows_affected > 0 then
            log_info(
                p_procname => 'PROCESS_QUEUE',
                p_logtext  => 'Marked '
                             || to_char(v_rows_affected)
                             || ' seemingly abandoned jobs as killed in the MPD_EVENT_QUEUE.'
            );
        end if;
 
      -- Process pending jobs
        for c_job in (
            select
                mpd_event_queue_id,
                job_sql
            from
                mpd_event_queue q
            where
                q.status = k_queue_added
            order by
                mpd_event_queue_id
        ) loop
         -- Mark job as Processing
            update mpd_event_queue tgt
            set
                tgt.status = k_queue_processing,
                tgt.start_date = current_timestamp,
                tgt.end_date = null
            where
                    tgt.mpd_event_queue_id = c_job.mpd_event_queue_id
                and tgt.status = k_queue_added;

            v_rows_affected := sql%rowcount;
            commit;
            if v_rows_affected > 1 then
                log_warn(
                    p_procname => 'PROCESS_QUEUE',
                    p_logtext  => 'Marked '
                                 || to_char(v_rows_affected)
                                 || ' job as now in process!  Check MPD_EVENT_QUEUE_ID is unique.'
                );
            end if;
 
         -- Did we get the lock?
            if v_rows_affected = 1 then
 
            -- Execute the job synchronously
                log_info(
                    p_procname => 'PROCESS_QUEUE',
                    p_logtext  => 'Processing job '
                                 || to_char(c_job.mpd_event_queue_id)
                                 || ': '
                                 || c_job.job_sql
                );

                begin
                    execute immediate ( 'BEGIN '
                                        || c_job.job_sql || ' END;' );
 
               -- Mark job as Complete
                    update mpd_event_queue tgt
                    set
                        tgt.status = k_queue_completed,
                        tgt.end_date = current_timestamp,
                        tgt.result_code = null,
                        tgt.result_msg = null
                    where
                        tgt.mpd_event_queue_id = c_job.mpd_event_queue_id;

                    commit;
                    log_info(
                        p_procname => 'PROCESS_QUEUE',
                        p_logtext  => 'Job '
                                     || to_char(c_job.mpd_event_queue_id)
                                     || ' completed succesfully!'
                    );

                exception
                    when others then
                        v_err_code := sqlcode;
                        v_err_msg := sqlerrm
                                     || chr(13)
                                     || chr(10)
                                     || dbms_utility.format_error_backtrace();
                  -- Mark job as Failed
                        update mpd_event_queue tgt
                        set
                            tgt.status = k_queue_failed,
                            tgt.end_date = current_timestamp,
                            tgt.result_code = v_err_code,
                            tgt.result_msg = v_err_msg
                        where
                            tgt.mpd_event_queue_id = c_job.mpd_event_queue_id;

                        commit;
                        log_error(
                            p_procname => 'PROCESS_QUEUE',
                            p_logtext  => 'Job '
                                         || to_char(c_job.mpd_event_queue_id)
                                         || ' failed executing SQL: '
                                         || c_job.job_sql
                                         || chr(13)
                                         || chr(10)
                                         || v_err_msg
                        );

                end;

            else
                log_warn(
                    p_procname => 'PROCESS_QUEUE',
                    p_logtext  => 'Failed to lock job '
                                 || to_char(c_job.mpd_event_queue_id)
                                 || '.  Perhaps it was collected by another instance of the job.'
                );
            end if;

        end loop;  -- Each queued record

        log_debug(
            p_procname => 'PROCESS_QUEUE',
            p_logtext  => 'END Polling queue'
        );
    end process_queue;
 
   -- ******************************************************** ASYNCHRONOUSLY CALLED (QUEUEABLE) GENERIC TASKS *******************************************************
 
   -- Handle knock-on effects of creating a Term (code new terms!)
    procedure term_created_async (
        p_term in varchar2
    ) is
    begin
        log_debug('TERM_CREATED_ASYNC', 'BEGIN p_Term=' || p_term);
        if k_do_medicine_coding then
         -- Code ICSRs
            log_debug('TERM_CREATED_ASYNC', 'Triggering ICSR Coding by Term: ' || p_term);
            icsr_coding.code_by_reported_term(p_term => p_term);
        else
         -- Skip coding
            log_warn('TERM_CREATED_ASYNC', 'Handler TERM_CREATED_ASYNC is not calling ICSR Coding, because k_Do_Medicine_Coding is switched off!'
            );
        end if;

        if k_do_device_coding then
         -- Code MIRs
            log_debug('TERM_CREATED_ASYNC', 'Triggering MIR Coding by Term: ' || p_term);
            mir_coding.code_by_reported_device_term(p_term => p_term);
        else
         -- Skip coding
            log_warn('TERM_CREATED_ASYNC', 'Handler TERM_CREATED_ASYNC is not calling MIR Coding, because k_Do_Device_Coding is switched off!'
            );
        end if;

    exception
        when others then
            log_error('TERM_CREATED_ASYNC',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());
    end term_created_async;
 
   -- Handle knock-on effects of creating a Sci Ing. Group (code new terms!)
    procedure term_updated_async (
        p_old_term in varchar2,
        p_new_term in varchar2
    ) is
    begin
        log_debug('TERM_UPDATED_ASYNC', 'BEGIN p_Old_Term='
                                        || p_old_term
                                        || ', p_New_Term='
                                        || p_new_term);
 
      -- TODO: For now recode both terms
        term_created_async(p_term => p_old_term);
        term_created_async(p_term => p_new_term);
    end term_updated_async;
 
   -- Handle knock-on effects of nullifying a Term (uncode)
    procedure term_nullified_async (
        p_term in varchar2
    ) is
    begin
      -- TODO: For now recode the term
        term_created_async(p_term => p_term);
    end term_nullified_async;
 
   -- Handle knock-on effects of denullifying a Term (code)
    procedure term_denullified_async (
        p_term in varchar2
    ) is
    begin
      -- TODO: For now recode the term
        term_created_async(p_term => p_term);
    end term_denullified_async;
 
   -- ******************************************************** MAIN CODE *******************************************************
 
   -- *************************************************** MEDICINAL PRODUCTS ***************************************************
 
   -- Main
    procedure product_created (
        p_product_id     in number,
        p_mpd_message_id in number
    ) is
        v_term varchar2(4000 char);
    begin
        log_debug(
            p_procname => 'PRODUCT_CREATED',
            p_logtext  => 'BEGIN for p_Product_ID=' || to_char(p_product_id)
        );

        if k_do_all_events then
            product_management.product_created(p_product_id => p_product_id);
            if k_do_medicine_coding
            or k_do_device_coding then
            -- Do coding bits in a separate queue
            -- TODO: This should uncode and recode reports which were coded to this term!
 
            -- Get term
                select
                    upper(trim(gpm.master_title))
                into v_term
                from
                         mpd_mp mp
                    join gom_process_master gpm on mp.master_id = gpm.master_id
                                                   and mp.revision = gpm.revision
                where
                    mp.mpd_mp_id = p_product_id;

                add_to_queue(
                    p_sql            => 'EVENT_MANAGEMENT.TERM_CREATED_ASYNC (p_Term => '''
                             || v_term
                             || ''')',
                    p_mpd_message_id => p_mpd_message_id
                );

            end if;

        end if;

    end product_created;
 
   -- Wrapper for Apex
    procedure product_created (
        p_master_id in number,
        p_revision  in number
    ) is
        v_pk number;
    begin
        log_debug(
            p_procname => 'PRODUCT_CREATED',
            p_logtext  => 'BEGIN for p_Master_ID='
                         || to_char(p_master_id)
                         || ', p_Revision='
                         || to_char(p_revision)
        );

        v_pk := mpd_lookups.get_mp_id(
            p_master_id => p_master_id,
            p_revision  => p_revision
        );
        product_created(
            p_product_id     => v_pk,
            p_mpd_message_id => null
        );
    end product_created;
 
   -- Main
    procedure product_updated (
        p_product_id     in number,
        p_mpd_message_id in number
    ) is
        v_term varchar2(4000 char);
    begin
        log_debug(
            p_procname => 'PRODUCT_UPDATED',
            p_logtext  => 'BEGIN for p_Product_ID=' || to_char(p_product_id)
        );

        if k_do_all_events then
            product_management.product_updated(p_product_id => p_product_id);
            if k_do_medicine_coding
            or k_do_device_coding then
            -- Do coding bits in a separate queue
            -- TODO: This should uncode and recode reports which were coded to this term!
 
            -- Get term
                select
                    upper(trim(gpm.master_title))
                into v_term
                from
                         mpd_mp mp
                    join gom_process_master gpm on mp.master_id = gpm.master_id
                                                   and mp.revision = gpm.revision
                where
                    mp.mpd_mp_id = p_product_id;

                add_to_queue(
                    p_sql            => 'EVENT_MANAGEMENT.TERM_UPDATED_ASYNC (p_Term => '''
                             || v_term
                             || ''')',
                    p_mpd_message_id => p_mpd_message_id
                );

            end if;

        end if;

    end product_updated;
 
   -- Wrapper for Apex
    procedure product_updated (
        p_master_id in number,
        p_revision  in number
    ) is
        v_pk number;
    begin
        log_debug(
            p_procname => 'PRODUCT_UPDATED',
            p_logtext  => 'BEGIN for p_Master_ID='
                         || to_char(p_master_id)
                         || ', p_Revision='
                         || to_char(p_revision)
        );

        v_pk := mpd_lookups.get_mp_id(
            p_master_id => p_master_id,
            p_revision  => p_revision
        );
        product_updated(
            p_product_id     => v_pk,
            p_mpd_message_id => null
        );
    end product_updated;
 
   -- Main
    procedure product_nullified (
        p_product_id     in number,
        p_mpd_message_id in number
    ) is
        v_term varchar2(4000 char);
    begin
        log_debug(
            p_procname => 'PRODUCT_NULLIFIED',
            p_logtext  => 'BEGIN for p_Product_ID=' || to_char(p_product_id)
        );

        if k_do_all_events then
            product_management.product_nullified(p_product_id => p_product_id);
            if k_do_medicine_coding
            or k_do_device_coding then
            -- Do coding bits in a separate queue
            -- TODO: This should uncode and recode reports which were coded to this term!
 
            -- Get term
                select
                    upper(trim(gpm.master_title))
                into v_term
                from
                         mpd_mp mp
                    join gom_process_master gpm on mp.master_id = gpm.master_id
                                                   and mp.revision = gpm.revision
                where
                    mp.mpd_mp_id = p_product_id;

                add_to_queue(
                    p_sql            => 'EVENT_MANAGEMENT.TERM_NULLIFIED_ASYNC (p_Term => '''
                             || v_term
                             || ''')',
                    p_mpd_message_id => p_mpd_message_id
                );

            end if;

        end if;

    end product_nullified;
 
   -- Wrapper for Apex
    procedure product_nullified (
        p_master_id in number,
        p_revision  in number
    ) is
        v_pk number;
    begin
        log_debug(
            p_procname => 'PRODUCT_NULLIFIED',
            p_logtext  => 'BEGIN for p_Master_ID='
                         || to_char(p_master_id)
                         || ', p_Revision='
                         || to_char(p_revision)
        );

        v_pk := mpd_lookups.get_mp_id(
            p_master_id => p_master_id,
            p_revision  => p_revision
        );
        if v_pk is not null then
            product_nullified(
                p_product_id     => v_pk,
                p_mpd_message_id => null
            );
        end if;

    end product_nullified;
 
   -- Main
    procedure product_denullified (
        p_product_id     in number,
        p_mpd_message_id in number
    ) is
        v_term varchar2(4000 char);
    begin
        log_debug(
            p_procname => 'PRODUCT_DENULLIFIED',
            p_logtext  => 'BEGIN for p_Product_ID=' || to_char(p_product_id)
        );

        if k_do_all_events then
            product_management.product_denullified(p_product_id => p_product_id);
            if k_do_medicine_coding
            or k_do_device_coding then
            -- Do coding bits in a separate queue
            -- TODO: This should uncode and recode reports which were coded to this term!
 
            -- Get term
                select
                    upper(trim(gpm.master_title))
                into v_term
                from
                         mpd_mp mp
                    join gom_process_master gpm on mp.master_id = gpm.master_id
                                                   and mp.revision = gpm.revision
                where
                    mp.mpd_mp_id = p_product_id;

                add_to_queue(
                    p_sql            => 'EVENT_MANAGEMENT.TERM_CREATED_ASYNC (p_Term => '''
                             || v_term
                             || ''')',
                    p_mpd_message_id => p_mpd_message_id
                );

            end if;

        end if;

    end product_denullified;
 
   -- Wrapper for Apex
    procedure product_denullified (
        p_master_id in number,
        p_revision  in number
    ) is
        v_pk number;
    begin
        log_debug(
            p_procname => 'PRODUCT_DENULLIFIED',
            p_logtext  => 'BEGIN for p_Master_ID='
                         || to_char(p_master_id)
                         || ', p_Revision='
                         || to_char(p_revision)
        );

        v_pk := mpd_lookups.get_mp_id(
            p_master_id => p_master_id,
            p_revision  => p_revision
        );
        product_denullified(
            p_product_id     => v_pk,
            p_mpd_message_id => null
        );
    end product_denullified;
 
 
   -- *************************************************** DEVICES ***************************************************
   
   -- Main
    procedure device_created (
        p_device_id      in number,
        p_mpd_message_id in number
    ) is
        v_term varchar2(4000 char);
    begin
        log_debug(
            p_procname => 'DEVICE_CREATED',
            p_logtext  => 'BEGIN for p_Device_ID=' || to_char(p_device_id)
        );

        if k_do_all_events then
            product_management.device_created(p_device_id);
            if k_do_medicine_coding
            or k_do_device_coding then
            -- Do coding bits in a separate queue
            -- TODO: This should uncode and recode reports which were coded to this term!
 
            -- Get term
                select
                    upper(trim(gpm.master_title))
                into v_term
                from
                         mpd_device d
                    join gom_process_master gpm on d.master_id = gpm.master_id
                                                   and d.revision = gpm.revision
                where
                    d.mpd_device_id = p_device_id;

                add_to_queue(
                    p_sql            => 'EVENT_MANAGEMENT.TERM_CREATED_ASYNC (p_Term => '''
                             || v_term
                             || ''')',
                    p_mpd_message_id => p_mpd_message_id
                );

            end if;

        end if;

    end device_created;
   
   -- Wrapper for Apex
    procedure device_created (
        p_master_id in number,
        p_revision  in number
    ) is
        v_pk number;
    begin
        log_debug(
            p_procname => 'DEVICE_CREATED',
            p_logtext  => 'BEGIN for p_Master_ID='
                         || to_char(p_master_id)
                         || ', p_Revision='
                         || to_char(p_revision)
        );

        v_pk := mpd_lookups.get_device_id(
            p_master_id => p_master_id,
            p_revision  => p_revision
        );
        device_created(
            p_device_id      => v_pk,
            p_mpd_message_id => null
        );
    end device_created;
 
   -- Main
    procedure device_updated (
        p_device_id      in number,
        p_mpd_message_id in number
    ) is
        v_term varchar2(4000 char);
    begin
        log_debug(
            p_procname => 'DEVICE_UPDATED',
            p_logtext  => 'BEGIN for p_Device_ID=' || to_char(p_device_id)
        );

        if k_do_all_events then
            product_management.device_updated(p_device_id);
            if k_do_medicine_coding
            or k_do_device_coding then
            -- Do coding bits in a separate queue
            -- TODO: This should uncode and recode reports which were coded to this term!
 
            -- Get term
                select
                    upper(trim(gpm.master_title))
                into v_term
                from
                         mpd_device d
                    join gom_process_master gpm on d.master_id = gpm.master_id
                                                   and d.revision = gpm.revision
                where
                    d.mpd_device_id = p_device_id;

                add_to_queue(
                    p_sql            => 'EVENT_MANAGEMENT.TERM_UPDATED_ASYNC (p_Term => '''
                             || v_term
                             || ''')',
                    p_mpd_message_id => p_mpd_message_id
                );

            end if;

        end if;

    end device_updated;
 
   -- Wrapper for Apex
    procedure device_updated (
        p_master_id in number,
        p_revision  in number
    ) is
        v_pk number;
    begin
        log_debug(
            p_procname => 'DEVICE_UPDATED',
            p_logtext  => 'BEGIN for p_Master_ID='
                         || to_char(p_master_id)
                         || ', p_Revision='
                         || to_char(p_revision)
        );

        v_pk := mpd_lookups.get_device_id(
            p_master_id => p_master_id,
            p_revision  => p_revision
        );
        device_updated(
            p_device_id      => v_pk,
            p_mpd_message_id => null
        );
    end device_updated;
 
   -- Main
    procedure device_nullified (
        p_device_id      in number,
        p_mpd_message_id in number
    ) is
        v_term varchar2(4000 char);
    begin
        log_debug(
            p_procname => 'DEVICE_NULLIFIED',
            p_logtext  => 'BEGIN for p_Device_ID=' || to_char(p_device_id)
        );

        if k_do_all_events then
            product_management.device_nullified(p_device_id);
            if k_do_medicine_coding
            or k_do_device_coding then
            -- Do coding bits in a separate queue
            -- TODO: This should uncode and recode reports which were coded to this term!
 
            -- Get term
                select
                    upper(trim(gpm.master_title))
                into v_term
                from
                         mpd_device d
                    join gom_process_master gpm on d.master_id = gpm.master_id
                                                   and d.revision = gpm.revision
                where
                    d.mpd_device_id = p_device_id;

                add_to_queue(
                    p_sql            => 'EVENT_MANAGEMENT.TERM_NULLIFIED_ASYNC (p_Term => '''
                             || v_term
                             || ''')',
                    p_mpd_message_id => p_mpd_message_id
                );

            end if;

        end if;

    end device_nullified;
 
   -- Wrapper for Apex
    procedure device_nullified (
        p_master_id in number,
        p_revision  in number
    ) is
        v_pk number;
    begin
        log_debug(
            p_procname => 'DEVICE_NULLIFIED',
            p_logtext  => 'BEGIN for p_Master_ID='
                         || to_char(p_master_id)
                         || ', p_Revision='
                         || to_char(p_revision)
        );

        v_pk := mpd_lookups.get_device_id(
            p_master_id => p_master_id,
            p_revision  => p_revision
        );
        device_nullified(
            p_device_id      => v_pk,
            p_mpd_message_id => null
        );
    end device_nullified;
 
   -- Main
    procedure device_denullified (
        p_device_id      in number,
        p_mpd_message_id in number
    ) is
        v_term varchar2(4000 char);
    begin
        log_debug(
            p_procname => 'DEVICE_DENULLIFIED',
            p_logtext  => 'BEGIN for p_Device_ID=' || to_char(p_device_id)
        );

        if k_do_all_events then
            product_management.device_denullified(p_device_id);
            if k_do_medicine_coding
            or k_do_device_coding then
            -- Do coding bits in a separate queue
            -- TODO: This should uncode and recode reports which were coded to this term!
 
            -- Get term
                select
                    upper(trim(gpm.master_title))
                into v_term
                from
                         mpd_device d
                    join gom_process_master gpm on d.master_id = gpm.master_id
                                                   and d.revision = gpm.revision
                where
                    d.mpd_device_id = p_device_id;

                add_to_queue(
                    p_sql            => 'EVENT_MANAGEMENT.TERM_DENULLIFIED_ASYNC (p_Term => '''
                             || v_term
                             || ''')',
                    p_mpd_message_id => p_mpd_message_id
                );

            end if;

        end if;

    end device_denullified;
 
   -- Wrapper for Apex
    procedure device_denullified (
        p_master_id in number,
        p_revision  in number
    ) is
        v_pk number;
    begin
        log_debug(
            p_procname => 'DEVICE_DENULLIFIED',
            p_logtext  => 'BEGIN for p_Master_ID='
                         || to_char(p_master_id)
                         || ', p_Revision='
                         || to_char(p_revision)
        );

        v_pk := mpd_lookups.get_device_id(
            p_master_id => p_master_id,
            p_revision  => p_revision
        );
        device_denullified(
            p_device_id      => v_pk,
            p_mpd_message_id => null
        );
    end device_denullified;
 
   -- *************************************************** MEDICINAL PRODUCTS - DEVICE COMBINATIONS ***************************************************
   
   -- Main
    procedure product_device_comb_created (
        p_product_id     in number,
        p_device_id      in number,
        p_mpd_message_id in number
    ) is
        v_medicine_term varchar2(4000 char);
        v_device_term   varchar2(4000 char);
    begin
        log_debug(
            p_procname => 'PRODUCT_DEVICE_COMB_CREATED',
            p_logtext  => 'BEGIN for p_Product_ID='
                         || to_char(p_product_id)
                         || ', p_Device_ID='
                         || to_char(p_device_id)
        );

        if k_do_all_events then
            product_management.product_device_comb_created(
                p_product_id => p_product_id,
                p_device_id  => p_device_id
            );
            if k_do_medicine_coding
            or k_do_device_coding then
            -- Do coding bits in a separate queue
            -- TODO: This should uncode and recode reports which were coded to this term!
 
            -- Get Combination Product term
                select
                    upper(trim(gpm.master_title))
                into v_medicine_term
                from
                         mpd_mp mp
                    join gom_process_master gpm on mp.master_id = gpm.master_id
                                                   and mp.revision = gpm.revision
                where
                    mp.mpd_mp_id = p_product_id;
 
            -- Get Combination Product term
                select
                    upper(trim(gpm.master_title))
                into v_device_term
                from
                         mpd_device d
                    join gom_process_master gpm on d.master_id = gpm.master_id
                                                   and d.revision = gpm.revision
                where
                    d.mpd_device_id = p_device_id;

                add_to_queue(
                    p_sql            => 'EVENT_MANAGEMENT.TERM_CREATED_ASYNC (p_Term => '''
                             || v_medicine_term
                             || ''')',
                    p_mpd_message_id => p_mpd_message_id
                );

                add_to_queue(
                    p_sql            => 'EVENT_MANAGEMENT.TERM_CREATED_ASYNC (p_Term => '''
                             || v_device_term
                             || ''')',
                    p_mpd_message_id => p_mpd_message_id
                );

            end if;

        end if;

    end product_device_comb_created;      
 
   -- Wrapper
    procedure product_device_comb_created (
        p_product_master_id in number,
        p_product_revision  in number,
        p_device_master_id  in number,
        p_device_revision   in number
    ) is
        v_pk_mp     number;
        v_pk_device number;
    begin
        log_debug(
            p_procname => 'PRODUCT_DEVICE_COMB_CREATED',
            p_logtext  => 'BEGIN for p_Product_Master_ID='
                         || to_char(p_product_master_id)
                         || ', p_Product_Revision='
                         || to_char(p_product_revision)
                         || ', p_Device_Master_ID='
                         || to_char(p_device_master_id)
                         || ', p_Device_Revision='
                         || to_char(p_device_revision)
        );

        v_pk_mp := mpd_lookups.get_mp_id(
            p_master_id => p_product_master_id,
            p_revision  => p_product_revision
        );
        v_pk_device := mpd_lookups.get_device_id(
            p_master_id => p_device_master_id,
            p_revision  => p_device_revision
        );
        product_device_comb_created(
            p_product_id     => v_pk_mp,
            p_device_id      => v_pk_device,
            p_mpd_message_id => null
        );
    end product_device_comb_created;    
   
   -- Main
    procedure product_device_comb_updated (
        p_product_id     in number,
        p_device_id      in number,
        p_mpd_message_id in number
    ) is
        v_medicine_term varchar2(4000 char);
        v_device_term   varchar2(4000 char);
    begin
        log_debug(
            p_procname => 'PRODUCT_DEVICE_COMB_UPDATED',
            p_logtext  => 'BEGIN for p_Product_ID='
                         || to_char(p_product_id)
                         || ', p_Device_ID='
                         || to_char(p_device_id)
        );

        if k_do_all_events then
            product_management.product_device_comb_updated(
                p_product_id => p_product_id,
                p_device_id  => p_device_id
            );
            if k_do_medicine_coding
            or k_do_device_coding then
            -- Do coding bits in a separate queue
            -- TODO: This should uncode and recode reports which were coded to this term!
 
            -- Get Medicinal Product term
                select
                    upper(trim(gpm.master_title))
                into v_medicine_term
                from
                         mpd_mp mp
                    join gom_process_master gpm on mp.master_id = gpm.master_id
                                                   and mp.revision = gpm.revision
                where
                    mp.mpd_mp_id = p_product_id;
 
            -- Get Device Product term
                select
                    upper(trim(gpm.master_title))
                into v_device_term
                from
                         mpd_device d
                    join gom_process_master gpm on d.master_id = gpm.master_id
                                                   and d.revision = gpm.revision
                where
                    d.mpd_device_id = p_device_id;
 
            -- TODO: Change to updated with Old/New term values?
                add_to_queue(
                    p_sql            => 'EVENT_MANAGEMENT.TERM_UPDATED_ASYNC (p_Term => '''
                             || v_medicine_term
                             || ''')',
                    p_mpd_message_id => p_mpd_message_id
                );

                add_to_queue(
                    p_sql            => 'EVENT_MANAGEMENT.TERM_UPDATED_ASYNC (p_Term => '''
                             || v_device_term
                             || ''')',
                    p_mpd_message_id => p_mpd_message_id
                );

            end if;

        end if;

    end product_device_comb_updated;
 
   -- Wrapper
    procedure product_device_comb_updated (
        p_product_master_id in number,
        p_product_revision  in number,
        p_device_master_id  in number,
        p_device_revision   in number
    ) is
        v_pk_mp     number;
        v_pk_device number;
    begin
        log_debug(
            p_procname => 'PRODUCT_DEVICE_COMB_UPDATED',
            p_logtext  => 'BEGIN for p_Product_Master_ID='
                         || to_char(p_product_master_id)
                         || ', p_Product_Revision='
                         || to_char(p_product_revision)
                         || ', p_Device_Master_ID='
                         || to_char(p_device_master_id)
                         || ', p_Device_Revision='
                         || to_char(p_device_revision)
        );

        v_pk_mp := mpd_lookups.get_mp_id(
            p_master_id => p_product_master_id,
            p_revision  => p_product_revision
        );
        v_pk_device := mpd_lookups.get_device_id(
            p_master_id => p_device_master_id,
            p_revision  => p_device_revision
        );
        product_device_comb_updated(
            p_product_id     => v_pk_mp,
            p_device_id      => v_pk_device,
            p_mpd_message_id => null
        );
    end product_device_comb_updated;    
 
   -- Main
    procedure product_device_comb_nullified (
        p_product_id     in number,
        p_device_id      in number,
        p_mpd_message_id in number
    ) is
        v_medicine_term varchar2(4000 char);
        v_device_term   varchar2(4000 char);
    begin
        log_debug(
            p_procname => 'PRODUCT_DEVICE_COMB_NULLIFIED',
            p_logtext  => 'BEGIN for p_Product_ID='
                         || to_char(p_product_id)
                         || ', p_Device_ID='
                         || to_char(p_device_id)
        );

        if k_do_all_events then
            product_management.product_device_comb_nullified(
                p_product_id => p_product_id,
                p_device_id  => p_device_id
            );
            if k_do_medicine_coding
            or k_do_device_coding then
            -- Do coding bits in a separate queue
            -- TODO: This should uncode and recode reports which were coded to this term!
 
            -- Get Medicinal Product term
                select
                    upper(trim(gpm.master_title))
                into v_medicine_term
                from
                         mpd_mp mp
                    join gom_process_master gpm on mp.master_id = gpm.master_id
                                                   and mp.revision = gpm.revision
                where
                    mp.mpd_mp_id = p_product_id;
 
            -- Get Device Product term
                select
                    upper(trim(gpm.master_title))
                into v_device_term
                from
                         mpd_device d
                    join gom_process_master gpm on d.master_id = gpm.master_id
                                                   and d.revision = gpm.revision
                where
                    d.mpd_device_id = p_device_id;

                add_to_queue(
                    p_sql            => 'EVENT_MANAGEMENT.TERM_NULLIFIED_ASYNC (p_Term => '''
                             || v_medicine_term
                             || ''')',
                    p_mpd_message_id => p_mpd_message_id
                );

                add_to_queue(
                    p_sql            => 'EVENT_MANAGEMENT.TERM_NULLIFIED_ASYNC (p_Term => '''
                             || v_device_term
                             || ''')',
                    p_mpd_message_id => p_mpd_message_id
                );

            end if;

        end if;

    end product_device_comb_nullified;
 
   -- Wrapper
    procedure product_device_comb_nullified (
        p_product_master_id in number,
        p_product_revision  in number,
        p_device_master_id  in number,
        p_device_revision   in number
    ) is
        v_pk_mp     number;
        v_pk_device number;
    begin
        log_debug(
            p_procname => 'PRODUCT_DEVICE_COMB_NULLIFIED',
            p_logtext  => 'BEGIN for p_Product_Master_ID='
                         || to_char(p_product_master_id)
                         || ', p_Product_Revision='
                         || to_char(p_product_revision)
                         || ', p_Device_Master_ID='
                         || to_char(p_device_master_id)
                         || ', p_Device_Revision='
                         || to_char(p_device_revision)
        );

        v_pk_mp := mpd_lookups.get_mp_id(
            p_master_id => p_product_master_id,
            p_revision  => p_product_revision
        );
        v_pk_device := mpd_lookups.get_device_id(
            p_master_id => p_device_master_id,
            p_revision  => p_device_revision
        );
        product_device_comb_nullified(
            p_product_id     => v_pk_mp,
            p_device_id      => v_pk_device,
            p_mpd_message_id => null
        );
    end product_device_comb_nullified;
 
 
   -- *************************************************** Substances ***************************************************
 
   -- Call this when a new Substance has been created in MPD_SUBSTANCE
    procedure substance_created (
        p_substance_id   in number,
        p_mpd_message_id in number
    ) is
        v_term varchar2(4000 char);
    begin
        log_debug('SUBSTANCE_CREATED',
                  'BEGIN p_Substance_ID=' || to_char(p_substance_id));
        if k_do_all_events then
            product_management.substance_created(p_substance_id);
            if k_do_medicine_coding
            or k_do_device_coding then
            -- Do coding bits in a separate queue
            -- TODO: This should uncode and recode reports which were coded to this term!
 
            -- Get term
                select
                    upper(trim(s.substance_preferred_name))
                into v_term
                from
                    mpd_substance s
                where
                    s.mpd_substance_id = p_substance_id;

                add_to_queue(
                    p_sql            => 'EVENT_MANAGEMENT.TERM_CREATED_ASYNC (p_Term => '''
                             || v_term
                             || ''')',
                    p_mpd_message_id => p_mpd_message_id
                );

            end if;

        end if;

    end substance_created;   
 
   -- Call this when a Substance has been update in MPD_SUBSTANCE
    procedure substance_updated (
        p_substance_id   in number,
        p_mpd_message_id in number
    ) is
        v_term varchar2(4000 char);
    begin
        log_debug('SUBSTANCE_UPDATED',
                  'BEGIN p_Substance_ID=' || to_char(p_substance_id));
        if k_do_all_events then
            product_management.substance_updated(p_substance_id);
            if k_do_medicine_coding
            or k_do_device_coding then
            -- Do coding bits in a separate queue
            -- TODO: This should uncode and recode reports which were coded to this term!
 
            -- Get term
                select
                    upper(trim(s.substance_preferred_name))
                into v_term
                from
                    mpd_substance s
                where
                    s.mpd_substance_id = p_substance_id;

                add_to_queue(
                    p_sql            => 'EVENT_MANAGEMENT.TERM_UPDATED_ASYNC (p_Term => '''
                             || v_term
                             || ''')',
                    p_mpd_message_id => p_mpd_message_id
                );

            end if;

        end if;

    end substance_updated;   
 
   -- Call this when a Substance has been update in MPD_SUBSTANCE
    procedure substance_nullified (
        p_substance_id   in number,
        p_mpd_message_id in number
    ) is
        v_term varchar2(4000 char);
    begin
        log_debug('SUBSTANCE_NULLIFIED',
                  'BEGIN p_Substance_ID=' || to_char(p_substance_id));
        if k_do_all_events then
            product_management.substance_nullified(p_substance_id);
            if k_do_medicine_coding
            or k_do_device_coding then
            -- Do coding bits in a separate queue
            -- TODO: This should uncode and recode reports which were coded to this term!
 
            -- Get term
                select
                    upper(trim(s.substance_preferred_name))
                into v_term
                from
                    mpd_substance s
                where
                    s.mpd_substance_id = p_substance_id;

                add_to_queue(
                    p_sql            => 'EVENT_MANAGEMENT.TERM_NULLIFIED_ASYNC (p_Term => '''
                             || v_term
                             || ''')',
                    p_mpd_message_id => p_mpd_message_id
                );

            end if;

        end if;

    end substance_nullified;   
 
 
   -- *************************************************** Sources ***************************************************
 
   -- Call this when a new Source has been created in MPD_ST_SOURCE
    procedure source_created (
        p_source_id      in number,
        p_mpd_message_id in number
    ) is
    begin
        log_debug('SOURCE_CREATED',
                  'BEGIN p_Source_ID=' || to_char(p_source_id));
        if k_do_all_events then
            product_management.source_created(p_source_id);
        end if;
    end source_created;   
 
   -- Call this when a Source has been update in MPD_ST_SOURCE
    procedure source_updated (
        p_source_id      in number,
        p_mpd_message_id in number
    ) is
    begin
        log_debug('SOURCE_UPDATED',
                  'BEGIN p_Source_ID=' || to_char(p_source_id));
        if k_do_all_events then
            product_management.source_updated(p_source_id);
        end if;
    end source_updated;   
 
   -- Call this when a Source has been update in MPD_ST_SOURCE
    procedure source_nullified (
        p_source_id      in number,
        p_mpd_message_id in number
    ) is
    begin
        log_debug('SOURCE_NULLIFIED',
                  'BEGIN p_Source_ID=' || to_char(p_source_id));
        if k_do_all_events then
            product_management.source_nullified(p_source_id);
        end if;
    end source_nullified;   
 
 
   -- *************************************************** ORGANISATIONs ***************************************************
 
   -- Call this when a new ORGANISATION has been created in MPD_ST_ORGANISATION
    procedure organisation_created (
        p_organisation_id in number,
        p_revision        in number,
        p_mpd_message_id  in number
    ) is
    begin
        log_debug('ORGANISATION_CREATED',
                  'BEGIN p_Organisation_ID='
                  || to_char(p_organisation_id)
                  || ', p_Revision='
                  || to_char(p_revision));

        if k_do_all_events then
         --PRODUCT_MANAGEMENT.ORGANISATION_CREATED (p_Organisation_ID);
            null;
        end if;
    exception
        when others then
         -- Log Error
            log_error('ORGANISATION_CREATED',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            raise;
    end organisation_created;   
 
   -- Call this when a ORGANISATION has been update in MPD_ST_ORGANISATION
    procedure organisation_updated (
        p_organisation_id in number,
        p_revision        in number,
        p_mpd_message_id  in number
    ) is
    begin
        log_debug('ORGANISATION_UPDATED',
                  'BEGIN p_Organisation_ID='
                  || to_char(p_organisation_id)
                  || ', p_Revision='
                  || to_char(p_revision));

        if k_do_all_events then
         --PRODUCT_MANAGEMENT.ORGANISATION_UPDATED (p_Organisation_ID);
            null;
        end if;
    exception
        when others then
         -- Log Error
            log_error('ORGANISATION_UPDATED',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            raise;
    end organisation_updated;   
 
   -- Call this when a ORGANISATION has been update in MPD_ST_ORGANISATION
    procedure organisation_nullified (
        p_organisation_id in number,
        p_revision        in number,
        p_mpd_message_id  in number
    ) is
    begin
        log_debug('ORGANISATION_NULLIFIED',
                  'BEGIN p_Organisation_ID='
                  || to_char(p_organisation_id)
                  || ', p_Revision='
                  || to_char(p_revision));

        if k_do_all_events then
         --PRODUCT_MANAGEMENT.ORGANISATION_NULLIFIED (p_Organisation_ID);
            null;
        end if;
    exception
        when others then
         -- Log Error
            log_error('ORGANISATION_NULLIFIED',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            raise;
    end organisation_nullified;  
 
 
   -- *************************************************** Admin Routes ***************************************************
   
   -- Call this when a new Admin Route has been created in MPD_ST_ADMIN_ROUTE
    procedure admin_route_created (
        p_admin_route_id in number,
        p_mpd_message_id in number
    ) is
    begin
        log_debug('ADMIN_ROUTE_CREATED',
                  'BEGIN p_Admin_Route_ID=' || to_char(p_admin_route_id));
        if k_do_all_events then
            product_management.admin_route_created(p_admin_route_id);
        end if;
    end admin_route_created;   
 
   -- Call this when a Admin Route has been update in MPD_ST_ADMIN_ROUTE
    procedure admin_route_updated (
        p_admin_route_id in number,
        p_mpd_message_id in number
    ) is
    begin
        log_debug('ADMIN_ROUTE_UPDATED',
                  'BEGIN p_Admin_Route_ID=' || to_char(p_admin_route_id));
        if k_do_all_events then
            product_management.admin_route_updated(p_admin_route_id);
        end if;
    end admin_route_updated;   
 
   -- Call this when a Admin Route has been update in MPD_ST_ADMIN_ROUTE
    procedure admin_route_nullified (
        p_admin_route_id in number,
        p_mpd_message_id in number
    ) is
    begin
        log_debug('ADMIN_ROUTE_NULLIFIED',
                  'BEGIN p_Admin_Route_ID=' || to_char(p_admin_route_id));
        if k_do_all_events then
            product_management.admin_route_nullified(p_admin_route_id);
        end if;
    end admin_route_nullified;      
 
 
   -- *************************************************** Pharm Forms ***************************************************
   
   -- Call this when a new Pharm Form has been created in MPD_ST_PHARM_FORM
    procedure pharm_form_created (
        p_pharm_form_id  in number,
        p_mpd_message_id in number
    ) is
    begin
        log_debug('PHARM_FORM_CREATED',
                  'BEGIN p_Pharm_Form_ID=' || to_char(p_pharm_form_id));
        if k_do_all_events then
            product_management.pharm_form_created(p_pharm_form_id);
        end if;
    end pharm_form_created;   
 
   -- Call this when a Pharm Form has been update in MPD_ST_PHARM_FORM
    procedure pharm_form_updated (
        p_pharm_form_id  in number,
        p_mpd_message_id in number
    ) is
    begin
        log_debug('PHARM_FORM_UPDATED',
                  'BEGIN p_Pharm_Form_ID=' || to_char(p_pharm_form_id));
        if k_do_all_events then
            product_management.pharm_form_updated(p_pharm_form_id);
        end if;
    end pharm_form_updated;   
 
   -- Call this when a Pharm Form has been update in MPD_ST_PHARM_FORM
    procedure pharm_form_nullified (
        p_pharm_form_id  in number,
        p_mpd_message_id in number
    ) is
    begin
        log_debug('PHARM_FORM_NULLIFIED',
                  'BEGIN p_Pharm_Form_ID=' || to_char(p_pharm_form_id));
        if k_do_all_events then
            product_management.pharm_form_nullified(p_pharm_form_id);
        end if;
    end pharm_form_nullified;
 
 
   -- *************************************************** ATCs ***************************************************
 
   -- Call this when a new ATC has been created in MPD_ST_ATC
    procedure atc_created (
        p_atc_id         in number,
        p_mpd_message_id in number
    ) is
    begin
        log_debug('ATC_CREATED',
                  'BEGIN p_ATC_ID=' || to_char(p_atc_id));
        if k_do_all_events then
            product_management.atc_created(p_atc_id);
        end if;
    end atc_created;   
 
   -- Call this when a ATC has been update in MPD_ST_ATC
    procedure atc_updated (
        p_atc_id         in number,
        p_mpd_message_id in number
    ) is
    begin
        log_debug('ATC_UPDATED',
                  'BEGIN p_ATC_ID=' || to_char(p_atc_id));
        if k_do_all_events then
            product_management.atc_updated(p_atc_id);
        end if;
    end atc_updated;   
 
   -- Call this when a ATC has been update in MPD_ST_ATC
    procedure atc_nullified (
        p_atc_id         in number,
        p_mpd_message_id in number
    ) is
    begin
        log_debug('ATC_NULLIFIED',
                  'BEGIN p_ATC_ID=' || to_char(p_atc_id));
        if k_do_all_events then
            product_management.atc_nullified(p_atc_id);
        end if;
    end atc_nullified;   
 
 
   -- *************************************************** MFLs ***************************************************
 
   -- Call this when a new MFL has been created in MPD_ST_MFL
    procedure mfl_created (
        p_mfl_id         in number,
        p_mpd_message_id in number
    ) is
    begin
        log_debug('MFL_CREATED',
                  'BEGIN p_MFL_ID=' || to_char(p_mfl_id));
        if k_do_all_events then
            product_management.mfl_created(p_mfl_id);
        end if;
    end mfl_created;   
 
   -- Call this when a MFL has been update in MPD_ST_MFL
    procedure mfl_updated (
        p_mfl_id         in number,
        p_mpd_message_id in number
    ) is
    begin
        log_debug('MFL_UPDATED',
                  'BEGIN p_MFL_ID=' || to_char(p_mfl_id));
        if k_do_all_events then
            product_management.mfl_updated(p_mfl_id);
        end if;
    end mfl_updated;   
 
   -- Call this when a MFL has been update in MPD_ST_MFL
    procedure mfl_nullified (
        p_mfl_id         in number,
        p_mpd_message_id in number
    ) is
    begin
        log_debug('MFL_NULLIFIED',
                  'BEGIN p_MFL_ID=' || to_char(p_mfl_id));
        if k_do_all_events then
            product_management.mfl_nullified(p_mfl_id);
        end if;
    end mfl_nullified;   
 
 
   -- *************************************************** Licenses ***************************************************

    procedure license_created (
        p_license_id     in number,
        p_mpd_message_id in number
    ) is
    begin
        log_debug('LICENSE_CREATED',
                  'BEGIN p_License_ID=' || to_char(p_license_id));
        if k_do_all_events then
            product_management.license_created(p_license_id);
        end if;
    end license_created;
 
   -- Wrapper for Apex
    procedure license_created (
        p_master_id in number,
        p_revision  in number
    ) is
        v_pk number;
    begin
        log_debug('LICENSE_CREATED',
                  'BEGIN p_Master_ID='
                  || to_char(p_master_id)
                  || ', p_Revision='
                  || to_char(p_revision));

        v_pk := mpd_lookups.get_license_id(
            p_master_id => p_master_id,
            p_revision  => p_revision
        );
        license_created(
            p_license_id     => v_pk,
            p_mpd_message_id => null
        );
    end license_created;

    procedure license_updated (
        p_license_id     in number,
        p_mpd_message_id in number
    ) is
    begin
        log_debug('LICENSE_UPDATED',
                  'BEGIN p_License_ID=' || to_char(p_license_id));
        if k_do_all_events then
            product_management.license_updated(p_license_id);
        end if;
    end license_updated;
 
   -- Wrapper for Apex
    procedure license_updated (
        p_master_id in number,
        p_revision  in number
    ) is
        v_pk number;
    begin
        log_debug('LICENSE_UPDATED',
                  'BEGIN p_Master_ID='
                  || to_char(p_master_id)
                  || ', p_Revision='
                  || to_char(p_revision));

        v_pk := mpd_lookups.get_license_id(
            p_master_id => p_master_id,
            p_revision  => p_revision
        );
        license_updated(
            p_license_id     => v_pk,
            p_mpd_message_id => null
        );
    end license_updated;

    procedure license_nullified (
        p_license_id     in number,
        p_mpd_message_id in number
    ) is
    begin
        log_debug('LICENSE_NULLIFIED',
                  'BEGIN p_License_ID=' || to_char(p_license_id));
        if k_do_all_events then
            product_management.license_nullified(p_license_id);
        end if;
    end license_nullified;
 
   -- Wrapper for Apex
    procedure license_nullified (
        p_master_id in number,
        p_revision  in number
    ) is
        v_pk number;
    begin
        log_debug('LICENSE_NULLIFIED',
                  'BEGIN p_Master_ID='
                  || to_char(p_master_id)
                  || ', p_Revision='
                  || to_char(p_revision));

        v_pk := mpd_lookups.get_license_id(
            p_master_id => p_master_id,
            p_revision  => p_revision
        );
        license_nullified(
            p_license_id     => v_pk,
            p_mpd_message_id => null
        );
    end license_nullified;

    procedure license_denullified (
        p_license_id     in number,
        p_mpd_message_id in number
    ) is
    begin
        log_debug('LICENSE_DENULLIFIED',
                  'BEGIN p_License_ID=' || to_char(p_license_id));
        if k_do_all_events then
            product_management.license_denullified(p_license_id);
        end if;
    end license_denullified;
 
   -- Wrapper for Apex
    procedure license_denullified (
        p_master_id in number,
        p_revision  in number
    ) is
        v_pk number;
    begin
        log_debug('LICENSE_DENULLIFIED',
                  'BEGIN p_Master_ID='
                  || to_char(p_master_id)
                  || ', p_Revision='
                  || to_char(p_revision));

        v_pk := mpd_lookups.get_license_id(
            p_master_id => p_master_id,
            p_revision  => p_revision
        );
        license_denullified(
            p_license_id     => v_pk,
            p_mpd_message_id => null
        );
    end license_denullified;

    procedure mp_license_linked (
        p_license_master_id in number,
        p_mpd_mp_master_id  in number,
        p_mpd_message_id    in number
    ) is
    begin
        log_debug('MP_LICENSE_LINKED',
                  'BEGIN p_LICENSE_MASTER_ID='
                  || to_char(p_license_master_id)
                  || ', p_MPD_MP_MASTER_ID='
                  || to_char(p_mpd_mp_master_id));

        if k_do_all_events then
            product_management.mp_license_linked(p_license_master_id, p_mpd_mp_master_id);
        end if;
    end mp_license_linked;

    procedure mp_license_unlinked (
        p_license_master_id in number,
        p_mpd_mp_master_id  in number,
        p_mpd_message_id    in number
    ) is
    begin
        log_debug('MP_LICENSE_UNLINKED',
                  'BEGIN p_LICENSE_MASTER_ID='
                  || to_char(p_license_master_id)
                  || ', p_MPD_MP_MASTER_ID='
                  || to_char(p_mpd_mp_master_id));

        if k_do_all_events then
            product_management.mp_license_unlinked(p_license_master_id, p_mpd_mp_master_id);
        end if;
    end mp_license_unlinked;
 
 
   -- *************************************************** Product Groups (Manual PI) ***************************************************
 
   -- HLP-5970: Product Group Created (master proc)
    procedure product_grp_created (
        p_mp_group_id    in number,
        p_mpd_message_id in number
    ) is
        v_term varchar2(4000 char);
    begin
        log_debug('PRODUCT_GRP_CREATED',
                  'BEGIN p_MP_Group_ID=' || to_char(p_mp_group_id));
        if k_do_all_events then
            product_management.product_grp_created(p_mp_group_id => p_mp_group_id);
            if k_do_medicine_coding
            or k_do_device_coding then
            -- Get term
                select
                    gpm.master_title
                into v_term
                from
                         mpd_mp_group g
                    join gom_process_master gpm on g.master_id = gpm.master_id
                                                   and g.revision = gpm.revision
                where
                    g.mpd_mp_group_id = p_mp_group_id;

                if k_do_medicine_coding then
               -- Code ICSRs
                    icsr_coding.code_by_reported_term(p_term => v_term);
                else
               -- Skip coding
                    log_warn('PRODUCT_GRP_CREATED', 'Handler PRODUCT_GRP_CREATED is not calling ICSR Coding, because k_Do_Medicine_Coding is switched off!'
                    );
                end if;

                if k_do_device_coding then
                    mir_coding.code_by_reported_device_term(p_term => v_term);
                else
               -- Skip coding
                    log_warn('PRODUCT_GRP_CREATED', 'Handler PRODUCT_GRP_CREATED is not calling MIR Coding, because k_Do_Device_Coding is switched off!'
                    );
                end if;

                if k_do_medicine_coding
                or k_do_device_coding then
               -- Do coding bits in a separate queue
               -- TODO: This should uncode and recode reports which were coded to this term!
 
               -- Get term
                    select
                        upper(trim(gpm.master_title))
                    into v_term
                    from
                             mpd_mp_group g
                        join gom_process_master gpm on g.master_id = gpm.master_id
                                                       and g.revision = gpm.revision
                    where
                        g.mpd_mp_group_id = p_mp_group_id;

                    add_to_queue(
                        p_sql            => 'EVENT_MANAGEMENT.TERM_CREATED_ASYNC (p_Term => '''
                                 || v_term
                                 || ''')',
                        p_mpd_message_id => p_mpd_message_id
                    );

                end if;

            end if;

        end if;

    end product_grp_created;
 
   -- HLP-5970: Wrapper
   -- Wrapper for Apex
    procedure product_grp_created (
        p_master_id in number,
        p_revision  in number
    ) is
        v_pk number;
    begin
        log_debug('PRODUCT_GRP_CREATED',
                  'BEGIN p_Master_ID='
                  || to_char(p_master_id)
                  || ', p_Revision='
                  || to_char(p_revision));
 
      -- Get PK
--      SELECT G.MPD_MP_GROUP_ID
--      INTO   v_pk
--      FROM   MPD_MP_GROUP G
--      WHERE  G.MASTER_ID = p_Master_ID
--      AND    G.REVISION = p_Revision;
        v_pk := mpd_lookups.get_mp_group_id(
            p_master_id => p_master_id,
            p_revision  => p_revision
        );
        product_grp_created(
            p_mp_group_id    => v_pk,
            p_mpd_message_id => null
        );
    end product_grp_created;
 
   -- HLP-5970: Product Group Updated
    procedure product_grp_updated (
        p_mp_group_id    in number,
        p_mpd_message_id in number
    ) is
        v_term varchar2(4000 char);
    begin
        log_debug('PRODUCT_GRP_UPDATED',
                  'BEGIN p_MP_Group_ID=' || to_char(p_mp_group_id));
        if k_do_all_events then
            product_management.product_grp_updated(p_mp_group_id => p_mp_group_id);
            if k_do_medicine_coding
            or k_do_device_coding then
            -- Do coding bits in a separate queue
            -- TODO: This should uncode and recode reports which were coded to this term!
 
            -- Get term
                select
                    upper(trim(gpm.master_title))
                into v_term
                from
                         mpd_mp_group g
                    join gom_process_master gpm on g.master_id = gpm.master_id
                                                   and g.revision = gpm.revision
                where
                    g.mpd_mp_group_id = p_mp_group_id;

                add_to_queue(
                    p_sql            => 'EVENT_MANAGEMENT.TERM_UPDATED_ASYNC (p_Term => '''
                             || v_term
                             || ''')',
                    p_mpd_message_id => p_mpd_message_id
                );

            end if;

        end if;

    end product_grp_updated;
 
   -- HLP-5970: Wrapper
   -- Wrapper for Apex
    procedure product_grp_updated (
        p_master_id in number,
        p_revision  in number
    ) is
        v_pk number;
    begin
        log_debug('PRODUCT_GRP_UPDATED',
                  'BEGIN p_Master_ID='
                  || to_char(p_master_id)
                  || ', p_Revision='
                  || to_char(p_revision));
 
      -- Get PK
--      SELECT G.MPD_MP_GROUP_ID
--      INTO   v_pk
--      FROM   MPD_MP_GROUP G
--      WHERE  G.MASTER_ID = p_Master_ID
--      AND    G.REVISION = p_Revision;
        v_pk := mpd_lookups.get_mp_group_id(
            p_master_id => p_master_id,
            p_revision  => p_revision
        );
        product_grp_updated(
            p_mp_group_id    => v_pk,
            p_mpd_message_id => null
        );
    end product_grp_updated;
 
   -- HLP-5970
    procedure product_grp_nullified (
        p_mp_group_id    in number,
        p_mpd_message_id in number
    ) is
        v_term varchar2(4000 char);
    begin
        log_debug('PRODUCT_GRP_NULLIFIED',
                  'BEGIN p_MP_Group_ID=' || to_char(p_mp_group_id));
        if k_do_all_events then
            product_management.product_grp_nullified(p_mp_group_id => p_mp_group_id);
            if k_do_medicine_coding
            or k_do_device_coding then
            -- Do coding bits in a separate queue
            -- TODO: This should uncode and recode reports which were coded to this term!
 
            -- Get term
                select
                    upper(trim(gpm.master_title))
                into v_term
                from
                         mpd_mp_group g
                    join gom_process_master gpm on g.master_id = gpm.master_id
                                                   and g.revision = gpm.revision
                where
                    g.mpd_mp_group_id = p_mp_group_id;

                add_to_queue(
                    p_sql            => 'EVENT_MANAGEMENT.TERM_NULLIFIED_ASYNC (p_Term => '''
                             || v_term
                             || ''')',
                    p_mpd_message_id => p_mpd_message_id
                );

            end if;

        end if;

    end product_grp_nullified;
 
   -- Wrapper for Apex
    procedure product_grp_nullified (
        p_master_id in number,
        p_revision  in number
    ) is
        v_pk number;
    begin
        log_debug('PRODUCT_GRP_NULLIFIED',
                  'BEGIN p_Master_ID='
                  || to_char(p_master_id)
                  || ', p_Revision='
                  || to_char(p_revision));
 
      -- Get PK
--      SELECT G.MPD_MP_GROUP_ID
--      INTO   v_pk
--      FROM   MPD_MP_GROUP G
--      WHERE  G.MASTER_ID = p_Master_ID
--      AND    G.REVISION = p_Revision;
        v_pk := mpd_lookups.get_mp_group_id(
            p_master_id => p_master_id,
            p_revision  => p_revision
        );
        product_grp_nullified(
            p_mp_group_id    => v_pk,
            p_mpd_message_id => null
        );
    end product_grp_nullified;

    procedure product_grp_denullified (
        p_mp_group_id    in number,
        p_mpd_message_id in number
    ) is
        v_term varchar2(4000 char);
    begin
        log_debug('PRODUCT_GRP_DENULLIFIED',
                  'BEGIN p_MP_Group_ID=' || to_char(p_mp_group_id));
        if k_do_all_events then
            product_management.product_grp_denullified(p_mp_group_id => p_mp_group_id);
            if k_do_medicine_coding
            or k_do_device_coding then
            -- Do coding bits in a separate queue
            -- TODO: This should uncode and recode reports which were coded to this term!
 
            -- Get term
                select
                    upper(trim(gpm.master_title))
                into v_term
                from
                         mpd_mp_group g
                    join gom_process_master gpm on g.master_id = gpm.master_id
                                                   and g.revision = gpm.revision
                where
                    g.mpd_mp_group_id = p_mp_group_id;

                add_to_queue(
                    p_sql            => 'EVENT_MANAGEMENT.TERM_DENULLIFIED_ASYNC (p_Term => '''
                             || v_term
                             || ''')',
                    p_mpd_message_id => p_mpd_message_id
                );

            end if;

        end if;

    end product_grp_denullified;
 
   -- HLP-: Wrapper
   -- Wrapper for Apex
    procedure product_grp_denullified (
        p_master_id in number,
        p_revision  in number
    ) is
        v_pk number;
    begin
        log_debug('PRODUCT_GRP_DENULLIFIED',
                  'BEGIN p_Master_ID='
                  || to_char(p_master_id)
                  || ', p_Revision='
                  || to_char(p_revision));
 
      -- Get PK
--      SELECT G.MPD_MP_GROUP_ID
--      INTO   v_pk
--      FROM   MPD_MP_GROUP G
--      WHERE  G.MASTER_ID = p_Master_ID
--      AND    G.REVISION = p_Revision;
        v_pk := mpd_lookups.get_mp_group_id(
            p_master_id => p_master_id,
            p_revision  => p_revision
        );
        product_grp_denullified(
            p_mp_group_id    => v_pk,
            p_mpd_message_id => null
        );
    end product_grp_denullified;
 
   -- Product Group to Medicinal Product links
 
   -- Link
    procedure product_grp_linked (
        p_grp_master_id    in number,
        p_mpd_mp_master_id in number,
        p_mpd_message_id   in number
    ) is
    begin
        log_debug('PRODUCT_GRP_LINKED',
                  'BEGIN p_GRP_MASTER_ID='
                  || to_char(p_grp_master_id)
                  || ', p_MPD_MP_MASTER_ID='
                  || to_char(p_mpd_mp_master_id));

        if k_do_all_events then
            product_management.product_grp_linked(p_grp_master_id, p_mpd_mp_master_id);
        end if;
    end product_grp_linked;
 
   -- Unlink
    procedure product_grp_unlinked (
        p_grp_master_id    in number,
        p_mpd_mp_master_id in number,
        p_mpd_message_id   in number
    ) is
    begin
        log_debug('PRODUCT_GRP_UNLINKED',
                  'BEGIN p_GRP_MASTER_ID='
                  || to_char(p_grp_master_id)
                  || ', p_MPD_MP_MASTER_ID='
                  || to_char(p_mpd_mp_master_id));

        if k_do_all_events then
            product_management.product_grp_unlinked(p_grp_master_id, p_mpd_mp_master_id);
        end if;
    end product_grp_unlinked;
 
 
   -- *************************************************** Sci Ing Groups (Manual SP) ***************************************************
 
	-- HLP-5970: Fix PBG/ NPCG not created
   -- Main
    procedure sci_ing_grp_created (
        p_sci_ing_grp_id in number,
        p_mpd_message_id in number
    ) is
        v_term varchar2(4000 char);
    begin
        log_debug('SCI_ING_GRP_CREATED',
                  'BEGIN p_Sci_Ing_Grp_ID='
                  || to_char(p_sci_ing_grp_id)
                  || ', p_MPD_Message_ID='
                  || to_char(p_mpd_message_id));

        if k_do_all_events then
            product_management.sci_ing_grp_created(p_sci_ing_grp_id => p_sci_ing_grp_id);
            if k_do_medicine_coding
            or k_do_device_coding then
 
            -- Get term
                select
                    upper(trim(gpm.master_title))
                into v_term
                from
                         mpd_sci_ing_grp g
                    join gom_process_master gpm on g.master_id = gpm.master_id
                                                   and g.revision = gpm.revision
                where
                    g.mpd_sci_ing_grp_id = p_sci_ing_grp_id;
 
            -- Do coding bits in a separate queue
                add_to_queue(
                    p_sql            => 'EVENT_MANAGEMENT.TERM_CREATED_ASYNC (p_Term => '''
                             || v_term
                             || ''')',
                    p_mpd_message_id => p_mpd_message_id
                );

            end if;

        end if;

    end sci_ing_grp_created;
 
   -- Wrapper for Apex
    procedure sci_ing_grp_created (
        p_master_id in number,
        p_revision  in number
    ) is
        v_pk number;
    begin
        log_debug('SCI_ING_GRP_CREATED',
                  'BEGIN p_Master_ID='
                  || to_char(p_master_id)
                  || ', p_Revision='
                  || to_char(p_revision));

        v_pk := mpd_lookups.get_sci_ing_grp_id(
            p_master_id => p_master_id,
            p_revision  => p_revision
        );
        sci_ing_grp_created(
            p_sci_ing_grp_id => v_pk,
            p_mpd_message_id => null
        );
    end sci_ing_grp_created;
 
   -- Main
    procedure sci_ing_grp_updated (
        p_sci_ing_grp_id in number,
        p_mpd_message_id in number
    ) is
        v_old_term varchar2(4000 char);
        v_new_term varchar2(4000 char);
    begin
        log_debug('SCI_ING_GRP_UPDATED',
                  'BEGIN p_Sci_Ing_Grp_ID='
                  || to_char(p_sci_ing_grp_id)
                  || ', p_MPD_Message_ID='
                  || to_char(p_mpd_message_id));

        if k_do_all_events then
            product_management.sci_ing_grp_updated(p_sci_ing_grp_id => p_sci_ing_grp_id);
            if k_do_medicine_coding
            or k_do_device_coding then
 
            -- Get OLD term
                select
                    upper(trim(gpm.master_title))
                into v_old_term
                from
                    mpd_sci_ing_grp    g
                    left join gom_process_master gpm on g.master_id = gpm.master_id
                                                        and g.revision - 1 = gpm.revision
                where
                    g.mpd_sci_ing_grp_id = p_sci_ing_grp_id;
 
            -- Get NEW term
                select
                    upper(trim(gpm.master_title))
                into v_new_term
                from
                         mpd_sci_ing_grp g
                    join gom_process_master gpm on g.master_id = gpm.master_id
                                                   and g.revision = gpm.revision
                where
                    g.mpd_sci_ing_grp_id = p_sci_ing_grp_id;
 
            -- Do coding bits in a separate queue
            -- TODO: This should handle a rename of the record!
                add_to_queue(
                    p_sql            => 'EVENT_MANAGEMENT.TERM_UPDATED_ASYNC (p_Old_Term => '''
                             || v_old_term
                             || ''', p_New_Term => '''
                             || v_new_term
                             || ''')',
                    p_mpd_message_id => p_mpd_message_id
                );

            end if;

        end if;

    end sci_ing_grp_updated;
 
   -- Wrapper for Apex
    procedure sci_ing_grp_updated (
        p_master_id in number,
        p_revision  in number
    ) is
        v_pk number;
    begin
        log_debug('SCI_ING_GRP_UPDATED',
                  'BEGIN p_Master_ID='
                  || to_char(p_master_id)
                  || ', p_Revision='
                  || to_char(p_revision));

        v_pk := mpd_lookups.get_sci_ing_grp_id(
            p_master_id => p_master_id,
            p_revision  => p_revision
        );
        sci_ing_grp_updated(
            p_sci_ing_grp_id => v_pk,
            p_mpd_message_id => null
        );
    end sci_ing_grp_updated;
 
   -- Main
    procedure sci_ing_grp_nullified (
        p_sci_ing_grp_id in number,
        p_mpd_message_id in number
    ) is
        v_term varchar2(4000 char);
    begin
        log_debug('SCI_ING_GRP_NULLIFIED',
                  'BEGIN p_Sci_Ing_Grp_ID='
                  || to_char(p_sci_ing_grp_id)
                  || ', p_MPD_Message_ID='
                  || to_char(p_mpd_message_id));

        if k_do_all_events then
            product_management.sci_ing_grp_nullified(p_sci_ing_grp_id => p_sci_ing_grp_id);
            if k_do_medicine_coding
            or k_do_device_coding then
            -- Do coding bits in a separate queue
            -- TODO: This should uncode and recode reports which were coded to this term!
 
            -- Get term
                select
                    upper(trim(gpm.master_title))
                into v_term
                from
                         mpd_sci_ing_grp g
                    join gom_process_master gpm on g.master_id = gpm.master_id
                                                   and g.revision = gpm.revision
                where
                    g.mpd_sci_ing_grp_id = p_sci_ing_grp_id;

                add_to_queue(
                    p_sql            => 'EVENT_MANAGEMENT.TERM_NULLIFIED_ASYNC (p_Term => '''
                             || v_term
                             || ''')',
                    p_mpd_message_id => p_mpd_message_id
                );

            end if;

        end if;

    end sci_ing_grp_nullified;
 
   -- Wrapper for Apex
    procedure sci_ing_grp_nullified (
        p_master_id in number,
        p_revision  in number
    ) is
        v_pk number;
    begin
        log_debug('SCI_ING_GRP_NULLIFIED',
                  'BEGIN p_Master_ID='
                  || to_char(p_master_id)
                  || ', p_Revision='
                  || to_char(p_revision));

        v_pk := mpd_lookups.get_sci_ing_grp_id(
            p_master_id => p_master_id,
            p_revision  => p_revision
        );
        sci_ing_grp_nullified(
            p_sci_ing_grp_id => v_pk,
            p_mpd_message_id => null
        );
    end sci_ing_grp_nullified;
 
   -- Main
    procedure sci_ing_grp_denullified (
        p_sci_ing_grp_id in number,
        p_mpd_message_id in number
    ) is
        v_term varchar2(4000 char);
    begin
        log_debug('SCI_ING_GRP_DENULLIFIED',
                  'BEGIN p_Sci_Ing_Grp_ID='
                  || to_char(p_sci_ing_grp_id)
                  || ', p_MPD_Message_ID='
                  || to_char(p_mpd_message_id));

        if k_do_all_events then
            product_management.sci_ing_grp_denullified(p_sci_ing_grp_id => p_sci_ing_grp_id);
            if k_do_medicine_coding
            or k_do_device_coding then
            -- Do coding bits in a separate queue
            -- TODO: This should uncode and recode reports which were coded to this term!
 
            -- Get term
                select
                    upper(trim(gpm.master_title))
                into v_term
                from
                         mpd_sci_ing_grp g
                    join gom_process_master gpm on g.master_id = gpm.master_id
                                                   and g.revision = gpm.revision
                where
                    g.mpd_sci_ing_grp_id = p_sci_ing_grp_id;

                add_to_queue(
                    p_sql            => 'EVENT_MANAGEMENT.TERM_DENULLIFIED_ASYNC (p_Term => '''
                             || v_term
                             || ''')',
                    p_mpd_message_id => p_mpd_message_id
                );

            end if;

        end if;

    end sci_ing_grp_denullified;
 
   -- Wrapper for Apex
    procedure sci_ing_grp_denullified (
        p_master_id in number,
        p_revision  in number
    ) is
        v_pk number;
    begin
        log_debug('SCI_ING_GRP_DENULLIFIED',
                  'BEGIN p_Master_ID='
                  || to_char(p_master_id)
                  || ', p_Revision='
                  || to_char(p_revision));

        v_pk := mpd_lookups.get_sci_ing_grp_id(
            p_master_id => p_master_id,
            p_revision  => p_revision
        );
        sci_ing_grp_denullified(
            p_sci_ing_grp_id => v_pk,
            p_mpd_message_id => null
        );
    end sci_ing_grp_denullified;
 
   -- *************************************************** Substance Groups ***************************************************
 
   -- Main
    procedure substance_grp_created (
        p_substance_group_id in number,
        p_mpd_message_id     in number
    ) is
    begin
        log_debug('SUBSTANCE_GRP_CREATED',
                  'BEGIN p_Substance_Group_ID=' || to_char(p_substance_group_id));
        if k_do_all_events then
            product_management.substance_grp_created(p_substance_group_id => p_substance_group_id);
 
         -- No Coding for Substance Groups!
        end if;
    end substance_grp_created;
 
   -- Wrapper for Apex
    procedure substance_grp_created (
        p_master_id in number,
        p_revision  in number
    ) is
        v_pk number;
    begin
        log_debug('SUBSTANCE_GRP_CREATED',
                  'BEGIN p_Master_ID='
                  || to_char(p_master_id)
                  || ', p_Revision='
                  || to_char(p_revision));

        v_pk := mpd_lookups.get_substance_group_id(
            p_master_id => p_master_id,
            p_revision  => p_revision
        );
        substance_grp_created(
            p_substance_group_id => v_pk,
            p_mpd_message_id     => null
        );
    end substance_grp_created;
 
   -- Main
    procedure substance_grp_updated (
        p_substance_group_id in number,
        p_mpd_message_id     in number
    ) is
    begin
        log_debug('SUBSTANCE_GRP_UPDATED',
                  'BEGIN p_Substance_Group_ID=' || to_char(p_substance_group_id));
        if k_do_all_events then
            product_management.substance_grp_updated(p_substance_group_id => p_substance_group_id);
 
         -- No Coding for Substance Groups!
        end if;
    end substance_grp_updated;
 
   -- Wrapper for Apex
    procedure substance_grp_updated (
        p_master_id in number,
        p_revision  in number
    ) is
        v_pk number;
    begin
        log_debug('SUBSTANCE_GRP_UPDATED',
                  'BEGIN p_Master_ID='
                  || to_char(p_master_id)
                  || ', p_Revision='
                  || to_char(p_revision));

        v_pk := mpd_lookups.get_substance_group_id(
            p_master_id => p_master_id,
            p_revision  => p_revision
        );
        substance_grp_updated(
            p_substance_group_id => v_pk,
            p_mpd_message_id     => null
        );
    end substance_grp_updated;
 
   -- Main
    procedure substance_grp_nullified (
        p_substance_group_id in number,
        p_mpd_message_id     in number
    ) is
    begin
        log_debug('SUBSTANCE_GRP_NULLIFIED',
                  'BEGIN p_Substance_Group_ID=' || to_char(p_substance_group_id));
        if k_do_all_events then
            product_management.substance_grp_nullified(p_substance_group_id => p_substance_group_id);
 
         -- No Coding for Substance Groups!
        end if;
    end substance_grp_nullified;
 
   -- Wrapper for Apex
    procedure substance_grp_nullified (
        p_master_id in number,
        p_revision  in number
    ) is
        v_pk number;
    begin
        log_debug('SUBSTANCE_GRP_NULLIFIED',
                  'BEGIN p_Master_ID='
                  || to_char(p_master_id)
                  || ', p_Revision='
                  || to_char(p_revision));

        v_pk := mpd_lookups.get_substance_group_id(
            p_master_id => p_master_id,
            p_revision  => p_revision
        );
        substance_grp_nullified(
            p_substance_group_id => v_pk,
            p_mpd_message_id     => null
        );
    end substance_grp_nullified;
 
   -- Main
    procedure substance_grp_denullified (
        p_substance_group_id in number,
        p_mpd_message_id     in number
    ) is
    begin
        log_debug('SUBSTANCE_GRP_DENULLIFIED',
                  'BEGIN p_Substance_Group_ID=' || to_char(p_substance_group_id));
        if k_do_all_events then
            product_management.substance_grp_denullified(p_substance_group_id => p_substance_group_id);
 
         -- No Coding for Substance Groups!
        end if;
    end substance_grp_denullified;
 
   -- Wrapper for Apex
    procedure substance_grp_denullified (
        p_master_id in number,
        p_revision  in number
    ) is
        v_pk number;
    begin
        log_debug('SUBSTANCE_GRP_DENULLIFIED',
                  'BEGIN p_Master_ID='
                  || to_char(p_master_id)
                  || ', p_Revision='
                  || to_char(p_revision));

        v_pk := mpd_lookups.get_substance_group_id(
            p_master_id => p_master_id,
            p_revision  => p_revision
        );
        substance_grp_denullified(
            p_substance_group_id => v_pk,
            p_mpd_message_id     => null
        );
    end substance_grp_denullified;
 
   -- Main
    procedure substance_grp_linked (
        p_substance_group_id in number,
        p_substance_id       in number,
        p_mpd_message_id     in number
    ) is
    begin
        log_debug('SUBSTANCE_GRP_LINKED',
                  'BEGIN p_Substance_Group_ID='
                  || to_char(p_substance_group_id)
                  || ', p_Substance_ID='
                  || to_char(p_substance_id));

        if k_do_all_events then
            product_management.substance_grp_linked(p_substance_group_id, p_substance_id);
 
         -- No Coding change needed for linking
        end if;
    end substance_grp_linked;
 
   -- Main
    procedure substance_grp_unlinked (
        p_substance_group_id in number,
        p_substance_id       in number,
        p_mpd_message_id     in number
    ) is
    begin
        log_debug('SUBSTANCE_GRP_UNLINKED',
                  'BEGIN p_Substance_Group_ID='
                  || to_char(p_substance_group_id)
                  || ', p_Substance_ID='
                  || to_char(p_substance_id));

        if k_do_all_events then
            product_management.substance_grp_unlinked(p_substance_group_id, p_substance_id);
 
         -- No Coding change needed for linking
        end if;
    end substance_grp_unlinked;
 
 
   -- *************************************************** Unspecific Terms ***************************************************
 
   -- HLP-6060: Unspecific Term CREATED master
    procedure unspecific_term_created (
        p_unspecific_term_id in number,
        p_user_id            in varchar2,
        p_mpd_message_id     in number
    ) is
        v_term varchar2(4000 char);
    begin
        log_debug('UNSPECIFIC_TERM_CREATED',
                  'BEGIN p_Unspecific_Term_ID='
                  || to_char(p_unspecific_term_id)
                  || ', p_User_ID='
                  || p_user_id);

        if k_do_all_events then
 
         -- Notify the PI
            product_management.unspecific_term_created(p_unspecific_term_id => p_unspecific_term_id);
            if k_do_medicine_coding then
 
            -- Get Term
                v_term := mpd_lookups.get_unspecific_term(p_unspecific_term_id => p_unspecific_term_id);
                log_debug('UNSPECIFIC_TERM_CREATED', 'Recoding reports with Term=' || v_term);
 
            -- (Re)code Substances in ICSRs by running through the same engine.  
                log_debug('UNSPECIFIC_TERM_CREATED', 'Calling ICSR_CODING.RECODE_ICSR_SUBSTANCE_MAPS for p_Term=' || v_term);
                icsr_coding.recode_substance_maps(
                    p_do_term    => v_term,
                    p_do_pending => true,
                    p_do_uncoded => false,
                    p_do_coded   => false
                );
 
            -- (Re)code Drugs in ICSRs by running through the same engine.  
                log_debug('UNSPECIFIC_TERM_CREATED', 'Calling ICSR_CODING.RECODE_DRUG_MAPS for p_Term=' || v_term);
                icsr_coding.recode_drug_maps(
                    p_do_term    => v_term,
                    p_do_pending => true,
                    p_do_uncoded => false,
                    p_do_coded   => false
                );

            else
            -- Skip coding
                log_warn('UNSPECIFIC_TERM_CREATED', 'Handler UNSPECIFIC_TERM_CREATED is not calling ICSR Coding, because k_Do_Medicine_Coding is switched off!'
                );
            end if;

            if k_do_device_coding then
            -- (Re)code MIRs, by running through the same engine
                log_debug('UNSPECIFIC_TERM_CREATED', 'Calling MIR_CODING.RECODE_DEVICE_MAPS for p_Term=' || v_term);
                mir_coding.recode_device_maps(
                    p_do_term    => v_term,
                    p_do_pending => true,
                    p_do_uncoded => false,
                    p_do_coded   => false
                );

            else
            -- Skip coding
                log_warn('UNSPECIFIC_TERM_CREATED', 'Handler UNSPECIFIC_TERM_CREATED is not calling Device Coding, because k_Do_Device_Coding is switched off!'
                );
            end if;

            if k_do_medicine_coding
            or k_do_device_coding then
            -- Do coding bits in a separate queue
            -- TODO: This should uncode and recode reports which were coded to this term!
 
            -- Get term
                select
                    upper(trim(t.inspecific_term))
                into v_term
                from
                    mpd_pi_inspecific_term t
                where
                    t.mpd_pi_inspecific_term_id = p_unspecific_term_id;

                add_to_queue(
                    p_sql            => 'EVENT_MANAGEMENT.TERM_CREATED_ASYNC (p_Term => '''
                             || v_term
                             || ''')',
                    p_mpd_message_id => p_mpd_message_id
                );

            end if;

        end if;

    end unspecific_term_created;
 
   -- HLP-6060: Wrapper without p_User_ID
    procedure unspecific_term_created (
        p_unspecific_term_id in number
    ) is
    begin
        log_debug('UNSPECIFIC_TERM_CREATED',
                  'BEGIN p_Unspecific_Term_ID='
                  || to_char(p_unspecific_term_id)
                  || ' (wrapper)');
        unspecific_term_created(
            p_unspecific_term_id => p_unspecific_term_id,
            p_user_id            => null,
            p_mpd_message_id     => null
        );
    end unspecific_term_created;
 
   -- HLP-6060: Unspecific Term UPDATED master
    procedure unspecific_term_updated (
        p_unspecific_term_id in number,
        p_user_id            in varchar2,
        p_mpd_message_id     in number
    ) is
        v_term varchar2(4000 char);
    begin
        log_debug('UNSPECIFIC_TERM_UPDATED',
                  'BEGIN p_Unspecific_Term_ID='
                  || to_char(p_unspecific_term_id)
                  || ', p_User_ID='
                  || p_user_id);

        if k_do_all_events then
 
         -- Notify the PI
            product_management.unspecific_term_updated(p_unspecific_term_id => p_unspecific_term_id);
 
         -- Uncode any terms coded to this, in case the name was changed, or it became nullified
            if k_do_medicine_coding then
                icsr_coding.uncode_pi(p_mpd_pi_id => mpd_pi_sp.get_pi_id_for_unspecific_term(p_unspecific_term_id));
            else
            -- Skip coding
                log_warn('UNSPECIFIC_TERM_UPDATED', 'Handler UNSPECIFIC_TERM_UPDATED is not calling ICSR Uncoding, because k_Do_Medicine_Coding is switched off!'
                );
            end if;

            if k_do_device_coding then
                mir_coding.uncode_pi(p_mpd_pi_id => mpd_pi_sp.get_pi_id_for_unspecific_term(p_unspecific_term_id));
            else
            -- Skip coding
                log_warn('UNSPECIFIC_TERM_UPDATED', 'Handler UNSPECIFIC_TERM_UPDATED is not calling MIR Uncoding, because k_Do_Device_Coding is switched off!'
                );
            end if;
 
         -- Call UNSPECIFIC_TERM_CREATED, treat as new term
            unspecific_term_created(
                p_unspecific_term_id => p_unspecific_term_id,
                p_user_id            => p_user_id,
                p_mpd_message_id     => null
            );
            if k_do_medicine_coding
            or k_do_device_coding then
            -- Do coding bits in a separate queue
            -- TODO: This should uncode and recode reports which were coded to this term!
 
            -- Get term
                select
                    upper(trim(t.inspecific_term))
                into v_term
                from
                    mpd_pi_inspecific_term t
                where
                    t.mpd_pi_inspecific_term_id = p_unspecific_term_id;

                add_to_queue(
                    p_sql            => 'EVENT_MANAGEMENT.TERM_UPDATED_ASYNC (p_Term => '''
                             || v_term
                             || ''')',
                    p_mpd_message_id => p_mpd_message_id
                );

            end if;

        end if;

    end unspecific_term_updated;
 
   -- HLP-6060: Wrapper without p_User_ID
    procedure unspecific_term_updated (
        p_unspecific_term_id in number
    ) is
    begin
        log_debug('UNSPECIFIC_TERM_UPDATED',
                  'BEGIN p_Unspecific_Term_ID='
                  || to_char(p_unspecific_term_id)
                  || ' (wrapper)');
        unspecific_term_updated(
            p_unspecific_term_id => p_unspecific_term_id,
            p_user_id            => null,
            p_mpd_message_id     => null
        );
    end unspecific_term_updated;
 
   -- HLP-6060: Unspecific Term NULLIFIED master
    procedure unspecific_term_nullified (
        p_unspecific_term_id in number,
        p_user_id            in varchar2,
        p_mpd_message_id     in number
    ) is
        v_term varchar2(4000 char);
    begin
        log_debug('UNSPECIFIC_TERM_NULLIFIED',
                  'BEGIN p_Unspecific_Term_ID='
                  || to_char(p_unspecific_term_id)
                  || ', p_User_ID='
                  || p_user_id);

        if k_do_all_events then
 
         -- Notify the PI
            product_management.unspecific_term_nullified(p_unspecific_term_id => p_unspecific_term_id);
 
         -- Uncode any terms coded to this, in case the name was changed, or it became nullified
            if k_do_medicine_coding then
                icsr_coding.uncode_pi(p_mpd_pi_id => mpd_pi_sp.get_pi_id_for_unspecific_term(p_unspecific_term_id));
            else
            -- Skip coding
                log_warn('UNSPECIFIC_TERM_NULLIFIED', 'Handler UNSPECIFIC_TERM_NULLIFIED is not calling ICSR Uncoding, because k_Do_Medicine_Coding is switched off!'
                );
            end if;

            if k_do_device_coding then
                mir_coding.uncode_pi(p_mpd_pi_id => mpd_pi_sp.get_pi_id_for_unspecific_term(p_unspecific_term_id));
            else
            -- Skip coding
                log_warn('UNSPECIFIC_TERM_NULLIFIED', 'Handler UNSPECIFIC_TERM_NULLIFIED is not calling MIR Uncoding, because k_Do_Device_Coding is switched off!'
                );
            end if;
 
         -- Call UNSPECIFIC_TERM_CREATED, treat as new term
            unspecific_term_created(
                p_unspecific_term_id => p_unspecific_term_id,
                p_user_id            => p_user_id,
                p_mpd_message_id     => null
            );
            if k_do_medicine_coding
            or k_do_device_coding then
            -- Do coding bits in a separate queue
            -- TODO: This should uncode and recode reports which were coded to this term!
 
            -- Get term
                select
                    upper(trim(t.inspecific_term))
                into v_term
                from
                    mpd_pi_inspecific_term t
                where
                    t.mpd_pi_inspecific_term_id = p_unspecific_term_id;

                add_to_queue(
                    p_sql            => 'EVENT_MANAGEMENT.TERM_NULLIFIED_ASYNC (p_Term => '''
                             || v_term
                             || ''')',
                    p_mpd_message_id => p_mpd_message_id
                );

            end if;

        end if;

    end unspecific_term_nullified;
 
   -- HLP-6060: Wrapper without p_User_ID
    procedure unspecific_term_nullified (
        p_unspecific_term_id in number
    ) is
    begin
        log_debug('UNSPECIFIC_TERM_NULLIFIED',
                  'BEGIN p_Unspecific_Term_ID='
                  || to_char(p_unspecific_term_id)
                  || ' (wrapper)');
        unspecific_term_nullified(
            p_unspecific_term_id => p_unspecific_term_id,
            p_user_id            => null,
            p_mpd_message_id     => null
        );
    end unspecific_term_nullified;
 
 
   -- HLP-6060: Unspecific Term DENULLIFIED master
    procedure unspecific_term_denullified (
        p_unspecific_term_id in number,
        p_user_id            in varchar2,
        p_mpd_message_id     in number
    ) is
        v_term varchar2(4000 char);
    begin
        log_debug('UNSPECIFIC_TERM_DENULLIFIED',
                  'BEGIN p_Unspecific_Term_ID='
                  || to_char(p_unspecific_term_id)
                  || ', p_User_ID='
                  || p_user_id);

        if k_do_all_events then
 
         -- Notify the PI
            product_management.unspecific_term_denullified(p_unspecific_term_id => p_unspecific_term_id);
 
         -- Call UNSPECIFIC_TERM_CREATED, treat as new term
            unspecific_term_created(
                p_unspecific_term_id => p_unspecific_term_id,
                p_user_id            => p_user_id,
                p_mpd_message_id     => null
            );
            if k_do_medicine_coding
            or k_do_device_coding then
            -- Do coding bits in a separate queue
            -- TODO: This should uncode and recode reports which were coded to this term!
 
            -- Get term
                select
                    upper(trim(t.inspecific_term))
                into v_term
                from
                    mpd_pi_inspecific_term t
                where
                    t.mpd_pi_inspecific_term_id = p_unspecific_term_id;

                add_to_queue(
                    p_sql            => 'EVENT_MANAGEMENT.TERM_DENULLIFIED_ASYNC (p_Term => '''
                             || v_term
                             || ''')',
                    p_mpd_message_id => p_mpd_message_id
                );

            end if;

        end if;

    end unspecific_term_denullified;
 
--   -- HLP-6060: Wrapper without p_User_ID
--   PROCEDURE UNSPECIFIC_TERM_DENULLIFIED (p_Unspecific_Term_ID IN NUMBER) IS
--   BEGIN
--      LOG_DEBUG ('UNSPECIFIC_TERM_DENULLIFIED', 'BEGIN p_Unspecific_Term_ID=' || to_char(p_Unspecific_Term_ID) || ' (wrapper)');
--      UNSPECIFIC_TERM_DENULLIFIED (p_Unspecific_Term_ID => p_Unspecific_Term_ID, p_User_ID => NULL, p_MPD_Message_ID => NULL);
--   END UNSPECIFIC_TERM_DENULLIFIED;
 
   -- Wrappers for bad naming backwards compatibility
   -- Rename with Apex to Unspecific
 
   -- Wrapper
    procedure inspecific_term_created (
        p_inspecific_term_id in number,
        p_user_id            in varchar2
    ) is
    begin
        log_warn('INSPECIFIC_TERM_CREATED',
                 'BEGIN p_Inspecific_Term_ID='
                 || to_char(p_inspecific_term_id)
                 || ', p_User_ID='
                 || p_user_id
                 || '; Bad old name, wrapper of: UNSPECIFIC_TERM_CREATED');

        unspecific_term_created(
            p_unspecific_term_id => p_inspecific_term_id,
            p_user_id            => p_user_id,
            p_mpd_message_id     => null
        );
    end inspecific_term_created;
 
--   -- Wrapper
--   PROCEDURE INSPECIFIC_TERM_CREATED (p_Inspecific_Term_ID IN NUMBER) IS
--   BEGIN
--      LOG_WARN ('INSPECIFIC_TERM_CREATED', 'BEGIN p_Inspecific_Term_ID=' || to_char(p_Inspecific_Term_ID) || '; Bad old name, wrapper of: UNSPECIFIC_TERM_CREATED');
--      UNSPECIFIC_TERM_CREATED (p_Unspecific_Term_ID => p_Inspecific_Term_ID);
--   END INSPECIFIC_TERM_CREATED;
 
--   -- Wrapper
--   PROCEDURE INSPECIFIC_TERM_UPDATED (p_Inspecific_Term_ID IN NUMBER, p_User_ID IN VARCHAR2) IS
--   BEGIN
--      LOG_WARN ('INSPECIFIC_TERM_UPDATED', 'BEGIN p_Inspecific_Term_ID=' || to_char(p_Inspecific_Term_ID) || ', p_User_ID=' || p_User_ID || '; Bad old name, wrapper of: UNSPECIFIC_TERM_CREATED');
--      UNSPECIFIC_TERM_UPDATED (p_Unspecific_Term_ID => p_Inspecific_Term_ID, p_User_ID => p_User_ID, p_MPD_Message_ID => NULL);
--   END INSPECIFIC_TERM_UPDATED;
 
--   -- Wrapper
--   PROCEDURE INSPECIFIC_TERM_UPDATED (p_Inspecific_Term_ID IN NUMBER) IS
--   BEGIN
--      LOG_WARN ('INSPECIFIC_TERM_UPDATED', 'BEGIN p_Inspecific_Term_ID=' || to_char(p_Inspecific_Term_ID) || '; Bad old name, wrapper of: UNSPECIFIC_TERM_CREATED');
--      UNSPECIFIC_TERM_UPDATED (p_Unspecific_Term_ID => p_Inspecific_Term_ID);
--   END INSPECIFIC_TERM_UPDATED;
 
--   -- Wrapper
--   PROCEDURE INSPECIFIC_TERM_NULLIFIED (p_Inspecific_Term_ID IN NUMBER, p_User_ID IN VARCHAR2) IS
--   BEGIN
--      LOG_WARN ('INSPECIFIC_TERM_NULLIFIED', 'BEGIN p_Inspecific_Term_ID=' || to_char(p_Inspecific_Term_ID) || ', p_User_ID=' || p_User_ID || '; Bad old name, wrapper of: UNSPECIFIC_TERM_CREATED');
--      UNSPECIFIC_TERM_NULLIFIED (p_Unspecific_Term_ID => p_Inspecific_Term_ID, p_User_ID => p_User_ID, p_MPD_Message_ID => NULL);
--   END INSPECIFIC_TERM_NULLIFIED;
 
--   -- Wrapper
--   PROCEDURE INSPECIFIC_TERM_NULLIFIED (p_Inspecific_Term_ID IN NUMBER) IS
--   BEGIN
--      LOG_WARN ('INSPECIFIC_TERM_CREATED', 'BEGIN p_Inspecific_Term_ID=' || to_char(p_Inspecific_Term_ID) || '; Bad old name, wrapper of: UNSPECIFIC_TERM_CREATED');
--      UNSPECIFIC_TERM_NULLIFIED (p_Unspecific_Term_ID => p_Inspecific_Term_ID);
--   END INSPECIFIC_TERM_NULLIFIED;
 
 
   -- ============================================================== Misspellings ==============================================================
 
   -- *************************************************** Product (Drug/Device) Misspellings ***************************************************
 
   -- Product Misspelling Created (master proc)
    procedure prd_misspelling_created (
        p_misspelling_name in varchar2,
        p_user_id          in varchar2,
        p_mpd_message_id   in number
    ) is
    begin
        log_debug('PRD_MISSPELLING_CREATED', 'BEGIN p_Misspelling_Name='
                                             || p_misspelling_name
                                             || ', p_User_ID='
                                             || p_user_id);
        if k_do_all_events then
            product_management.prd_misspelling_created(p_misspelling_name => p_misspelling_name);
            if k_do_medicine_coding then
 
            -- Code Substances first?
                if global_config.get_value_boolean(
                    p_parameter => 'Coding',
                    p_key       => 'CODING_ICSR_DRUG_VIA_SUB_MISSPELLING'
                ) then
               -- Also code Substances by running through the same engine
                    log_debug('PRD_MISSPELLING_CREATED', 'Calling ICSR_CODING.CODE_BY_ICSR_SUBSTANCE_TERM for p_Term=' || p_misspelling_name
                    );
                    icsr_coding.code_by_icsr_substance_term(p_term => p_misspelling_name);
                end if;
 
            -- Code Drugs in ICSRs
                log_debug('PRD_MISSPELLING_CREATED', 'Calling ICSR_CODING.CODE_BY_REPORTED_TERM for p_Term=' || p_misspelling_name);
                icsr_coding.code_by_reported_term(p_term => p_misspelling_name);
            else
            -- Skip coding
                log_warn('PRD_MISSPELLING_CREATED', 'Handler PRD_MISSPELLING_CREATED is not calling ICSR Coding, because k_Do_Medicine_Coding is switched off!'
                );
            end if;

            if k_do_device_coding then
            -- Code MIRs, by running through the same engine
                log_debug('PRD_MISSPELLING_CREATED', 'Calling MIR_CODING.CODE_BY_REPORTED_DEVICE_TERM for p_Term=' || p_misspelling_name
                );
                mir_coding.code_by_reported_device_term(p_term => p_misspelling_name);
            else
            -- Skip coding
                log_warn('PRD_MISSPELLING_CREATED', 'Handler PRD_MISSPELLING_CREATED is not calling Device Coding, because k_Do_Device_Coding is switched off!'
                );
            end if;

            if k_do_medicine_coding
            or k_do_device_coding then
            -- Do coding bits in a separate queue
            -- TODO: This should uncode and recode reports which were coded to this term!

                add_to_queue(
                    p_sql            => 'EVENT_MANAGEMENT.TERM_CREATED_ASYNC (p_Term => '''
                             || p_misspelling_name
                             || ''')',
                    p_mpd_message_id => p_mpd_message_id
                );
            end if;

        end if;

    end prd_misspelling_created;
 
   -- Wrapper
    procedure prd_misspelling_created (
        p_misspelling_name in varchar2
    ) is
    begin
        log_warn('PRD_MISSPELLING_CREATED', 'BEGIN WRAPPER-NO-USER p_Misspelling_Name=' || p_misspelling_name);
        prd_misspelling_created(
            p_misspelling_name => p_misspelling_name,
            p_user_id          => null,
            p_mpd_message_id   => null
        );
    end prd_misspelling_created;
 
   -- Wrapper with ID
    procedure prd_misspelling_created (
        p_mpd_pi_misspelling_id in number,
        p_user_id               in varchar2
    ) is
        v_term varchar2(4000 char);
    begin
        log_debug('PRD_MISSPELLING_CREATED',
                  'BEGIN p_MPD_PI_Misspelling_ID='
                  || to_char(p_mpd_pi_misspelling_id)
                  || ', p_User_ID='
                  || p_user_id);
 
      -- Get Misspelling name
        select
            m.misspelling_name
        into v_term
        from
            mpd_pi_misspelling m
        where
            m.mpd_pi_misspelling_id = p_mpd_pi_misspelling_id;
 
      -- Call above procedure
        prd_misspelling_created(
            p_misspelling_name => v_term,
            p_user_id          => p_user_id,
            p_mpd_message_id   => null
        );
    end prd_misspelling_created;
 
   -- Wrapper
    procedure prd_misspelling_created (
        p_mpd_pi_misspelling_id in number
    ) is
    begin
        log_warn('PRD_MISSPELLING_CREATED',
                 'BEGIN WRAPPER-NO-USER p_MPD_PI_Misspelling_ID=' || to_char(p_mpd_pi_misspelling_id));
        prd_misspelling_created(
            p_mpd_pi_misspelling_id => p_mpd_pi_misspelling_id,
            p_user_id               => null
        );
    end prd_misspelling_created;
 
   -- Wrapper with ID
    procedure prd_misspelling_updated (
        p_mpd_pi_misspelling_id in number,
        p_user_id               in varchar2
    ) is
        v_term varchar2(4000 char);
    begin
        log_debug('PRD_MISSPELLING_UPDATED',
                  'BEGIN p_MPD_PI_Misspelling_ID='
                  || to_char(p_mpd_pi_misspelling_id)
                  || ', p_User_ID='
                  || p_user_id);
 
      -- Get Misspelling name
        select
            m.misspelling_name
        into v_term
        from
            mpd_pi_misspelling m
        where
            m.mpd_pi_misspelling_id = p_mpd_pi_misspelling_id;
 
      -- Call above procedure
        prd_misspelling_created(
            p_misspelling_name => v_term,
            p_user_id          => p_user_id,
            p_mpd_message_id   => null
        );
    end prd_misspelling_updated;
 
   -- Wrapper
    procedure prd_misspelling_updated (
        p_mpd_pi_misspelling_id in number
    ) is
    begin
        log_warn('PRD_MISSPELLING_UPDATED',
                 'BEGIN WRAPPER-NO-USER p_MPD_PI_Misspelling_ID=' || to_char(p_mpd_pi_misspelling_id));
        prd_misspelling_updated(
            p_mpd_pi_misspelling_id => p_mpd_pi_misspelling_id,
            p_user_id               => null
        );
    end prd_misspelling_updated;
 
   -- Wrapper with ID
    procedure prd_misspelling_nullified (
        p_mpd_pi_misspelling_id in number,
        p_user_id               in varchar2
    ) is
        v_term varchar2(4000 char);
    begin
        log_debug('PRD_MISSPELLING_NULLIFIED',
                  'BEGIN p_MPD_PI_Misspelling_ID='
                  || to_char(p_mpd_pi_misspelling_id)
                  || ', p_User_ID='
                  || p_user_id);
 
      -- Get Misspelling name
        select
            m.misspelling_name
        into v_term
        from
            mpd_pi_misspelling m
        where
            m.mpd_pi_misspelling_id = p_mpd_pi_misspelling_id;
 
      -- Call above procedure
        prd_misspelling_created(
            p_misspelling_name => v_term,
            p_user_id          => p_user_id,
            p_mpd_message_id   => null
        );
    end prd_misspelling_nullified;
 
   -- Wrapper
    procedure prd_misspelling_nullified (
        p_mpd_pi_misspelling_id in number
    ) is
    begin
        log_warn('PRD_MISSPELLING_NULLIFIED',
                 'BEGIN WRAPPER-NO-USER p_MPD_PI_Misspelling_ID=' || to_char(p_mpd_pi_misspelling_id));
        prd_misspelling_nullified(
            p_mpd_pi_misspelling_id => p_mpd_pi_misspelling_id,
            p_user_id               => null
        );
    end prd_misspelling_nullified;
 
   -- Main
    procedure prd_misspelling_denullified (
        p_mpd_pi_misspelling_id in number,
        p_user_id               in varchar2,
        p_mpd_message_id        in number
    ) is
        v_term varchar2(4000 char);
    begin
        log_debug('PRD_MISSPELLING_DENULLIFIED',
                  'BEGIN p_MPD_PI_Misspelling_ID='
                  || to_char(p_mpd_pi_misspelling_id)
                  || ', p_User_ID='
                  || p_user_id);

        if k_do_all_events then
            product_management.prd_misspelling_denullified(p_mpd_pi_misspelling_id => p_mpd_pi_misspelling_id);
            if k_do_medicine_coding
            or k_do_device_coding then
            -- Do coding bits in a separate queue
            -- TODO: This should uncode and recode reports which were coded to this term!
 
            -- Get term
                select
                    m.misspelling_name
                into v_term
                from
                    mpd_pi_misspelling m
                where
                    m.mpd_pi_misspelling_id = p_mpd_pi_misspelling_id;

                add_to_queue(
                    p_sql            => 'EVENT_MANAGEMENT.TERM_DENULLIFIED_ASYNC (p_Term => '''
                             || v_term
                             || ''')',
                    p_mpd_message_id => p_mpd_message_id
                );

            end if;

        end if;

    end prd_misspelling_denullified;
 
   -- Wrapper
    procedure prd_misspelling_denullified (
        p_mpd_pi_misspelling_id in number
    ) is
    begin
        log_warn('PRD_MISSPELLING_DENULLIFIED',
                 'BEGIN WRAPPER-NO-USER p_MPD_PI_Misspelling_ID=' || to_char(p_mpd_pi_misspelling_id));
        prd_misspelling_denullified(
            p_mpd_pi_misspelling_id => p_mpd_pi_misspelling_id,
            p_user_id               => null,
            p_mpd_message_id        => null
        );
    end prd_misspelling_denullified;
 
 
   -- *************************************************** Substance Misspellings ***************************************************
 
   -- Substance Misspelling Created (master proc)
    procedure sub_misspelling_created (
        p_misspelling_name in varchar2,
        p_user_id          in varchar2,
        p_mpd_message_id   in number
    ) is
    begin
        log_debug('SUB_MISSPELLING_CREATED',
                  'BEGIN p_Misspelling_Name='
                  || to_char(p_misspelling_name)
                  || ', p_User_ID='
                  || p_user_id);

        if k_do_all_events then
            product_management.sub_misspelling_created(p_misspelling_name => p_misspelling_name);
            if k_do_medicine_coding then
            -- Code Substances in ICSRs
                log_debug('SUB_MISSPELLING_CREATED', 'Calling ICSR_CODING.CODE_BY_ICSR_SUBSTANCE_TERM for p_Term=' || p_misspelling_name
                );
                icsr_coding.code_by_icsr_substance_term(p_term => p_misspelling_name);
                if global_config.get_value_boolean(
                    p_parameter => 'Coding',
                    p_key       => 'CODING_ICSR_DRUG_SUB_VIA_DRUG_MISSPELLING'
                ) then
               -- Also code Drugs
                    log_debug('SUB_MISSPELLING_CREATED', 'Calling ICSR_CODING.CODE_BY_REPORTED_TERM for p_Term=' || p_misspelling_name
                    );
                    icsr_coding.code_by_reported_term(p_term => p_misspelling_name);
                end if;

            else
            -- Skip coding
                log_warn('SUB_MISSPELLING_CREATED', 'Handler SUB_MISSPELLING_CREATED is not calling ICSR Coding, because k_Do_Medicine_Coding is switched off!'
                );
            end if;

            if k_do_medicine_coding
            or k_do_device_coding then
            -- Do coding bits in a separate queue
            -- TODO: This should uncode and recode reports which were coded to this term!

                add_to_queue(
                    p_sql            => 'EVENT_MANAGEMENT.TERM_CREATED_ASYNC (p_Term => '''
                             || p_misspelling_name
                             || ''')',
                    p_mpd_message_id => p_mpd_message_id
                );
            end if;

        end if;

    end sub_misspelling_created;
 
   -- Wrapper
    procedure sub_misspelling_created (
        p_misspelling_name in varchar2
    ) is
        v_term varchar2(4000 char);
    begin
        log_warn('SUB_MISSPELLING_CREATED', 'BEGIN WRAPPER-NO-USER p_Misspelling_Name=' || p_misspelling_name);
        sub_misspelling_created(
            p_misspelling_name => p_misspelling_name,
            p_user_id          => null,
            p_mpd_message_id   => null
        );
    end sub_misspelling_created;
 
   -- ?
    procedure sub_misspelling_created (
        p_mpd_sub_name_misspelling_id in number,
        p_user_id                     in varchar2,
        p_mpd_message_id              in number
    ) is
        v_term varchar2(4000 char);
    begin
        log_debug('SUB_MISSPELLING_CREATED',
                  'BEGIN p_MPD_Sub_Name_Misspelling_ID='
                  || to_char(p_mpd_sub_name_misspelling_id)
                  || ', p_User_ID='
                  || p_user_id);

        if k_do_all_events then
            product_management.sub_misspelling_created(p_mpd_sub_name_misspelling_id => p_mpd_sub_name_misspelling_id);
            if k_do_medicine_coding
            or k_do_device_coding then
            -- Do coding bits in a separate queue
            -- TODO: This should uncode and recode reports which were coded to this term!
 
            -- Get term
                select
                    upper(trim(m.misspelling_name))
                into v_term
                from
                    mpd_substance_name_misspelling m
                where
                    m.mpd_substance_name_misspelling_id = p_mpd_sub_name_misspelling_id;

                add_to_queue(
                    p_sql            => 'EVENT_MANAGEMENT.TERM_CREATED_ASYNC (p_Term => '''
                             || v_term
                             || ''')',
                    p_mpd_message_id => p_mpd_message_id
                );

            end if;

        end if;

    end sub_misspelling_created;
 
   -- Wrapper
    procedure sub_misspelling_created (
        p_mpd_sub_name_misspelling_id in number
    ) is
    begin
        log_warn('SUB_MISSPELLING_CREATED',
                 'BEGIN WRAPPER-NO-USER p_MPD_Sub_Name_Misspelling_ID=' || to_char(p_mpd_sub_name_misspelling_id));
        sub_misspelling_created(
            p_mpd_sub_name_misspelling_id => p_mpd_sub_name_misspelling_id,
            p_user_id                     => null,
            p_mpd_message_id              => null
        );
    end sub_misspelling_created;
 
   -- Main
    procedure sub_misspelling_updated (
        p_mpd_sub_name_misspelling_id in number,
        p_user_id                     in varchar2,
        p_mpd_message_id              in number
    ) is
        v_term varchar2(4000 char);
    begin
        log_debug('SUB_MISSPELLING_UPDATED',
                  'BEGIN p_MPD_Sub_Name_Misspelling_ID='
                  || to_char(p_mpd_sub_name_misspelling_id)
                  || ', p_User_ID='
                  || p_user_id);

        if k_do_all_events then
            product_management.sub_misspelling_updated(p_mpd_sub_name_misspelling_id => p_mpd_sub_name_misspelling_id);
            if k_do_medicine_coding
            or k_do_device_coding then
            -- Do coding bits in a separate queue
            -- TODO: This should uncode and recode reports which were coded to this term!
 
            -- Get term
                select
                    upper(trim(m.misspelling_name))
                into v_term
                from
                    mpd_substance_name_misspelling m
                where
                    m.mpd_substance_name_misspelling_id = p_mpd_sub_name_misspelling_id;

                add_to_queue(
                    p_sql            => 'EVENT_MANAGEMENT.TERM_UPDATED_ASYNC (p_Term => '''
                             || v_term
                             || ''')',
                    p_mpd_message_id => p_mpd_message_id
                );

            end if;

        end if;

    end sub_misspelling_updated;
 
   -- Wrapper
    procedure sub_misspelling_updated (
        p_mpd_sub_name_misspelling_id in number
    ) is
    begin
        log_warn('SUB_MISSPELLING_UPDATED',
                 'BEGIN WRAPPER-NO-USER p_MPD_PI_Misspelling_ID=' || to_char(p_mpd_sub_name_misspelling_id));
        sub_misspelling_updated(
            p_mpd_sub_name_misspelling_id => p_mpd_sub_name_misspelling_id,
            p_user_id                     => null,
            p_mpd_message_id              => null
        );
    end sub_misspelling_updated;
 
   -- Main
    procedure sub_misspelling_nullified (
        p_mpd_sub_name_misspelling_id in number,
        p_user_id                     in varchar2,
        p_mpd_message_id              in number
    ) is
        v_term varchar2(4000 char);
    begin
        log_debug('SUB_MISSPELLING_NULLIFIED',
                  'BEGIN p_MPD_Sub_Name_Misspelling_ID='
                  || to_char(p_mpd_sub_name_misspelling_id)
                  || ', p_User_ID='
                  || p_user_id);

        if k_do_all_events then
            product_management.sub_misspelling_nullified(p_mpd_sub_name_misspelling_id => p_mpd_sub_name_misspelling_id);
            if k_do_medicine_coding
            or k_do_device_coding then
            -- Do coding bits in a separate queue
            -- TODO: This should uncode and recode reports which were coded to this term!
 
            -- Get term
                select
                    upper(trim(m.misspelling_name))
                into v_term
                from
                    mpd_substance_name_misspelling m
                where
                    m.mpd_substance_name_misspelling_id = p_mpd_sub_name_misspelling_id;

                add_to_queue(
                    p_sql            => 'EVENT_MANAGEMENT.TERM_NULLIFIED_ASYNC (p_Term => '''
                             || v_term
                             || ''')',
                    p_mpd_message_id => p_mpd_message_id
                );

            end if;

        end if;

    end sub_misspelling_nullified;
 
   -- Wrapper
    procedure sub_misspelling_nullified (
        p_mpd_sub_name_misspelling_id in number
    ) is
    begin
        log_warn('SUB_MISSPELLING_NULLIFIED',
                 'BEGIN WRAPPER-NO-USER p_MPD_Sub_Name_Misspelling_ID=' || to_char(p_mpd_sub_name_misspelling_id));
        sub_misspelling_nullified(
            p_mpd_sub_name_misspelling_id => p_mpd_sub_name_misspelling_id,
            p_user_id                     => null,
            p_mpd_message_id              => null
        );
    end sub_misspelling_nullified;
 
   -- Main
    procedure sub_misspelling_denullified (
        p_mpd_sub_name_misspelling_id in number,
        p_user_id                     in varchar2,
        p_mpd_message_id              in number
    ) is
        v_term varchar2(4000 char);
    begin
        log_debug('SUB_MISSPELLING_DENULLIFIED',
                  'BEGIN p_MPD_Sub_Name_Misspelling_ID='
                  || to_char(p_mpd_sub_name_misspelling_id)
                  || ', p_User_ID='
                  || p_user_id);

        if k_do_all_events then
            product_management.sub_misspelling_denullified(p_mpd_sub_name_misspelling_id => p_mpd_sub_name_misspelling_id);
            if k_do_medicine_coding
            or k_do_device_coding then
            -- Do coding bits in a separate queue
            -- TODO: This should uncode and recode reports which were coded to this term!
 
            -- Get term
                select
                    upper(trim(m.misspelling_name))
                into v_term
                from
                    mpd_substance_name_misspelling m
                where
                    m.mpd_substance_name_misspelling_id = p_mpd_sub_name_misspelling_id;

                add_to_queue(
                    p_sql            => 'EVENT_MANAGEMENT.TERM_DENULLIFIED_ASYNC (p_Term => '''
                             || v_term
                             || ''')',
                    p_mpd_message_id => p_mpd_message_id
                );

            end if;

        end if;

    end sub_misspelling_denullified;
 
   -- Wrapper
    procedure sub_misspelling_denullified (
        p_mpd_sub_name_misspelling_id in number
    ) is
    begin
        log_warn('SUB_MISSPELLING_DENULLIFIED',
                 'BEGIN WRAPPER-NO-USER p_MPD_Sub_Name_Misspelling_ID=' || to_char(p_mpd_sub_name_misspelling_id));
        sub_misspelling_denullified(
            p_mpd_sub_name_misspelling_id => p_mpd_sub_name_misspelling_id,
            p_user_id                     => null,
            p_mpd_message_id              => null
        );
    end sub_misspelling_denullified;
 
 
   -- *************************************************** MedDRA Synonyms ***************************************************

    procedure meddra_synonym_created (
        p_synonym_id in number,
        p_user       in varchar2
    ) is
    begin
        log_debug('MEDDRA_SYNONYM_CREATED',
                  'BEGIN p_Synonym_ID='
                  || to_char(p_synonym_id)
                  || ', p_User='
                  || p_user);

        if k_do_all_events then
         -- TODO
            null;
        end if;
    end meddra_synonym_created;

    procedure meddra_synonym_updated (
        p_synonym_id in number,
        p_user       in varchar2
    ) is
    begin
        log_debug('MEDDRA_SYNONYM_UPDATED',
                  'BEGIN p_Synonym_ID='
                  || to_char(p_synonym_id)
                  || ', p_User='
                  || p_user);

        if k_do_all_events then
         -- TODO
            null;
        end if;
    end meddra_synonym_updated;

    procedure meddra_synonym_nullified (
        p_synonym_id in number,
        p_user       in varchar2
    ) is
    begin
        log_debug('MEDDRA_SYNONYM_NULLIFIED',
                  'BEGIN p_Synonym_ID='
                  || to_char(p_synonym_id)
                  || ', p_User='
                  || p_user);

        if k_do_all_events then
         -- TODO
            null;
        end if;
    end meddra_synonym_nullified;

    procedure meddra_synonym_denullified (
        p_synonym_id in number,
        p_user       in varchar2
    ) is
    begin
        log_debug('MEDDRA_SYNONYM_DENULLIFIED',
                  'BEGIN p_Synonym_ID='
                  || to_char(p_synonym_id)
                  || ', p_User='
                  || p_user);

        if k_do_all_events then
         -- TODO
            null;
        end if;
    end meddra_synonym_denullified;
 
 
   -- ============================================== CASES/INCIDENTS ==============================================
 
   -- *************************************************** ICSRs ***************************************************
 
   -- ICSR Created (main proc)
    procedure icsr_created (
        p_safety_report_id in number
    ) is
    begin
        log_debug('ICSR_CREATED',
                  'BEGIN p_Safety_Report_ID=' || to_char(p_safety_report_id));
        if
            k_do_all_events
            and k_do_medicine_coding
        then
         -- New plan:  Do nothing!  (Automator to call coding, k_Do_Medicine_Case_Coding_Async turned off)
         -- HLP-7364:  New new plan.  It should be turned on as designed in the first place!
         -- HLP-10845: k_Do_Medicine_Case_Coding_Async initialized to FALSE, in else statement calling ICSR_CODING.CODE_ICSR

            if k_do_medicine_case_coding_async then
                add_to_queue(
                    p_sql            => 'ICSR_CODING.CODE_ICSR (p_Safety_Report_ID => '
                             || p_safety_report_id
                             || ')',
                    p_mpd_message_id => null
                );

            else
                icsr_coding.code_icsr(p_safety_report_id => p_safety_report_id);
            end if;

        end if;

    exception
        when others then
         -- Log Error
            log_error('ICSR_CREATED',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());
         --RAISE;   -- Need to review error handing for ICSRs
    end icsr_created;  
 
   -- Wrapper (new)
    procedure icsr_created (
        p_master_id in number,
        p_revision  in number
    ) is
    begin
        log_debug('ICSR_CREATED',
                  'BEGIN p_Master_ID='
                  || to_char(p_master_id)
                  || ', p_Revision='
                  || to_char(p_revision));

        if
            k_do_all_events
            and k_do_medicine_coding
        then
         -- New plan:  Do nothing!  (Automator to call coding, k_Do_Medicine_Case_Coding_Async turned off)
         -- HLP-7364:  New new plan.  It should be turned on as designed in the first place!
         -- HLP-10845: k_Do_Medicine_Case_Coding_Async initialized to FALSE, in else statement calling ICSR_CODING.CODE_ICSR

            if k_do_medicine_case_coding_async then
                add_to_queue(
                    p_sql            => 'ICSR_CODING.CODE_ICSR (p_Master_ID => '
                             || to_char(p_master_id)
                             || ', p_Revision => '
                             || to_char(p_revision)
                             || ')',
                    p_mpd_message_id => null
                );

            else
                icsr_coding.code_icsr(
                    p_master_id => p_master_id,
                    p_revision  => p_revision
                );
            end if;

        end if;

    exception
        when others then
         -- Log Error
            log_error('ICSR_CREATED',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());
         --RAISE;   -- Need to review error handing for ICSRs
    end icsr_created;  
 
   -- Wrapper for now
    procedure icsr_updated (
        p_safety_report_id in number
    ) is
    begin
        log_debug('ICSR_UPDATED',
                  'BEGIN p_Safety_Report_ID=' || to_char(p_safety_report_id));
        icsr_created(p_safety_report_id => p_safety_report_id);
    exception
        when others then
         -- Log Error
            log_error('ICSR_UPDATED',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());
    end icsr_updated;
 
   -- Wrapper for Apex
    procedure icsr_updated (
        p_master_id in number,
        p_revision  in number
    ) is
        v_icsr_pk number;
    begin
        log_debug('ICSR_UPDATED',
                  'BEGIN p_Master_ID='
                  || to_char(p_master_id)
                  || ', p_Revision='
                  || to_char(p_revision));
 
      -- Look up Incident ID
        select
            id
        into v_icsr_pk
        from
            gom_e2br3_c
        where
                master_id = p_master_id
            and revision = p_revision;

        icsr_updated(p_safety_report_id => v_icsr_pk);
    exception
        when others then
         -- Log Error
            log_error('ICSR_UPDATED',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());
    end icsr_updated;  
 
 
   -- *************************************************** MIRs ***************************************************
 
   -- Non-Wrapper main version
    procedure mir_created (
        p_mir_incident_id in number
    ) is
    begin
        log_debug('MIR_CREATED',
                  'BEGIN p_MIR_Incident_ID=' || to_char(p_mir_incident_id));
        if
            k_do_all_events
            and k_do_device_coding
        then
         -- New plan:  Do nothing!  (Automator to call coding, k_Do_Medicine_Case_Coding_Async turned off)
            if k_do_medicine_case_coding_async then
                add_to_queue(
                    p_sql            => 'MIR_CODING.CODE_MIR (p_MIR_Incident_ID => '
                             || p_mir_incident_id
                             || ')',
                    p_mpd_message_id => null
                );

            else
                mir_coding.code_mir(p_mir_incident_id => p_mir_incident_id);
            end if;

        else
         -- Skip coding
            log_warn('MIR_CREATED', 'Handler MIR_CREATED is not calling MIR Coding, because k_Do_Device_Coding is switched off!');
        end if;

    exception
        when others then
         -- Log Error
            log_error('MIR_CREATED',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());
         --RAISE;   -- Need to review error handing for ICSRs
    end mir_created;
 
   -- Wrapper with Master_ID + Revision
    procedure mir_created (
        p_master_id in number,
        p_revision  in number
    ) is
        v_incident_id number;
    begin
        log_debug('MIR_CREATED',
                  'BEGIN p_Master_ID='
                  || to_char(p_master_id)
                  || ', p_Revision='
                  || to_char(p_revision));

        if k_do_all_events then
         -- Look up Incident ID
            select
                mir_incident_id
            into v_incident_id
            from
                mir_incident
            where
                    master_id = p_master_id
                and revision = p_revision;
 
         -- Call above
            mir_created(p_mir_incident_id => v_incident_id);
        end if;

    exception
        when others then
         -- Log Error
            log_error('MIR_CREATED',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());
    end mir_created;   
 
   -- Wrapper for now
    procedure mir_updated (
        p_mir_incident_id in number
    ) is
    begin
        log_debug('MIR_UPDATED',
                  'BEGIN p_MIR_Incident_ID=' || to_char(p_mir_incident_id));
        mir_created(p_mir_incident_id => p_mir_incident_id);
    end mir_updated;     
 
   -- Wrapper with Master_ID + Revision
    procedure mir_updated (
        p_master_id in number,
        p_revision  in number
    ) is
        v_incident_id number;
    begin
        log_debug('MIR_UPDATED',
                  'BEGIN p_Master_ID='
                  || to_char(p_master_id)
                  || ', p_Revision='
                  || to_char(p_revision));

        if k_do_all_events then
         -- Look up Incident ID
            select
                mir_incident_id
            into v_incident_id
            from
                mir_incident
            where
                    master_id = p_master_id
                and revision = p_revision;
 
         -- Call above
            mir_updated(p_mir_incident_id => v_incident_id);
        end if;

    exception
        when others then
         -- Log Error
            log_error('MIR_UPDATED',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());
    end mir_updated;
 
 
   -- *************************************************** MIR FSCAs ***************************************************
 
   -- Non-Wrapper main version
    procedure mir_fsca_created (
        p_mir_incident_id in number
    ) is
    begin
        log_debug('MIR_FSCA_CREATED',
                  'BEGIN p_MIR_Incident_ID=' || to_char(p_mir_incident_id));
        if
            k_do_all_events
            and k_do_device_coding
        then
         -- New plan:  Do nothing!  (Automator to call coding, k_Do_Medicine_Case_Coding_Async turned off)
            if k_do_medicine_case_coding_async then
                add_to_queue(
                    p_sql            => 'MIR_CODING.CODE_MIR (p_MIR_Incident_ID => '
                             || p_mir_incident_id
                             || ')',
                    p_mpd_message_id => null
                );

            else
                mir_coding.code_mir(p_mir_incident_id => p_mir_incident_id);
            end if;

        else
         -- Skip coding
            log_warn('MIR_FSCA_CREATED', 'Handler MIR_FSCA_CREATED is not calling MIR Coding, because k_Do_Device_Coding is switched off!'
            );
        end if;

    exception
        when others then
         -- Log Error
            log_error('MIR_FSCA_CREATED',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());
    end mir_fsca_created;
 
   -- Wrapper with Master_ID + Revision
    procedure mir_fsca_created (
        p_master_id in number,
        p_revision  in number
    ) is
        v_incident_id number;
    begin
        log_debug('MIR_FSCA_CREATED',
                  'BEGIN p_Master_ID='
                  || to_char(p_master_id)
                  || ', p_Revision='
                  || to_char(p_revision));

        if k_do_all_events then
         -- Look up Incident ID
            select
                mir_incident_id
            into v_incident_id
            from
                mir_incident
            where
                    master_id = p_master_id
                and revision = p_revision;
 
         -- Call above
            mir_fsca_created(p_mir_incident_id => v_incident_id);
        end if;

    exception
        when others then
         -- Log Error
            log_error('MIR_FSCA_CREATED',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());
    end mir_fsca_created;   
 
   -- Wrapper for now
    procedure mir_fsca_updated (
        p_mir_incident_id in number
    ) is
    begin
        log_debug('MIR_FSCA_UPDATED',
                  'BEGIN p_MIR_Incident_ID=' || to_char(p_mir_incident_id));
        mir_fsca_created(p_mir_incident_id => p_mir_incident_id);
    end mir_fsca_updated;     
 
   -- Wrapper with Master_ID + Revision
    procedure mir_fsca_updated (
        p_master_id in number,
        p_revision  in number
    ) is
        v_incident_id number;
    begin
        log_debug('MIR_FSCA_UPDATED',
                  'BEGIN p_Master_ID='
                  || to_char(p_master_id)
                  || ', p_Revision='
                  || to_char(p_revision));

        if k_do_all_events then
         -- Look up Incident ID
            select
                mir_incident_id
            into v_incident_id
            from
                mir_incident
            where
                    master_id = p_master_id
                and revision = p_revision;
 
         -- Call above
            mir_fsca_updated(p_mir_incident_id => v_incident_id);
        end if;

    exception
        when others then
         -- Log Error
            log_error('MIR_FSCA_UPDATED',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());
         --RAISE;   -- Need to review error handing for ICSRs
    end mir_fsca_updated;

end event_management;
/

