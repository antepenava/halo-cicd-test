-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329980144 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_meddra_release_delete_log.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_meddra_release_delete_log.sql:null:172e6d1dfce6c1a84133b036b67a707747474142:create

create or replace force editionable view interface_datamart.vw_meddra_release_delete_log (
    pk,
    meddra_release_id,
    session_id,
    deleted_by,
    deleted_rowid,
    deleted_timestamp
) as
    select
        src.pk,
        src.meddra_release_id,
        src.session_id,
        src.deleted_by,
        src.deleted_rowid,
        src.deleted_timestamp
    from
        halodb.vw_meddra_release_delete_log src;

