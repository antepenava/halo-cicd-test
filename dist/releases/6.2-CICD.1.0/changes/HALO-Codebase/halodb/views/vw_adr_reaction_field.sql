-- liquibase formatted sql
-- changeset HALODB:1764329884386 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_adr_reaction_field.sql
-- sqlcl_snapshot src/database/halodb/views/vw_adr_reaction_field.sql:null:d266694b56ede3ea6489bab69e4ae3ababc906ea:create

create or replace force editionable view halodb.vw_adr_reaction_field (
    adr_reaction_id,
    adr_reaction_field_id,
    field_name,
    field_value,
    last_modified_date
) as
    select
        src.adr_reaction_id,
        src.adr_reaction_field_id,
        src.field_name,
        src.field_value,
        src.last_modified_date
    from
        halodb.adr_reaction_field src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

