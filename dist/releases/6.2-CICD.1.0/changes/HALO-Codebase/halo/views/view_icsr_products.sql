-- liquibase formatted sql
-- changeset HALO:1764329056281 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\view_icsr_products.sql
-- sqlcl_snapshot src/database/halo/views/view_icsr_products.sql:null:3717045bed680a416a542dc3a9dc4b2f4fd2ff41:create

create or replace force editionable view halo.view_icsr_products (
    "Master ID",
    "Unique ID",
    "Title"
) as
    select
        master_id,
        child_unique_id,
        master_title
    from
             gom_process_child
        join gom_process_master gm on gm.master_id = child_id
                                      and nvl(gm.master_deactivated, 0) = 0
    where
            child_current_revision = 1
        and page_id = 401;

