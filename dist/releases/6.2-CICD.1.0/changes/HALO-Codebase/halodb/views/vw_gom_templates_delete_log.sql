-- liquibase formatted sql
-- changeset HALODB:1764329907780 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_gom_templates_delete_log.sql
-- sqlcl_snapshot src/database/halodb/views/vw_gom_templates_delete_log.sql:null:600bfd61be5ebd229492ff76d65d63be23db2e22:create

create or replace force editionable view halodb.vw_gom_templates_delete_log (
    pk,
    gom_templates_id,
    deleted_rowid,
    deleted_by,
    session_id,
    deleted_timestamp
) as
    select
        src.pk,
        src.gom_templates_id,
        src.deleted_rowid,
        src.deleted_by,
        src.session_id,
        src.deleted_timestamp
    from
        halodb.gom_templates_delete_log src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

