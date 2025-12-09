-- liquibase formatted sql
-- changeset HALODB:1764329941395 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_temp_icsr_whodd_data_agg_rep_load.sql
-- sqlcl_snapshot src/database/halodb/views/vw_temp_icsr_whodd_data_agg_rep_load.sql:null:fff9bae6b76e86665c794da6ede026307ad6a7fb:create

create or replace force editionable view halodb.vw_temp_icsr_whodd_data_agg_rep_load (
    master_id,
    revision,
    entity_id,
    id,
    whodrug_code,
    whodrug_name,
    whodrug_type,
    whodrug_name_os,
    whodrug_name_cmd,
    whodrug_name_int,
    whodrug_name_nad
) as
    select
        master_id,
        revision,
        entity_id,
        id,
        whodrug_code,
        whodrug_name,
        whodrug_type,
        whodrug_name_os,
        whodrug_name_cmd,
        whodrug_name_int,
        whodrug_name_nad
    from
        halodb.temp_icsr_whodd_data_agg_rep_load src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('HALO_CTX', 'HALO_ENTITY_ID');

