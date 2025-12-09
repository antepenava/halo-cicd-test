-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329985170 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_mir_mfr_ref_fsca.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_mir_mfr_ref_fsca.sql:null:922e67717b5b8eeaf6649ddaf8fec384fff177cf:create

create or replace force editionable view interface_datamart.vw_mir_mfr_ref_fsca (
    mir_mfr_ref_fsca_id,
    mir_admin_info_id,
    mfr_ref_fsca_value,
    last_modified_date,
    source_rowid
) as
    select
        src.mir_mfr_ref_fsca_id,
        src.mir_admin_info_id,
        src.mfr_ref_fsca_value,
        src.last_modified_date,
        src.rowid as source_rowid
    from
        halodb.vw_mir_mfr_ref_fsca src;

