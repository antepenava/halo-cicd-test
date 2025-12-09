-- liquibase formatted sql
-- changeset HALODB:1764329893602 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_gom_e2br3_c_4_r.sql
-- sqlcl_snapshot src/database/halodb/views/vw_gom_e2br3_c_4_r.sql:null:23d54f64acb0e59f7671883c43f9643edd045ec0:create

create or replace force editionable view halodb.vw_gom_e2br3_c_4_r (
    id,
    master_id,
    revision,
    seq_num,
    c_4_r_1,
    c_4_r_2,
    c_4_r_2_file_name,
    c_4_r_2_media_type,
    attachment_id,
    last_modified_date,
    entity_id
) as
    select
        src.id,
        src.master_id,
        src.revision,
        src.seq_num,
        src.c_4_r_1,
        src.c_4_r_2,
        src.c_4_r_2_file_name,
        src.c_4_r_2_media_type,
        src.attachment_id,
        src.last_modified_date,
        src.entity_id
    from
        halodb.gom_e2br3_c_4_r src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

