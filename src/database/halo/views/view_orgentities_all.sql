create or replace force editionable view halo.view_orgentities_all (
    orgentity,
    orgentity_id
) as
    select
        gm.master_title orgentity,
        gm.master_id    orgentity_id
    from
        gom_process_master gm
    where
        gm.master_wf_id in ( 83, 1282 )
        and gm.current_revision = 1
        and nvl(gm.master_deactivated, 0) = 0;


-- sqlcl_snapshot {"hash":"06e7db165aec588200a6cf74f833c73f403b1325","type":"VIEW","name":"VIEW_ORGENTITIES_ALL","schemaName":"HALO","sxml":""}