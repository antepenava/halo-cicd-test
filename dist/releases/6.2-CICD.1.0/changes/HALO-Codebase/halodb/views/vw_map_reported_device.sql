-- liquibase formatted sql
-- changeset HALODB:1764329921310 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_map_reported_device.sql
-- sqlcl_snapshot src/database/halodb/views/vw_map_reported_device.sql:null:ed6fdd6a3c8bbf8eacce57ce391f182538684ed7:create

create or replace force editionable view halodb.vw_map_reported_device (
    map_reported_device_id,
    mpd_pi_id,
    origin,
    devid,
    trademark_name,
    product_name,
    model_num,
    description,
    catalog_ref_num,
    udi_di,
    udi_pi,
    udi_di_basic,
    udi_di_unit_use,
    nomenclature_system,
    nomenclature_system_other,
    nomenclature_code,
    dev_class,
    mfr_org_name,
    mfr_org_name_cleaned,
    count_instances,
    count_incidents,
    first_reported,
    created_date,
    modified_date,
    mig_coded_level,
    mig_coded_code,
    stage_coded,
    top_suggestion,
    simhash,
    all_terms
) as
    select
        map_reported_device_id,
        mpd_pi_id,
        origin,
        devid,
        trademark_name,
        product_name,
        model_num,
        description,
        catalog_ref_num,
        udi_di,
        udi_pi,
        udi_di_basic,
        udi_di_unit_use,
        nomenclature_system,
        nomenclature_system_other,
        nomenclature_code,
        dev_class,
        mfr_org_name,
        mfr_org_name_cleaned,
        count_instances,
        count_incidents,
        first_reported,
        created_date,
        modified_date,
        mig_coded_level,
        mig_coded_code,
        stage_coded,
        top_suggestion,
        simhash,
        all_terms
    from
        halodb.map_reported_device src
    where
        src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

