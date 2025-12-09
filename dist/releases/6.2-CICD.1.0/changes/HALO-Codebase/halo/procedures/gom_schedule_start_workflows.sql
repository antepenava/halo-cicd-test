-- liquibase formatted sql
-- changeset HALO:1764324952013 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_schedule_start_workflows.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_schedule_start_workflows.sql:null:d023346a5dcaff01aa4df3fd69b3982e927bbe5c:create

create or replace procedure halo.gom_schedule_start_workflows (
    p_master_id in number default null
) is 
------------------------------------------------ 
-- Purpose:           This procedure creates process records including workflow initiation for task that are scheduled to run at the time of the execution of the procedure. 
--                    The procedure is triggered by a database job to run at the desired interval. 
--                    Logic: 
--                    1. Create a cursor with all instances scheduled to run at the execution data  
--                    2a. Loop through all relevant records and create a process record with the relevant attributes configured in the Scheduler (e.g. Org. Entity, Study and Product) 
--                    3. Create the first workflow task instance for the configured workflow 
--                    4. Create action list for the first task  
-- Input/Output:      N/A 
-- Version:            2.0 
-- Changes:            1.0, 2018-12-13, Created (PSP) 
--                     2.0, 2019-06-23, Security context call updated to use System configuration (PSP). Added support of fixed process record (e.g. restart workflow on single record) 
--                     3.0, 2020-01-08 PSP, Updated to prevent that nullified records are re-opened if in scope for the schedule (added "and nvl(master_deactivated, 0) = 0" in filter) 
--                          Added support for child record scheduling.    [HALO Patch 2.1.1 / CSSERVICE-21896] 
--                     4.0, 03-APR-2020 PSP, Updated handling of territories to support the new cross table GOM_PROCESS_MASTER_X_TERRITORY (HALO 2.2) 
--                     5.0, 27-07-2022 PSP, Added schedule_instance_wf_task_id https://insife.atlassian.net/browse/HLP-693
--                     6.0, 22-01-2023 PSP, Updated to populate record content start- and stop dates. 
--                                          Updated to prefix record name with start- and end date of content update (https://insife.atlassian.net/browse/HLP-3563) 
--                                          Added ability to run on specific master ID - in this situation the scheduler only does one iteration and then waits to be pushed again (by automator)    
--                     7.0, 30-01-2023 PSP, Added fix to avoid scheduling on specific records if the record is nullified https://insife.atlassian.net/browse/HLP-3163 
------------------------------------------------  
    cursor pending_tasks is
    select
        schedule_name,
        schedule_instance_wf_id,
        schedule_instance_territory,
        schedule_id,
        schedule_instance_id,
        schedule_instance_product,
        schedule_instance_study,
        schedule_instance_orgentity,
        schedule_new_records,
        schedule_parent_id,
        schedule_process_record_fixed,
        schedule_child_records,
        schedule_instance_wf_task_id,
        record_content_start_date,
        record_content_end_date,
        iteration,
        schedule_instance_date
    from
        (
            select
                gs.schedule_name,
                gi.schedule_instance_wf_id,
                gi.schedule_instance_territory,
                gi.schedule_instance_date,
                gi.schedule_id,
                gi.schedule_instance_id,
                gi.schedule_instance_product,
                gi.schedule_instance_study,
                gi.schedule_instance_orgentity,
                gs.schedule_new_records,
                gi.schedule_parent_id,
                gi.schedule_process_record_fixed,
                gs.schedule_child_records,
                gi.schedule_instance_wf_task_id,
                gi.record_content_start_date,
                gi.record_content_end_date,
    
    -- For specific records, only iterate over the first item - leave the next for the next schedule (This can also be kicked of by an automator at the end of the record workflow)
                row_number()
                over(partition by gi.schedule_process_record_fixed
                     order by
                         record_content_start_date asc nulls last
                ) iteration
            from
                gom_schedule_instances gi
                left join gom_process_master     m on m.master_id = gi.schedule_process_record_fixed
                                                  and m.current_revision = 1
                                                  and nvl(m.master_deactivated, 0) = 0 -- HLP-3163 
                join gom_schedule           gs on gs.schedule_id = gi.schedule_id
            where
                    to_char(gi.schedule_instance_date, 'yyyy-mm-dd') <= to_char(current_date, 'yyyy-mm-dd')
                and gi.schedule_instance_actual_date is null
                and ( gi.schedule_process_record_fixed = p_master_id
                      or p_master_id is null ) -- Used for scheduling restart on a specific record
                and ( gi.schedule_process_record_fixed is null
                      or m.master_id is not null ) -- Added to avoid re-scheduling a nullified record -- HLP-3163 
                and gi.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID')
        )
    where
        iteration = 1
        or schedule_process_record_fixed is null
    order by
        schedule_instance_date asc nulls last;

    type existingreccurtype is ref cursor;
    v_existingreccur      existingreccurtype;
    v_process_record_id   number;
    l_wf_task_id          number;
    v_wf_task_instance_id number;
    v_process_id          number;
    v_wf_id               number;
    v_sql_string          varchar2(4000);
    v_newrevision         number;
    v_filter_labels       varchar2(4000);
    v_filter_values       varchar2(4000);
    v_territory_id        varchar2(1000);
    v_parent_id           varchar2(30);
begin
    gom_set_session_tz();
    
    
      -- Set security context 
    apex_util.set_security_group_id(apex_util.find_security_group_id(gom_get_common_profile_value('Core config', 'Workspace')));
    for task_record in pending_tasks loop
        begin
            gom_write_log('INFO: GOM_SCHEDULE_START_WORKFLOWS '
                          || task_record.schedule_name
                          || ' ' || task_record.schedule_instance_id); 
 
            -- Single record processing 
            if task_record.schedule_process_record_fixed is not null then
                gom_write_log('INFO: GOM_SCHEDULE_START_WORKFLOWS: Restarting workflow for record ' || task_record.schedule_process_record_fixed
                ); 
                -- Get task ID to start in
                l_wf_task_id := task_record.schedule_instance_wf_task_id; -- if blank, the system starts in the first step
                begin
                    gom_restart_workflow(
                        p_master_wf_id     => null,
                        p_master_id        => task_record.schedule_process_record_fixed,
                        p_territory_id     => null,
                        p_new_revision     => v_newrevision,
                        p_restart_children => task_record.schedule_child_records,
                        p_wf_task_id       => l_wf_task_id,
                        p_run_automations  => 0
                    );
                exception
                    when others then
                        null;
                end; 
               -- Update record content (i.e. start/stop dates)
                gom_schedule_start_workflows_update_content(
                    p_master_id  => task_record.schedule_process_record_fixed,
                    p_start_date => task_record.record_content_start_date,
                    p_end_date   => task_record.record_content_end_date
                );

                update gom_schedule_instances
                set
                    schedule_instance_actual_date = current_date,
                    schedule_instance_process_id = task_record.schedule_process_record_fixed
                where
                    gom_schedule_instances.schedule_instance_id = task_record.schedule_instance_id; 
 
            -- Multi / dynamic record processing 
            elsif task_record.schedule_instance_wf_id is not null then
                begin
                    select
                        wf_coreprocess
                    into v_process_id
                    from
                        gom_wf
                    where
                        wf_id = task_record.schedule_instance_wf_id;

                exception
                    when no_data_found then
                        null;
                end; 
 
                -- Create new records 
                if task_record.schedule_new_records = 1 then
                    v_filter_labels := '';
                    v_filter_values := '';
                    if nvl(task_record.schedule_instance_orgentity, 0) > 0 then
                        v_filter_labels := v_filter_labels || 'MASTER_ORGENTITY_ID, ';
                        v_filter_values := v_filter_values
                                           || task_record.schedule_instance_orgentity
                                           || ', ';
                    end if;

                    if nvl(task_record.schedule_instance_product, 0) > 0 then
                        v_filter_labels := v_filter_labels || 'MASTER_PRODUCT_ID, ';
                        v_filter_values := v_filter_values
                                           || task_record.schedule_instance_product
                                           || ', ';
                    end if;

                    if nvl(task_record.schedule_instance_study, 0) > 0 then
                        v_filter_labels := v_filter_labels || 'MASTER_STUDY_ID, ';
                        v_filter_values := v_filter_values
                                           || task_record.schedule_instance_study
                                           || ', ';
                    end if;

                    if task_record.schedule_instance_territory is null then
                        v_territory_id := 'null';
                    else
                        v_territory_id := task_record.schedule_instance_territory;
                    end if;

                    if task_record.schedule_parent_id is null then
                        v_parent_id := 'null';
                    else
                        v_parent_id := task_record.schedule_parent_id;
                    end if;

                    v_sql_string := 'insert into gom_process_master ('
                                    || v_filter_labels
                                    || ' master_title, master_wf_id, master_coreprocess, master_id, revision, master_description, current_revision, master_parent_id)  
                    values ('
                                    || v_filter_values
                                    || ''''
                                    || substr(task_record.schedule_name
                                              ||
                        case
                            when task_record.record_content_start_date is not null then
                                ' '
                                || to_char(task_record.record_content_start_date, 'DD-MON-YYYY')
                                || '  > '
                                || to_char(task_record.record_content_end_date, 'DD-MON-YYYY')
                        end,
                                              1,
                                              255)
                                    || ''','
                                    || task_record.schedule_instance_wf_id
                                    || ', '
                                    || v_process_id
                                    || ', GOM_PROCESS_MASTER_SEQ.nextval, 1, ''This record has been auto scheduled - see schedule ID '
                                    || task_record.schedule_id
                                    || ''', 1, '
                                    || v_parent_id
                                    || ') 
                    returning master_id into :1';

                    gom_write_log('INFO: Scheduler: SQL string: ' || v_sql_string);   
                    -- Create process record  
                    execute immediate v_sql_string returning
                    into v_process_record_id;  
                    -- Update record content (i.e. start/stop dates)
                    gom_schedule_start_workflows_update_content(
                        p_master_id  => v_process_record_id,
                        p_start_date => task_record.record_content_start_date,
                        p_end_date   => task_record.record_content_end_date
                    );           
 
                    -- Add territory 
                    if v_territory_id <> 'null' then
                        gom_process_master_x_territory_add(
                            p_territory_id => v_territory_id,
                            p_master_id    => v_process_record_id
                        );
                    end if; 
                     
                    -- Initiate workflow 
                    if v_process_record_id is not null then 
                         
                        -- Get task ID to start in
                        l_wf_task_id := task_record.schedule_instance_wf_task_id;
                        -- Default to the first task ID of the workflow if not configured
                        if l_wf_task_id is null then
                            l_wf_task_id := gom_get_first_wf_task_id(task_record.schedule_instance_wf_id);
                        end if;
                        
                        -- Update record content (i.e. start/stop dates)
                        gom_schedule_start_workflows_update_content(
                            p_master_id  => v_process_record_id,
                            p_start_date => task_record.record_content_start_date,
                            p_end_date   => task_record.record_content_end_date
                        );

                        gom_write_log('INFO: GOM_SCHEDULE_START_WORKFLOWS: Creating workflow for Process record '
                                      || v_process_record_id
                                      || '. Task ID: ' || l_wf_task_id);
                        if l_wf_task_id is not null then
                            sdb_wf_new_task_instance(
                                workflow_id       => task_record.schedule_instance_wf_id,
                                task_id           => l_wf_task_id,
                                processrecord_id  => v_process_record_id,
                                prec_revision     => 1,
                                notes             => 'Task created by Scheduler (Schedule ID '
                                         || task_record.schedule_id
                                         || '). Task ID: '
                                         || l_wf_task_id,
                                v_instance_id_out => v_wf_task_instance_id
                            );
                        end if;

                    end if;

                    if v_wf_task_instance_id is not null then
                        update gom_schedule_instances
                        set
                            schedule_instance_task_inst_id = v_wf_task_instance_id,
                            schedule_instance_actual_date = current_date,
                            schedule_instance_process_id = v_process_record_id
                        where
                            gom_schedule_instances.schedule_instance_id = task_record.schedule_instance_id;

                    end if; 
 
                -- Trigger workflow on existing process records 
                else
                    v_sql_string := 'select master_id from gom_process_master gm left join gom_process_master_x_territory on gxt_master_id = gm.master_id and gxt_revision = gm.revision 
                    where MASTER_WF_ID = '
                                    || task_record.schedule_instance_wf_id
                                    || ' 
                    and (MASTER_ORGENTITY_ID = '
                                    || nvl(task_record.schedule_instance_orgentity, 0)
                                    || ' or '
                                    || nvl(task_record.schedule_instance_orgentity, 0)
                                    || ' = 0) 
                    and (MASTER_PRODUCT_ID = '
                                    || nvl(task_record.schedule_instance_product, 0)
                                    || ' or '
                                    || nvl(task_record.schedule_instance_product, 0)
                                    || '  = 0) 
                    and (gxt_territory_id = '
                                    || nvl(task_record.schedule_instance_territory, 0)
                                    || ' or '
                                    || nvl(task_record.schedule_instance_territory, 0)
                                    || ' = 0) 
                    and (MASTER_STUDY_ID = '
                                    || nvl(task_record.schedule_instance_study, 0)
                                    || ' or '
                                    || nvl(task_record.schedule_instance_study, 0)
                                    || ' = 0) 
                    and current_revision = 1  
                    and nvl(master_deactivated, 0) = 0 
                    and (master_id = '
                                    || nvl(task_record.schedule_process_record_fixed, 0)
                                    || ' or '
                                    || nvl(task_record.schedule_process_record_fixed, 0)
                                    || ' = 0) 
                    and master_id not in  
                    (select WF_TASK_PROCESSRECORDID from gom_wf_task_instance where nvl(WF_TASK_INSTANCE_COMPLETED, 0) = 0)'; 
                    -- Get relevant process records (process records matching schedule filter and not in active workflow) 
                    open v_existingreccur for v_sql_string; 
                    -- Fetch rows from result set one at a time: 
                    begin
                        loop
                            v_process_record_id := null;
                            fetch v_existingreccur into v_process_record_id; 
 
                            -- Initiate workflow on existing record 
                            -- Get task ID to start in
                            l_wf_task_id := task_record.schedule_instance_wf_task_id;
                            -- Default to the first task ID of the workflow if not configured
                            if l_wf_task_id is null then
                                l_wf_task_id := gom_get_first_wf_task_id(task_record.schedule_instance_wf_id);
                            end if;
                            gom_restart_workflow(
                                p_master_wf_id     => null,
                                p_master_id        => v_process_record_id,
                                p_territory_id     => null,
                                p_new_revision     => v_newrevision,
                                p_restart_children => task_record.schedule_child_records,
                                p_wf_task_id       => l_wf_task_id,
                                p_run_automations  => 0
                            ); 
           
                            -- Update record content (i.e. start/stop dates)
                            gom_schedule_start_workflows_update_content(
                                p_master_id  => v_process_record_id,
                                p_start_date => task_record.record_content_start_date,
                                p_end_date   => task_record.record_content_end_date
                            );

                            exit when v_existingreccur%notfound;
                        end loop;
                    exception
                        when no_data_found then
                            null;
                    end; 
                    -- Close cursor: 
                    close v_existingreccur;
                    update gom_schedule_instances
                    set
                        schedule_instance_actual_date = current_date
                    where
                        gom_schedule_instances.schedule_instance_id = task_record.schedule_instance_id;

                end if;

            end if;

        exception
            when others then
                gom_write_log('ERROR: GOM_SCHEDULE_START_WORKFLOWS: '
                              || substr(sqlerrm, 1, 2000)
                              || 'SQL Statement: ' || v_sql_string);
        end;
    end loop;

    gom_write_log('INFO: GOM_SCHEDULE_START_WORKFLOWS successfully completed.');
exception
    when others then
        gom_write_log('ERROR: GOM_SCHEDULE_START_WORKFLOWS: ' || substr(sqlerrm, 1, 2000));
end;
/

