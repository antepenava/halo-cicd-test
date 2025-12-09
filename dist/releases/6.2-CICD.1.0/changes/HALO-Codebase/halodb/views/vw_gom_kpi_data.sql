-- liquibase formatted sql
-- changeset HALODB:1764329899591 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_gom_kpi_data.sql
-- sqlcl_snapshot src/database/halodb/views/vw_gom_kpi_data.sql:null:bb298056247b363b6519a5599a143df745e1447b:create

create or replace force editionable view halodb.vw_gom_kpi_data (
    process,
    process_id,
    territory_id,
    kpi_low,
    kpi_high,
    territory,
    allinstances,
    ok_pct,
    css,
    notok,
    wf_id,
    entity_id
) as
    select
        src.process,
        src.process_id,
        src.territory_id,
        src.kpi_low,
        src.kpi_high,
        src.territory,
        src.allinstances,
        src.ok_pct,
        src.css,
        src.notok,
        src.wf_id,
        src.entity_id
    from
        halodb.gom_kpi_data src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

