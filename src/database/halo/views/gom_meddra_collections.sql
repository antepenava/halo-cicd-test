create or replace force editionable view halo.gom_meddra_collections (
    master_title,
    master_id
) as
    select
        m.master_title,
        m.master_id
    from
        gom_process_master m
    where
            nvl(master_deactivated, 0) = 0
        and m.current_revision = 1
        and master_coreprocess = 20 -- Collections
        and exists (
            select
                1
            from
                meddra_x_collection x
            where
                    m.master_id = x.collection_id
                and m.revision = x.collection_revision
        ) -- MedDRA
    order by
        1 asc;


-- sqlcl_snapshot {"hash":"6a8302a774fdd203669e5c5bdc6829fcae199084","type":"VIEW","name":"GOM_MEDDRA_COLLECTIONS","schemaName":"HALO","sxml":""}