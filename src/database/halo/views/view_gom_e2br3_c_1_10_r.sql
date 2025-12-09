create or replace force editionable view halo.view_gom_e2br3_c_1_10_r (
    master_id,
    c_1_10_r,
    id,
    revision
) as
    select
        master_id,
        c_1_10_r,
        id,
        revision
    from
        gom_e2br3_c_1_10_r;


-- sqlcl_snapshot {"hash":"1b5fe064a59eaa6a1bf0dc256387209d96e285a4","type":"VIEW","name":"VIEW_GOM_E2BR3_C_1_10_R","schemaName":"HALO","sxml":""}