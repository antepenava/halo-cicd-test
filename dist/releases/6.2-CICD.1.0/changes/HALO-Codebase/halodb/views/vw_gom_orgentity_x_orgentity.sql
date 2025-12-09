-- liquibase formatted sql
-- changeset HALODB:1764329903048 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_gom_orgentity_x_orgentity.sql
-- sqlcl_snapshot src/database/halodb/views/vw_gom_orgentity_x_orgentity.sql:null:338557e36b29d8a8a4e23879a35cfa8c4977d875:create

create or replace force editionable view halodb.vw_gom_orgentity_x_orgentity (
    oxo_id,
    oxo_orgentity_id,
    oxo_orgentity_linked_id,
    oxo_orgentity_revision,
    last_modified_date,
    entity_id
) as
    select
        src.oxo_id,
        src.oxo_orgentity_id,
        src.oxo_orgentity_linked_id,
        src.oxo_orgentity_revision,
        src.last_modified_date,
        src.entity_id
    from
        halodb.gom_orgentity_x_orgentity src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

