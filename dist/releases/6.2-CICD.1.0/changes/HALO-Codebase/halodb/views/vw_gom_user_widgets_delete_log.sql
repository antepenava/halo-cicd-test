-- liquibase formatted sql
-- changeset HALODB:1764329908441 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_gom_user_widgets_delete_log.sql
-- sqlcl_snapshot src/database/halodb/views/vw_gom_user_widgets_delete_log.sql:null:0ab0019266da31da3b0c9163df8ef514f24821b9:create

create or replace force editionable view halodb.vw_gom_user_widgets_delete_log (
    pk,
    gom_user_widgets_id,
    deleted_rowid,
    deleted_by,
    session_id,
    deleted_timestamp
) as
    select
        src.pk,
        src.gom_user_widgets_id,
        src.deleted_rowid,
        src.deleted_by,
        src.session_id,
        src.deleted_timestamp
    from
        halodb.gom_user_widgets_delete_log src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

