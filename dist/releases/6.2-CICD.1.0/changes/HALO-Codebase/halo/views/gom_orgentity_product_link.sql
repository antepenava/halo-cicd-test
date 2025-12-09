-- liquibase formatted sql
-- changeset HALO:1764329013081 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\gom_orgentity_product_link.sql
-- sqlcl_snapshot src/database/halo/views/gom_orgentity_product_link.sql:null:c23f90aab7cc971a1dc7157bc2bc20b34ff4f1f7:create

create or replace force editionable view halo.gom_orgentity_product_link (
    product_id,
    product,
    organization_id,
    orgentity
) as
    select distinct
        gmp.master_id    product_id,
        gmp.master_title product,
        gx.gxp_master_id organization_id,
        org.master_title orgentity
    from
             gom_process_master gmp
        join gom_process_master_x_product gx on gxp_product_id = gmp.master_id
        join gom_process_master           org on org.master_wf_id in ( 83, 1221, 1282 )
                                       and org.current_revision = 1
                                       and org.master_id = gx.gxp_master_id
    where
            gmp.current_revision = 1
        and gmp.master_wf_id in ( 721, 1701 );

