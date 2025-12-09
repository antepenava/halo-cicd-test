create or replace force editionable view halo.view_gom_e2br3_c_5_1_r (
    master_id,
    c_5_1_r_1,
    c_5_1_r_2,
    id,
    revision
) as
    select
        master_id,
        c_5_1_r_1,
        nvl((
            select
                territory
                || ' ('
                || iso2char
                || ')'
            from
                view_territories
            where
                iso2char = c_5_1_r_2
        ), c_5_1_r_2) c_5_1_r_2,
        id,
        revision
    from
        gom_e2br3_c_5_1_r;


-- sqlcl_snapshot {"hash":"fdd48ffbed7b14eab1192cdab81aa0bb6b8fff10","type":"VIEW","name":"VIEW_GOM_E2BR3_C_5_1_R","schemaName":"HALO","sxml":""}