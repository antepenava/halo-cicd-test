-- liquibase formatted sql
-- changeset HALODB:1764329916506 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_imdrf_load.sql
-- sqlcl_snapshot src/database/halodb/views/vw_imdrf_load.sql:null:6a47d22ace72c5fa8132130248d0469744ebe0d4:create

create or replace force editionable view halodb.vw_imdrf_load (
    code,
    parent_code,
    code_level,
    annex,
    term,
    definition,
    non_imdrf_term,
    status,
    status_desc,
    primary_category,
    secondary_category,
    fda_code,
    ncit_code,
    meddra_code,
    created_date,
    modified_date,
    nullified_date,
    last_modified_date
) as
    select
        src.code,
        src.parent_code,
        src.code_level,
        src.annex,
        src.term,
        src.definition,
        src.non_imdrf_term,
        src.status,
        src.status_desc,
        src.primary_category,
        src.secondary_category,
        src.fda_code,
        src.ncit_code,
        src.meddra_code,
        src.created_date,
        src.modified_date,
        src.nullified_date,
        src.last_modified_date
    from
        halodb.imdrf_load src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

