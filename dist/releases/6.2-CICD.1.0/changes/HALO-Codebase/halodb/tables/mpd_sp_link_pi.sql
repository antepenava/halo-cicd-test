-- liquibase formatted sql
-- changeset HALODB:1764329711048 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\mpd_sp_link_pi.sql
-- sqlcl_snapshot src/database/halodb/tables/mpd_sp_link_pi.sql:null:681eb62eb3d7062e4470e497252223263c853bfc:create

create table halodb.mpd_sp_link_pi (
    mpd_sp_id          number not null enable,
    mpd_pi_id          number not null enable,
    created_date       timestamp(6) default current_timestamp not null enable,
    nullified_date     timestamp(6),
    halo_code_sp       varchar2(60 char),
    halo_code_pi       varchar2(60 char),
    sender_local_code  varchar2(60 char),
    mpd_sp_link_pi_id  number default halo.seq_mpd_sp_link_pi_pk.nextval not null enable,
    last_modified_date timestamp(6) default current_timestamp,
    entity_id          number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable
)
    cache;

create unique index halodb.idx_mpd_sp_link_pi_unq_ak on
    halodb.mpd_sp_link_pi (
        mpd_sp_id,
        mpd_pi_id
    );

create unique index halodb.idx_mpd_sp_link_pi_id_pk on
    halodb.mpd_sp_link_pi (
        mpd_sp_link_pi_id
    );

alter table halodb.mpd_sp_link_pi
    add constraint pk_mpd_sp_link_pi
        primary key ( mpd_sp_link_pi_id )
            using index halodb.idx_mpd_sp_link_pi_id_pk enable;

alter table halodb.mpd_sp_link_pi
    add constraint unq_mpd_sp_link_pi_id
        unique ( mpd_pi_id,
                 mpd_sp_id )
            using index halodb.idx_mpd_sp_link_pi_unq_ak enable;

