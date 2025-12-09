-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329986707 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_mir_similar_incidents_delete_log.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_mir_similar_incidents_delete_log.sql:null:7b5169bd164f9b896d211da267bf71c239cdf046:create

create or replace force editionable view interface_datamart.vw_mir_similar_incidents_delete_log (
    pk,
    mir_similar_incidents_id,
    session_id,
    deleted_by,
    deleted_rowid,
    deleted_timestamp
) as
    select
        src.pk,
        src.mir_similar_incidents_id,
        src.session_id,
        src.deleted_by,
        src.deleted_rowid,
        src.deleted_timestamp
    from
        halodb.vw_mir_similar_incidents_delete_log src;

