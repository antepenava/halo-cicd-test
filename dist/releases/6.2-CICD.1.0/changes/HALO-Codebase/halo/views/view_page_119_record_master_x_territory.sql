-- liquibase formatted sql
-- changeset HALO:1764329062881 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\view_page_119_record_master_x_territory.sql
-- sqlcl_snapshot src/database/halo/views/view_page_119_record_master_x_territory.sql:null:db716f876337d1ba35abb6ad346027e0dc6affa7:create

create or replace force editionable view halo.view_page_119_record_master_x_territory (
    master_id,
    territory_id
) as
    select
        master_id,
        gxt_territory_id territory_id
    from
             gom_process_master_x_territory
        join gom_process_master on master_id = gxt_master_id
                                   and revision = gxt_revision
                                   and current_revision = 1
                                   and master_deactivated != 1;

