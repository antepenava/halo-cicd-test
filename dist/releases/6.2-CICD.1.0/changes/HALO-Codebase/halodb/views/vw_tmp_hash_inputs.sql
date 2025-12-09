-- liquibase formatted sql
-- changeset HALODB:1764329941707 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_tmp_hash_inputs.sql
-- sqlcl_snapshot src/database/halodb/views/vw_tmp_hash_inputs.sql:null:afefd5c3280ce4b782e069952adc23f46c7fb785:create

create or replace force editionable view halodb.vw_tmp_hash_inputs (
    tmp_hash_input_id,
    source_str,
    v01,
    v02,
    v03,
    v04,
    v05,
    v06,
    v07,
    v08,
    v09,
    v10,
    v11,
    v12,
    v13,
    v14,
    v15,
    v16,
    v17,
    v18,
    v19,
    v20,
    vtmp
) as
    select
        tmp_hash_input_id,
        source_str,
        v01,
        v02,
        v03,
        v04,
        v05,
        v06,
        v07,
        v08,
        v09,
        v10,
        v11,
        v12,
        v13,
        v14,
        v15,
        v16,
        v17,
        v18,
        v19,
        v20,
        vtmp
    from
        halodb.tmp_hash_inputs
    where
        entity_id = 1
        or entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

