create or replace force editionable view halo.gom_rms (
    current_revision,
    rms_id,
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
        page_id = 55
with check option;


-- sqlcl_snapshot {"hash":"23e9e7853e17fa726682f5f09bc31b892416e2cc","type":"VIEW","name":"GOM_RMS","schemaName":"HALO","sxml":""}