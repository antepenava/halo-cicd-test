-- liquibase formatted sql
-- changeset HALODB:1764329933589 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_mpd_mp_mpid.sql
-- sqlcl_snapshot src/database/halodb/views/vw_mpd_mp_mpid.sql:null:2910753aab2082da9fac12a10a327d95ff7b8ecf:create

create or replace force editionable view halodb.vw_mpd_mp_mpid (
    mpd_mp_id,
    mpd_st_source_id,
    public_mpid,
    sender_local_code,
    mpd_mp_mpid_id,
    last_modified_date
) as
    select
        mpd_mp_id,
        mpd_st_source_id,
        public_mpid,
        sender_local_code,
        mpd_mp_mpid_id,
        last_modified_date
    from
        halodb.mpd_mp_mpid
    where
        entity_id = 1
        or entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

