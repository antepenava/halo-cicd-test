-- liquibase formatted sql
-- changeset HALO:1764329085488 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\vw_tbr_mir_reported_devices.sql
-- sqlcl_snapshot src/database/halo/views/vw_tbr_mir_reported_devices.sql:null:648110e6ae01d327fc375676705f247bd880c374:create

create or replace force editionable view halo.vw_tbr_mir_reported_devices (
    map_reported_device_id,
    mfr_org_name,
    mfr_org_name_cleaned,
    mpd_pi_id,
    trademark_name,
    product_name,
    model_num,
    description,
    catalog_ref_num,
    udi_di,
    udi_pi,
    udi_di_basic,
    udi_di_unit_use,
    devid,
    nomenclature_system,
    nomenclature_system_other,
    nomenclature_code,
    dev_class,
    count_instances,
    count_incidents,
    top_suggestion,
    first_reported,
    created_date,
    modified_date,
    mig_coded_level,
    mig_coded_code,
    is_coded,
    target_halo_code,
    stage_coded,
    target_term,
    all_terms,
    origin
) as
    select
        m.map_reported_device_id,
        m.mfr_org_name,
        m.mfr_org_name_cleaned,
        m.mpd_pi_id,
        m.trademark_name,
        m.product_name,
        m.model_num,
        m.description,
        m.catalog_ref_num,
        m.udi_di,
        m.udi_pi,
        m.udi_di_basic,
        m.udi_di_unit_use,
        m.devid,
        m.nomenclature_system,
        m.nomenclature_system_other,
        m.nomenclature_code,
        m.dev_class,
        m.count_instances,
        m.count_incidents,
        m.top_suggestion,
        m.first_reported,
        m.created_date,
        m.modified_date,
        m.mig_coded_level,
        m.mig_coded_code,
        nvl2(m.mpd_pi_id, 1, 0)                                           as is_coded,
        pi.halo_code                                                      as target_halo_code,
        m.stage_coded,
        nvl(pi.product_name_variation, pi.product_name_variation_display) as target_term,
        trim(regexp_replace(trademark_name
                            || ' '
                            || product_name
                            || ' '
                            || model_num
                            || ' '
                            || description
                            || ' '
                            || catalog_ref_num
                            || ' '
                            || devid
                            || ' '
                            || udi_di
                            || ' '
                            || udi_pi
                            || ' '
                            || udi_di_basic
                            || ' '
                            || udi_di_unit_use
                            || ' '
                            || nomenclature_system
                            || ' '
                            || nomenclature_system_other
                            || ' '
                            || nomenclature_code
                            || ' '
                            || dev_class, '\s+', ' '))                                        as all_terms,
        m.origin
    from
        halo.map_reported_device m
        left join halo.mpd_pi              pi on m.mpd_pi_id = pi.mpd_pi_id;

