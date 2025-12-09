create or replace force editionable view interface_datamart.vw_lk_mpd_substance_class (
    substance_class_id,
    substance_class_code,
    substance_class_name,
    last_modified_date
) as
    select
        lv_numval1     substance_class_id,
        lv_charval2    substance_class_code,
        lv_charval1    substance_class_name,
        lv_lastchanged last_modified_date
    from
        halodb.vw_gom_lv lk
    where
        lk.lv_refid = 100575;


-- sqlcl_snapshot {"hash":"644033c7c744e9c26116918135145da3c002a67d","type":"VIEW","name":"VW_LK_MPD_SUBSTANCE_CLASS","schemaName":"INTERFACE_DATAMART","sxml":""}