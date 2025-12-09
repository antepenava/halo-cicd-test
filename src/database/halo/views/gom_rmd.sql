create or replace force editionable view halo.gom_rmd (
    current_revision,
    rmd_id,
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
        page_id = 53;


-- sqlcl_snapshot {"hash":"d35a571777d3aca28e7f7d051052af7bfcd77f8c","type":"VIEW","name":"GOM_RMD","schemaName":"HALO","sxml":""}