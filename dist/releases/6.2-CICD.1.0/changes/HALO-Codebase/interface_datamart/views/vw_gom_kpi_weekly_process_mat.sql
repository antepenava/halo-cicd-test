-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329962427 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_gom_kpi_weekly_process_mat.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_gom_kpi_weekly_process_mat.sql:null:caee945b9d83fa52021f24203bd1518918cbcda3:create

create or replace force editionable view interface_datamart.vw_gom_kpi_weekly_process_mat (
    orgentity_id,
    process_id,
    product_id,
    region_id,
    study_id,
    territory_id,
    wf_id,
    label,
    record_count,
    serie,
    wf_name,
    source_rowid
) as
    select
        src.orgentity_id,
        src.process_id,
        src.product_id,
        src.region_id,
        src.study_id,
        src.territory_id,
        src.wf_id,
        src.label,
        src.record_count,
        src.serie,
        src.wf_name,
        src.rowid as source_rowid
    from
        halodb.vw_gom_kpi_weekly_process_mat src;

