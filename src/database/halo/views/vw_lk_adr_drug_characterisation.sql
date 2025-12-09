create or replace force editionable view halo.vw_lk_adr_drug_characterisation (
    code,
    description
) as
    select
        lv_numval1  code,
        lv_charval1 description
    from
        halo.gom_lv
    where
        lv_refid = 514
    order by
        lv_sortorder,
        upper(lv_charval1);


-- sqlcl_snapshot {"hash":"66acffb336d25296a0202646b8997d12d1fd2c75","type":"VIEW","name":"VW_LK_ADR_DRUG_CHARACTERISATION","schemaName":"HALO","sxml":""}