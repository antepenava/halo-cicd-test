-- liquibase formatted sql
-- changeset HALODB:1764329916181 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_imdrf.sql
-- sqlcl_snapshot src/database/halodb/views/vw_imdrf.sql:null:c641372725528f2e157a5bc58b176c151b90b3e4:create

create or replace force editionable view halodb.vw_imdrf (
    imdrf_id,
    annex,
    term,
    code,
    parent_code,
    code_level,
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
        src.imdrf_id,
        src.annex,
        src.term,
        src.code,
        src.parent_code,
        src.code_level,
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
        halodb.imdrf src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

