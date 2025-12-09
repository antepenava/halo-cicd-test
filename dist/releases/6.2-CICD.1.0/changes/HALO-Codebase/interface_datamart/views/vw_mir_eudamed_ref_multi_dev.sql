-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329984422 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_mir_eudamed_ref_multi_dev.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_mir_eudamed_ref_multi_dev.sql:null:d381845a1aa1e9fee37fedc2a4f78e146ce4a491:create

create or replace force editionable view interface_datamart.vw_mir_eudamed_ref_multi_dev (
    mir_eudamed_ref_multi_dev_id,
    mir_admin_info_id,
    eudamed_ref_multi_dev_value,
    last_modified_date,
    source_rowid
) as
    select
        src.mir_eudamed_ref_multi_dev_id,
        src.mir_admin_info_id,
        src.eudamed_ref_multi_dev_value,
        src.last_modified_date,
        src.rowid as source_rowid
    from
        halodb.vw_mir_eudamed_ref_multi_dev src;

