-- liquibase formatted sql
-- changeset HALO:1764329075005 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\view_subscribed_territories.sql
-- sqlcl_snapshot src/database/halo/views/view_subscribed_territories.sql:null:edb84c9774a24b4a7ce58f98f39ab8e6d8c6f517:create

create or replace force editionable view halo.view_subscribed_territories (
    territory,
    territory_id,
    iso2char
) as
    with orgentity as (
        select
            master_id master_orgentity_id,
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
                    and master_id = v('P119_MASTER_ID')
            )
    )
    select
        lv_charval1 territory,
        lv_numval1  territory_id,
        lv_charval2 iso2char
    from
        gom_lv ter
        left join orgentity on 1 = 1
    where
            ter.lv_refid = 1
        and ( ( orgentity.master_orgentity_id is null
                and ( exists (
            select
                1
            from
                view_user_organization_access_list_terr
            where
                    user_login_id = v('APP_USER')
                and territory_id is null
        )
                      or ( ter.lv_numval1 in (
            select
                territory_id
            from
                view_user_organization_access_list_terr
            where
                user_login_id = v('APP_USER')
        ) ) ) )
              or ( orgentity.master_orgentity_id is not null
                   and ( (
            select
                count(1)
            from
                gom_process_master_x_territory x
            where
                    x.gxt_master_id = orgentity.master_orgentity_id
                and x.gxt_revision = orgentity.revision
        ) = 0
                         or ter.lv_numval1 in (
            select
                x.gxt_territory_id
            from
                gom_process_master_x_territory x
            where
                    x.gxt_master_id = orgentity.master_orgentity_id
                and x.gxt_revision = orgentity.revision
        ) ) ) )
    order by
        ter.lv_charval1 asc;

