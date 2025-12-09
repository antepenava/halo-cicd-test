-- liquibase formatted sql
-- changeset HALODB:1764329930297 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_mir_patient_info_code_choice.sql
-- sqlcl_snapshot src/database/halodb/views/vw_mir_patient_info_code_choice.sql:null:ac59a445d978e0282e872b5e8eea9a5a0fd92c8a:create

create or replace force editionable view halodb.vw_mir_patient_info_code_choice (
    mir_patient_info_code_choice_id,
    mir_patient_info_id,
    mir_patient_info_choice_value,
    mir_patient_info_choice_type_id,
    seq_significance,
    last_modified_date
) as
    select
        src.mir_patient_info_code_choice_id,
        src.mir_patient_info_id,
        src.mir_patient_info_choice_value,
        src.mir_patient_info_choice_type_id,
        src.seq_significance,
        src.last_modified_date
    from
        halodb.mir_patient_info_code_choice src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

