-- liquibase formatted sql
-- changeset HALO:1764329064582 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\view_page_180_record_list.sql
-- sqlcl_snapshot src/database/halo/views/view_page_180_record_list.sql:null:675b8114a53bf42c8a7d5245de7cb5beee530e0d:create

create or replace force editionable view halo.view_page_180_record_list (
    master_id,
    revision,
    master_title,
    master_type,
    master_wf_id,
    master_lastchanged,
    wf_task_instance_id,
    prefix,
    task_id,
    dueby,
    wfcompletedflag,
    css_style,
    territories,
    master_user_id,
    master_orgentity_id,
    master_url,
    master_description,
    master_notes,
    master_orgentity_dest_id,
    master_parent_id,
    creator,
    wf_flag_task_step,
    wf_flag_task_step_icon,
    master_duedate,
    css_style_overall_due,
    next_scheduled_event,
    priority,
    tags,
    master_status,
    master_status_comments,
    current_wf_task_id,
    child_char255_3
) as
    select
        master_id,
        revision,
        master_title,
        master_type,
        master_wf_id,
        master_lastchanged,
        wf_task_instance_id,
        prefix,
        task_id,
        dueby,
        wfcompletedflag,
        css_style,
        territories,
        master_user_id,
        master_orgentity_id,
        master_url,
        master_description,
        master_notes,
        master_orgentity_dest_id,
        master_parent_id,
        creator,
        wf_flag_task_step,
        wf_flag_task_step_icon,
        master_duedate,
        css_style_overall_due,
        next_scheduled_event,
        priority,
        tags,
        master_status,
        master_status_comments,
        current_wf_task_id,
        child_char255_3
    from
        (
            select
                gm.master_id,
                gm.revision,
                gm.master_title,
                gm.master_type,
                gm.master_wf_id,
                gm.master_lastchanged,
                gi.wf_task_instance_id,
                gw.wf_recordprefix         prefix,
                case
                    when gi.wf_task_instance_wfcomplete = 1 then
                        null
                    else
                        gi.wf_task_instance_taskid
                end                        task_id,
                case
                    when gi.wf_task_instance_wfcomplete = 1 then
                        null
                    else
                        gi.wf_task_instance_dueby
                end                        dueby,
                case
                    when gm.master_deactivated = 1          then
                        'NULLIFIED'
                    when gi.wf_task_instance_wfcomplete = 1 then
                        'COMPLETED'
                    else
                        null
                end                        wfcompletedflag,
                case
                    when gi.wf_task_instance_wfcomplete = 1                     then
                        null
                    when trunc(gi.wf_task_instance_dueby) >= trunc(current_date)
                         and trunc(gi.wf_task_instance_dueby) < trunc(current_date) + 2 then
                        'class="badge bg-warning"'
                    when trunc(gi.wf_task_instance_dueby) < trunc(current_date) then
                        'class="badge bg-danger"'
                    else
                        null
                end                        css_style,
                vt.territories,
                gm.master_user_id,
                gm.master_orgentity_id,
                gm.master_url,
                gm.master_description,
                gm.master_notes,
                gm.master_orgentity_dest_id,
                gm.master_parent_id,
                (
                    select
                        wf_task_instance_login_user_id
                    from
                        gom_wf_task_instance
                    where
                        wf_task_instance_id in ( (
                            select
                                min(wf_task_instance_id)
                            from
                                gom_wf_task_instance
                            where
                                    process_record_revision = gm.revision
                                and wf_task_processrecordid = gm.master_id
                        ) )
                )                          creator,
                wf_flag_task_step,
                wf_flag_task_step_icon,
                gm.master_duedate,
                case
                    when gm.master_workflow_complete = 1                then
                        null
                    when trunc(gm.master_duedate) >= trunc(current_date)
                         and trunc(gm.master_duedate) < trunc(current_date) + 2 then
                        'class="badge bg-warning"'
                    when trunc(gm.master_duedate) < trunc(current_date) then
                        'class="badge bg-danger"'
                    else
                        null
                end                        css_style_overall_due,
                (
                    select
                        min(trunc(schedule_instance_date))
                    from
                             gom_schedule gs
                        join gom_schedule_instances gi on gi.schedule_id = gs.schedule_id
                                                          and gi.schedule_instance_actual_date is null
                    where
                        gs.schedule_process_record_id = gm.master_id
                )                          next_scheduled_event,
                gm.master_priority         priority,
                (
                    select
                        listagg(x.keyword, ', ')
                    from
                        gom_process_master_x_keywords x
                    where
                            x.master_id = gm.master_id
                        and context = 'TAG'
                )                          tags,
                gm.master_status,
                gm.master_status_comments,
                gi.wf_task_instance_taskid current_wf_task_id,
        --c.CHILD_CHAR255_3,
                (
                    select
                        listagg(u.user_fullname, ':')
                    from
                             gom_users u
                        join (
                            select
                                trim(column_value) user_id
                            from
                                gom_process_child c,
                                xmltable ( ( '"'
                                             || replace(c.child_char255_3, ':', '","') || '"' ) )
                            where
                                    c.child_id = gm.master_id
                                and c.child_revision = gm.revision
                                and c.page_id in ( 291, 251, 5902, 2990, 299 )
                        ) child on child.user_id = u.user_id
                )                          child_char255_3
            from
                gom_process_master      gm
                left join view_master_territories vt on vt.master_id = gm.master_id
                                                        and vt.revision = gm.revision
        --LEFT JOIN gom_process_child c on c.child_id = gm.master_id and c.child_revision = gm.revision
                left join gom_orgentities         go on go.orgentities_id = gm.master_id
                                                and go.revision = gm.revision
                left join gom_wf                  gw on gw.wf_id = gm.master_wf_id
                left join (
                    select
                        gir.wf_task_instance_id,
                        gir.wf_task_processrecordid,
                        gir.process_record_revision,
                        gir.wf_task_instance_taskid,
                        gir.wf_task_instance_dueby,
                        gir.wf_task_instance_wfcomplete,
                        gir.wf_task_instance_completed,
                        gir.wf_flag_task_step,
                        decode(gir.wf_flag_task_step, 1, 'fa fa-warning', null) wf_flag_task_step_icon,
                        rank()
                        over(partition by gir.wf_task_processrecordid
                             order by
                                 gir.wf_task_instance_id desc
                        )                                                       as rank
                    from
                        gom_wf_task_instance gir
                )                       gi on gi.wf_task_processrecordid = gm.master_id
                        and gi.process_record_revision = gm.revision  
                -- Show current (latest) task only - unless completed task view is selected  
                        and rank = 1
            where
                    gm.master_wf_id = v('P180_WF_SELECT')
                -----------------------
                -- Filters
                -----------------------
                and ( ( nvl(
                        v('P180_SHOW_COMPLETED'),
                        0
                    ) = 1
                        and nvl(gm.master_workflow_complete, 0) = 1 )
                      or ( nvl(
                        v('P180_SHOW_OPEN_RECS'),
                        0
                    ) = 1
                           and nvl(gm.master_workflow_complete, 0) = 0 ) )
                and ( nvl(
                    v('P180_SHOW_ASSIGNED'),
                    0
                ) = 1
                      or gm.master_user_id = v('APP_USER')
                      or gm.master_user_id is null )
                and ( nvl(
                    v('P180_SHOW_NULLIFIED'),
                    0
                ) = 1
                      or nvl(gm.master_deactivated, 0) = 0 )
                -- Check org. data access
                and ( gm.master_orgentity_id in (
                    select
                        orgentity_id
                    from
                        view_user_organization_access_list
                    where
                        user_login_id = v('APP_USER')
                )
                      or gm.master_orgentity_id is null )
                
        ------------------------------
        -- Check data access
        ------------------------------
                and ( gm.master_orgentity_id in (
                    select
                        orgentity_id
                    from
                        view_user_organization_access_list
                    where
                        user_login_id = v('APP_USER')
                )
                      or gm.master_orgentity_id is null )
                and gm.current_revision = 1
            order by
                gm.master_lastchanged desc
        );

