-- liquibase formatted sql
-- changeset HALODB:1764329710754 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\mpd_sp_link_mp_pp.sql
-- sqlcl_snapshot src/database/halodb/tables/mpd_sp_link_mp_pp.sql:null:14d6f3ec92abbce78cf4c40b85bf2d2bd136f50a:create

create table halodb.mpd_sp_link_mp_pp (
    mpd_mp_pp_id         number not null enable,
    mpd_sp_id            number not null enable,
    created_date         timestamp(6) default current_timestamp not null enable,
    nullified_date       timestamp(6),
    halo_code_pp         varchar2(60 char),
    halo_code_sp         varchar2(60 char),
    sender_local_code    varchar2(60 char),
    mpd_sp_link_mp_pp_id number default halo.seq_mpd_sp_link_mp_pp_pk.nextval not null enable,
    last_modified_date   timestamp(6) default current_timestamp,
    entity_id            number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable
)
    cache;

create unique index halodb.idx_mpd_sp_link_mp_pp_pk on
    halodb.mpd_sp_link_mp_pp (
        mpd_sp_link_mp_pp_id
    );

create unique index halodb.idx_mpd_sp_link_mp_pp_unq on
    halodb.mpd_sp_link_mp_pp (
        mpd_mp_pp_id,
        mpd_sp_id
    );

alter table halodb.mpd_sp_link_mp_pp
    add constraint pk_mpd_sp_link_mp_pp_id
        primary key ( mpd_sp_link_mp_pp_id )
            using index halodb.idx_mpd_sp_link_mp_pp_pk enable;

alter table halodb.mpd_sp_link_mp_pp
    add constraint unq_mpd_sp_link_mp_pp_id
        unique ( mpd_mp_pp_id,
                 mpd_sp_id )
            using index halodb.idx_mpd_sp_link_mp_pp_unq enable;

