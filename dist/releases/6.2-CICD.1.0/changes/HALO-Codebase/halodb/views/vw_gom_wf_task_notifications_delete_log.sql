-- liquibase formatted sql
-- changeset HALODB:1764329909870 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_gom_wf_task_notifications_delete_log.sql
-- sqlcl_snapshot src/database/halodb/views/vw_gom_wf_task_notifications_delete_log.sql:null:5fdad55f398bf960c0709fe9291f773829b55b6c:create

create or replace force editionable view halodb.vw_gom_wf_task_notifications_delete_log (
    pk,
    gom_wf_task_notifications_id,
    deleted_rowid,
    deleted_by,
    session_id,
    deleted_timestamp
) as
    select
        src.pk,
        src.gom_wf_task_notifications_id,
        src.deleted_rowid,
        src.deleted_by,
        src.session_id,
        src.deleted_timestamp
    from
        halodb.gom_wf_task_notifications_delete_log src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

