-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329985288 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_mir_mfr_ref_multi_dev.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_mir_mfr_ref_multi_dev.sql:null:5312f5e29221411dd2b787862eb1b82ee7fc8d9b:create

create or replace force editionable view interface_datamart.vw_mir_mfr_ref_multi_dev (
    mir_mfr_ref_multi_dev_id,
    mir_admin_info_id,
    mfr_ref_multi_dev_value,
    last_modified_date,
    source_rowid
) as
    select
        src.mir_mfr_ref_multi_dev_id,
        src.mir_admin_info_id,
        src.mfr_ref_multi_dev_value,
        src.last_modified_date,
        src.rowid as source_rowid
    from
        halodb.vw_mir_mfr_ref_multi_dev src;

