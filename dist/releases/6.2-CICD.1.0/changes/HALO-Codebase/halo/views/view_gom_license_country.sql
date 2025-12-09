-- liquibase formatted sql
-- changeset HALO:1764329053482 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\view_gom_license_country.sql
-- sqlcl_snapshot src/database/halo/views/view_gom_license_country.sql:null:c1cafcdc943cc600623cb2c5fb24f3c274f75a2d:create

create or replace force editionable view halo.view_gom_license_country (
    master_id,
    master_title,
    type,
    organization,
    study,
    license_number,
    tradename,
    mah,
    first_launch_date,
    approval_date,
    territory_id,
    territory,
    product_id,
    item_number,
    license_notes
) as
    select
        gm.master_id    as master_id,
        gm.master_title as master_title,
        gm.type         as type,
        gm.orgentity    as organization,
        gm.study        as study,
        child_char255_2 as license_number,
        child_char255_1 as tradename,
        (
            select
                master_title
            from
                gom_process_master
            where
                    current_revision = 1
                and master_id = child_num_1
                and nvl(master_deactivated, 0) = 0
        )               mah,
        child_date_1    as first_launch_date,
        child_date_2    as approval_date,
        vt.territory_id,
        vt.territory,
        gm.master_parent_id,
        child_char255_3,
        child_char255_4
    from
             gom_process_child
        join view_gom_process_master        gm
        left join gom_process_master_x_territory gxt
        left join view_territories               vt on vt.territory_id = gxt.gxt_territory_id on gxt.gxt_master_id = gm.master_id
                                                                                   and gxt.gxt_revision = gm.revision on gm.master_id = child_id
    where
            child_current_revision = 1
        and page_id = 34;

