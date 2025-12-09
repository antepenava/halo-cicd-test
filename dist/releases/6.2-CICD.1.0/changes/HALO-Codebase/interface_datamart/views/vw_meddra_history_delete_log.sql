-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329978780 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_meddra_history_delete_log.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_meddra_history_delete_log.sql:null:9e3ff06d9742d4edf1bb601a324d51f7bb71d3ab:create

create or replace force editionable view interface_datamart.vw_meddra_history_delete_log (
    pk,
    meddra_history_id,
    session_id,
    deleted_by,
    deleted_rowid,
    deleted_timestamp
) as
    select
        src.pk,
        src.meddra_history_id,
        src.session_id,
        src.deleted_by,
        src.deleted_rowid,
        src.deleted_timestamp
    from
        halodb.vw_meddra_history_delete_log src;

