-- liquibase formatted sql
-- changeset HALO:1764329074777 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\view_subscribed_products.sql
-- sqlcl_snapshot src/database/halo/views/view_subscribed_products.sql:null:071fa6b29bbef2bcf1387e60835b10be6600bdc5:create

create or replace force editionable view halo.view_subscribed_products (
    product,
    product_id,
    revision
) as
    with orgentity as (
        select
            master_id,
            revision
        from
            gom_process_master
        where
                current_revision = 1
            and master_id = (
                select
                    master_orgentity_id
                from
                    gom_process_master
                where
                        current_revision = 1
                    and master_id = v('MASTER_ID')
            )
            and current_revision = 1
    )
    select
        p.product,
        p.product_id,
        p.revision
    from
        view_products p
        left join orgentity on 1 = 1
    where
        ( orgentity.master_id is null
          and ( exists (
            select
                1
            from
                view_user_organization_access_list_products v
            where
                    v.user_login_id = v('APP_USER')
                and v.product_id is null
        )
                or exists (
            select
                1
            from
                gom_process_master gm
            where
                    gm.master_id = p.product_id
                and gm.revision = p.revision
                and ( gm.master_orgentity_id in (
                    select
                        orgentity_id
                    from
                        view_user_organization_access_list
                    where
                        user_login_id = v('APP_USER')
                )
                      or gm.master_orgentity_id is null )
        )
                or ( p.product_id in (
            select
                v.product_id
            from
                view_user_organization_access_list_products v
            where
                v.user_login_id = v('APP_USER')
        ) ) ) )
        or ( orgentity.master_id is not null
             and ( (
            select
                count(1)
            from
                gom_process_master_x_product x
            where
                    x.gxp_master_id = orgentity.master_id
                and x.gxp_revision = orgentity.revision
        ) = 0
                   or exists (
            select
                1
            from
                gom_process_master gm
            where
                    gm.master_id = p.product_id
                and gm.revision = p.revision
                and ( gm.master_orgentity_id in (
                    select
                        oxo_orgentity_linked_id
                    from
                        gom_orgentity_x_orgentity
                    where
                            oxo_orgentity_id = orgentity.master_id
                        and oxo_orgentity_revision = orgentity.revision
                )
                      or gm.master_orgentity_id is null )
        )
                   or p.product_id in (
            select
                x.gxp_product_id
            from
                gom_process_master_x_product x
            where
                    x.gxp_master_id = orgentity.master_id
                and x.gxp_revision = orgentity.revision
        ) ) )
    order by
        upper(product) asc;

