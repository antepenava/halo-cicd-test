-- liquibase formatted sql
-- changeset HALODB:1764329940529 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_temp_icsr_atc_data_agg_rep_load.sql
-- sqlcl_snapshot src/database/halodb/views/vw_temp_icsr_atc_data_agg_rep_load.sql:null:e41ec7ba2f77b551fe953b5972e274c42b32f0ed:create

create or replace force editionable view halodb.vw_temp_icsr_atc_data_agg_rep_load (
    drug_code_l5,
    whodd_c_version_id,
    entity_id,
    whodrug_version,
    atc_code,
    atc_text,
    map_reported_term_id
) as
    select
        drug_code_l5,
        whodd_c_version_id,
        entity_id,
        whodrug_version,
        atc_code,
        atc_text,
        map_reported_term_id
    from
        halodb.temp_icsr_atc_data_agg_rep_load src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('HALO_CTX', 'HALO_ENTITY_ID');

