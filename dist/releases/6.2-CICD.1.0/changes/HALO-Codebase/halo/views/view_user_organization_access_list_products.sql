-- liquibase formatted sql
-- changeset HALO:1764329075827 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\view_user_organization_access_list_products.sql
-- sqlcl_snapshot src/database/halo/views/view_user_organization_access_list_products.sql:null:afe00954bf209bf9fc1bc4b348030220fdb88db0:create

create or replace force editionable view halo.view_user_organization_access_list_products (
    user_id,
    user_login_id,
    orgentity_id,
    revision,
    product_id
) as
    select
        l.user_id,
        l.user_login_id,
        l.orgentity_id,
        l.revision,
        gxp.gxp_product_id product_id
    from
        (
            select
                gu.user_login_id,
                gu.user_id,
                m.master_id orgentity_id,
                m.revision
            from
                     gom_users gu
                join gom_user_other_organizations oo
                join gom_process_master m on m.master_id = oo.orgentity_id
                                             and m.master_deactivated = 0
                                             and m.current_revision = 1 on oo.user_id = gu.user_id
            where
                    nvl(gu.deleted, 0) = 0
                and nvl(gu.user_locked, 0) = 0
        )                            l
        left join gom_process_master_x_product gxp on gxp.gxp_master_id = l.orgentity_id
                                                      and gxp.gxp_revision = l.revision;

