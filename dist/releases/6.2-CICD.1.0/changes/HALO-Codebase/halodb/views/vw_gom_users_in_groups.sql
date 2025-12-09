-- liquibase formatted sql
-- changeset HALODB:1764329908977 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_gom_users_in_groups.sql
-- sqlcl_snapshot src/database/halodb/views/vw_gom_users_in_groups.sql:null:6c0354b5261b5da46f0362a7d40b080e24de0729:create

create or replace force editionable view halodb.vw_gom_users_in_groups (
    users_in_groups_id,
    users_in_groups_user_id,
    users_in_groups_usergroup_id,
    users_in_groups_createtime,
    users_in_groups_lastchanged,
    users_in_groups_territory,
    users_in_groups_readonly,
    last_modified_date,
    entity_id
) as
    select
        src.users_in_groups_id,
        src.users_in_groups_user_id,
        src.users_in_groups_usergroup_id,
        src.users_in_groups_createtime,
        src.users_in_groups_lastchanged,
        src.users_in_groups_territory,
        src.users_in_groups_readonly,
        src.last_modified_date,
        src.entity_id
    from
        halodb.gom_users_in_groups src
    where
        src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

