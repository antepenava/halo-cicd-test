-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329998387 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_worklog.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_worklog.sql:null:db49ba0681f9cbddde74ef1bd486069b28d9dcde:create

create or replace force editionable view interface_datamart.vw_worklog (
    master_id,
    master_notes,
    revision,
    master_title,
    workflow,
    record_created,
    task_created,
    task_completed,
    late,
    routed_back,
    task,
    "USER",
    wf_task_type,
    breach_reason,
    wf_task_instance_ltitime,
    compliance_impact,
    capa_required,
    es_id,
    wf_id,
    wf_task_id,
    wf_task_instance_id,
    wf_task_instance_wfcomplete,
    wf_task_instance_nullified,
    wf_task_instance_notes,
    wf_task_instance_dueby,
    wf_task_instance_escalateby,
    wf_task_instance_lastchanged,
    last_modified_date,
    source_rowid
) as
    select
        gm.master_id                                                                          as master_id,
        gm.master_notes                                                                       as master_notes,
        gm.revision                                                                           revision,
        gm.master_title                                                                       as master_title,
        wf.wf_name                                                                            as workflow,
        gm.master_createtime                                                                  as record_created,
        gi.wf_task_instance_createtime                                                        as task_created,
        wf_task_instance_completedtime                                                        as task_completed,
        decode(gi.wf_task_instance_completedlate, 1, 'Yes', 'No')                             as late,
        decode(gi.wf_task_instance_routedback, 1, 'Yes', 'No')                                as routed_back,
        gt.wf_task_name                                                                       as task,
        gi.wf_task_instance_login_user_id                                                     as "USER",
        gt.wf_task_type,
        gi.wf_task_instance_ltireason                                                         as breach_reason,
        gi.wf_task_instance_ltitime,
        decode(gi.wf_task_instance_ltiimpact, 1, 'Yes', 0, 'No',
               'N/A')                                                                         as compliance_impact,
        decode(gi.wf_task_instance_ltifollowup, 1, 'Yes', 0, 'No',
               'N/A')                                                                         as capa_required,
        es.es_id,
        gi.wf_id,
        gt.wf_task_id,
        gi.wf_task_instance_id,
        gi.wf_task_instance_wfcomplete,
        gi.wf_task_instance_nullified,
        gi.wf_task_instance_notes,
        gi.wf_task_instance_dueby,
        gi.wf_task_instance_escalateby,
        gi.wf_task_instance_lastchanged,
        coalesce(wf_task_instance_completedtime, gm.master_lastchanged, gm.master_createtime) last_modified_date,
        gi.rowid                                                                              as source_rowid
    from
             halodb.vw_gom_process_master gm
        join halodb.vw_gom_wf_task_instance gi on gi.wf_task_processrecordid = gm.master_id
                                                  and gi.process_record_revision = gm.revision
        left join halodb.vw_gom_es               es on es.wf_task_instance_id = gi.wf_task_instance_id -- Electronic signatures
        join halodb.vw_gom_wf_tasks         gt on gi.wf_task_instance_taskid = gt.wf_task_id
        join halodb.vw_gom_wf               wf on wf.wf_id = gi.wf_id;

