-- liquibase formatted sql
-- changeset HALO:1764329071859 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\view_product_overview.sql
-- sqlcl_snapshot src/database/halo/views/view_product_overview.sql:null:8a3508be7842c1e70974b71f989d00fd55571438:create

create or replace force editionable view halo.view_product_overview (
    master_title,
    master_parent_id,
    active_substance,
    product_family
) as
    select
        vp.master_title,
        vp.master_parent_id,
        vp.active_substance,
        par.master_title product_family
    from
        view_gom_products  vp
        left join gom_process_master par on par.master_id = vp.master_parent_id
                                            and vp.current_revision = 1
                                            and nvl(master_deactivated, 0) = 0
    where
        vp.current_revision = 1
/* Obs: legacy view! */;

