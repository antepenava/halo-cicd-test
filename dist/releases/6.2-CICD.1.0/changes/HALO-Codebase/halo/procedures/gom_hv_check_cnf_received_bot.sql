-- liquibase formatted sql
-- changeset HALO:1764246491474 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_hv_check_cnf_received_bot.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_hv_check_cnf_received_bot.sql:null:7d97892db1418b00d952d11c57bd2e98908437b5:create

create or replace procedure halo.gom_hv_check_cnf_received_bot (
    p_wf_task_instance_id in number
) is 
/* 
------------------------------------------------  
Purpose: This automation checks if an HV incidents has received a confirmation report and routes it from task "Await Confirmation Report" to task "Assessment" 
Input/Output:      p_wf_task_instance_id: Task instance to complete
-- Changes:        1.0 2024-04-03 JD: Created CUST-446
--                 2.0 2025-07-08 JD HLP-13780 MHRA Bloods Backport 
------------------------------------------------  
*/
    l_master_id          number := gom_get_instance_master_id(p_wf_task_instance_id);
    l_revision           number := gom_current_prec_revision(gom_get_instance_master_id(p_wf_task_instance_id));
    l_task_name          varchar2(255) := gom_wf_task_name(gom_wf_current_task_inst_id(l_master_id));
    v_count              number;
    l_cur_master_type_id number;
    l_trg_master_type_id number;
    l_wf_id              number;
    l_trg_task_id        number;
begin
    if l_task_name = 'Await confirmation report'
    or l_task_name = 'Review Notification' then
        select
            count(1)
        into v_count
        from
            gom_process_child
        where
                child_id = l_master_id
            and child_revision = l_revision
            and child_date_2 is not null;

        if v_count > 0 then
            select
                nvl(gm.master_type, -1),
                (
                    select
                        type_id
                    from
                        view_master_types
                    where
                            wf_id = gm.master_wf_id
                        and type = 'Confirmation Report'
                ),
                gm.master_wf_id
            into
                l_cur_master_type_id,
                l_trg_master_type_id,
                l_wf_id
            from
                gom_process_master gm
            where
                    gm.master_id = l_master_id
                and gm.current_revision = 1;

            if l_cur_master_type_id <> l_trg_master_type_id then
                update gom_process_master
                set
                    master_type = l_trg_master_type_id
                where
                        master_id = l_master_id
                    and current_revision = 1;

            end if;

            gom_update_task_notes(
                p_instance_id  => p_wf_task_instance_id,
                p_flag         => 0,
                p_notes        => 'HV confirmation received.',
                p_pending_jobs => 0
            );

            if l_task_name = 'Await confirmation report' then
			    -- Complete workflow step
                gom_complete_wf_step(p_wf_task_instance_id, current_date);
            else -- Route to Assessment step
                begin
                    select
                        wf_task_id
                    into l_trg_task_id
                    from
                        gom_wf_tasks
                    where
                            wf_id = l_wf_id
                        and wf_task_name = 'Assessment'
                        and nvl(wf_task_disabled, 0) = 0;

                exception
                    when others then
                        gom_update_task_notes(
                            p_instance_id  => p_wf_task_instance_id,
                            p_flag         => 1,
                            p_notes        => 'Assessment step not configured',
                            p_pending_jobs => 0
                        );

                        return;
                end;

                gom_validate_elements(
                    p_page_id      => null,
                    p_master_id    => l_master_id,
                    p_element_name => null,
                    p_task_id      => l_trg_task_id
                );

                gom_complete_wf_step_new_task(
                    p_wf_task_instance_id => p_wf_task_instance_id,
                    p_wf_next_task_id     => l_trg_task_id,
                    p_completed_time      => current_date,
                    p_new_revision        => 0
                );

            end if; --l_task_name = 'Await confirmation report'
        end if; --v_count > 0
    end if; --l_task_name = 'Await confirmation report' or 'Review Notification'
exception
    when others then
        gom_update_task_notes(
            p_instance_id  => p_wf_task_instance_id,
            p_flag         => 1,
            p_notes        => 'Confirmation received check failed for unexpected reasons'
                       || utl_http.get_detailed_sqlerrm
                       || sqlerrm,
            p_pending_jobs => 0
        );
end gom_hv_check_cnf_received_bot;
/

