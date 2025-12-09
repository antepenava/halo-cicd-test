-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329959702 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_gom_dev_mfr_inv_delete_log.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_gom_dev_mfr_inv_delete_log.sql:null:7a446707476c54067aa7056d933f9c289bc5bd04:create

create or replace force editionable view interface_datamart.vw_gom_dev_mfr_inv_delete_log (
    pk,
    gom_dev_mfr_inv_id,
    session_id,
    deleted_by,
    deleted_rowid,
    deleted_timestamp
) as
    select
        src.pk,
        src.gom_dev_mfr_inv_id,
        src.session_id,
        src.deleted_by,
        src.deleted_rowid,
        src.deleted_timestamp
    from
        halodb.vw_gom_dev_mfr_inv_delete_log src;

