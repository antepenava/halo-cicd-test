-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329984488 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_mir_eudamed_ref_multi_dev_delete_log.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_mir_eudamed_ref_multi_dev_delete_log.sql:null:c755f08bcdeebb49c7231ebbb3d18b170b52d824:create

create or replace force editionable view interface_datamart.vw_mir_eudamed_ref_multi_dev_delete_log (
    pk,
    mir_eudamed_ref_multi_dev_id,
    session_id,
    deleted_by,
    deleted_rowid,
    deleted_timestamp
) as
    select
        src.pk,
        src.mir_eudamed_ref_multi_dev_id,
        src.session_id,
        src.deleted_by,
        src.deleted_rowid,
        src.deleted_timestamp
    from
        halodb.vw_mir_eudamed_ref_multi_dev_delete_log src;

