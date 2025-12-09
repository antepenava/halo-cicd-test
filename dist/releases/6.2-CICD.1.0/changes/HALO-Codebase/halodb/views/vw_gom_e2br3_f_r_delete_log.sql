-- liquibase formatted sql
-- changeset HALODB:1764329896234 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_gom_e2br3_f_r_delete_log.sql
-- sqlcl_snapshot src/database/halodb/views/vw_gom_e2br3_f_r_delete_log.sql:null:3d9db53165a27902e20520603d734b07c834d485:create

create or replace force editionable view halodb.vw_gom_e2br3_f_r_delete_log (
    pk,
    gom_e2br3_f_r_id,
    deleted_rowid,
    deleted_by,
    session_id,
    deleted_timestamp
) as
    select
        src.pk,
        src.gom_e2br3_f_r_id,
        src.deleted_rowid,
        src.deleted_by,
        src.session_id,
        src.deleted_timestamp
    from
        halodb.gom_e2br3_f_r_delete_log src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

