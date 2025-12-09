create or replace force editionable view interface_datamart.vw_lk_adr_drug_characterisation (
    code,
    description,
    last_modified_date
) as
    select
        lv_numval1     code,
        lv_charval1    description,
        lv_lastchanged last_modified_date
    from
        halodb.vw_gom_lv
    where
        lv_refid = 514
    order by
        lv_sortorder,
        upper(lv_charval1);


-- sqlcl_snapshot {"hash":"4f98a11bc5b79126b09a2d6990aaafecaa53032d","type":"VIEW","name":"VW_LK_ADR_DRUG_CHARACTERISATION","schemaName":"INTERFACE_DATAMART","sxml":""}