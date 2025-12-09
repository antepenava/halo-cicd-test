-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329982860 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_mir_clinical_event_info_code_choice.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_mir_clinical_event_info_code_choice.sql:null:c54243b8f0fed59bbab8c3b3fd96345054cf5d35:create

create or replace force editionable view interface_datamart.vw_mir_clinical_event_info_code_choice (
    mir_clinical_event_info_code_choice_id,
    mir_clinical_event_info_id,
    imdrf_code_choice_value,
    seq_significance,
    last_modified_date,
    source_rowid
) as
    select
        src.mir_clinical_event_info_code_choice_id,
        src.mir_clinical_event_info_id,
        src.imdrf_code_choice_value,
        src.seq_significance,
        src.last_modified_date,
        src.rowid as source_rowid
    from
        halodb.vw_mir_clinical_event_info_code_choice src;

