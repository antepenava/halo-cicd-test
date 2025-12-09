create or replace force editionable view halo.gom_signals (
    current_revision,
    signal_id,
    revision,
    prioritization_date,
    page_id,
    signal_priority,
    signal_notes
) as
    select
        child_current_revision,
        child_id,
        child_revision,
        child_date_1,
        page_id,
        child_num_1,
        child_char4000_1
    from
        gom_process_child
    where
        page_id = 39
with check option;


-- sqlcl_snapshot {"hash":"c3cb7d0080e9b3b33cd44ffbe0a1b85298322a31","type":"VIEW","name":"GOM_SIGNALS","schemaName":"HALO","sxml":""}