-- liquibase formatted sql
-- changeset HALODB:1764329891693 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_gom_dev_similar_incidents_delete_log.sql
-- sqlcl_snapshot src/database/halodb/views/vw_gom_dev_similar_incidents_delete_log.sql:null:7f8826d6c7a592a8313d243afb8e465c7c6c8276:create

create or replace force editionable view halodb.vw_gom_dev_similar_incidents_delete_log (
    pk,
    gom_dev_similar_incidents_id,
    deleted_rowid,
    deleted_by,
    session_id,
    deleted_timestamp
) as
    select
        src.pk,
        src.gom_dev_similar_incidents_id,
        src.deleted_rowid,
        src.deleted_by,
        src.session_id,
        src.deleted_timestamp
    from
        halodb.gom_dev_similar_incidents_delete_log src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

