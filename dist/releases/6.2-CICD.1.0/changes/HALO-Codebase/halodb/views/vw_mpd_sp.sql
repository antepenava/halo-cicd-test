-- liquibase formatted sql
-- changeset HALODB:1764329935854 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_mpd_sp.sql
-- sqlcl_snapshot src/database/halodb/views/vw_mpd_sp.sql:null:463df06657931fa2d37565c88d050748185f21f6:create

create or replace force editionable view halodb.vw_mpd_sp (
    mpd_sp_id,
    name_variation_type_id,
    halo_code,
    mpd_sp_subs_sp_id,
    mpd_sp_subs_str_sp_id,
    mpd_sp_subs_phf_sp_id,
    mpd_sp_subs_str_phf_sp_id,
    mpd_st_pharm_form_id,
    halo_code_pharm_form,
    scientific_code,
    product_type_id,
    owner_org_id,
    scientific_name,
    created_date,
    created_by,
    updated_date,
    nullified_date,
    ing_count,
    updated_by,
    nullified_by,
    mpd_sp_parent_id,
    sender_local_code,
    manual_name,
    mpd_pi_id,
    term_type_id,
    mpd_substance_id,
    last_modified_date,
    suppress_coding_flag,
    refresh_sp_tmp_flag,
    mpd_sci_ing_grp_id,
    sp_src_mpd_mp_pp_id,
    api_modified_date,
    api_last_modified_date
) as
    select
        src.mpd_sp_id,
        src.name_variation_type_id,
        src.halo_code,
        src.mpd_sp_subs_sp_id,
        src.mpd_sp_subs_str_sp_id,
        src.mpd_sp_subs_phf_sp_id,
        src.mpd_sp_subs_str_phf_sp_id,
        src.mpd_st_pharm_form_id,
        src.halo_code_pharm_form,
        src.scientific_code,
        src.product_type_id,
        src.owner_org_id,
        src.scientific_name,
        src.created_date,
        src.created_by,
        src.updated_date,
        src.nullified_date,
        src.ing_count,
        src.updated_by,
        src.nullified_by,
        src.mpd_sp_parent_id,
        src.sender_local_code,
        src.manual_name,
        src.mpd_pi_id,
        src.term_type_id,
        src.mpd_substance_id,
        src.last_modified_date,
        src.suppress_coding_flag,
        src.refresh_sp_tmp_flag,
        src.mpd_sci_ing_grp_id,
        src.sp_src_mpd_mp_pp_id,
        src.api_modified_date,
        src.api_last_modified_date
    from
        halodb.mpd_sp src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

