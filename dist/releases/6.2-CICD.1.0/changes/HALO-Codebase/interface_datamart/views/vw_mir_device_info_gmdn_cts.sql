-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329984195 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_mir_device_info_gmdn_cts.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_mir_device_info_gmdn_cts.sql:null:27cc26c1ed5165e8906fe996e1e2f3cddde32fbd:create

create or replace force editionable view interface_datamart.vw_mir_device_info_gmdn_cts (
    mir_device_info_gmdn_cts_id,
    mir_device_info_id,
    gmdn_ct_id,
    gmdn_ct_code,
    seq_significance,
    last_modified_date,
    source_rowid
) as
    select
        src.mir_device_info_gmdn_cts_id,
        src.mir_device_info_id,
        src.gmdn_ct_id,
        src.gmdn_ct_code,
        src.seq_significance,
        src.last_modified_date,
        src.rowid as source_rowid
    from
        halodb.vw_mir_device_info_gmdn_cts src;

