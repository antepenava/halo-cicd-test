-- liquibase formatted sql
-- changeset HALODB:1764329920518 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_lk_mpd_product_type.sql
-- sqlcl_snapshot src/database/halodb/views/vw_lk_mpd_product_type.sql:null:4d6ebc48aca5393a38084b7859ab339f1a673590:create

create or replace force editionable view halodb.vw_lk_mpd_product_type (
    lk_mpd_product_type_id,
    lk_mpd_product_type_coding_group,
    lk_mpd_product_type_code,
    lk_mpd_product_type_name
) as
    select
        lk.lv_numval1  as lk_mpd_product_type_id,
        lk.lv_numval2  as lk_mpd_product_type_coding_group,
        lk.lv_charval2 as lk_mpd_product_type_code,
        lk.lv_charval1 as lk_mpd_product_type_name
    from
        halodb.gom_lv lk
    where
            lk.lv_refid = 100583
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

