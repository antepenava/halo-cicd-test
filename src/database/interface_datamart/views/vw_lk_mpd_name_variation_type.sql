create or replace force editionable view interface_datamart.vw_lk_mpd_name_variation_type (
    name_variation_type_id,
    generate_flag,
    name_variation_type_code,
    name_variation_type_name,
    last_modified_date
) as
    select
        src.lk_mpd_name_variation_type_id,
        src.lk_mpd_name_variation_type_generate,
        src.lk_mpd_name_variation_type_code,
        src.lk_mpd_name_variation_type_name,
        src.last_modified_date
    from
        halodb.vw_lk_mpd_name_variation_type src;


-- sqlcl_snapshot {"hash":"b92f923e0f856984b78e735e3dce1c4ec5576c86","type":"VIEW","name":"VW_LK_MPD_NAME_VARIATION_TYPE","schemaName":"INTERFACE_DATAMART","sxml":""}