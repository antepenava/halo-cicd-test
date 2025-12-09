-- liquibase formatted sql
-- changeset HALO:1764329071794 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\view_product_licenses.sql
-- sqlcl_snapshot src/database/halo/views/view_product_licenses.sql:null:af5bafc4d4442e58ea33874b5da8ff0553f0f5b8:create

create or replace force editionable view halo.view_product_licenses (
    product_id,
    product,
    license_id,
    license,
    mah_id,
    mah,
    prod_mah_id,
    prod_mah,
    license_type,
    product_mah_territory,
    lic_mah_territory,
    lic_territory,
    license_number,
    first_launch_date,
    license_approval_date,
    product_family_id,
    tradename,
    product_ingredient,
    concentration,
    concentration_units,
    formulation,
    prod_type_id,
    product_ingredient_ids,
    prod_mah_region,
    lic_mah_region,
    item_number,
    license_notes,
    safety_db_prod_name
) as
    select
        prod.master_id                                                  product_id,
        prod.master_title,
        lic.master_id                                                   license_id,
        lic.master_title                                                license,
        lic_mah.orgentity_id,
        lic_mah.orgentity,
        prod_mah.orgentity_id,
        prod_mah.orgentity,
        vt.type,
        prod_mah.master_territory,
        lic_mah.master_territory,
        lic_terr.territories,
        lic_detail.child_char255_2,
        lic_detail.child_date_1,
        lic_detail.child_date_2,
        prod.master_parent_id,
        lic_detail.child_char255_1,
        case
            when lic_detail.child_char4000_1 is not null then
                gom_get_multi_val_lov(lic_detail.child_char4000_1, 'ACTIVE_SUBSTANCE')
            else
                gom_get_multi_val_lov(prod_details.child_char4000_1, 'ACTIVE_SUBSTANCE')
        end                                                             product_ingredient,
        prod_details.child_char255_3,
        (
            select
                display
            from
                gom_ucum_units
            where
                    strength_unit = 1
                and code = prod_details.child_char255_4
        ),
        prod_details.child_char255_1,
        prod.master_type,
        nvl(lic_detail.child_char4000_1, prod_details.child_char4000_1) product_ingredient_ids,
        prod_mah.master_region                                          prod_mah_region,
        lic_mah.master_region                                           lic_mah_region,
        lic_detail.child_char255_3,
        lic_detail.child_char255_4,
        prod_details.child_char255_5
    from
        gom_process_master      prod
        left join gom_process_child       prod_details
        left join view_orgentities        prod_mah on prod_mah.orgentity_id = prod_details.child_num_1 on prod_details.child_id = prod.master_id
                                                                                                   and prod_details.child_revision = prod.revision
        left join gom_process_master      lic
        left join view_master_territories lic_terr on lic_terr.master_id = lic.master_id
                                                      and lic_terr.revision = lic.revision
        left join view_master_types       vt on vt.type_id = lic.master_type
        left join gom_process_child       lic_detail
        left join view_orgentities        lic_mah on lic_mah.orgentity_id = lic_detail.child_num_1 on lic_detail.page_id = 34
                                                                                               and lic_detail.child_id = lic.master_id
                                                                                               and lic_detail.child_revision = lic.revision
                                                                                               on lic.current_revision = 1
                                                                                                                                  and
                                                                                                                                  nvl
                                                                                                                                  (lic.master_deactivated
                                                                                                                                  , 0
                                                                                                                                  ) = 0
                                                                                                                                  and
                                                                                                                                  lic.master_parent_id = prod.master_id
    where
            prod.current_revision = 1
        and nvl(prod.master_deactivated, 0) = 0
        and prod.master_wf_id in ( 721, 1701 )
  /* Obs: legacy view! */;

