-- liquibase formatted sql
-- changeset HALODB:1764329885628 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_edqm_phf_load.sql
-- sqlcl_snapshot src/database/halodb/views/vw_edqm_phf_load.sql:null:846d9dffd7968fde04a067245e33e6ff7399f460:create

create or replace force editionable view halodb.vw_edqm_phf_load (
    expanded_code,
    status,
    term,
    domain
) as
    select
        expanded_code,
        status,
        term,
        domain
    from
        halodb.edqm_phf_load src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

