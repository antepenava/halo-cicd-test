-- liquibase formatted sql
-- changeset HALODB:1764329704448 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\mpd_device_batch.sql
-- sqlcl_snapshot src/database/halodb/tables/mpd_device_batch.sql:null:d927534ec1557ff48f6354c676c159567811f582:create

create table halodb.mpd_device_batch (
    mpd_device_id       number not null enable,
    batch_num           varchar2(60 char),
    expiration_date     date,
    sender_local_code   varchar2(60 char),
    mpd_device_batch_id number default halo.seq_mpd_device_batch_pk.nextval not null enable,
    last_modified_date  timestamp(6) default current_timestamp,
    entity_id           number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable
);

create unique index halodb.pk_mpd_device_batch on
    halodb.mpd_device_batch (
        mpd_device_batch_id
    );

alter table halodb.mpd_device_batch
    add constraint pk_mpd_device_batch
        primary key ( mpd_device_batch_id )
            using index halodb.pk_mpd_device_batch enable;

