create or replace force editionable view halo.view_languages (
    language,
    iso2
) as
    select
        lv_charval2 language,
        lv_charval1 iso2
    from
        gom_lv
    where
        lv_refid = 521;


-- sqlcl_snapshot {"hash":"29983821f7b52248f3cab392617da15766f2a523","type":"VIEW","name":"VIEW_LANGUAGES","schemaName":"HALO","sxml":""}