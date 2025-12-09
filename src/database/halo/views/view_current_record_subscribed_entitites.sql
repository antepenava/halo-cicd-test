create or replace force editionable view halo.view_current_record_subscribed_entitites (
    master_id
) as
    select
        org.master_id
    from
             gom_process_master org
        join gom_orgentity_x_orgentity x on x.oxo_orgentity_linked_id = org.master_id
    where
            org.current_revision = 1
        and nvl(org.master_deactivated, 0) = 0
        and x.oxo_orgentity_id = (
            select
                master_orgentity_id
            from
                gom_process_master
            where
                    master_id = v('MASTER_ID')
                and current_revision = 1
        );


-- sqlcl_snapshot {"hash":"e0f4ea517f0ad66f31a62fdf9d58d4d6dfb1bb82","type":"VIEW","name":"VIEW_CURRENT_RECORD_SUBSCRIBED_ENTITITES","schemaName":"HALO","sxml":""}