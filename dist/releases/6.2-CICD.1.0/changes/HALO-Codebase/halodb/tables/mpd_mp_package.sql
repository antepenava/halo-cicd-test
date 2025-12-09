-- liquibase formatted sql
-- changeset HALODB:1764329706848 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\mpd_mp_package.sql
-- sqlcl_snapshot src/database/halodb/tables/mpd_mp_package.sql:null:1f56fe0f4c74be32fa00bd54704097bb25f50302:create

create table halodb.mpd_mp_package (
    mpd_mp_id           number not null enable,
    package_description varchar2(1500 char),
    pcid                varchar2(60 char),
    baid1               varchar2(60 char),
    baid2               varchar2(60 char),
    serial_number       varchar2(60 char),
    sender_local_code   varchar2(60 char),
    mpd_mp_package_id   number default halo.seq_mpd_mp_package_pk.nextval not null enable,
    last_modified_date  timestamp(6) default current_timestamp,
    entity_id           number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable
);

