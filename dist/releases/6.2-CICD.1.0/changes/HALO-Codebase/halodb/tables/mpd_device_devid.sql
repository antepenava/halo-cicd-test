-- liquibase formatted sql
-- changeset HALODB:1764329704708 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\mpd_device_devid.sql
-- sqlcl_snapshot src/database/halodb/tables/mpd_device_devid.sql:null:73a7b2b6d65c77ca7aa94fc114b3cc53fd3a3f6c:create

create table halodb.mpd_device_devid (
    mpd_device_id                   number not null enable,
    mpd_st_source_id                number,
    device_nomenclature_code_system varchar2(100 char),
    device_nomenclature_value       varchar2(100 char),
    sender_local_code               varchar2(60 char),
    mpd_device_devid_id             number default halo.seq_mpd_device_devid_pk.nextval not null enable,
    last_modified_date              timestamp(6) default current_timestamp not null enable,
    entity_id                       number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable
);

create unique index halodb.pk_mpd_device_devid on
    halodb.mpd_device_devid (
        mpd_device_devid_id
    );

alter table halodb.mpd_device_devid
    add constraint pk_mpd_device_devid
        primary key ( mpd_device_devid_id )
            using index halodb.pk_mpd_device_devid enable;

