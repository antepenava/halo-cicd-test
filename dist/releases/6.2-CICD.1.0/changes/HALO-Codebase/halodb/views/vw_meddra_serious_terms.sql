-- liquibase formatted sql
-- changeset HALODB:1764329924739 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_meddra_serious_terms.sql
-- sqlcl_snapshot src/database/halodb/views/vw_meddra_serious_terms.sql:null:ce03c4b6bbe409ef9768a5f7616fd36b88a0998e:create

create or replace force editionable view halodb.vw_meddra_serious_terms (
    meddra_serious_terms_id,
    term,
    term_level,
    language_code,
    comment_serious_terms,
    last_modified_date
) as
    select
        src.meddra_serious_terms_id,
        src.term,
        src.term_level,
        src.language_code,
        src.comment_serious_terms,
        src.last_modified_date
    from
        halodb.meddra_serious_terms src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

