-- liquibase formatted sql
-- changeset HALO:1764329062561 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\view_page_118_record_list_icsr.sql
-- sqlcl_snapshot src/database/halo/views/view_page_118_record_list_icsr.sql:null:55288d4570f6686a36ba7f92a83674e46b994f96:create

create or replace force editionable view halo.view_page_118_record_list_icsr (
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
    creator,
    wf_flag_task_step,
    wf_flag_task_step_icon,
    master_duedate,
    css_style_overall_due,
    next_scheduled_event,
    priority,
    tags,
    open_children,
    products,
    events,
    death,
    lifethreatening,
    hospitalization,
    disabling,
    anormaly,
    otherseriousness
) as
    select
        m.master_id,
        m.revision,
        m.master_title,
        m.master_type,
        m.master_wf_id,
        m.master_lastchanged,
        m.wf_task_instance_id,
        m.prefix,
        m.task_id,
        m.dueby,
        m.wfcompletedflag,
        m.css_style,
        m.territories,
        m.master_user_id,
        m.master_orgentity_id,
        m.master_url,
        m.master_description,
        m.master_notes,
        m.master_orgentity_dest_id,
        m.parent_record,
        m.creator,
        m.wf_flag_task_step,
        m.wf_flag_task_step_icon,
        m.master_duedate,
        m.css_style_overall_due,
        m.next_scheduled_event,
        m.priority,
        m.tags,
        m.open_children,
        (
            select
                listagg(g_k_2_2, ', ')
            from
                gom_e2br3_g_k gk
            where
                    gk.master_id = m.master_id
                and gk.revision = m.revision
                and gk.g_k_1 = 1
        ) products,
        (
            select
                listagg(e_i_1_2, ', ')
            from
                gom_e2br3_e e
            where
                    e.master_id = m.master_id
                and e.revision = m.revision
        ) events,
        (
            case
                when exists (
                    select
                        1
                    from
                        gom_e2br3_e x
                    where
                            x.master_id = m.master_id
                        and x.revision = m.revision
                        and x.e_i_3_2a = 'true'
                ) then
                    'Yes'
                else
                    'No'
            end
        ) death,
        (
            case
                when exists (
                    select
                        1
                    from
                        gom_e2br3_e x
                    where
                            x.master_id = m.master_id
                        and x.revision = m.revision
                        and x.e_i_3_2b = 'true'
                ) then
                    'Yes'
                else
                    'No'
            end
        ) lifethreatening,
        (
            case
                when exists (
                    select
                        1
                    from
                        gom_e2br3_e x
                    where
                            x.master_id = m.master_id
                        and x.revision = m.revision
                        and x.e_i_3_2c = 'true'
                ) then
                    'Yes'
                else
                    'No'
            end
        ) hospitalization,
        (
            case
                when exists (
                    select
                        1
                    from
                        gom_e2br3_e x
                    where
                            x.master_id = m.master_id
                        and x.revision = m.revision
                        and x.e_i_3_2d = 'true'
                ) then
                    'Yes'
                else
                    'No'
            end
        ) disabling,
        (
            case
                when exists (
                    select
                        1
                    from
                        gom_e2br3_e x
                    where
                            x.master_id = m.master_id
                        and x.revision = m.revision
                        and x.e_i_3_2e = 'true'
                ) then
                    'Yes'
                else
                    'No'
            end
        ) anormaly,
        (
            case
                when exists (
                    select
                        1
                    from
                        gom_e2br3_e x
                    where
                            x.master_id = m.master_id
                        and x.revision = m.revision
                        and x.e_i_3_2f = 'true'
                ) then
                    'Yes'
                else
                    'No'
            end
        ) otherseriousness
    from
        view_page_118_record_list m;

