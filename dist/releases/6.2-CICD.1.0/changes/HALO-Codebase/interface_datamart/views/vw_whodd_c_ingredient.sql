-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329996585 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_whodd_c_ingredient.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_whodd_c_ingredient.sql:null:3c62ac671b88bdd5463dad68f1602fdac2a1771a:create

create or replace force editionable view interface_datamart.vw_whodd_c_ingredient (
    whodd_c_ingredient_id,
    whodd_c_version_id,
    ingredient_id,
    substance_id,
    unit_id,
    pharm_prod_id,
    med_prod_id,
    create_date,
    quantity_1,
    quantity_2,
    language_code,
    last_modified_date,
    source_rowid
) as
    select
        src.whodd_c_ingredient_id,
        src.whodd_c_version_id,
        src.ingredient_id,
        src.substance_id,
        src.unit_id,
        src.pharm_prod_id,
        src.med_prod_id,
        src.create_date,
        src.quantity_1,
        src.quantity_2,
        src.language_code,
        src.last_modified_date,
        src.rowid as source_rowid
    from
        halodb.vw_whodd_c_ingredient src;

