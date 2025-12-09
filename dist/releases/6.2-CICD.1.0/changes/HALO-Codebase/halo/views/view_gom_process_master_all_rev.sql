-- liquibase formatted sql
-- changeset HALO:1764329054096 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\view_gom_process_master_all_rev.sql
-- sqlcl_snapshot src/database/halo/views/view_gom_process_master_all_rev.sql:null:dfd6c3de2a13ed2422cf6a533185af81c925f8db:create

create or replace force editionable view halo.view_gom_process_master_all_rev (
    master_user_id,
    revision,
    current_revision,
    master_id,
    master_lastchanged,
    master_createtime,
    master_orgentity_id,
    orgentity,
    master_product_id,
    product,
    territory,
    master_territory_id,
    master_study_id,
    study,
    master_title,
    master_description,
    master_wf_id,
    wf_name,
    master_notes,
    master_duedate,
    master_type,
    type,
    master_coreprocess,
    process,
    master_parent_id,
    master_orgentity_dest_id,
    dest_orgentity,
    master_snippets,
    current_task_name,
    master_workflow_complete,
    task_completed_time,
    master_approved_revision,
    master_deactivated,
    master_url,
    creator,
    region_id
) as
    select
        gpm.master_user_id,
        gpm.revision,
        gpm.current_revision,
        gpm.master_id,
        gpm.master_lastchanged,
        gpm.master_createtime,
        gpm.master_orgentity_id,
        (
            select
                master_title
            from
                gom_process_master
            where
                    nvl(master_deactivated, 0) = 0
                and current_revision = 1
                and gpm.master_orgentity_id = master_id
                and master_wf_id in ( 83, 1282, 1221 )
        )                                        orgentity,
        gpm.master_product_id,
        (
            select
                master_title
            from
                gom_process_master
            where
                    nvl(master_deactivated, 0) = 0
                and current_revision = 1
                and gpm.master_product_id = master_id
                and master_wf_id = 721
        )                                        product,
        terr.territory,
        terr.territory_id,
        gpm.master_study_id,
        (
            select
                master_title
            from
                gom_process_master
            where
                    nvl(master_deactivated, 0) = 0
                and current_revision = 1
                and gpm.master_study_id = master_id
                and master_wf_id = 401
        )                                        study,
        gpm.master_title,
        gpm.master_description,
        gpm.master_wf_id,
        gom_wf.wf_name,
        gpm.master_notes,
        gpm.master_duedate,
        gpm.master_type,
        vmt.type,
        gpm.master_coreprocess,
        proc.process,
        gpm.master_parent_id,
        gpm.master_orgentity_dest_id,
        (
            select
                master_title
            from
                gom_process_master
            where
                    nvl(master_deactivated, 0) = 0
                and current_revision = 1
                and gpm.master_orgentity_dest_id = master_id
                and master_wf_id in ( 83, 1282, 1221 )
        )                                        dest_orgentity,
        gpm.master_snippets,
        gt.wf_task_name                          current_task_name,
        gpm.master_workflow_complete             master_workflow_complete,
        instances.wf_task_instance_completedtime task_completed_time,
        gpm.master_approved_revision,
        nvl(gpm.master_deactivated, 0)           master_deactivated,
        gpm.master_url,
        gpm.master_created_by                    creator,
        terr.region_id
    from
        gom_process_master   gpm
        left join gom_wf_task_instance instances
        left join gom_wf_tasks         gt on gt.wf_task_id = instances.wf_task_instance_taskid on instances.wf_task_processrecordid = gpm.master_id
                                                                                          and instances.process_record_revision = gpm.revision
                                                                                          and nvl(instances.wf_task_instance_completed
                                                                                          , 0) = 0
        left join (
            select
                gxt.gxt_master_id,
                gxt.gxt_revision,
                listagg(vt.territory, ', ' on overflow truncate) within group(
                order by
                    vt.territory
                ) territory,
                listagg(vt.region_id, ', ' on overflow truncate) within group(
                order by
                    vt.region_id
                ) region_id,
                listagg(vt.territory_id, ', ') within group(
                order by
                    vt.territory_id
                ) territory_id
            from
                     gom_process_master_x_territory gxt
                join view_territories vt on vt.territory_id = gxt.gxt_territory_id
            group by
                gxt.gxt_master_id,
                gxt.gxt_revision
        )                    terr on terr.gxt_revision = gpm.revision
                  and terr.gxt_master_id = gpm.master_id
        left join view_processes       proc on proc.process_id = gpm.master_coreprocess
        left join view_master_types    vmt on vmt.type_id = gpm.master_type
        left join gom_wf on gom_wf.wf_id = gpm.master_wf_id
    where
        nvl(master_deactivated, 0) = 0;

