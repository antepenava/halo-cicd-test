-- liquibase formatted sql
-- changeset HALO:1764329062732 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\view_page_118_record_list_light.sql
-- sqlcl_snapshot src/database/halo/views/view_page_118_record_list_light.sql:null:af2604c653bfb85dc9f4242041715a03c5702e4f:create

create or replace force editionable view halo.view_page_118_record_list_light (
    master_id,
    revision,
    master_title,
    master_type,
    master_wf_id,
    master_lastchanged,
    prefix,
    wfcompletedflag,
    territories,
    master_user_id,
    master_orgentity_id,
    master_url,
    master_description,
    master_notes,
    master_orgentity_dest_id,
    parent_record,
    master_duedate,
    priority,
    master_approved_revision,
    master_deactivated
) as
    select
        master_id,
        revision,
        master_title,
        master_type,
        master_wf_id,
        master_lastchanged,
        prefix,
        wfcompletedflag,
        territories,
        master_user_id,
        master_orgentity_id,
        master_url,
        master_description,
        master_notes,
        master_orgentity_dest_id,
        parent_record,
        master_duedate,
        priority,
        master_approved_revision,
        master_deactivated
    from
        (
            select
                gm.master_id,
                gm.revision,
                gm.master_title,
                gm.master_type,
                gm.master_wf_id,
                gm.master_lastchanged,
                gw.wf_recordprefix prefix,
                case
                    when gm.master_deactivated = 1       then
                        'NULLIFIED'
                    when gm.master_approved_revision = 1 then
                        'COMPLETED'
                    else
                        null
                end                wfcompletedflag,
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
                )                  parent_record,
                gm.master_duedate,
                gm.master_priority priority,
                gm.master_approved_revision,
                gm.master_deactivated
            from
                gom_process_master      gm
                left join view_master_territories vt on vt.master_id = gm.master_id
                                                        and vt.revision = gm.revision
                left join gom_wf                  gw on gw.wf_id = gm.master_wf_id
            where
                    current_revision = 1 
                    
                    ------------------
                    -- Filters on top of screen and Access filters (APPLY TO ALL!)
                    ------------------
                and gm.master_wf_id = v('P118_WF_SELECT')
                and ( ( nvl(
                        v('P118_SHOW_COMPLETED'),
                        0
                    ) = 1
                        and nvl(gm.master_workflow_complete, 0) = 1 )
                      or ( nvl(
                        v('P118_SHOW_OPEN'),
                        0
                    ) = 1
                           and nvl(gm.master_workflow_complete, 0) = 0 ) )
                and ( nvl(
                    v('P118_SHOW_ASSIGNED'),
                    0
                ) = 1
                      or gm.master_user_id = v('APP_USER')
                      or gm.master_user_id is null )
                and ( nvl(
                    v('P118_SHOW_NULLIFIED'),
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
        );

