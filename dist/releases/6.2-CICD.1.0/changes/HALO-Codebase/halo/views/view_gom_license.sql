-- liquibase formatted sql
-- changeset HALO:1764329053384 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\view_gom_license.sql
-- sqlcl_snapshot src/database/halo/views/view_gom_license.sql:null:169e4203480e3840a1e3f061a29c5729d61a6875:create

create or replace force editionable view halo.view_gom_license (
    master_id,
    master_title,
    type,
    organization,
    license_number,
    tradename,
    mah,
    first_launch_date,
    approval_date,
    product_id
) as
    select
        lic.master_id                     as master_id,
        lic.master_title                  as master_title,
        (
            select
                type
            from
                view_master_types
            where
                type_id = lic.master_type
        )                                 as type,
        (
            select
                master_title
            from
                gom_process_master
            where
                    master_id = lic.master_orgentity_id
                and current_revision = 1
                and nvl(master_deactivated, 0) = 0
        )                                 as organization,
        nvl(auth_num, application_num)    as license_number,
        lic_details.trade_name            as tradename,
        (
            select
                master_title
            from
                gom_process_master
            where
                    current_revision = 1
                and master_id = lic_details.mah_org_id
                and nvl(master_deactivated, 0) = 0
        )                                 mah,
        marketing_start_date              as first_launch_date,
        lic_details.first_authorised_date as approval_date,
        prod.master_id                    prod_master_id
    from
             gom_process_master lic
        join mpd_mp_license     lic_details on lic_details.master_id = lic.master_id
                                           and lic_details.revision = lic.revision
        join gom_process_master_linked_records prod
        join gom_process_master p on p.master_id = prod.master_id
                                     and p.revision = prod.revision
                                     and p.current_revision = 1
                                     and nvl(p.master_deactivated, 0) = 0 on prod.linked_master_id = lic.master_id
    where
            lic.current_revision = 1
        and nvl(lic.master_deactivated, 0) = 0;

