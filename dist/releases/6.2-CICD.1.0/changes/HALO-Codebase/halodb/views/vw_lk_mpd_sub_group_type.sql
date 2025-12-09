-- liquibase formatted sql
-- changeset HALODB:1764329920597 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_lk_mpd_sub_group_type.sql
-- sqlcl_snapshot src/database/halodb/views/vw_lk_mpd_sub_group_type.sql:null:4f7c2213eac5c442d8ce7f034549f94d2bbb0f05:create

create or replace force editionable view halodb.vw_lk_mpd_sub_group_type (
    lk_mpd_sub_group_type_id,
    lk_mpd_sub_group_type_code,
    lk_mpd_sub_group_type_name
) as
    select
        lk.lv_numval1  as lk_mpd_sub_group_type_id,
        lk.lv_charval2 as lk_mpd_sub_group_type_code,
        lk.lv_charval1 as lk_mpd_sub_group_type_name
    from
        halodb.gom_lv lk
    where
            lk.lv_refid = 100585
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

