-- liquibase formatted sql
-- changeset HALODB:1764329674660 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\gom_users_in_groups.sql
-- sqlcl_snapshot src/database/halodb/tables/gom_users_in_groups.sql:null:9d9a30bbf9a578f25c5945a1d5215840e1d5b43f:create

create table halodb.gom_users_in_groups (
    users_in_groups_id           number default halo.gom_users_in_groups_seq.nextval,
    users_in_groups_user_id      varchar2(255 char),
    users_in_groups_usergroup_id number,
    users_in_groups_createtime   timestamp(6),
    users_in_groups_lastchanged  timestamp(6),
    users_in_groups_territory    number,
    users_in_groups_readonly     number,
    last_modified_date           timestamp(6) default current_timestamp,
    entity_id                    number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable
)
    parallel;

create unique index halodb.gom_users_in_groups_pk on
    halodb.gom_users_in_groups (
        users_in_groups_id
    );

alter table halodb.gom_users_in_groups
    add constraint gom_users_in_groups_pk
        primary key ( users_in_groups_id )
            using index halodb.gom_users_in_groups_pk enable;

