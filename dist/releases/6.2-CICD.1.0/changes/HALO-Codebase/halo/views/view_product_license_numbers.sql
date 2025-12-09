-- liquibase formatted sql
-- changeset HALO:1764329071648 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\view_product_license_numbers.sql
-- sqlcl_snapshot src/database/halo/views/view_product_license_numbers.sql:null:ff905a7279db9711ca4688d9cb88dde55ace120a:create

create or replace force editionable view halo.view_product_license_numbers (
    license_number,
    product_id,
    tradename
) as
    select distinct
        license_number,
        product_id,
        tradename
    from
        view_gom_license
    where
        license_number is not null;

