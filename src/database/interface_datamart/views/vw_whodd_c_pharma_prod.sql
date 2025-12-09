create or replace force editionable view interface_datamart.vw_whodd_c_pharma_prod (
    whodd_c_pharma_prod_id,
    whodd_c_version_id,
    pharma_prod_id,
    pharma_form_id,
    med_prod_id,
    route_of_admin,
    num_of_ing,
    create_date,
    language_code,
    ings,
    ings_str,
    ings_phf,
    ings_str_phf,
    str_only,
    last_modified_date,
    source_rowid
) as
    select
        src.whodd_c_pharma_prod_id,
        src.whodd_c_version_id,
        src.pharma_prod_id,
        src.pharma_form_id,
        src.med_prod_id,
        src.route_of_admin,
        src.num_of_ing,
        src.create_date,
        src.language_code,
        src.ings,
        src.ings_str,
        src.ings_phf,
        src.ings_str_phf,
        src.str_only,
        src.last_modified_date,
        src.rowid as source_rowid
    from
        halodb.vw_whodd_c_pharma_prod src;


-- sqlcl_snapshot {"hash":"9e0315acc0543dd22183d01aa74147d7fd0f01af","type":"VIEW","name":"VW_WHODD_C_PHARMA_PROD","schemaName":"INTERFACE_DATAMART","sxml":""}