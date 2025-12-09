-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329985412 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_mir_nca_ref_fsca.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_mir_nca_ref_fsca.sql:null:3faee63b9b084fe45881b24a3ecf671be0617ac1:create

create or replace force editionable view interface_datamart.vw_mir_nca_ref_fsca (
    mir_nca_ref_fsca_id,
    mir_admin_info_id,
    nca_ref_fsca_value,
    last_modified_date,
    source_rowid
) as
    select
        src.mir_nca_ref_fsca_id,
        src.mir_admin_info_id,
        src.nca_ref_fsca_value,
        src.last_modified_date,
        src.rowid as source_rowid
    from
        halodb.vw_mir_nca_ref_fsca src;

