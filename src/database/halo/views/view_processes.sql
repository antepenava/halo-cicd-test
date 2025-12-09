create or replace force editionable view halo.view_processes (
    process,
    process_id
) as
    select
        lv_charval1 process,
        lv_numval1  process_id
    from
        gom_lv
    where
        lv_refid = 14;


-- sqlcl_snapshot {"hash":"129d6a8b76e6fcdcd417ec3baaed7be72c97de71","type":"VIEW","name":"VIEW_PROCESSES","schemaName":"HALO","sxml":""}