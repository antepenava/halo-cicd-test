-- liquibase formatted sql
-- changeset HALODB:1764329707606 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\mpd_mp_pp_roa.sql
-- sqlcl_snapshot src/database/halodb/tables/mpd_mp_pp_roa.sql:null:bcbe942acb5cd655fb7fff27b8165cd82f11c16f:create

create table halodb.mpd_mp_pp_roa (
    mpd_mp_pp_id          number not null enable,
    mpd_st_admin_route_id number,
    sender_local_code     varchar2(60 char),
    mpd_mp_pp_roa_id      number default halo.seq_mpd_mp_pp_roa_pk.nextval not null enable,
    last_modified_date    timestamp(6) default current_timestamp,
    entity_id             number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable
);

