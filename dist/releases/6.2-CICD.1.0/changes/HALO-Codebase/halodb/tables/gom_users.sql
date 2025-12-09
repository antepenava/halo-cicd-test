-- liquibase formatted sql
-- changeset HALODB:1764329674399 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\gom_users.sql
-- sqlcl_snapshot src/database/halodb/tables/gom_users.sql:null:3607709ce8c80bb087d7aebc7727dc21a6eb0ade:create

create table halodb.gom_users (
    user_id            number default halo.seq_gom_users_pk.nextval,
    user_login_id      varchar2(255 char),
    user_fullname      varchar2(255 char),
    user_region_id     number,
    user_territory_id  number,
    user_createtime    timestamp(6),
    user_lastchanged   timestamp(6),
    user_lastloggedin  timestamp(6),
    email_notification number,
    user_s3_id         varchar2(255 char),
    user_s3_key        varchar2(255 char),
    user_s3_username   varchar2(255 char),
    user_orgentity     number,
    user_email         varchar2(255 char),
    user_phone         varchar2(50 char),
    user_fax           varchar2(50 char),
    user_mobile        varchar2(50 char),
    user_comment       varchar2(2000 char),
    user_locked        number default 0 not null enable,
    user_type          number,
    workflow_notes     number(1, 0),
    deleted            number(1, 0),
    enforce_tls        number(1, 0),
    user_allowassign   number,
    user_level         number,
    user_max_assign    number,
    last_modified_date timestamp(6) default current_timestamp,
    entity_id          number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable,
    default_lang       varchar2(5 char),
    default_country    varchar2(5 char),
    user_manager_id    number
)
    parallel;

create unique index halodb.gom_users_unique on
    halodb.gom_users (
        user_login_id
    );

create unique index halodb.gom_user_pk on
    halodb.gom_users (
        user_id
    );

alter table halodb.gom_users
    add constraint gom_users_unique unique ( user_login_id )
        using index halodb.gom_users_unique enable;

alter table halodb.gom_users
    add constraint gom_user_pk
        primary key ( user_id )
            using index halodb.gom_user_pk enable;

