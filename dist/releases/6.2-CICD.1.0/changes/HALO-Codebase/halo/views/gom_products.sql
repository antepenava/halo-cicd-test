-- liquibase formatted sql
-- changeset HALO:1764329021070 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\gom_products.sql
-- sqlcl_snapshot src/database/halo/views/gom_products.sql:null:d51d1cda357d05a60496058edd62a2d7165af7d9:create

create or replace force editionable view halo.gom_products (
    current_revision,
    product_id,
    revision,
    non_prop_name,
    formulation,
    concentration,
    concentration_unit,
    page_id,
    active_substance_id,
    active_substance,
    mah,
    ibd,
    approval_date
) as
    select
        child_current_revision,
        child_id,
        child_revision,
        child_char255_2,
        child_char255_1,
        child_char255_3,
        (
            select
                display
            from
                gom_ucum_units
            where
                    strength_unit = 1
                and code = child_char255_4
        ),
        page_id,
        child_char4000_1                                            as active_substance_id,
        gom_get_multi_val_lov(child_char4000_1, 'ACTIVE_SUBSTANCE') as active_substance,
        child_num_1,
        child_date_1,
        child_date_2
    from
             gom_process_child
        join gom_process_master gm on gm.master_id = child_id
                                      and gm.revision = child_revision
                                      and gm.master_deactivated = 0
                                      and gm.current_revision = 1
                                      and gm.master_wf_id = 721
with check option
/* Obs: legacy view! */;

