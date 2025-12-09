-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329994139 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_sae_batch_delete_log.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_sae_batch_delete_log.sql:null:e36a13258b19e83f661082f9cf29a29032631852:create

create or replace force editionable view interface_datamart.vw_sae_batch_delete_log (
    pk,
    sae_batch_id,
    session_id,
    deleted_by,
    deleted_rowid,
    deleted_timestamp
) as
    select
        src.pk,
        src.sae_batch_id,
        src.session_id,
        src.deleted_by,
        src.deleted_rowid,
        src.deleted_timestamp
    from
        halodb.vw_sae_batch_delete_log src;

