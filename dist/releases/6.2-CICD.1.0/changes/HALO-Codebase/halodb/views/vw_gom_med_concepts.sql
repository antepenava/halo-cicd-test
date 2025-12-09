-- liquibase formatted sql
-- changeset HALODB:1764329901875 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_gom_med_concepts.sql
-- sqlcl_snapshot src/database/halodb/views/vw_gom_med_concepts.sql:null:09c8ca00967e55522678c76553bf3f0c46638011:create

create or replace force editionable view halodb.vw_gom_med_concepts (
    gom_med_concepts_id,
    master_id,
    revision,
    term_id,
    term,
    term_scope,
    meddra_version,
    term_level,
    source_system_ref,
    is_ae,
    mq_version,
    created_date,
    last_modified_date,
    entity_id
) as
    select
        gom_med_concepts_id,
        master_id,
        revision,
        term_id,
        term,
        term_scope,
        meddra_version,
        term_level,
        source_system_ref,
        is_ae,
        mq_version,
        created_date,
        last_modified_date,
        entity_id
    from
        halodb.gom_med_concepts src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

