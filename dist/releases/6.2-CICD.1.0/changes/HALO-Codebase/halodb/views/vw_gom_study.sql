-- liquibase formatted sql
-- changeset HALODB:1764329907142 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_gom_study.sql
-- sqlcl_snapshot src/database/halodb/views/vw_gom_study.sql:null:37b4c0b7b62dd273b9ce9ef36f1bdb6554385d11:create

create or replace force editionable view halodb.vw_gom_study (
    gom_study_id,
    master_id,
    revision,
    status,
    phase,
    start_date,
    end_planned_date,
    end_date,
    sponsor_name,
    territory_notes,
    objectives,
    keywords,
    focus,
    enrolment,
    protocol_num,
    protocol_title,
    project_id,
    trial_identifier,
    api,
    api_notes,
    drug_identifier,
    pass,
    pass_eu,
    paes,
    blinding_type,
    blinding_status,
    study_type_id,
    other_study_type,
    last_modified_date,
    entity_id
) as
    select
        src.gom_study_id,
        src.master_id,
        src.revision,
        src.status,
        src.phase,
        src.start_date,
        src.end_planned_date,
        src.end_date,
        src.sponsor_name,
        src.territory_notes,
        src.objectives,
        src.keywords,
        src.focus,
        src.enrolment,
        src.protocol_num,
        src.protocol_title,
        src.project_id,
        src.trial_identifier,
        src.api,
        src.api_notes,
        src.drug_identifier,
        src.pass,
        src.pass_eu,
        src.paes,
        src.blinding_type,
        src.blinding_status,
        src.study_type_id,
        src.other_study_type,
        src.last_modified_date,
        src.entity_id
    from
        halodb.gom_study src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

