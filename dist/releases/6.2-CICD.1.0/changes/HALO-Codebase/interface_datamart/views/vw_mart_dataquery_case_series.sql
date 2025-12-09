-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329977323 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_mart_dataquery_case_series.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_mart_dataquery_case_series.sql:null:1a1bc4b999278bf761d349a4b1f0f496bab0b32e:create

create or replace force editionable view interface_datamart.vw_mart_dataquery_case_series (
    case_master_id,
    run_master_id,
    case_revision,
    category,
    comments,
    run_revision,
    source_system_ref,
    source_rowid
) as
    select
        src.case_master_id,
        src.run_master_id,
        src.case_revision,
        src.category,
        src.comments,
        src.run_revision,
        src.source_system_ref,
        src.rowid as source_rowid
    from
        halodb.vw_mart_dataquery_case_series src;

