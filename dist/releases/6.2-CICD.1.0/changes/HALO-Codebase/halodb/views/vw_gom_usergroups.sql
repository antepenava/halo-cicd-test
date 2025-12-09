-- liquibase formatted sql
-- changeset HALODB:1764329908509 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_gom_usergroups.sql
-- sqlcl_snapshot src/database/halodb/views/vw_gom_usergroups.sql:null:47e46df9eaa07b0eafd09ddb3968f2f5c06d2107:create

create or replace force editionable view halodb.vw_gom_usergroups (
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
    nullified_date,
    last_modified_date,
    entity_id
) as
    select
        src.usergroup_id,
        src.usergroup_name,
        src.usergroup_createtime,
        src.usergroup_lastchanged,
        src.usergroup_processid,
        src.usergroup_limit_to_group,
        src.usergroup_factory,
        src.sync_with_sso,
        src.sync_with_sso_group_name,
        src.usergroup_description,
        src.nullified_date,
        src.last_modified_date,
        src.entity_id
    from
        halodb.gom_usergroups src
    where
        ( src.entity_id = 1
          or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID') )
        and src.nullified_date is null;

