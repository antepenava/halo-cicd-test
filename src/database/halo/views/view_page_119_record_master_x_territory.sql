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


-- sqlcl_snapshot {"hash":"db716f876337d1ba35abb6ad346027e0dc6affa7","type":"VIEW","name":"VIEW_PAGE_119_RECORD_MASTER_X_TERRITORY","schemaName":"HALO","sxml":""}