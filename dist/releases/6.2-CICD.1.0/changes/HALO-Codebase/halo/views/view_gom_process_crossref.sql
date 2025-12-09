-- liquibase formatted sql
-- changeset HALO:1764329053818 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\view_gom_process_crossref.sql
-- sqlcl_snapshot src/database/halo/views/view_gom_process_crossref.sql:null:45f09d4df075d9c28bf0a75170a5e2e3b92502d2:create

create or replace force editionable view halo.view_gom_process_crossref (
    master_id,
    master_revision,
    study_list,
    studies,
    product_list,
    products,
    orgentity_list,
    orgentities,
    territory_list,
    territories,
    custom_1,
    custom_2,
    custom_3,
    custom_4,
    custom_5,
    page_id,
    crossref_id
) as
    select
        master_id,
        master_revision,
        study_list,
        gom_get_multi_val_lov(study_list, 'STUDIES')         studies,
        product_list,
        gom_get_multi_val_lov(product_list, 'PRODUCTS')      products,
        orgentity_list,
        gom_get_multi_val_lov(orgentity_list, 'ORGENTITIES') orgentities,
        territory_list,
        gom_get_multi_val_lov(territory_list, 'TERRITORIES') territories,
        custom_1,
        custom_2,
        custom_3,
        custom_4,
        custom_5,
        page_id,
        crossref_id
    from
        gom_process_crossref;

