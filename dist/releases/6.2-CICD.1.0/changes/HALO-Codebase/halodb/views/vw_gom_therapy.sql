-- liquibase formatted sql
-- changeset HALODB:1764329908027 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_gom_therapy.sql
-- sqlcl_snapshot src/database/halodb/views/vw_gom_therapy.sql:null:6cdb5f5d697798a96cbd46d4a01094215bfbf2a6:create

create or replace force editionable view halodb.vw_gom_therapy (
    id,
    master_id,
    revision,
    compound_code,
    therapy_type,
    therapy_name,
    generic_name,
    created_date,
    last_modified_date,
    entity_id
) as
    select
        src.id,
        src.master_id,
        src.revision,
        src.compound_code,
        src.therapy_type,
        src.therapy_name,
        src.generic_name,
        src.created_date,
        src.last_modified_date,
        src.entity_id
    from
        halodb.gom_therapy src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

