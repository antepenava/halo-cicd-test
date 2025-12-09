-- liquibase formatted sql
-- changeset HALODB:1764329898666 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_gom_event_listedness_delete_log.sql
-- sqlcl_snapshot src/database/halodb/views/vw_gom_event_listedness_delete_log.sql:null:82ec487c6f62f647bf5135713b670b3e5bf4df4b:create

create or replace force editionable view halodb.vw_gom_event_listedness_delete_log (
    pk,
    gom_event_listedness_id,
    deleted_rowid,
    deleted_by,
    session_id,
    deleted_timestamp
) as
    select
        src.pk,
        src.gom_event_listedness_id,
        src.deleted_rowid,
        src.deleted_by,
        src.session_id,
        src.deleted_timestamp
    from
        halodb.gom_event_listedness_delete_log src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

