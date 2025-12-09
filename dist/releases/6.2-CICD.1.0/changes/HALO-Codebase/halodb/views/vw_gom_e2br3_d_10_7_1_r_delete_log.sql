-- liquibase formatted sql
-- changeset HALODB:1764329894254 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_gom_e2br3_d_10_7_1_r_delete_log.sql
-- sqlcl_snapshot src/database/halodb/views/vw_gom_e2br3_d_10_7_1_r_delete_log.sql:null:8a230f51d96b17bc3dfd4ded7c19f03b9751cca9:create

create or replace force editionable view halodb.vw_gom_e2br3_d_10_7_1_r_delete_log (
    pk,
    gom_e2br3_d_10_7_1_r_id,
    deleted_rowid,
    deleted_by,
    session_id,
    deleted_timestamp
) as
    select
        src.pk,
        src.gom_e2br3_d_10_7_1_r_id,
        src.deleted_rowid,
        src.deleted_by,
        src.session_id,
        src.deleted_timestamp
    from
        halodb.gom_e2br3_d_10_7_1_r_delete_log src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

