-- liquibase formatted sql
-- changeset HALODB:1764329944168 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_whodd_c_ingredient.sql
-- sqlcl_snapshot src/database/halodb/views/vw_whodd_c_ingredient.sql:null:4d5b8223771b0d29e1538526f9864442668a6453:create

create or replace force editionable view halodb.vw_whodd_c_ingredient (
    whodd_c_ingredient_id,
    whodd_c_version_id,
    ingredient_id,
    create_date,
    substance_id,
    quantity_1,
    quantity_2,
    unit_id,
    pharm_prod_id,
    med_prod_id,
    language_code,
    last_modified_date
) as
    select
        src.whodd_c_ingredient_id,
        src.whodd_c_version_id,
        src.ingredient_id,
        src.create_date,
        src.substance_id,
        src.quantity_1,
        src.quantity_2,
        src.unit_id,
        src.pharm_prod_id,
        src.med_prod_id,
        src.language_code,
        src.last_modified_date
    from
        halodb.whodd_c_ingredient src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

