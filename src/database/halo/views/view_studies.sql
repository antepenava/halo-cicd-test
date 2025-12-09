create or replace force editionable view halo.view_studies (
    study,
    study_id
) as
    select
        master_title study,
        master_id    study_id
    from
        gom_process_master
    where
            current_revision = 1
        and nvl(master_deactivated, 0) = 0
        and master_wf_id = 401;


-- sqlcl_snapshot {"hash":"5d2849e0c810ed872c9cb61bf5b4deec1cf4c75e","type":"VIEW","name":"VIEW_STUDIES","schemaName":"HALO","sxml":""}