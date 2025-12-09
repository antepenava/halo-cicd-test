-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329978467 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_meddra_full_delete_log.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_meddra_full_delete_log.sql:null:c27c1e31d4cb7b220a4febbad3fda32269926b38:create

create or replace force editionable view interface_datamart.vw_meddra_full_delete_log (
    pk,
    meddra_full_id,
    session_id,
    deleted_by,
    deleted_rowid,
    deleted_timestamp
) as
    select
        src.pk,
        src.meddra_full_id,
        src.session_id,
        src.deleted_by,
        src.deleted_rowid,
        src.deleted_timestamp
    from
        halodb.vw_meddra_full_delete_log src;

