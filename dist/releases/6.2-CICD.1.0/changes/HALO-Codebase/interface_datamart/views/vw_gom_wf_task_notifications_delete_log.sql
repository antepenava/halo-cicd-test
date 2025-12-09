-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329970081 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_gom_wf_task_notifications_delete_log.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_gom_wf_task_notifications_delete_log.sql:null:2d44586f1a97993cd80ea1cb0bdb0e8441e7b4ae:create

create or replace force editionable view interface_datamart.vw_gom_wf_task_notifications_delete_log (
    pk,
    gom_wf_task_notifications_id,
    session_id,
    deleted_by,
    deleted_rowid,
    deleted_timestamp
) as
    select
        src.pk,
        src.gom_wf_task_notifications_id,
        src.session_id,
        src.deleted_by,
        src.deleted_rowid,
        src.deleted_timestamp
    from
        halodb.vw_gom_wf_task_notifications_delete_log src;

