-- liquibase formatted sql
-- changeset HALODB:1764329945221 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_whodd_c_pharma_prod.sql
-- sqlcl_snapshot src/database/halodb/views/vw_whodd_c_pharma_prod.sql:null:274e36afd5e92d960597f516bc081b70a92d14ef:create

create or replace force editionable view halodb.vw_whodd_c_pharma_prod (
    whodd_c_pharma_prod_id,
    whodd_c_version_id,
    pharma_prod_id,
    pharma_form_id,
    route_of_admin,
    med_prod_id,
    num_of_ing,
    create_date,
    language_code,
    ings,
    ings_str,
    ings_phf,
    ings_str_phf,
    str_only,
    last_modified_date
) as
    select
        src.whodd_c_pharma_prod_id,
        src.whodd_c_version_id,
        src.pharma_prod_id,
        src.pharma_form_id,
        src.route_of_admin,
        src.med_prod_id,
        src.num_of_ing,
        src.create_date,
        src.language_code,
        src.ings,
        src.ings_str,
        src.ings_phf,
        src.ings_str_phf,
        src.str_only,
        src.last_modified_date
    from
        halodb.whodd_c_pharma_prod src
    where
        src.entity_id = 1;

