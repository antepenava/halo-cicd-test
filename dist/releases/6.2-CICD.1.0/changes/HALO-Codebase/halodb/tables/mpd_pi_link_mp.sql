-- liquibase formatted sql
-- changeset HALODB:1764329709011 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\mpd_pi_link_mp.sql
-- sqlcl_snapshot src/database/halodb/tables/mpd_pi_link_mp.sql:null:25f1e490bfee0026a40630f79ad1fa68865611e8:create

create table halodb.mpd_pi_link_mp (
    mpd_pi_id          number not null enable,
    mpd_mp_id          number not null enable,
    created_date       timestamp(6) default current_timestamp,
    nullified_date     timestamp(6),
    halo_code_pi       varchar2(60 char),
    halo_code_mp       varchar2(60 char),
    mpd_pi_link_mp_id  number default halo.seq_mpd_pi_link_mp_pk.nextval not null enable,
    last_modified_date timestamp(6) default current_timestamp,
    entity_id          number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable
)
no inmemory
    cache
        parallel;

create unique index halodb.mpd_pi_link_mp_pk on
    halodb.mpd_pi_link_mp (
        mpd_pi_link_mp_id
    );

create unique index halodb.mpd_pi_link_mp_unq on
    halodb.mpd_pi_link_mp (
        mpd_pi_id,
        mpd_mp_id
    );

alter table halodb.mpd_pi_link_mp
    add constraint pk_mpd_pi_link_mp
        primary key ( mpd_pi_link_mp_id )
            using index halodb.mpd_pi_link_mp_pk enable;

alter table halodb.mpd_pi_link_mp
    add constraint unq_mpd_pi_link_mp
        unique ( mpd_pi_id,
                 mpd_mp_id )
            using index halodb.mpd_pi_link_mp_unq enable;

