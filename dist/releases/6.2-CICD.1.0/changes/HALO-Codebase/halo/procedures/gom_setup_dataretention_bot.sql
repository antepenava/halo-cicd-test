-- liquibase formatted sql
-- changeset HALO:1764324957753 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_setup_dataretention_bot.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_setup_dataretention_bot.sql:null:9a92b9f477161e1370d8c8268569a12e8a100f45:create

create or replace procedure halo.gom_setup_dataretention_bot (
    p_instance_id in number
) is 
------------------------------------------------ 
-- Purpose:            This automation creates data retention records based on the configuration of the linked retention configuration (page 169)
-- Input/Output:       N/A (should run scheduled)
-- Version:            3.0 
-- Changes:            1.0, Created (PSP) 2021-05-14
--                     2.0, Updated (SHG) 2021-05-18
--                     3.0, Updated Nullified Records Logic (SHG) 2021-05-19
------------------------------------------------  

    v_master_id            number := gom_get_instance_master_id(p_instance_id);
    v_retention_age        number := 0;
    v_retention_age_unit   varchar(5) := null;
    v_warning_days         number := 0;
    v_delete_wf            number := 0;
    v_delete_retention_wf  number := 0;
    v_master_title         varchar2(255) := null;
    v_master_duedate       date := null;
    v_master_ret_data_list clob;
    v_new_record           number := 0;
    v_delete_records       number := 0;
begin 
  --Step 1: Fetch the Details of record (Retention configuration Records, page 169)
    begin
        select
            gc.child_num_4,
            gc.child_char255_1,
            gc.child_num_5,
            gc.child_num_1,
            gc.child_num_2,
            gc.child_num_6,
            gm.master_title,
            gm.master_duedate
        into
            v_retention_age,
            v_retention_age_unit,
            v_warning_days,
            v_delete_wf,
            v_delete_retention_wf,
            v_delete_records,
            v_master_title,
            v_master_duedate
        from
                 gom_process_child gc
            join gom_process_master gm on gc.child_id = gm.master_id
        where
                gc.child_current_revision = 1
            and gm.current_revision = 1
            and gc.child_id = v_master_id;

    exception
        when others then
            v_retention_age := 0;
            v_retention_age_unit := null;
            v_warning_days := 0;
            v_master_title := null;
            v_master_duedate := null;
    end;
  
  --Step 2: Fetch all master_id's related to DELETE_WF  where workflow is marked as complete based on above fetched configuration
    if
        v_retention_age <> 0
        and v_retention_age_unit is not null
    then
        select
            '{"MASTER_RET_DATA_LIST": '
            || json_arrayagg(
                json_object(
                    'MASTER_ID' value master_id,
                    'MASTER_ORGENTITY_ID' value master_orgentity_id
                )
            )
            || '}'
        into v_master_ret_data_list
        from
            gom_process_master gm1
        where
                master_wf_id = v_delete_wf
            and master_workflow_complete = 1
            and current_revision = 1
            and nvl(master_deactivated, 0) = case
                when v_delete_records = 0 then
                    0
                when v_delete_records = 1 then
                    nvl(master_deactivated, 0)
                else
                    0
                                             end
            and not exists (
                select
                    1
                from
                    gom_process_master gm2
                where
                        gm2.master_wf_id = v_delete_retention_wf
                    and gm2.master_parent_id = gm1.master_id
            )
            and master_lastchanged < case --This logic needs to be revisited
                when v_retention_age_unit = 'a'   then
                    current_date - 365 * v_retention_age
                when v_retention_age_unit = 'min' then
                    current_date - ( v_retention_age / ( 60 * 24 ) )
                when v_retention_age_unit = 'h'   then
                    current_date - ( v_retention_age / 24 )
                when v_retention_age_unit = 'd'   then
                    current_date - v_retention_age
                when v_retention_age_unit = 'wk'  then
                    current_date - ( v_retention_age * 7 )
                when v_retention_age_unit = 'mo'  then
                    current_date - ( v_retention_age * 30 )
                else
                    current_date
                                     end;

    end if;
   
  --Step 3: Update identified records - Retention configuration Records with applicable MASTER_IDs -- backup reference stored in hidden clob field
    update gom_process_child
    set
        child_clob = v_master_ret_data_list
    where
            child_id = v_master_id
        and child_current_revision = 1;
  
  /*Step 5: Create Delete records with following properties:
- It is a child of the records identified in 1.
- The title of the record is the same as the record created in 2 (same as the configuration record).
- The field MASTER_ORGENTITY_ID is copied from it's parent (record created in step 1.)
- The master_dueby is set to todays date + the configured number of "review" days */
    for master_ret_data_rec in (
        select
            *
        from
            json_table ( v_master_ret_data_list, '$.MASTER_RET_DATA_LIST[*]'
                columns (
                    master_id number path '$.MASTER_ID',
                    master_orgentity_id number path '$.MASTER_ORGENTITY_ID'
                )
            )
    ) loop
        gom_create_new_record(
            p_wf_coreprocess => 7,
            p_study_id       => null,
            p_org_dest_id    => null,
            p_territory_id   => null,
            p_product_id     => null,
            p_type           => null,
            p_comments       => null,
            p_master_url     => null,
            p_schedule       => 1,
            p_parent_id      => master_ret_data_rec.master_id,
            p_orgentity_id   => master_ret_data_rec.master_orgentity_id,
            p_title          => v_master_title,
            p_wf_id          => v_delete_retention_wf,
            p_description    => 'Delete Record for Data Retention Config Record:' || to_char(v_master_id),
            p_duedate        => current_date + v_warning_days,
            p_new_record     => v_new_record
        );

        commit;
    end loop;
  --Step 6: If no errors, complete the record (retention record)
    gom_wf_instance_allcomplete(
        instance_id   => p_instance_id,
        dueby         => null,
        processeddate => current_timestamp
    );
    gom_write_log('INFO: GOM_SETUP_DATARETENTION_BOT: Records identifed and created successfully');
exception
    when others then
        gom_write_log('ERROR: GOM_SETUP_DATARETENTION_BOT failed to run. ' || sqlerrm);
        update gom_wf_task_instance
        set
            wf_flag_task_step = 1,
            wf_task_instance_notes = 'GOM_SETUP_TIMEREG_BOT: An unexpected error occured.'
        where
            wf_task_instance_id = p_instance_id;

end;
/

