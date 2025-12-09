-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329995291 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_trend_batch_delete_log.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_trend_batch_delete_log.sql:null:32a82e44f5ce1dd51ca9479c19ebc206092c3759:create

create or replace force editionable view interface_datamart.vw_trend_batch_delete_log (
    pk,
    session_id,
    trend_batch_id,
    deleted_by,
    deleted_rowid,
    deleted_timestamp
) as
    select
        src.pk,
        src.session_id,
        src.trend_batch_id,
        src.deleted_by,
        src.deleted_rowid,
        src.deleted_timestamp
    from
        halodb.vw_trend_batch_delete_log src;

