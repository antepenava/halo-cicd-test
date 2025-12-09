-- liquibase formatted sql
-- changeset HALO:1764246458303 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_automatic_keyword_routing.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_automatic_keyword_routing.sql:null:00bc2b5376c291a49be7e9bdbe6c91f8dc96ce21:create

create or replace procedure halo.gom_automatic_keyword_routing (
    p_wf_task_id      number,
    p_master_id       in number,
    p_new_wf_task_id  out number,
    p_trigger_keyword out varchar2
) is
------------------------------------------------ 
-- Purpose:            Determines if a case should be routed to a specific workflow based on keywords (looks for matching context > Keyword pairs in the "Auto-routing" system configuration switches)
--                     OBS: If a case is a follow-up case (i.e. it should overwrite another existing case) this procedure will update the initial case (new revision) and then nullify archive the intake case (soft deleted) 
--                     Follow-up cases are identified by the TAG "Follow-up".
--                     The procedure also supports creation of child records (i.e. for adding a medical review task). This requires that the routing code list is configured to create children.
-- Input/Output:       p_wf_task_id: The ID of the workflow task triggering the update. Keywords are prioritized alphabetically (i.e. to prioritize, add a number in front of the validation keyword)
--                     p_master_id: The ID of the record triggering the update.         
--                     p_new_wf_task_id: The ID of the next task - null if routing is not applicable 
--                   
-- Changes:            1.0, 2021-02-21 Created (PSP) 
--                     2.0, 2021-09-19 PSP, JIRA HAL-98: To be updated to route based on workflow task ID instead of Worfklow ID (to allow workflow internal routing)
--                     2.1, 2021-09-19 PSP, Updated to prevent auto-routing when the user has made a route-back in the workflow.   
--                     2.2, 2021-12-11 PSP, Added routing comments in workflow notes 
--                     2.3, 2021-12-12 PSP, Rewritten to avoid recursive call to the workflow step completion procedure
--                     2.4, 2021-12-13 PSP, Updated cursor to use input workflow task instead of current
--                     
------------------------------------------------  
    l_master_id        number := p_master_id;
    l_master_title     varchar2(255);
    l_revision         number := gom_current_prec_revision(l_master_id);
    l_error            clob;
    l_wf_to_task_id    number;
    l_wf_to_task_name  varchar2(500);
    l_keyword_criteria varchar2(500);
    l_context_criteria varchar2(500);
    l_route_back       number;
    l_create_child     number;
    l_core_process     number;
    l_wf_id            number;
    l_new_master_id    number;
    l_err              varchar2(100);
    cursor l_routing_rules is
    select
        lv_numval3  wf_to_task_id,
        lv_charval1 keyword_criteria,
        lv_charval2 context_criteria,
        lv_charval4 create_child
    from
        (
            select
                lv_numval3,
                lv_charval1,
                lv_charval2,
                nvl(to_number(lv_charval4), 0) lv_charval4
            from
                     gom_lv
                join gom_process_master_x_keywords x on upper(lv_charval2) = upper(x.context)
                                                        and upper(lv_charval1) = upper(x.keyword)
                                                        and x.master_id = l_master_id
            where
                    lv_refid = 400
                and lv_numval2 = p_wf_task_id -- From task criteria (we use the provided id, to route based on the new information)
            order by
                gom_lv.lv_charval3 asc nulls last
        );

begin
    l_err := 'Enter loop..';
    for routing_rule in l_routing_rules loop
        l_err := 'Check for route-back..';
      -- Do not route if the user made a route-back
        select
            wf_task_instance_routedback
        into l_route_back
        from
            gom_wf_task_instance
        where
                process_record_revision = l_revision
            and wf_task_processrecordid = l_master_id
            and wf_task_instance_completed = 0;

        if l_route_back = 1 then
            return;
        end if;
        l_err := 'Check rule..';    
      -- Rule found - process
        if routing_rule.wf_to_task_id is not null then
            if routing_rule.create_child = 1 then
                l_err := 'Create child record..';
            -- Create child workflow record 
                select
                    wf_id,
                    wf_coreprocess
                into
                    l_wf_id,
                    l_core_process
                from
                    gom_wf
                where
                    wf_id in (
                        select
                            wf_id
                        from
                            gom_wf_tasks
                        where
                            wf_task_id = routing_rule.wf_to_task_id
                    );

                select
                    master_title
                into l_master_title
                from
                    gom_process_master
                where
                        current_revision = 1
                    and master_id = l_master_id;
            -- Create child record (routing rule is configured to create child rather than route to the target workflow). Here we do not return after creation - if more rules exist they should be run                  
                gom_create_new_record(
                    p_parent_id      => l_master_id,
                    p_wf_coreprocess => l_core_process,
                    p_title          => l_master_title,
                    p_wf_id          => l_wf_id,
                    p_new_record     => l_new_master_id,
                    p_schedule       => 1,
                    p_wf_task_id     => routing_rule.wf_to_task_id
                );

                update gom_wf_task_instance
                set
                    wf_task_instance_notes = wf_task_instance_notes
                                             || ' -> Created child record '
                                             || l_new_master_id
                                             || ' (auto)'
                where
                        wf_task_instance_completed = 0
                    and wf_task_processrecordid = l_master_id;

            else
            -- Normal routing - OBS ACTUAL ROUTING IS DONE BY THE CALLER TO AVOID RECURSIVE LOOPS OF WORKFLOW STEP PROGRESSION
                l_err := 'Normal routing..';
                p_new_wf_task_id := routing_rule.wf_to_task_id;
                select
                    wf_task_name
                into l_wf_to_task_name
                from
                    gom_wf_tasks
                where
                    wf_task_id = routing_rule.wf_to_task_id;

                p_trigger_keyword := routing_rule.keyword_criteria;
            -- Even if more routing rules exist, we exit as we only route once (in prioritized order)
                return;
            end if;
        end if;

    end loop;

exception
    when others then
        halo_db_logger.write_log('Core', 'HALO', null, 'GOM_AUTOMATIC_KEYWORD_ROUTING', 4,
                                 'ERROR: GOM_AUTOMATIC_KEYWORD_ROUTING - Error processesing record '
                                 || l_master_id
                                 || '. Location: '
                                 || l_err
                                 || '. '
                                 || sqlerrm);

        l_error := sqlerrm;
        update gom_wf_task_instance
        set
            wf_flag_task_step = 1,
            wf_task_instance_notes = 'Keyword routing (auto): ' || l_error
        where
                process_record_revision = l_revision
            and wf_task_processrecordid = l_master_id
            and wf_task_instance_completed = 0;

end;
/

