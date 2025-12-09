-- liquibase formatted sql
-- changeset HALODB:1764329935554 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_mpd_sci_ing_grp.sql
-- sqlcl_snapshot src/database/halodb/views/vw_mpd_sci_ing_grp.sql:null:e103a6211b83e2752ab4064a1835893a4a338bb7:create

create or replace force editionable view halodb.vw_mpd_sci_ing_grp (
    master_id,
    revision,
    mpd_st_source_id,
    name_variation_type_id,
    sender_local_code,
    product_type_id,
    comment_sci_ing_grp,
    mpd_sp_id,
    mpd_pi_id,
    mpd_sci_ing_grp_id,
    scientific_code,
    last_modified_date,
    suppress_coding_flag,
    ing_count,
    halo_code
) as
    select
        src.master_id,
        src.revision,
        src.mpd_st_source_id,
        src.name_variation_type_id,
        src.sender_local_code,
        src.product_type_id,
        src.comment_sci_ing_grp,
        src.mpd_sp_id,
        src.mpd_pi_id,
        src.mpd_sci_ing_grp_id,
        src.scientific_code,
        src.last_modified_date,
        src.suppress_coding_flag,
        src.ing_count,
        src.halo_code
    from
        halodb.mpd_sci_ing_grp src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

