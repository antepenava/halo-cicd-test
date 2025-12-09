-- liquibase formatted sql
-- changeset HALODB:1764329901802 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_gom_master_metadata_delete_log.sql
-- sqlcl_snapshot src/database/halodb/views/vw_gom_master_metadata_delete_log.sql:null:4f62069253e38ca74f6a33379e3d28b04bad12d8:create

create or replace force editionable view halodb.vw_gom_master_metadata_delete_log (
    pk,
    gom_master_metadata_id,
    deleted_rowid,
    deleted_by,
    session_id,
    deleted_timestamp
) as
    select
        src.pk,
        src.gom_master_metadata_id,
        src.deleted_rowid,
        src.deleted_by,
        src.session_id,
        src.deleted_timestamp
    from
        halodb.gom_master_metadata_delete_log src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

