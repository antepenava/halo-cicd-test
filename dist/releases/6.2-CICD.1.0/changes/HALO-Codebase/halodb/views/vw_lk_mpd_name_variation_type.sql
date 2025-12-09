-- liquibase formatted sql
-- changeset HALODB:1764329920370 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_lk_mpd_name_variation_type.sql
-- sqlcl_snapshot src/database/halodb/views/vw_lk_mpd_name_variation_type.sql:null:2aace99f03cd0868805a9baee4221c51f30055b6:create

create or replace force editionable view halodb.vw_lk_mpd_name_variation_type (
    lk_mpd_name_variation_type_id,
    lk_mpd_name_variation_type_generate,
    lk_mpd_name_variation_type_code,
    lk_mpd_name_variation_type_name,
    last_modified_date
) as
    select
        lk.lv_numval1         as lk_mpd_name_variation_type_id,
        lk.lv_numval2         as lk_mpd_name_variation_type_generate,
        lk.lv_charval2        as lk_mpd_name_variation_type_code,
        lk.lv_charval1        as lk_mpd_name_variation_type_name,
        lk.last_modified_date as last_modified_date
    from
        halodb.gom_lv lk
    where
            lk.lv_refid = 100584
        and ( ( lk.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID') )
              or ( ( lk.entity_id = 1 )
                   and not exists (
            select
                1
            from
                halodb.gom_lv lk2
            where
                    lk2.lv_refid = lk.lv_refid
                and lk2.lv_numval1 = lk.lv_numval1
                and lk2.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID')
        ) ) )
        and lk.nullified_date is null;

