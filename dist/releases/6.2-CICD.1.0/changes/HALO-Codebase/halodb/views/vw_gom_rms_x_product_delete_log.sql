-- liquibase formatted sql
-- changeset HALODB:1764329906340 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_gom_rms_x_product_delete_log.sql
-- sqlcl_snapshot src/database/halodb/views/vw_gom_rms_x_product_delete_log.sql:null:17d313d4459e58a6ce3a98d04d76c7127212e24c:create

create or replace force editionable view halodb.vw_gom_rms_x_product_delete_log (
    pk,
    gom_rms_x_product_id,
    deleted_rowid,
    deleted_by,
    session_id,
    deleted_timestamp
) as
    select
        src.pk,
        src.gom_rms_x_product_id,
        src.deleted_rowid,
        src.deleted_by,
        src.session_id,
        src.deleted_timestamp
    from
        halodb.gom_rms_x_product_delete_log src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

