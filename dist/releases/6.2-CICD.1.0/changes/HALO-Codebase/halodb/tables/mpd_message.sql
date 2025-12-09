-- liquibase formatted sql
-- changeset HALODB:1764329705005 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\mpd_message.sql
-- sqlcl_snapshot src/database/halodb/tables/mpd_message.sql:null:96d88cd681ce8e4bce69a1f9915d86d2668be2f8:create

create table halodb.mpd_message (
    mpd_message_id     number default halo.seq_mpd_message_pk.nextval not null enable,
    content_request    clob,
    content_response   clob,
    session_id         varchar2(30 char),
    request_timestamp  timestamp(6),
    response_timestamp timestamp(6),
    sender             varchar2(200 char),
    last_modified_date timestamp(6) default current_timestamp,
    entity_id          number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable,
    content_length     number,
    comment_msg        varchar2(4000 char),
    hash_md5           varchar2(4000 char)
)
no inmemory
    parallel;

create unique index halodb.pk_mpd_message on
    halodb.mpd_message (
        mpd_message_id
    );

alter table halodb.mpd_message
    add constraint pk_mpd_message
        primary key ( mpd_message_id )
            using index halodb.pk_mpd_message enable;

