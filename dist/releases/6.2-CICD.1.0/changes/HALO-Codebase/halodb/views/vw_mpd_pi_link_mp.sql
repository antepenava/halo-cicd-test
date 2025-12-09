-- liquibase formatted sql
-- changeset HALODB:1764329935260 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_mpd_pi_link_mp.sql
-- sqlcl_snapshot src/database/halodb/views/vw_mpd_pi_link_mp.sql:null:aa34adf59b50c10ad438ab08168267d9ea514ba3:create

create or replace force editionable view halodb.vw_mpd_pi_link_mp (
    mpd_pi_id,
    mpd_mp_id,
    created_date,
    nullified_date,
    halo_code_pi,
    halo_code_mp,
    mpd_pi_link_mp_id,
    last_modified_date
) as
    select
        mpd_pi_id,
        mpd_mp_id,
        created_date,
        nullified_date,
        halo_code_pi,
        halo_code_mp,
        mpd_pi_link_mp_id,
        last_modified_date
    from
        halodb.mpd_pi_link_mp
    where
        entity_id = 1
        or entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

