-- liquibase formatted sql
-- changeset HALODB:1764329942129 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_trend_batch_delete_log.sql
-- sqlcl_snapshot src/database/halodb/views/vw_trend_batch_delete_log.sql:null:8016df08d9ee0f224e94488541ba17cc8549aa6b:create

create or replace force editionable view halodb.vw_trend_batch_delete_log (
    pk,
    trend_batch_id,
    deleted_rowid,
    deleted_by,
    session_id,
    deleted_timestamp
) as
    select
        src.pk,
        src.trend_batch_id,
        src.deleted_rowid,
        src.deleted_by,
        src.session_id,
        src.deleted_timestamp
    from
        halodb.trend_batch_delete_log src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

