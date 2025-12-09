-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329989916 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_mpd_pi_combinations.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_mpd_pi_combinations.sql:null:90e8b06539e263a73e61aff5c199455e79702ba2:create

create or replace force editionable view interface_datamart.vw_mpd_pi_combinations (
    name_variation_type_id,
    child_name,
    device_part,
    dev_identifier,
    dev_sub_type,
    dev_type,
    formulation_part,
    for_device,
    for_mp,
    invented_name_part,
    listing_num,
    manufacturer,
    master_title,
    model,
    pharm_form_part,
    pi_count,
    product_company_name,
    product_generic_name,
    product_other_name,
    product_short_name,
    scientific_name_part,
    strength_part,
    trademark,
    trademark_name_part,
    udi,
    source_rowid
) as
    select
        src.name_variation_type_id,
        src.child_name,
        src.device_part,
        src.dev_identifier,
        src.dev_sub_type,
        src.dev_type,
        src.formulation_part,
        src.for_device,
        src.for_mp,
        src.invented_name_part,
        src.listing_num,
        src.manufacturer,
        src.master_title,
        src.model,
        src.pharm_form_part,
        src.pi_count,
        src.product_company_name,
        src.product_generic_name,
        src.product_other_name,
        src.product_short_name,
        src.scientific_name_part,
        src.strength_part,
        src.trademark,
        src.trademark_name_part,
        src.udi,
        src.rowid as source_rowid
    from
        halodb.vw_mpd_pi_combinations src;

