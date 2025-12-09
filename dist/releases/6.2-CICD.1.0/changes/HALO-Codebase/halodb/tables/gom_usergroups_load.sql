-- liquibase formatted sql
-- changeset HALODB:1764329674311 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\gom_usergroups_load.sql
-- sqlcl_snapshot src/database/halodb/tables/gom_usergroups_load.sql:null:94fe904f51cc0a00015b7d0d91a84cfd6f5fd6e9:create

create table halodb.gom_usergroups_load (
    usergroup_id             number,
    usergroup_name           varchar2(255 char),
    usergroup_createtime     timestamp(6),
    usergroup_lastchanged    timestamp(6),
    usergroup_processid      number,
    usergroup_limit_to_group number,
    usergroup_factory        number,
    sync_with_sso            number(1, 0),
    sync_with_sso_group_name varchar2(500 char),
    usergroup_description    varchar2(4000 char),
    last_modified_date       timestamp(6),
    entity_id                number not null enable,
    nullified_date           timestamp(6)
);

