create or replace force editionable view halo.gom_training (
    current_revision,
    training_id,
    revision,
    page_id,
    training_roles,
    training_users,
    training_roles_readonly
) as
    select
        child_current_revision,
        child_id,
        child_revision,
        page_id,
        child_char4000_2,
        child_char4000_1,
        child_char4000_3
    from
        gom_process_child
    where
        page_id = 35
with check option;


-- sqlcl_snapshot {"hash":"31742907e8c7c43509c8bc74711703a59d5a81d6","type":"VIEW","name":"GOM_TRAINING","schemaName":"HALO","sxml":""}