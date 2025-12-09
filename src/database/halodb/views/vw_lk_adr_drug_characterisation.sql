create or replace force editionable view halodb.vw_lk_adr_drug_characterisation (
    code,
    description
) as
    select
        lv_numval1  code,
        lv_charval1 description
    from
        halodb.vw_gom_lv src
    where
            src.lv_refid = 514
        and src.entity_id = 1
    order by
        lv_sortorder,
        upper(lv_charval1);


-- sqlcl_snapshot {"hash":"2f844268437cc9686641223c0de5e22bdb25f7d3","type":"VIEW","name":"VW_LK_ADR_DRUG_CHARACTERISATION","schemaName":"HALODB","sxml":""}