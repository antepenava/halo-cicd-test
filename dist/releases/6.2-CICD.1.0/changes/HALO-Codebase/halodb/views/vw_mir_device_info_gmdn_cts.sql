-- liquibase formatted sql
-- changeset HALODB:1764329928483 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_mir_device_info_gmdn_cts.sql
-- sqlcl_snapshot src/database/halodb/views/vw_mir_device_info_gmdn_cts.sql:null:141432ecf56922990ac459f079abfabb238f8b41:create

create or replace force editionable view halodb.vw_mir_device_info_gmdn_cts (
    mir_device_info_gmdn_cts_id,
    mir_device_info_id,
    gmdn_ct_id,
    gmdn_ct_code,
    last_modified_date,
    seq_significance
) as
    select
        mir_device_info_gmdn_cts_id,
        mir_device_info_id,
        gmdn_ct_id,
        gmdn_ct_code,
        last_modified_date,
        seq_significance
    from
        halodb.mir_device_info_gmdn_cts src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

