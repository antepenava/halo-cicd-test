-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329970244 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_gom_wf_tasks_delete_log.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_gom_wf_tasks_delete_log.sql:null:f98aaffd62056d8ac84c93bf988fe3111dd57180:create

create or replace force editionable view interface_datamart.vw_gom_wf_tasks_delete_log (
    pk,
    gom_wf_tasks_id,
    session_id,
    deleted_by,
    deleted_rowid,
    deleted_timestamp
) as
    select
        src.pk,
        src.gom_wf_tasks_id,
        src.session_id,
        src.deleted_by,
        src.deleted_rowid,
        src.deleted_timestamp
    from
        halodb.vw_gom_wf_tasks_delete_log src;

