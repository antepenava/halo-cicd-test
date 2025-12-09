create or replace force editionable view halo.view_sdea_party_role_descriptions (
    role,
    id
) as
    select
        role.lv_charval1
        || decode(rolegroup.lv_charval1, null, null, ' ('
                                                     || rolegroup.lv_charval1
                                                     || ')')         role,
        role.lv_numval1 id
    from
        gom_lv role
        left join (
            select
                lv_charval1,
                lv_numval1
            from
                gom_lv
            where
                lv_refid = 69
        )      rolegroup on rolegroup.lv_numval1 = role.lv_numval2
    where
        role.lv_refid = 95
    order by
        role.lv_charval1 asc;


-- sqlcl_snapshot {"hash":"ea42f81f8ea2226f3d3afe326d6c44099470b080","type":"VIEW","name":"VIEW_SDEA_PARTY_ROLE_DESCRIPTIONS","schemaName":"HALO","sxml":""}