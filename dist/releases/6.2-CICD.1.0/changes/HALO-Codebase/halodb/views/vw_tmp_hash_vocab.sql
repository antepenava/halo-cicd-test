-- liquibase formatted sql
-- changeset HALODB:1764329941801 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_tmp_hash_vocab.sql
-- sqlcl_snapshot src/database/halodb/views/vw_tmp_hash_vocab.sql:null:d43e14a3d2abef7be49e9866847b283e52ab2fe7:create

create or replace force editionable view halodb.vw_tmp_hash_vocab (
    tmp_hash_vocab_id,
    shingle,
    count_instances,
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
        src.tmp_hash_vocab_id,
        src.shingle,
        src.count_instances,
        src.v01,
        src.v02,
        src.v03,
        src.v04,
        src.v05,
        src.v06,
        src.v07,
        src.v08,
        src.v09,
        src.v10,
        src.v11,
        src.v12,
        src.v13,
        src.v14,
        src.v15,
        src.v16,
        src.v17,
        src.v18,
        src.v19,
        src.v20,
        src.vtmp
    from
        halodb.tmp_hash_vocab src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

