-- liquibase formatted sql
-- changeset HALODB:1764329908656 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_gom_usergroups_load.sql
-- sqlcl_snapshot src/database/halodb/views/vw_gom_usergroups_load.sql:null:07554ed9c8bc115df134e0a25da890049301fc0d:create

create or replace force editionable view halodb.vw_gom_usergroups_load (
    usergroup_id,
    usergroup_name,
    usergroup_createtime,
    usergroup_lastchanged,
    usergroup_processid,
    usergroup_limit_to_group,
    usergroup_factory,
    sync_with_sso,
    sync_with_sso_group_name,
    usergroup_description,
    last_modified_date,
    entity_id,
    nullified_date
) as
    select
        usergroup_id,
        usergroup_name,
        usergroup_createtime,
        usergroup_lastchanged,
        usergroup_processid,
        usergroup_limit_to_group,
        usergroup_factory,
        sync_with_sso,
        sync_with_sso_group_name,
        usergroup_description,
        last_modified_date,
        entity_id,
        nullified_date
    from
        halodb.gom_usergroups_load src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

