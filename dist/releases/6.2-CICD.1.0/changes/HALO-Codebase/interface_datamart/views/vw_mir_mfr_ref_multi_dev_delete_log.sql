-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329985350 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_mir_mfr_ref_multi_dev_delete_log.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_mir_mfr_ref_multi_dev_delete_log.sql:null:047705cac092335b1429e0e142e259e0c4f619ae:create

create or replace force editionable view interface_datamart.vw_mir_mfr_ref_multi_dev_delete_log (
    pk,
    mir_mfr_ref_multi_dev_id,
    session_id,
    deleted_by,
    deleted_rowid,
    deleted_timestamp
) as
    select
        src.pk,
        src.mir_mfr_ref_multi_dev_id,
        src.session_id,
        src.deleted_by,
        src.deleted_rowid,
        src.deleted_timestamp
    from
        halodb.vw_mir_mfr_ref_multi_dev_delete_log src;

