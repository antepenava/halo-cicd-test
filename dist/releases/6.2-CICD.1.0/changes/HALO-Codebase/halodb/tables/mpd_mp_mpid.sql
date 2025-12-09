-- liquibase formatted sql
-- changeset HALODB:1764329706457 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\mpd_mp_mpid.sql
-- sqlcl_snapshot src/database/halodb/tables/mpd_mp_mpid.sql:null:8b6b143a2b1fcb1eff0ea506716e016c52718524:create

create table halodb.mpd_mp_mpid (
    mpd_mp_id          number not null disable,
    mpd_st_source_id   number,
    public_mpid        varchar2(500 char),
    sender_local_code  varchar2(60 char),
    mpd_mp_mpid_id     number default halo.seq_mpd_mp_mpid_pk.nextval not null disable,
    last_modified_date timestamp(6) default current_timestamp,
    entity_id          number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null disable
);

create unique index halodb.idx_mpd_mp_mpid_pk on
    halodb.mpd_mp_mpid (
        mpd_mp_mpid_id
    );

alter table halodb.mpd_mp_mpid
    add constraint mpd_mp_mpid_pk
        primary key ( mpd_mp_mpid_id )
            using index halodb.idx_mpd_mp_mpid_pk enable;

alter table halodb.mpd_mp_mpid
    add constraint unq_mpd_mp_mpid unique ( mpd_mp_id,
                                            mpd_st_source_id,
                                            public_mpid ) disable;

