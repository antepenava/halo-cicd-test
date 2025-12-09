-- liquibase formatted sql
-- changeset HALODB:1764329929372 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_mir_mfr_inv_code_choice.sql
-- sqlcl_snapshot src/database/halodb/views/vw_mir_mfr_inv_code_choice.sql:null:9e466fdbcf64c8760d96bef3bf0cfbc88d9af8db:create

create or replace force editionable view halodb.vw_mir_mfr_inv_code_choice (
    mir_mfr_inv_code_choice_id,
    mir_mfr_investigation_id,
    mir_mfr_inv_code_choice_value,
    mir_mfr_inv_code_choice_type_id,
    seq_significance,
    last_modified_date
) as
    select
        src.mir_mfr_inv_code_choice_id,
        src.mir_mfr_investigation_id,
        src.mir_mfr_inv_code_choice_value,
        src.mir_mfr_inv_code_choice_type_id,
        src.seq_significance,
        src.last_modified_date
    from
        halodb.mir_mfr_inv_code_choice src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

