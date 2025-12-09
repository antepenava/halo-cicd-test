-- liquibase formatted sql
-- changeset HALODB:1764329899895 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_gom_kpi_weekly_process_mat.sql
-- sqlcl_snapshot src/database/halodb/views/vw_gom_kpi_weekly_process_mat.sql:null:dab3984acc63fe268e155512e01d7854e1edd2a6:create

create or replace force editionable view halodb.vw_gom_kpi_weekly_process_mat (
    label,
    serie,
    record_count,
    territory_id,
    wf_id,
    process_id,
    wf_name,
    study_id,
    product_id,
    orgentity_id,
    region_id,
    entity_id
) as
    select
        src.label,
        src.serie,
        src.record_count,
        src.territory_id,
        src.wf_id,
        src.process_id,
        src.wf_name,
        src.study_id,
        src.product_id,
        src.orgentity_id,
        src.region_id,
        src.entity_id
    from
        halodb.gom_kpi_weekly_process_mat src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

