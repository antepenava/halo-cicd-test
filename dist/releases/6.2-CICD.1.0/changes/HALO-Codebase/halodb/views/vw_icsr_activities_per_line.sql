-- liquibase formatted sql
-- changeset HALODB:1764329913669 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_icsr_activities_per_line.sql
-- sqlcl_snapshot src/database/halodb/views/vw_icsr_activities_per_line.sql:null:253572afa017b490b6b0c2788c17bf989c233322:create

create or replace force editionable view halodb.vw_icsr_activities_per_line (
    incident_master_id,
    master_orgentity_id,
    record_revision,
    assigned_user,
    workflow,
    incident_priority,
    action_master_id,
    current_workflow_state,
    action_argus_case_num,
    action_argus_sequence_number,
    action_group_id_d,
    action_type_id_d,
    action_assigned_user,
    action_status_id_d,
    action_description,
    action_open_date,
    action_due_date,
    action_completion_date,
    action_last_updated,
    incident_seriousness,
    incident_causality_assessment,
    incident_listedness_d,
    incident_event_meddra_llt_d,
    incident_study_type,
    incident_study_number,
    susar_d,
    incident_report_type,
    incident_seriousness_d1,
    action_entity_id,
    record_created_date,
    record_modified_date
) as
    select
        src.incident_master_id,
        src.master_orgentity_id,
        src.record_revision,
        src.assigned_user,
        src.workflow,
        src.incident_priority,
        src.action_master_id,
        src.current_workflow_state,
        src.action_argus_case_num,
        src.action_argus_sequence_number,
        src.action_group_id_d,
        src.action_type_id_d,
        src.action_assigned_user,
        src.action_status_id_d,
        src.action_description,
        src.action_open_date,
        src.action_due_date,
        src.action_completion_date,
        src.action_last_updated,
        src.incident_seriousness,
        src.incident_causality_assessment,
        src.incident_listedness_d,
        src.incident_event_meddra_llt_d,
        src.incident_study_type,
        src.incident_study_number,
        src.susar_d,
        src.incident_report_type,
        src.incident_seriousness_d1,
        src.action_entity_id,
        src.record_created_date,
        src.record_modified_date
    from
        halodb.icsr_activities_per_line src
    where
        src.action_entity_id = 1
        or src.action_entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

