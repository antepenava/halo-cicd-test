-- liquibase formatted sql
-- changeset HALODB:1764329887949 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_gom_burn_links.sql
-- sqlcl_snapshot src/database/halodb/views/vw_gom_burn_links.sql:null:4fcb3a018b568b201b0f49fbd1ae7bbb089c6db5:create

create or replace force editionable view halodb.vw_gom_burn_links (
    id,
    created,
    used,
    user_login_id,
    hash,
    entity_id
) as
    select
        id,
        created,
        used,
        user_login_id,
        hash,
        src.entity_id
    from
        halodb.gom_burn_links src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

