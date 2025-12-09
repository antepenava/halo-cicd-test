-- liquibase formatted sql
-- changeset HALODB:1764329669193 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\gom_process_review_comments.sql
-- sqlcl_snapshot src/database/halodb/tables/gom_process_review_comments.sql:null:32164e60b34f0c15ef4126ac6293e92b4bd2ba1e:create

create table halodb.gom_process_review_comments (
    id                 number default halo.gom_process_review_comments_seq.nextval,
    master_id          number,
    revision           number,
    user_login_id      varchar2(255 char),
    old                varchar2(4000 char),
    new                varchar2(4000 char),
    chapter            varchar2(255 char),
    reason             varchar2(255 char),
    conclusion         number,
    comments           varchar2(4000 char),
    time               date,
    responsible        number,
    no_change_required number,
    last_modified_date timestamp(6) default current_timestamp,
    entity_id          number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable
)
    parallel;

create unique index halodb.gom_process_review_comments_pk on
    halodb.gom_process_review_comments (
        id
    );

alter table halodb.gom_process_review_comments
    add constraint gom_process_review_comments_id_nn check ( id is not null ) enable;

alter table halodb.gom_process_review_comments
    add constraint gom_process_review_comments_master_id_nn check ( master_id is not null ) enable;

alter table halodb.gom_process_review_comments
    add constraint gom_process_review_comments_pk
        primary key ( id )
            using index halodb.gom_process_review_comments_pk enable;

alter table halodb.gom_process_review_comments
    add constraint gom_process_review_comments_revision_nn check ( revision is not null ) enable;

