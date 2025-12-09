-- liquibase formatted sql
-- changeset HALODB:1764329705684 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\mpd_mp_atc.sql
-- sqlcl_snapshot src/database/halodb/tables/mpd_mp_atc.sql:null:2017ea7b8ae14e38dca44cf9cb23a1d90db747b4:create

create table halodb.mpd_mp_atc (
    mpd_mp_id          number not null disable,
    mpd_st_atc_id      number,
    atc_code           varchar2(60 char),
    sender_local_code  varchar2(60 char),
    mpd_mp_atc_id      number default halo.seq_mpd_mp_atc_pk.nextval not null disable,
    last_modified_date timestamp(6) default current_timestamp,
    entity_id          number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null disable
);

alter table halodb.mpd_mp_atc add constraint unq_mpd_mp_atc unique ( mpd_mp_id,
                                                                     atc_code ) disable;

