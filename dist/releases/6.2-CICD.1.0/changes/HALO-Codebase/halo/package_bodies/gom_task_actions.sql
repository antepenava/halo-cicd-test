-- liquibase formatted sql
-- changeset HALO:1764246179995 stripComments:false  logicalFilePath:HALO-Codebase\halo\package_bodies\gom_task_actions.sql
-- sqlcl_snapshot src/database/halo/package_bodies/gom_task_actions.sql:null:a3efb52cfb92167c630a5b8f2d937fab3d253ecf:create

create or replace package body halo.gom_task_actions as

/******************************************************************************
   NAME:       GOM_TASK_ACTIONS
   PURPOSE:    Import/export of task actions. Called via API
   AUTHOR:     Dorian Habek
   
   Ver        Date        Author     Description
   ---------  ----------  ---------  ------------------------------------
   1.0        2024/06/27  DH     1. Created this package
******************************************************************************/

    function export_task_action (
        p_sdb_num in varchar2
    ) return clob is
        v_result clob;
    begin
        halo_db_logger.write_log('ICSR', 'HALO', 'GOM_TASK_ACTIONS', 'EXPORT_TASK_ACTION', 1,
                                 'SDB NUMBER: ' || p_sdb_num);

        select
            json_object(
                'TASK_ACTIONS' value json_arrayagg(
                    json_object(
                        'action_status' value ma.action_status_id,
                                'action_type' value ma.action_type_id,
                                'case_num' value(gm.source_system_ref), --sdbnumber
                --'case_num' VALUE REGEXP_SUBSTR(gm.master_title, 'PHEH[0-9]+US[0-9]+'), --sdbnumber
                                'date_done' value ma.item_completion_date,
                                'date_due' value ma.item_due_date,
                                'date_open' value ma.item_open_date,
                                'deleted' value ma.nullified_date,
                                'description' value ma.action_description,
                                'seq_num' value regexp_substr(gm.source_system_ref, '\d+$')
                    )
                )
            )
        into v_result
        from
                 gom_master_action ma
            join gom_process_master gm on gm.master_id = ma.master_id
        where
            gm.source_system_ref = p_sdb_num
    --WHERE gm.source_system_ref LIKE '%' || p_sdb_num || '%'
    --OR gm.source_system_ref LIKE '%ACTION%'
            ;

        return v_result;
    exception
        when others then
            halo_db_logger.write_log('ICSR',
                                     'HALO',
                                     'GOM_TASK_ACTIONS',
                                     'Error in function EXPORT_TASK_ACTION',
                                     4,
                                     'SDB NUMBER: '
                                     || p_sdb_num
                                     || ' Exception: '
                                     || sqlerrm
                                     || chr(13)
                                     || chr(10)
                                     || dbms_utility.format_error_backtrace());
    end export_task_action;

    procedure import_task_actions (
        p_case_num in varchar2
    ) is

        v_master_id number;
        v_id        number;
        v_user_id   number;
        cursor action_data is
        select
            sdbnumber,
            processed,
            process_record_id,
            seq_num,
            date_open,
            date_due,
            date_done,
            description,
            action_status,
            action_type,
            deleted
        from
            sdb_actions_data
        where
                entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID')
            and sdbnumber = p_case_num;

    begin
        halo_db_logger.write_log('ICSR', 'HALO', 'GOM_TASK_ACTIONS', 'IMPORT_TASK_ACTIONS', 1,
                                 'CASE NUMBER: ' || p_case_num);

        v_id := halo.gom_master_action_seq.nextval;
        for act in action_data loop
            select
                master_id
            into v_master_id
            from
                gom_process_master
            where
                source_system_ref = act.sdbnumber;

            insert into gom_master_action (
                id,
                master_id,
                action_type_id,
                action_status_id,
                action_description,
                item_open_date,
                item_due_date,
                item_completion_date,
                last_modified_date,
                nullified_date
            ) values ( v_id,
                       v_master_id,
                       case
                           when exists (
                               select
                                   1
                               from
                                   gom_lv
                               where
                                       lv_refid = 104510
                                   and lv_charval1 = act.action_type
                           ) then
                               (
                                   select
                                       lv_numval2
                                   from
                                       gom_lv
                                   where
                                           lv_refid = 104510
                                       and lv_charval1 = act.action_type
                               )
                           else
                               to_number(act.action_type)
                       end,
                       case
                           when exists (
                               select
                                   1
                               from
                                   gom_lv
                               where
                                       lv_refid = 104515
                                   and lv_charval1 = act.action_status
                           ) then
                               (
                                   select
                                       lv_numval2
                                   from
                                       gom_lv
                                   where
                                           lv_refid = 104515
                                       and lv_charval1 = act.action_status
                               )
                           else
                               to_number(act.action_status)
                       end,
                       act.description,
                       to_date(act.date_open, 'yyyy-mm-dd'),
                       to_date(act.date_due, 'yyyy-mm-dd'),
                       to_date(act.date_done, 'yyyy-mm-dd'),
                       current_timestamp,
                       to_date(act.deleted, 'yyyy-mm-dd') );

        end loop;

    exception
        when others then
            halo_db_logger.write_log('ICSR',
                                     'HALO',
                                     'GOM_TASK_ACTIONS',
                                     'Error in procedure IMPORT_TASK_ACTIONS',
                                     4,
                                     'CASE NUMBER: '
                                     || p_case_num
                                     || ' Exception: '
                                     || sqlerrm
                                     || chr(13)
                                     || chr(10)
                                     || dbms_utility.format_error_backtrace());
    end import_task_actions;

end gom_task_actions;
/

