-- liquibase formatted sql
-- changeset HALO:1764329012603 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\gom_licenses.sql
-- sqlcl_snapshot src/database/halo/views/gom_licenses.sql:null:66980e4af9bcfa8e7f4c36132ca6b82edaf06a8a:create

create or replace force editionable view halo.gom_licenses (
    current_revision,
    license_id,
    revision,
    tradename,
    page_id,
    mah_id,
    mah,
    first_launch_date,
    lic_approval_date,
    item_number,
    license_notes
) as
    select
        child_current_revision,
        child_id,
        child_revision,
        child_char255_1,
        page_id,
        child_num_1,
        (
            select
                master_title
            from
                gom_process_master
            where
                    current_revision = 1
                and master_id = child_num_1
        ) mah,
        child_date_1,
        child_date_2,
        child_char255_3,
        child_char255_4
    from
             gom_process_child
        join gom_process_master gm on gm.master_id = child_id
                                      and gm.revision = child_revision
                                      and gm.master_deactivated = 0
                                      and gm.current_revision = 1
                                      and gm.master_wf_id = 801
with check option;

