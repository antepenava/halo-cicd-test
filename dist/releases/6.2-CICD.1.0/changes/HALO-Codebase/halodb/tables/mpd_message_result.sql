-- liquibase formatted sql
-- changeset HALODB:1764329705231 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\mpd_message_result.sql
-- sqlcl_snapshot src/database/halodb/tables/mpd_message_result.sql:null:d05d93dc7fc9c01c70e491f332df0ab18bc0cbe6:create

create table halodb.mpd_message_result (
    mpd_message_result_id number default halo.seq_mpd_message_result_pk.nextval not null enable,
    mpd_message_id        number not null enable,
    entity_type_code      varchar2(20 char),
    operation_type        number,
    sender_local_code     varchar2(60 char),
    halo_code_in          varchar2(60 char),
    halo_code_out         varchar2(60 char),
    result_status         varchar2(60 char),
    result_code           number,
    result_text           varchar2(4000 char),
    result_timestamp      timestamp(6),
    bad_field             varchar2(128 char),
    bad_value             varchar2(4000 char),
    last_modified_date    timestamp(6) default current_timestamp,
    entity_id             number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable
)
no inmemory
    parallel;

create unique index halodb.pk_mpd_message_result on
    halodb.mpd_message_result (
        mpd_message_result_id
    );

alter table halodb.mpd_message_result
    add constraint pk_mpd_message_result
        primary key ( mpd_message_result_id )
            using index halodb.pk_mpd_message_result enable;

