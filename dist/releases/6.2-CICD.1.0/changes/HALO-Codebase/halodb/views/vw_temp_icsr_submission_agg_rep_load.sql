-- liquibase formatted sql
-- changeset HALODB:1764329941302 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_temp_icsr_submission_agg_rep_load.sql
-- sqlcl_snapshot src/database/halodb/views/vw_temp_icsr_submission_agg_rep_load.sql:null:6007c5e5efa870b827d2c15c2ad90a040845bdd0:create

create or replace force editionable view halodb.vw_temp_icsr_submission_agg_rep_load (
    master_id,
    revision,
    entity_id,
    submission_workflow,
    submission_workflow_state,
    incident_master_id,
    incident_revision,
    incident_assigned_user,
    incident_sender_unique_report_id,
    incident_sender_wwucid,
    incident_causality_assessment,
    incident_workflow_id,
    incident_workflow,
    icsr_wf_task_instance_taskid,
    icsr_wf_task_name
) as
    select
        master_id,
        revision,
        entity_id,
        submission_workflow,
        submission_workflow_state,
        incident_master_id,
        incident_revision,
        incident_assigned_user,
        incident_sender_unique_report_id,
        incident_sender_wwucid,
        incident_causality_assessment,
        incident_workflow_id,
        incident_workflow,
        icsr_wf_task_instance_taskid,
        icsr_wf_task_name
    from
        halodb.temp_icsr_submission_agg_rep_load src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('HALO_CTX', 'HALO_ENTITY_ID');

