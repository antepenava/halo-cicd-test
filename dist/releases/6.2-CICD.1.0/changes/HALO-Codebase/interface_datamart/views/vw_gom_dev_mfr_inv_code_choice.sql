-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329959638 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_gom_dev_mfr_inv_code_choice.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_gom_dev_mfr_inv_code_choice.sql:null:f0e1a7939a0dd3165dc2c8a63d8db97ef9f0b7c0:create

create or replace force editionable view interface_datamart.vw_gom_dev_mfr_inv_code_choice (
    gom_dev_mfr_inv_code_choice_id,
    gom_dev_mfr_inv_id,
    code_choice_type_id,
    code_choice_value,
    seq_significance,
    last_modified_date,
    source_rowid
) as
    select
        src.gom_dev_mfr_inv_code_choice_id,
        src.gom_dev_mfr_inv_id,
        src.code_choice_type_id,
        src.code_choice_value,
        src.seq_significance,
        src.last_modified_date,
        src.rowid as source_rowid
    from
        halodb.vw_gom_dev_mfr_inv_code_choice src;

