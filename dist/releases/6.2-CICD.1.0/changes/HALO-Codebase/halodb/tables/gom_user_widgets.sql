-- liquibase formatted sql
-- changeset HALODB:1764329673881 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\gom_user_widgets.sql
-- sqlcl_snapshot src/database/halodb/tables/gom_user_widgets.sql:null:71ddab3b08497ed2a26febedd13ee643172b6c8f:create

create table halodb.gom_user_widgets (
    id                 number default halo.gom_user_widgets_seq.nextval,
    user_login_id      varchar2(255 char),
    page_id            number,
    widget_id          varchar2(255 char),
    hide               number(1, 0),
    last_modified_date timestamp(6) default current_timestamp,
    entity_id          number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable
)
    parallel;

create unique index halodb.gom_user_widgets_pk on
    halodb.gom_user_widgets (
        id
    );

alter table halodb.gom_user_widgets
    add constraint gom_user_widgets_id_nn check ( id is not null ) enable;

alter table halodb.gom_user_widgets
    add constraint gom_user_widgets_pk
        primary key ( id )
            using index halodb.gom_user_widgets_pk enable;

