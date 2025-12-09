-- liquibase formatted sql
-- changeset HALODB:1764329891223 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_gom_dev_mfr_inv_code_choice.sql
-- sqlcl_snapshot src/database/halodb/views/vw_gom_dev_mfr_inv_code_choice.sql:null:4b478bddea36ae595fb0b16e16ba66799c2b3aae:create

create or replace force editionable view halodb.vw_gom_dev_mfr_inv_code_choice (
    gom_dev_mfr_inv_code_choice_id,
    gom_dev_mfr_inv_id,
    code_choice_value,
    code_choice_type_id,
    seq_significance,
    last_modified_date,
    entity_id
) as
    select
        src.gom_dev_mfr_inv_code_choice_id,
        src.gom_dev_mfr_inv_id,
        src.code_choice_value,
        src.code_choice_type_id,
        src.seq_significance,
        src.last_modified_date,
        src.entity_id
    from
        halodb.gom_dev_mfr_inv_code_choice src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

