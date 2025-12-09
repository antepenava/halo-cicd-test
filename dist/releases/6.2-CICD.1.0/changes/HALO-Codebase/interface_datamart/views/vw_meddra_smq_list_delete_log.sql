-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329981485 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_meddra_smq_list_delete_log.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_meddra_smq_list_delete_log.sql:null:112fabc85320e1d4db9f5b2bf159b03d61a4404d:create

create or replace force editionable view interface_datamart.vw_meddra_smq_list_delete_log (
    pk,
    meddra_smq_list_id,
    session_id,
    deleted_by,
    deleted_rowid,
    deleted_timestamp
) as
    select
        src.pk,
        src.meddra_smq_list_id,
        src.session_id,
        src.deleted_by,
        src.deleted_rowid,
        src.deleted_timestamp
    from
        halodb.vw_meddra_smq_list_delete_log src;

