-- liquibase formatted sql
-- changeset HALO:1764329074835 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\view_subscribed_products_with_family_filter.sql
-- sqlcl_snapshot src/database/halo/views/view_subscribed_products_with_family_filter.sql:null:2b7c0a30ff0eac9c8fbaba9915b64bad9c58cc92:create

create or replace force editionable view halo.view_subscribed_products_with_family_filter (
    product,
    product_id,
    family_id,
    family,
    mah
) as
    select
        p.product,
        p.product_id,
        fam.family_id,
        fam.family,
        org.orgentity
    from
        view_subscribed_products          p
        left join mpd_mp                            mp on p.product_id = mp.master_id
                               and p.revision = mp.revision
        left join view_orgentities                  org on org.orgentity_id = mp.mah_org_id
        left join gom_process_master_linked_records x on x.linked_master_id = p.product_id
        left join view_product_families             fam on fam.family_id = x.master_id
                                               and fam.revision = x.revision;

