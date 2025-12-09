-- liquibase formatted sql
-- changeset HALO:1764329062371 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\view_page_118_record_list.sql
-- sqlcl_snapshot src/database/halo/views/view_page_118_record_list.sql:null:712fa672f244744be39fc567ad1dc37197782968:create

create or replace force editionable view halo.view_page_118_record_list (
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
    parent_record,
    parent_record_id,
    creator,
    wf_flag_task_step,
    wf_flag_task_step_icon,
    master_duedate,
    css_style_overall_due,
    next_scheduled_event,
    priority,
    tags,
    open_children
) as
    with showcompleted as (
        select /*+ materialize */
            nvl(
                v('P118_SHOW_COMPLETED'),
                0
            ) val
        from
            dual
    ), appuser as (
        select /*+ materialize */
            v('APP_USER') val
        from
            dual
    ), showopen as (
        select /* materialize */
            nvl(
                v('P118_SHOW_OPEN'),
                0
            ) val
        from
            dual
    ), shownullified as (
        select /*+ materialize */
            nvl(
                v('P118_SHOW_NULLIFIED'),
                0
            ) val
        from
            dual
    ), showassigned as (
        select /*+ materialize */
            nvl(
                v('P118_SHOW_ASSIGNED'),
                0
            ) val
        from
            dual
    ), selectedwf as (
        select /*+ materialize */
            nvl(
                v('P118_WF_SELECT'),
                0
            ) val
        from
            dual
    )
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
        parent_record,
        parent_record_id,
        creator,
        wf_flag_task_step,
        wf_flag_task_step_icon,
        master_duedate,
        css_style_overall_due,
        next_scheduled_event,
        priority,
        tags,
        open_children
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
                (
                    select
                        p.master_title
                    from
                        gom_process_master p
                    where
                            p.master_id = gm.master_parent_id
                        and p.current_revision = 1
                        and nvl(p.master_deactivated, 0) = 0
                )                          parent_record,
                (
                    select
                        p.master_id
                    from
                        gom_process_master p
                    where
                            p.master_id = gm.master_parent_id
                        and p.current_revision = 1
                        and nvl(p.master_deactivated, 0) = 0
                )                          parent_record_id,
                gm.master_created_by       creator,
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
                        rtrim(
                            xmlagg(xmlelement(e, x.keyword, ', ').extract('//text()')).getclobval(),
                            ', '
                        )
                    from
                        gom_process_master_x_keywords x
                    where
                            x.master_id = gm.master_id
                        and context = 'TAG'
                )                          tags,
                gi.wf_task_instance_taskid current_wf_task_id,
                (
                    select
                        count(1)
                    from
                        gom_process_master children
                    where
                            children.master_parent_id = gm.master_id
                        and nvl(children.master_workflow_complete, 0) = 0
                )                          open_children
            from
                gom_process_master      gm
                left join showcompleted on 1 = 1
                left join appuser on 1 = 1
                left join shownullified on 1 = 1
                left join showassigned on 1 = 1
                left join selectedwf on 1 = 1
                left join showopen on 1 = 1
                left join view_master_territories vt on vt.master_id = gm.master_id
                                                        and vt.revision = gm.revision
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
                    gm.master_wf_id = selectedwf.val
                ------------------
                -- Filters on top of screen and Access filters (APPLY TO ALL!)
                ------------------
                and ( ( showcompleted.val = 1
                        and nvl(gm.master_workflow_complete, 0) = 1 )
                      or ( showopen.val = 1
                           and nvl(gm.master_workflow_complete, 0) = 0 ) )
                and ( showassigned.val = 1
                      or gm.master_user_id = appuser.val
                      or gm.master_user_id is null )
                and ( shownullified.val = 1
                      or nvl(gm.master_deactivated, 0) = 0 )
                -- Check org. data access
                and ( gm.master_orgentity_id in (
                    select
                        orgentity_id
                    from
                        view_user_organization_access_list
                    where
                        user_login_id = appuser.val
                )
                      or gm.master_orgentity_id is null )
                and gm.current_revision = 1
            order by
                gm.master_lastchanged desc
        );

