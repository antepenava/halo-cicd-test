-- liquibase formatted sql
-- changeset HALODB:1764329920680 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_lk_mpd_sub_name_type.sql
-- sqlcl_snapshot src/database/halodb/views/vw_lk_mpd_sub_name_type.sql:null:f91108642d4a906048a2671e5c0b2951a324a275:create

create or replace force editionable view halodb.vw_lk_mpd_sub_name_type (
    lk_mpd_sub_name_type_id,
    lk_mpd_sub_name_type_code,
    lk_mpd_sub_name_type_name
) as
    select
        lk.lv_numval1  as lk_mpd_sub_name_type_id,
        lk.lv_charval2 as lk_mpd_sub_name_type_code,
        lk.lv_charval1 as lk_mpd_sub_name_type_name
    from
        halodb.gom_lv lk
    where
            lk.lv_refid = 100586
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

