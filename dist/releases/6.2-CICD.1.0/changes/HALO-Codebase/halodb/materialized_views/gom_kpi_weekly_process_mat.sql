-- liquibase formatted sql
-- changeset HALODB:1764329289739 stripComments:false  logicalFilePath:HALO-Codebase\halodb\materialized_views\gom_kpi_weekly_process_mat.sql
-- sqlcl_snapshot src/database/halodb/materialized_views/gom_kpi_weekly_process_mat.sql:null:1479c8fb0f43a7bf4b0b7791b25998ae7186a1cf:create

create materialized view halodb.gom_kpi_weekly_process_mat (
    entity_id,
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
    region_id
) build immediate using index
    refresh force
    on demand
    using enforced constraints
    disable on query computation
    disable query rewrite
as
    select
        *
    from
        gom_kpi_weekly_process;

