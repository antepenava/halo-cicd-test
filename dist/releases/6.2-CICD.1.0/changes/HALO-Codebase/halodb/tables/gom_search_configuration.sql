-- liquibase formatted sql
-- changeset HALODB:1764329671789 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\gom_search_configuration.sql
-- sqlcl_snapshot src/database/halodb/tables/gom_search_configuration.sql:null:31ec7ac6ae68cc468f86c1d5ebbd9d094dcdbbbd:create

create table halodb.gom_search_configuration (
    config_id           number default halo.gom_search_configuration_seq.nextval,
    operator_pre        varchar2(10 char),
    keyword             varchar2(4000 char),
    operator            varchar2(20 char),
    value               varchar2(4000 char),
    operator_post       varchar2(10 char),
    operator_post_andor varchar2(10 char),
    sorting             number,
    user_login_id       varchar2(500 char),
    config_name         varchar2(200 char),
    config_group_id     number,
    modified            timestamp(6),
    last_modified_date  timestamp(6) default current_timestamp,
    entity_id           number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable
)
    parallel;

create unique index halodb.gom_search_configuration_pk on
    halodb.gom_search_configuration (
        config_id
    );

alter table halodb.gom_search_configuration
    add constraint gom_search_configuration_pk
        primary key ( config_id )
            using index halodb.gom_search_configuration_pk enable;

