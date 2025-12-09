-- liquibase formatted sql
-- changeset HALO:1764329084341 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\vw_mpd_phpid_picker.sql
-- sqlcl_snapshot src/database/halo/views/vw_mpd_phpid_picker.sql:null:3e1c5bf473973df86b4278a615bb5160796b2732:create

create or replace force editionable view halo.vw_mpd_phpid_picker (
    mpd_mp_id,
    halo_code_mp,
    product_type_id,
    product_type_desc,
    auth_type_id,
    auth_type_desc,
    full_name,
    product_company_name,
    trademark_name_part,
    invented_name_part,
    pharm_form_part,
    product_other_name,
    product_short_name,
    product_generic_name,
    additional_monitoring,
    country_iso2_code,
    mpd_mp_pp_id,
    halo_code_pp,
    mpd_mp_pp_seq_num,
    mpd_pharm_form_id,
    halo_code_pharm_form,
    unit_of_presentation,
    pharm_form_name,
    ing_count,
    scientific_name,
    public_phpid
) as
    select
        mp.mpd_mp_id,
        mp.halo_code                                                halo_code_mp,
        mp.product_type_id,
        decode(mp.product_type_id, 1, 'Medicinal', 3, 'Vaccine',
               2, 'Herbal', 20, 'Device', 21,
               'Medicinal/Device Comb', 'Other')                    product_type_desc,
        mp.auth_type_id,
        decode(mp.auth_type_id, 1, 'Investigational', 'Authorised') auth_type_desc,       
       --MP.FULL_NAME,
        gpm_mp.master_title                                         full_name,
        mp.product_company_name,
        mp.trademark_name_part,
        mp.invented_name_part,
        mp.pharm_form_part,
        mp.product_other_name,
        mp.product_short_name,
        mp.product_generic_name,
        mp.additional_monitoring,
        mp.country_iso2_code,
        pp.mpd_mp_pp_id,
        pp.halo_code                                                halo_code_pp,
        nvl(pp.sender_local_code,
            row_number()
            over(partition by mp.mpd_mp_id
                 order by
                     pp.mpd_mp_pp_id
        ))                                                          mpd_mp_pp_seq_num,
        pp.mpd_st_pharm_form_id                                     mpd_pharm_form_id,
        pp.halo_code_pharm_form,
        pp.unit_of_presentation,
        lk.pharm_form_name,
        sp.ing_count,
        sp.scientific_name,
        phpid.public_phpid
    from
             mpd_mp mp
        join gom_process_master     gpm_mp on ( ( mp.master_id = gpm_mp.master_id )
                                            and ( mp.revision = gpm_mp.revision )
                                            and ( gpm_mp.current_revision = 1 ) )
        join mpd_mp_pp              pp on mp.mpd_mp_id = pp.mpd_mp_id
        join mpd_sp_link_mp_pp      lnk on pp.mpd_mp_pp_id = lnk.mpd_mp_pp_id
        join mpd_sp                 sp on lnk.mpd_sp_id = sp.mpd_sp_id
        left join mpd_mp_pp_phpid        phpid on pp.mpd_mp_pp_id = phpid.mpd_mp_pp_id
        join halo.mpd_st_pharm_form lk on pp.mpd_st_pharm_form_id = lk.mpd_st_pharm_form_id
                                          and sp.name_variation_type_id = 70;

