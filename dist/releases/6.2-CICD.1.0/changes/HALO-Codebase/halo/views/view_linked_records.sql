-- liquibase formatted sql
-- changeset HALO:1764329056761 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\view_linked_records.sql
-- sqlcl_snapshot src/database/halo/views/view_linked_records.sql:null:e2f459cd10fcb29b38844fd5195ceed81580fd32:create

create or replace force editionable view halo.view_linked_records (
    master_wf_id,
    master_id,
    title,
    type,
    workflow,
    status,
    territory,
    reportingdestination,
    organization,
    created,
    parent_master_id
) as
    select
        gm.master_wf_id,
        gm.master_id      record_id,
        gm.master_title   title,
        (
            select
                type
            from
                view_master_types
            where
                type_id = gm.master_type
        )                 type,
        (
            select
                wf_name
            from
                gom_wf
            where
                wf_id = gm.master_wf_id
        )                 workflow,
        nvl((
            select
                wf_task_name
            from
                gom_wf_tasks
            where
                wf_task_id in(
                    select
                        wf_task_instance_taskid
                    from
                        gom_wf_task_instance
                    where
                            wf_task_processrecordid = gm.master_id
                        and process_record_revision = gm.revision
                        and wf_task_instance_completed = 0
                )
        ), 'COMPLETED')   status,
        (
            select
                listagg(territory
                        || ' ('
                        || iso2char
                        || ')', ', ')
            from
                     gom_process_master_x_territory x
                join view_territories vt on vt.territory_id = x.gxt_territory_id
            where
                    x.gxt_master_id = gm.master_id
                and x.gxt_revision = gm.revision
        )                 territory,
        (
            select
                master_title
            from
                gom_process_master
            where
                    current_revision = 1
                and master_id = gm.master_orgentity_dest_id
        )                 reportingdestination,
        (
            select
                master_title
            from
                gom_process_master
            where
                    current_revision = 1
                and master_id = gm.master_orgentity_id
        )                 organization,
        master_createtime created,
        x.master_id       parent_master_id
    from
        gom_process_master gm
        left join (
            select distinct
                master_id,
                linked_master_id
            from
                gom_process_master_linked_records
        )                  x on x.linked_master_id = gm.master_id
    where
            gm.current_revision = 1
        and nvl(gm.master_deactivated, 0) = 0;

