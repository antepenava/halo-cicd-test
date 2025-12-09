-- liquibase formatted sql
-- changeset HALO:1764329084207 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\vw_mpd_mpid_picker.sql
-- sqlcl_snapshot src/database/halo/views/vw_mpd_mpid_picker.sql:null:4eb1046134ba6d9306bcf847e71bb52ec3211c27:create

create or replace force editionable view halo.vw_mpd_mpid_picker (
    mpd_pi_id,
    halo_code_pi,
    mpd_mp_id,
    halo_code,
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
    public_mpid
) as
    select
        lnk.mpd_pi_id,
        lnk.halo_code_pi,
        mp.mpd_mp_id,
        mp.halo_code,
        mp.product_type_id,
        decode(mp.product_type_id, 1, 'Medicinal', 3, 'Vaccine',
               2, 'Herbal', 20, 'Device', 21,
               'Medicinal/Device Comb', 'Other')                    product_type_desc,
        mp.auth_type_id,
        decode(mp.auth_type_id, 1, 'Investigational', 'Authorised') auth_type_desc,
        gpm_mp.master_title                                         as full_name,
        mp.product_company_name,
        mp.trademark_name_part,
        mp.invented_name_part,
        mp.pharm_form_part,
        mp.product_other_name,
        mp.product_short_name,
        mp.product_generic_name,
        mp.additional_monitoring,
        mp.country_iso2_code,
        mpid.public_mpid
    from
             halo.mpd_mp mp
        join gom_process_master  gpm_mp on ( ( mp.master_id = gpm_mp.master_id )
                                            and ( mp.revision = gpm_mp.revision )
                                            and ( gpm_mp.current_revision = 1 ) )
        left join halo.mpd_mp_mpid    mpid on mpid.mpd_mp_id = mp.mpd_mp_id
        join halo.mpd_pi_link_mp lnk on mp.mpd_mp_id = lnk.mpd_mp_id;

