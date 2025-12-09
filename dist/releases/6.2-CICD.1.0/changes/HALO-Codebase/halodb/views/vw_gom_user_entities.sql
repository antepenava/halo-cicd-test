-- liquibase formatted sql
-- changeset HALODB:1764329908121 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_gom_user_entities.sql
-- sqlcl_snapshot src/database/halodb/views/vw_gom_user_entities.sql:null:73d95510fb387308a1945190ff7424d1f3fe6ecd:create

create or replace force editionable view halodb.vw_gom_user_entities (
    gom_user_entities_id,
    user_id,
    user_orgentity_id,
    created_date,
    nullified_date,
    last_modified_date,
    entity_id
) as
    select
        src.gom_user_entities_id,
        src.user_id,
        src.user_orgentity_id,
        src.created_date,
        src.nullified_date,
        src.last_modified_date,
        src.entity_id
    from
        halodb.gom_user_entities src
    where
        src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

