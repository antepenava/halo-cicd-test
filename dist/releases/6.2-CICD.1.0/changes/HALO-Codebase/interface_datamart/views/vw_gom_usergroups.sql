-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329969142 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_gom_usergroups.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_gom_usergroups.sql:null:37e8aaba7ae2a8aff6b3ea2c41d12ce046a100be:create

create or replace force editionable view interface_datamart.vw_gom_usergroups (
    gom_usergroups_id,
    usergroup_name,
    usergroup_processid,
    usergroup_limit_to_group,
    usergroup_factory,
    sync_with_sso,
    sync_with_sso_group_name,
    usergroup_description,
    usergroup_createtime,
    usergroup_lastchanged,
    nullified_date,
    last_modified_date,
    source_rowid
) as
    select
        src.usergroup_id as gom_usergroups_id,
        src.usergroup_name,
        src.usergroup_processid,
        src.usergroup_limit_to_group,
        src.usergroup_factory,
        src.sync_with_sso,
        src.sync_with_sso_group_name,
        src.usergroup_description,
        src.usergroup_createtime,
        src.usergroup_lastchanged,
        src.nullified_date,
        src.last_modified_date,
        src.rowid        as source_rowid
    from
        halodb.vw_gom_usergroups src;

