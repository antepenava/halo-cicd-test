create or replace force editionable view interface_datamart.vw_lk_boolean_type (
    lk_boolean_type_id,
    boolean_code,
    boolean_name,
    last_modified_date
) as
    select
        src.lv_numval1     as lk_boolean_type_id,
        src.lv_charval2    as boolean_code,
        src.lv_charval1    as boolean_name,
        src.lv_lastchanged as last_modified_date
    from
        halodb.vw_gom_lv src
    where
        src.lv_refid = 100587;


-- sqlcl_snapshot {"hash":"0972d7fe538435461760ff352c5383550cb1a4f3","type":"VIEW","name":"VW_LK_BOOLEAN_TYPE","schemaName":"INTERFACE_DATAMART","sxml":""}