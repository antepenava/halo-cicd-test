-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329972551 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_imdrf.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_imdrf.sql:null:1de96a94fa229e503f48c3f26c4fe5d756197658:create

create or replace force editionable view interface_datamart.vw_imdrf (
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
    last_modified_date,
    source_rowid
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
        src.last_modified_date,
        src.rowid as source_rowid
    from
        halodb.vw_imdrf src;

