-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329957666 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_gom_capa_x_task_delete_log.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_gom_capa_x_task_delete_log.sql:null:9b59d4ab807a783eaca94b8486c69f8e59627244:create

create or replace force editionable view interface_datamart.vw_gom_capa_x_task_delete_log (
    pk,
    gom_capa_x_task_id,
    session_id,
    deleted_by,
    deleted_rowid,
    deleted_timestamp
) as
    select
        src.pk,
        src.gom_capa_x_task_id,
        src.session_id,
        src.deleted_by,
        src.deleted_rowid,
        src.deleted_timestamp
    from
        halodb.vw_gom_capa_x_task_delete_log src;

