-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329981769 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_meddra_smq_x_pt_delete_log.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_meddra_smq_x_pt_delete_log.sql:null:094617511cd461db4975a35e894bb48c5ac0e441:create

create or replace force editionable view interface_datamart.vw_meddra_smq_x_pt_delete_log (
    pk,
    meddra_smq_x_pt_id,
    session_id,
    deleted_by,
    deleted_rowid,
    deleted_timestamp
) as
    select
        src.pk,
        src.meddra_smq_x_pt_id,
        src.session_id,
        src.deleted_by,
        src.deleted_rowid,
        src.deleted_timestamp
    from
        halodb.vw_meddra_smq_x_pt_delete_log src;

