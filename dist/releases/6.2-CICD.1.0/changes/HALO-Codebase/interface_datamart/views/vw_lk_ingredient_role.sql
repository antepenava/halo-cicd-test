-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329973637 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_lk_ingredient_role.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_lk_ingredient_role.sql:null:5e9d77bd6b20330a2b149cc6ab0afa990afbb94d:create

create or replace force editionable view interface_datamart.vw_lk_ingredient_role (
    ingredient_role_id,
    ingredient_role_code,
    ingredient_role_name,
    last_modified_date
) as
    select
        lv_numval1     ingredient_role_id,
        lv_charval2    ingredient_role_code,
        lv_charval1    ingredient_role_name,
        lv_lastchanged last_modified_date
    from
        halodb.vw_gom_lv lk
    where
        lk.lv_refid = 100576;

