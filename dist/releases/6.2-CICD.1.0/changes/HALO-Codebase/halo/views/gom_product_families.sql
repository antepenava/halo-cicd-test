-- liquibase formatted sql
-- changeset HALO:1764329020974 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\gom_product_families.sql
-- sqlcl_snapshot src/database/halo/views/gom_product_families.sql:null:1fd1c9ada936c1be51803a05e451a08941a14afe:create

create or replace force editionable view halo.gom_product_families (
    current_revision,
    family_id,
    revision,
    key_ingredient,
    page_id,
    substance_info
) as
    select
        child_current_revision,
        child_id,
        child_revision,
        child_char4000_1,
        page_id,
        child_char4000_2
    from
             gom_process_child
        join gom_process_master gm on gm.master_id = child_id
                                      and gm.revision = child_revision
                                      and gm.master_deactivated = 0
                                      and gm.current_revision = 1
                                      and gm.master_wf_id = 841
with check option
/* Obs: legacy view! */;

