-- liquibase formatted sql
-- changeset HALODB:1764329707413 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\mpd_mp_pp_phpid.sql
-- sqlcl_snapshot src/database/halodb/tables/mpd_mp_pp_phpid.sql:null:38c5560c046c02c52dbfaada974d4acef6c767ed:create

create table halodb.mpd_mp_pp_phpid (
    mpd_mp_pp_id       number not null enable,
    mpd_st_source_id   number,
    public_phpid       varchar2(500 char),
    sender_local_code  varchar2(60 char),
    mpd_mp_pp_phpid_id number default halo.seq_mpd_mp_pp_phpid_pk.nextval not null enable,
    last_modified_date timestamp(6) default current_timestamp not null enable,
    entity_id          number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable
);

create unique index halodb.idx_mpd_mp_pp_phpid_phpid_unq on
    halodb.mpd_mp_pp_phpid (
        mpd_mp_pp_id,
        public_phpid,
        mpd_st_source_id
    );

alter table halodb.mpd_mp_pp_phpid
    add constraint unq_mpd_mp_pp_phpid_phpid
        unique ( mpd_mp_pp_id,
                 public_phpid,
                 mpd_st_source_id )
            using index halodb.idx_mpd_mp_pp_phpid_phpid_unq enable;

