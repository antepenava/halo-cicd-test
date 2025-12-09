-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329985517 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_mir_nca_ref_multi_dev.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_mir_nca_ref_multi_dev.sql:null:bafeb24261622f26c69551cd7c3b949728b1fd86:create

create or replace force editionable view interface_datamart.vw_mir_nca_ref_multi_dev (
    mir_nca_ref_multi_dev_id,
    mir_admin_info_id,
    nca_ref_multi_dev_value,
    last_modified_date,
    source_rowid
) as
    select
        src.mir_nca_ref_multi_dev_id,
        src.mir_admin_info_id,
        src.nca_ref_multi_dev_value,
        src.last_modified_date,
        src.rowid as source_rowid
    from
        halodb.vw_mir_nca_ref_multi_dev src;

