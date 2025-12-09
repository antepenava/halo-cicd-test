create or replace force editionable view halo.gom_rmm (
    current_revision,
    rmm_id,
    revision,
    page_id
) as
    select
        child_current_revision,
        child_id,
        child_revision,
        page_id
    from
        gom_process_child
    where
        page_id = 54
with check option;


-- sqlcl_snapshot {"hash":"078c0481cebe097d1e85bf028e8750e86a66d43e","type":"VIEW","name":"GOM_RMM","schemaName":"HALO","sxml":""}