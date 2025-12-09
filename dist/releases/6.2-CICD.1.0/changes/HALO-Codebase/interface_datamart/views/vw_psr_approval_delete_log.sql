-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329993530 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_psr_approval_delete_log.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_psr_approval_delete_log.sql:null:29d7573c4208b0591627c675e8c7ac1f6279687a:create

create or replace force editionable view interface_datamart.vw_psr_approval_delete_log (
    pk,
    psr_approval_id,
    session_id,
    deleted_by,
    deleted_rowid,
    deleted_timestamp
) as
    select
        src.pk,
        src.psr_approval_id,
        src.session_id,
        src.deleted_by,
        src.deleted_rowid,
        src.deleted_timestamp
    from
        halodb.vw_psr_approval_delete_log src;

