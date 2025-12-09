-- liquibase formatted sql
-- changeset HALODB:1764329708729 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\mpd_pi_link_device.sql
-- sqlcl_snapshot src/database/halodb/tables/mpd_pi_link_device.sql:null:f5449b00eb4cc177a1be4c676b0995252b272533:create

create table halodb.mpd_pi_link_device (
    mpd_pi_link_device_id number default halo.seq_mpd_pi_link_device_pk.nextval not null enable,
    mpd_pi_id             number not null enable,
    mpd_device_id         number not null enable,
    halo_code_pi          varchar2(60 char) not null enable,
    halo_code_device      varchar2(60 char) not null enable,
    created_date          timestamp(6) default current_timestamp not null enable,
    nullified_date        timestamp(6),
    last_modified_date    timestamp(6) default current_timestamp not null enable,
    entity_id             number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable
)
    cache;

create unique index halodb.mpd_pi_link_device_unq on
    halodb.mpd_pi_link_device (
        mpd_pi_id,
        mpd_device_id
    );

create unique index halodb.mpd_pi_link_device_pk on
    halodb.mpd_pi_link_device (
        mpd_pi_link_device_id
    );

alter table halodb.mpd_pi_link_device
    add constraint ak_mpd_pi_link_device
        unique ( mpd_pi_id,
                 mpd_device_id )
            using index halodb.mpd_pi_link_device_unq enable;

alter table halodb.mpd_pi_link_device
    add constraint pk_mpd_pi_link_device
        primary key ( mpd_pi_link_device_id )
            using index halodb.mpd_pi_link_device_pk enable;

