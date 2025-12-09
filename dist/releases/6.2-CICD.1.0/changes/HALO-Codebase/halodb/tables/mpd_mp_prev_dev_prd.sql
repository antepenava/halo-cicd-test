-- liquibase formatted sql
-- changeset HALODB:1764329707764 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\mpd_mp_prev_dev_prd.sql
-- sqlcl_snapshot src/database/halodb/tables/mpd_mp_prev_dev_prd.sql:null:849b53d50bea22eb4013204fdaf709afdea1504a:create

create table halodb.mpd_mp_prev_dev_prd (
    mpd_mp_id              number not null enable,
    mpd_st_source_id       number,
    sender_local_code      varchar2(60 char),
    mpd_mp_prev_dev_prd_id number default halo.seq_mpd_mp_prev_dev_prd_pk.nextval not null enable,
    other_mpdid            varchar2(500 char),
    other_mpdid_type       varchar2(60 char),
    last_modified_date     timestamp(6) default current_timestamp not null enable,
    entity_id              number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable
);

create unique index halodb.idx_mpd_mp_prev_dev_prd_unq on
    halodb.mpd_mp_prev_dev_prd (
        mpd_mp_id,
        other_mpdid
    );

alter table halodb.mpd_mp_prev_dev_prd
    add constraint unq_mpd_mp_prev_dev_prd_id
        unique ( mpd_mp_id,
                 other_mpdid )
            using index halodb.idx_mpd_mp_prev_dev_prd_unq enable;

