-- liquibase formatted sql
-- changeset HALODB:1764329908224 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_gom_user_other_organizations.sql
-- sqlcl_snapshot src/database/halodb/views/vw_gom_user_other_organizations.sql:null:b28a6b657684e4154ea8596fbf8ba9ed409d4767:create

create or replace force editionable view halodb.vw_gom_user_other_organizations (
    id,
    user_id,
    orgentity_id,
    readonly_ind,
    last_modified_date,
    entity_id
) as
    select
        id,
        user_id,
        orgentity_id,
        readonly_ind,
        last_modified_date,
        src.entity_id
    from
        halodb.gom_user_other_organizations src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

