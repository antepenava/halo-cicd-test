-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329957103 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_gom_attachment_delete_log.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_gom_attachment_delete_log.sql:null:9c0b92f40392028a7e11cb44d2b27e28225b54f1:create

create or replace force editionable view interface_datamart.vw_gom_attachment_delete_log (
    pk,
    gom_attachment_id,
    session_id,
    deleted_by,
    deleted_rowid,
    deleted_timestamp
) as
    select
        src.pk,
        src.gom_attachment_id,
        src.session_id,
        src.deleted_by,
        src.deleted_rowid,
        src.deleted_timestamp
    from
        halodb.vw_gom_attachment_delete_log src;

