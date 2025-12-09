-- liquibase formatted sql
-- changeset HALODB:1764329920840 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_lk_mpd_substance_class.sql
-- sqlcl_snapshot src/database/halodb/views/vw_lk_mpd_substance_class.sql:null:42ddbf33441a66048e61fe940c841489f59a387b:create

create or replace force editionable view halodb.vw_lk_mpd_substance_class (
    lk_mpd_substance_class_id,
    lk_mpd_substance_class_code,
    lk_mpd_substance_class_name
) as
    select
        lk.lv_numval1  as lk_mpd_substance_class_id,
        lk.lv_charval2 as lk_mpd_substance_class_code,
        lk.lv_charval1 as lk_mpd_substance_class_name
    from
        halodb.gom_lv lk
    where
            lk.lv_refid = 100575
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

