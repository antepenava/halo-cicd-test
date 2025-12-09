-- liquibase formatted sql
-- changeset HALO:1764329078550 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\vw_icsr_drug_coded_result.sql
-- sqlcl_snapshot src/database/halo/views/vw_icsr_drug_coded_result.sql:null:a1fb3a78dc3a2a5fbc2695661aed666b7df568d7:create

create or replace force editionable view halo.vw_icsr_drug_coded_result (
    id,
    halo_code,
    full_name,
    product_company_name,
    trademark_name_part,
    invented_name_part,
    pharm_form_part,
    product_other_name,
    product_short_name,
    product_generic_name,
    additional_monitoring,
    country_iso2_code
) as
    select
        d.id,
        mp.halo_code,
        gpm_mp.master_title as full_name,
        mp.product_company_name,
        mp.trademark_name_part,
        mp.invented_name_part,
        mp.pharm_form_part,
        mp.product_other_name,
        mp.product_short_name,
        mp.product_generic_name,
        mp.additional_monitoring,
        mp.country_iso2_code
    from
             halo.gom_e2br3_g_k d
        join halo.map_reported_term m on d.map_reported_term_id = m.map_reported_term_id
        join halo.mpd_pi            pi on m.mpd_pi_id = pi.mpd_pi_id
        join halo.mpd_pi_link_mp    l on l.mpd_pi_id = pi.mpd_pi_id
        join halo.mpd_mp            mp on l.mpd_mp_id = mp.mpd_mp_id
        join gom_process_master     gpm_mp on ( ( mp.master_id = gpm_mp.master_id )
                                            and ( mp.revision = gpm_mp.revision )
                                            and ( gpm_mp.current_revision = 1 ) )
    where
            nvl(gpm_mp.master_deactivated, 0) = 0
        and pi.nullified_date is null
        and l.nullified_date is null;

