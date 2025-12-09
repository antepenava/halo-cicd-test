-- liquibase formatted sql
-- changeset HALODB:1764329893281 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_gom_e2br3_c_1_9_1_r.sql
-- sqlcl_snapshot src/database/halodb/views/vw_gom_e2br3_c_1_9_1_r.sql:null:c3eb3c3db562bed16ca6178ff6a2580bc4eb3ae3:create

create or replace force editionable view halodb.vw_gom_e2br3_c_1_9_1_r (
    id,
    master_id,
    revision,
    seq_num,
    c_1_9_1_r_1,
    c_1_9_1_r_2,
    last_modified_date,
    entity_id
) as
    select
        src.id,
        src.master_id,
        src.revision,
        src.seq_num,
        src.c_1_9_1_r_1,
   --SRC.C_1_9_1_R_1_LOCAL,   -- B5   -- Dropped
        src.c_1_9_1_r_2, 
   --SRC.C_1_9_1_R_2_LOCAL,   -- B5   -- Dropped
        src.last_modified_date,
        src.entity_id
    from
        halodb.gom_e2br3_c_1_9_1_r src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

