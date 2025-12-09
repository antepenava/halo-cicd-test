-- liquibase formatted sql
-- changeset HALODB:1764329934918 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_mpd_pi_combinations_gc.sql
-- sqlcl_snapshot src/database/halodb/views/vw_mpd_pi_combinations_gc.sql:null:0f982ba9ff2ca88257b87e61af342b5d30bd7db8:create

create or replace force editionable view halodb.vw_mpd_pi_combinations_gc (
    rid,
    name_variation_type_id,
    for_mp,
    for_device,
    product_company_name,
    master_title,
    trademark_name_part,
    invented_name_part,
    child_name,
    product_generic_name,
    product_short_name,
    product_other_name,
    scientific_name_part,
    formulation_part,
    device_part,
    strength_part,
    pharm_form_part,
    manufacturer,
    trademark,
    model,
    listing_num,
    udi,
    dev_type,
    dev_sub_type,
    dev_identifier,
    pi_count
) as
    select
        rowid as rid,
        name_variation_type_id,
        for_mp,
        for_device,
        product_company_name,
        master_title,
        trademark_name_part,
        invented_name_part,
        child_name,
        product_generic_name,
        product_short_name,
        product_other_name,
        scientific_name_part,
        formulation_part,
        device_part,
        strength_part,
        pharm_form_part,
        manufacturer,
        trademark,
        model,
        listing_num,
        udi,
        dev_type,
        dev_sub_type,
        dev_identifier,
        pi_count
    from
        halodb.mpd_pi_combinations
    where
        entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID')
        or sys_context('halo_ctx', 'HALO_ENTITY_ID') = 1;

