-- liquibase formatted sql
-- changeset HALODB:1764329899665 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_gom_kpi_data_org.sql
-- sqlcl_snapshot src/database/halodb/views/vw_gom_kpi_data_org.sql:null:0dcb4456dc254de3e99d54ad75f7eb82aed664d3:create

create or replace force editionable view halodb.vw_gom_kpi_data_org (
    process,
    process_id,
    orgentity_id,
    kpi_low,
    kpi_high,
    orgentity,
    allinstances,
    ok_pct,
    css,
    notok,
    wf_id,
    entity_id
) as
    select
        process,
        process_id,
        orgentity_id,
        kpi_low,
        kpi_high,
        orgentity,
        allinstances,
        ok_pct,
        css,
        notok,
        wf_id,
        src.entity_id
    from
        halodb.gom_kpi_data_org src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

