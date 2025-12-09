-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329985693 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_mir_patient_info_code_choice.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_mir_patient_info_code_choice.sql:null:c9cbdf8e958d92209ae2ee23398939ef66f742f4:create

create or replace force editionable view interface_datamart.vw_mir_patient_info_code_choice (
    mir_patient_info_code_choice_id,
    mir_patient_info_id,
    mir_patient_info_choice_type_id,
    mir_patient_info_choice_value,
    seq_significance,
    last_modified_date,
    source_rowid
) as
    select
        src.mir_patient_info_code_choice_id,
        src.mir_patient_info_id,
        src.mir_patient_info_choice_type_id,
        src.mir_patient_info_choice_value,
        src.seq_significance,
        src.last_modified_date,
        src.rowid as source_rowid
    from
        halodb.vw_mir_patient_info_code_choice src;

