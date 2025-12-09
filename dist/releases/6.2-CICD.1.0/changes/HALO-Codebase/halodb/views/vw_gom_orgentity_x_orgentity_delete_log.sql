-- liquibase formatted sql
-- changeset HALODB:1764329903115 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_gom_orgentity_x_orgentity_delete_log.sql
-- sqlcl_snapshot src/database/halodb/views/vw_gom_orgentity_x_orgentity_delete_log.sql:null:e80db7f9935f01d167158ebd057624c6c264587e:create

create or replace force editionable view halodb.vw_gom_orgentity_x_orgentity_delete_log (
    pk,
    gom_orgentity_x_orgentity_id,
    deleted_rowid,
    deleted_by,
    session_id,
    deleted_timestamp
) as
    select
        src.pk,
        src.gom_orgentity_x_orgentity_id,
        src.deleted_rowid,
        src.deleted_by,
        src.session_id,
        src.deleted_timestamp
    from
        halodb.gom_orgentity_x_orgentity_delete_log src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

