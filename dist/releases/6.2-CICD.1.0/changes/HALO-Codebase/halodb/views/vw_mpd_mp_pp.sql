-- liquibase formatted sql
-- changeset HALODB:1764329933990 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_mpd_mp_pp.sql
-- sqlcl_snapshot src/database/halodb/views/vw_mpd_mp_pp.sql:null:0d50c9192d725d80e230bde3de3fcf140a459e54:create

create or replace force editionable view halodb.vw_mpd_mp_pp (
    mpd_mp_id,
    mpd_st_pharm_form_id,
    halo_code_pharm_form,
    unit_of_presentation,
    scientific_name,
    mpd_mp_pp_id,
    sender_local_code,
    mpd_pi_id,
    count_ing,
    last_modified_date,
    halo_code,
    mpd_sp_subs_sp_id,
    mpd_sp_subs_str_sp_id,
    mpd_sp_subs_phf_sp_id,
    mpd_sp_subs_str_phf_sp_id,
    mpd_sp_subs_sp_seq,
    mpd_sp_subs_str_sp_seq,
    mpd_sp_subs_phf_sp_seq,
    mpd_sp_subs_str_phf_sp_seq,
    sci_code_str,
    sci_code_subs,
    sci_name_subs,
    sci_name_subs_str,
    sci_name_subs_phf,
    sci_name_subs_str_phf,
    halo_code_subs,
    halo_code_subs_str,
    halo_code_subs_phf,
    halo_code_subs_str_phf
) as
    select
        mpd_mp_id,
        mpd_st_pharm_form_id,
        halo_code_pharm_form,
        unit_of_presentation,
        scientific_name,
        mpd_mp_pp_id,
        sender_local_code,
        mpd_pi_id,
        count_ing,
        last_modified_date,
        halo_code,
        mpd_sp_subs_sp_id,
        mpd_sp_subs_str_sp_id,
        mpd_sp_subs_phf_sp_id,
        mpd_sp_subs_str_phf_sp_id,
        mpd_sp_subs_sp_seq,
        mpd_sp_subs_str_sp_seq,
        mpd_sp_subs_phf_sp_seq,
        mpd_sp_subs_str_phf_sp_seq,
        sci_code_str,
        sci_code_subs,
        sci_name_subs,
        sci_name_subs_str,
        sci_name_subs_phf,
        sci_name_subs_str_phf,
        halo_code_subs,
        halo_code_subs_str,
        halo_code_subs_phf,
        halo_code_subs_str_phf
    from
        halodb.mpd_mp_pp
    where
        entity_id = 1
        or entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

