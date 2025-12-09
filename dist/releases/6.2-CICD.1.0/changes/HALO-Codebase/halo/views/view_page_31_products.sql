-- liquibase formatted sql
-- changeset HALO:1764329065244 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\view_page_31_products.sql
-- sqlcl_snapshot src/database/halo/views/view_page_31_products.sql:null:142accc8c65c7af6132b5d53ed85a23c4cd00d5a:create

create or replace force editionable view halo.view_page_31_products (
    marketed_authorization_holder,
    non_proprietary_name,
    name_in_safety_database,
    formulation,
    concentration,
    ibd,
    dibd,
    units,
    master_id,
    revision,
    current_revision
) as
    select
        (
            select
                orgentity
            from
                view_orgentities_all
            where
                orgentity_id = gpc.child_num_1
        )                          as marketed_authorization_holder,
        gpc.child_char255_2        as non_proprietary_name,
        gpc.child_char255_5        as name_in_safety_database,
        gpc.child_char255_1        as formulation,
        gpc.child_char255_3        as concentration,
        gpc.child_date_1           as ibd,
        gpc.child_date_2           as dibd,
        gpc.child_char255_4        as units,
        gpc.child_id               as master_id,
        gpc.child_revision         as revision,
        gpc.child_current_revision as current_revision
    from
        gom_process_child gpc
    where
            child_current_revision = 1
        and page_id = 31
/* Obs: legacy view! */;

