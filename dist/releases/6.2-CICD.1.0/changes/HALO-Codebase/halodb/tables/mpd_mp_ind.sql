-- liquibase formatted sql
-- changeset HALODB:1764329706119 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\mpd_mp_ind.sql
-- sqlcl_snapshot src/database/halodb/tables/mpd_mp_ind.sql:null:d74debb5073c595b88ce7d04e0ecdbe10c1ad748:create

create table halodb.mpd_mp_ind (
    mpd_mp_id          number not null enable,
    meddra_version     number,
    meddra_level       number,
    meddra_code        number,
    sender_local_code  varchar2(60 char),
    mpd_mp_ind_id      number default halo.seq_mpd_mp_ind_pk.nextval not null enable,
    last_modified_date timestamp(6) default current_timestamp not null enable,
    entity_id          number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable
);

