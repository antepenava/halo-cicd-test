-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329993679 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_psr_batch_delete_log.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_psr_batch_delete_log.sql:null:74a3126b56ab24bc38feb7134a5b7c3ed576a4a8:create

create or replace force editionable view interface_datamart.vw_psr_batch_delete_log (
    pk,
    psr_batch_id,
    session_id,
    deleted_by,
    deleted_rowid,
    deleted_timestamp
) as
    select
        src.pk,
        src.psr_batch_id,
        src.session_id,
        src.deleted_by,
        src.deleted_rowid,
        src.deleted_timestamp
    from
        halodb.vw_psr_batch_delete_log src;

