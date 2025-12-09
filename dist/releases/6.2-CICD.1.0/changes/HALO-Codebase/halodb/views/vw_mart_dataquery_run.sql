-- liquibase formatted sql
-- changeset HALODB:1764329922140 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_mart_dataquery_run.sql
-- sqlcl_snapshot src/database/halodb/views/vw_mart_dataquery_run.sql:null:72a7e9b07e606ca4261a0c2180bd206656761259:create

create or replace force editionable view halodb.vw_mart_dataquery_run (
    run_master_id,
    run_revision,
    run_date,
    run_completed_time,
    period,
    source,
    product_code,
    product_name,
    product_id,
    product_generic_name,
    atc_codes,
    gmdn_codes,
    active_ingredient,
    active_ingredient_id,
    prr,
    count_fatals,
    count_sadrs,
    count_adrs,
    count_phts,
    count_malfunctions,
    count_childcases,
    count_imes,
    count_alertterms,
    ror,
    data_slice_seq_no,
    data_slice_end,
    data_slice_start
) as
    select
        run_master_id,
        run_revision,
        run_date,
        run_completed_time,
        period,
        source,
        product_code,
        product_name,
        product_id,
        product_generic_name,
        atc_codes,
        gmdn_codes,
        active_ingredient,
        active_ingredient_id,
        prr,
        count_fatals,
        count_sadrs,
        count_adrs,
        count_phts,
        count_malfunctions,
        count_childcases,
        count_imes,
        count_alertterms,
        ror,
        data_slice_seq_no,
        data_slice_end,
        data_slice_start
    from
        halodb.mart_dataquery_run src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

