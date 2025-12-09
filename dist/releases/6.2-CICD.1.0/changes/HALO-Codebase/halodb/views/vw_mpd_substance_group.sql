-- liquibase formatted sql
-- changeset HALODB:1764329937394 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_mpd_substance_group.sql
-- sqlcl_snapshot src/database/halodb/views/vw_mpd_substance_group.sql:null:970ea43f8487844e5b25af4459ff1b59d90b57ca:create

create or replace force editionable view halodb.vw_mpd_substance_group (
    substance_group_type_id,
    base_substance_halo_code,
    mpd_st_source_id,
    sender_local_code,
    master_id,
    revision,
    mpd_substance_group_id,
    comment_sub_grp,
    last_modified_date,
    suppress_coding_flag,
    halo_code,
    mpd_pi_id,
    name_variation_type_id
) as
    select
        src.substance_group_type_id,
        src.base_substance_halo_code,
        src.mpd_st_source_id,
        src.sender_local_code,
        src.master_id,
        src.revision,
        src.mpd_substance_group_id,
        src.comment_sub_grp,
        src.last_modified_date,
        src.suppress_coding_flag,
        src.halo_code,
        src.mpd_pi_id,
        src.name_variation_type_id
    from
        halodb.mpd_substance_group src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

