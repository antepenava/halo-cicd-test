-- liquibase formatted sql
-- changeset HALODB:1764329933159 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_mpd_mp_group.sql
-- sqlcl_snapshot src/database/halodb/views/vw_mpd_mp_group.sql:null:9a13d4e9af20333b2faec1f02dc9ba476327e099:create

create or replace force editionable view halodb.vw_mpd_mp_group (
    master_id,
    revision,
    mpd_st_source_id,
    name_variation_type_id,
    sender_local_code,
    product_type_id,
    comment_mp_group,
    mpd_pi_id,
    mpd_mp_group_id,
    halo_code,
    last_modified_date,
    suppress_coding_flag
) as
    select
        master_id,
        revision,
        mpd_st_source_id,
        name_variation_type_id,
        sender_local_code,
        product_type_id,
        comment_mp_group,
        mpd_pi_id,
        mpd_mp_group_id,
        halo_code,
        last_modified_date,
        suppress_coding_flag
    from
        halodb.mpd_mp_group
    where
        entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

