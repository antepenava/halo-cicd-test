-- liquibase formatted sql
-- changeset HALO:1764329078363 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\vw_gpc_dates.sql
-- sqlcl_snapshot src/database/halo/views/vw_gpc_dates.sql:null:5f73c938bf9db489c3d0f67713417a9c42765631:create

create or replace force editionable view halo.vw_gpc_dates (
    ibd,
    periodend,
    periodstart,
    products,
    child_revision,
    child_id
) as
    select
        to_char(child_date_3, 'DD-MON-YYYY') as ibd,
        to_char(child_date_2, 'DD-MON-YYYY') as periodend,
        to_char(child_date_1, 'DD-MON-YYYY') as periodstart,
        case
            when child_current_revision = 1 then
                halo.gom_get_multi_val_lov(child_char4000_1, 'PRODUCTS')
        end                                  as products,
        child_revision,
        child_id
    from
        halo.gom_process_child
    where
        page_id = 143;

