-- liquibase formatted sql
-- changeset HALODB:1764329674097 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\gom_usergroups.sql
-- sqlcl_snapshot src/database/halodb/tables/gom_usergroups.sql:null:ed4a31b0948404c99c0510bb27bb1db21b6a0a09:create

create table halodb.gom_usergroups (
    usergroup_id             number default halo.gom_usergroups_seq.nextval not null enable,
    usergroup_name           varchar2(255 char),
    usergroup_createtime     timestamp(6),
    usergroup_lastchanged    timestamp(6),
    usergroup_processid      number,
    usergroup_limit_to_group number,
    usergroup_factory        number,
    sync_with_sso            number(1, 0),
    sync_with_sso_group_name varchar2(500 char),
    usergroup_description    varchar2(4000 char),
    last_modified_date       timestamp(6) default current_timestamp,
    entity_id                number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable,
    nullified_date           timestamp(6)
)
    parallel;

create unique index halodb.gom_usergroups_pk on
    halodb.gom_usergroups (
        usergroup_id
    );

alter table halodb.gom_usergroups
    add constraint gom_usergroups_pk
        primary key ( usergroup_id )
            using index halodb.gom_usergroups_pk enable;

