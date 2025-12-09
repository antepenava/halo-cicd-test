-- liquibase formatted sql
-- changeset HALODB:1764329893717 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_gom_e2br3_c_5_1_r.sql
-- sqlcl_snapshot src/database/halodb/views/vw_gom_e2br3_c_5_1_r.sql:null:bbe5cfd366846be5cb05e54a67d384e8b504c7e1:create

create or replace force editionable view halodb.vw_gom_e2br3_c_5_1_r (
    id,
    master_id,
    revision,
    seq_num,
    c_5_1_r_1,
    c_5_1_r_2,
    c_5_1_r_3,
    last_modified_date,
    entity_id
) as
    select
        src.id,
        src.master_id,
        src.revision,
        src.seq_num,
        src.c_5_1_r_1,
        src.c_5_1_r_2,
        src.c_5_1_r_3,
        src.last_modified_date,
        src.entity_id
    from
        halodb.gom_e2br3_c_5_1_r src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

