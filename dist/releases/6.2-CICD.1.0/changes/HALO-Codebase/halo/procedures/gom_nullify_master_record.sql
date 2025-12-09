-- liquibase formatted sql
-- changeset HALO:1764246500657 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_nullify_master_record.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_nullify_master_record.sql:null:c123000630c0a42662974187b8703746df96cf55:create

create or replace procedure halo.gom_nullify_master_record (
    p_master_id           in number,
    p_reason              in varchar2,
    p_user                varchar2,
    p_wf_task_instance_id number default null
) as /******************************************************************************
   NAME:       GOM_NULLIFY_MASTER_RECORD
   PURPOSE:    Central procedure for nullifying a Halo Master record.
   AUTHOR:     PSP

   Ver        Date        Author     Description
   ---------  ----------  ---------  ------------------------------------
   1.2        2024/02/23  lomaxd     Set MASTER_LASTCHANGED, LAST_MODIFIED_DATE.  Call EVENT_MANAGEMENT.  Use Transaction.
   1.1        2023/09/07  AJ         reason to be added in NULLIFICATION_REASON instead of master notes. 
   1.0        2022/05/09  PSP        Created initial version

******************************************************************************/
    v_reason        varchar2(4000 char);
    v_wf            number;
    v_revision      number;
    v_ts            timestamp := current_timestamp;
    v_rows_affected number;
begin
    halo_db_logger.write_log('Mastering',
                             p_user,
                             null,
                             'GOM_NULLIFY_MASTER_RECORD',
                             1,
                             'Nullification invoked for Master_ID: '
                             || to_char(p_master_id)
                             || ', by user: '
                             || p_user
                             || ', with reason: '
                             || p_reason
                             || ', under task instance: '
                             || to_char(p_wf_task_instance_id));

    savepoint pre_nullification;
    begin
        select
            nullification_reason,
            master_wf_id,
            revision
        into
            v_reason,
            v_wf,
            v_revision
        from
            gom_process_master m
        where
                master_id = p_master_id
            and current_revision = 1;

    exception
        when no_data_found then
            v_reason := null;
    end;

    if v_reason is null then
        halo_db_logger.write_log('Mastering',
                                 p_user,
                                 null,
                                 'GOM_NULLIFY_MASTER_RECORD',
                                 1,
                                 'Nullifying record (Master_ID: '
                                 || to_char(p_master_id)
                                 || '), method 1...');

        update gom_process_master
        set
            nullification_reason = to_char(v_ts, 'rrrr-mm-dd hh24:mi:ss')
                                   || ' '
                                   || p_user
                                   || ': '
                                   || chr(13)
                                   || p_reason
                                   || chr(13),
            master_deactivated = 1,
            master_lastchanged = v_ts,
            last_modified_date = v_ts
        where
                master_id = p_master_id
            and current_revision = 1;

        v_rows_affected := sql%rowcount;
        halo_db_logger.write_log('Mastering',
                                 p_user,
                                 null,
                                 'GOM_NULLIFY_MASTER_RECORD',
                                 2,
                                 'Nullifying record (Master_ID: '
                                 || to_char(p_master_id)
                                 || '), method 1...   ...updated '
                                 || halo_db_util.format_number(v_rows_affected)
                                 || ' records!');

    elsif length(v_reason) + length(v_reason) < 3970 then
        halo_db_logger.write_log('Mastering',
                                 p_user,
                                 null,
                                 'GOM_NULLIFY_MASTER_RECORD',
                                 1,
                                 'Nullifying record (Master_ID: '
                                 || to_char(p_master_id)
                                 || '), method 2...');

        update gom_process_master
        set
            nullification_reason = nullification_reason
                                   || chr(13)
                                   || to_char(v_ts, 'rrrr-mm-dd hh24:mi:ss')
                                   || ' '
                                   || p_user
                                   || ': '
                                   || chr(13)
                                   || p_reason
                                   || chr(13),
            master_deactivated = 1,
            master_lastchanged = v_ts,
            last_modified_date = v_ts
        where
                master_id = p_master_id
            and current_revision = 1;

        v_rows_affected := sql%rowcount;
        halo_db_logger.write_log('Mastering',
                                 p_user,
                                 null,
                                 'GOM_NULLIFY_MASTER_RECORD',
                                 2,
                                 'Nullifying record (Master_ID: '
                                 || to_char(p_master_id)
                                 || '), method 2...   ...updated '
                                 || halo_db_util.format_number(v_rows_affected)
                                 || ' records!');

    else
        halo_db_logger.write_log('Mastering',
                                 p_user,
                                 null,
                                 'GOM_NULLIFY_MASTER_RECORD',
                                 1,
                                 'Nullifying record (Master_ID: '
                                 || to_char(p_master_id)
                                 || '), method 3...');

        v_reason := substr(v_reason
                           || chr(13)
                           || to_char(v_ts, 'rrrr-mm-dd hh24:mi:ss')
                           || ' '
                           || p_user
                           || ': '
                           || chr(13)
                           || p_reason
                           || chr(13),
                           1,
                           3900)
                    || ' [Please see workflow history for further nullify comments...] '; -- We do not log more than 4000 chars in the notes 
        update gom_process_master
        set
            nullification_reason = v_reason,
            master_deactivated = 1,
            master_lastchanged = v_ts,
            last_modified_date = v_ts
        where
                master_id = p_master_id
            and current_revision = 1;

        v_rows_affected := sql%rowcount;
        halo_db_logger.write_log('Mastering',
                                 p_user,
                                 null,
                                 'GOM_NULLIFY_MASTER_RECORD',
                                 2,
                                 'Nullifying record (Master_ID: '
                                 || to_char(p_master_id)
                                 || '), method 3...   ...updated '
                                 || halo_db_util.format_number(v_rows_affected)
                                 || ' records!');

    end if;

    if p_wf_task_instance_id is not null then 
      -- Update the workflow history
        gom_update_task_notes(
            p_instance_id  => p_wf_task_instance_id,
            p_flag         => 0,
            p_notes        => 'Record Nullified with reason: ' || p_reason,
            p_pending_jobs => 0
        );
    end if;

    if v_wf in ( 721, 1926, 2328 ) then
        event_management.product_nullified(
            p_master_id => p_master_id,
            p_revision  => v_revision
        );
    elsif v_wf = 841 then
        event_management.product_grp_nullified(
            p_master_id => p_master_id,
            p_revision  => v_revision
        );
    elsif v_wf = 2188 then
        event_management.device_nullified(
            p_master_id => p_master_id,
            p_revision  => v_revision
        );
    elsif v_wf = 801 then
        event_management.license_nullified(
            p_master_id => p_master_id,
            p_revision  => v_revision
        );
    elsif v_wf = 1821 then
        event_management.substance_grp_nullified(
            p_master_id => p_master_id,
            p_revision  => v_revision
        );
    elsif v_wf = 2148 then
        event_management.sci_ing_grp_nullified(
            p_master_id => p_master_id,
            p_revision  => v_revision
        );
    end if;

    commit;
exception
    when others then
        halo_db_logger.write_log('Mastering',
                                 p_user,
                                 null,
                                 'GOM_NULLIFY_MASTER_RECORD',
                                 4,
                                 'Error: '
                                 || sqlerrm
                                 || chr(13)
                                 || chr(10)
                                 || dbms_utility.format_error_backtrace());

        rollback to pre_nullification;
        raise;
end gom_nullify_master_record;
/

