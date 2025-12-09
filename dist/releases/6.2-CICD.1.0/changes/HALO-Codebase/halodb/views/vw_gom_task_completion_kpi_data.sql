-- liquibase formatted sql
-- changeset HALODB:1764329907395 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_gom_task_completion_kpi_data.sql
-- sqlcl_snapshot src/database/halodb/views/vw_gom_task_completion_kpi_data.sql:null:d735c07522968897a16b31732383dfb6451db10b:create

create or replace force editionable view halodb.vw_gom_task_completion_kpi_data (
    master_id,
    revision,
    master_title,
    master_type,
    master_lastchanged,
    orgentity_id,
    product_id,
    territory_id,
    region_id,
    study_id,
    instance_id,
    completed_late,
    routed_back,
    completed,
    completed_time,
    task_name,
    task_id,
    wf_name,
    wf_id,
    process_id,
    completedif,
    recordprefix,
    entity_id
) as
    select
        gm.master_id,
        gm.revision,
        gm.master_title,
        gm.master_type,
        gm.master_lastchanged,
        gm.master_orgentity_id                    orgentity_id,
        gm.master_product_id                      product_id,
        vt.territory_id,
        vt.region_id,
        gm.master_study_id                        study_id,
        gi.wf_task_instance_id                    instance_id,
        nvl(gi.wf_task_instance_completedlate, 0) completed_late,
        nvl(gi.wf_task_instance_routedback, 0)    routed_back,
        nvl(gi.wf_task_instance_completed, 0)     completed,
        gi.wf_task_instance_completedtime         completed_time,
        gt.wf_task_name                           task_name,
        gt.wf_task_id                             task_id,
        gw.wf_name                                wf_name,
        gw.wf_id                                  wf_id,
        gw.wf_coreprocess                         process_id,
        gi.wf_task_instance_completedif           completedif,
        gw.wf_recordprefix                        recordprefix,
        gm.entity_id
    from
             gom_wf_task_instance gi
        join gom_wf                         gw on gw.wf_id = gi.wf_id
        join gom_wf_tasks                   gt on gt.wf_task_id = gi.wf_task_instance_taskid
        join gom_process_master             gm
        left join gom_process_master_x_territory gxt
        left join (
            select
                lv_charval1 territory,
                lv_numval1  territory_id,
                lv_numval2  region_id,
                entity_id
            from
                gom_lv
            where
                gom_lv.lv_refid = 1
        )                              vt on vt.territory_id = gxt.gxt_territory_id
                and gxt.entity_id = vt.entity_id on gxt.gxt_master_id = gm.master_id
                                                    and gxt.gxt_revision = gm.revision on gm.master_id = gi.wf_task_processrecordid
                                                                                          and gm.revision = gi.process_record_revision
    where
        nvl(gi.wf_task_instance_nullified, 0) = 0
    order by
        1,
        2 desc;

