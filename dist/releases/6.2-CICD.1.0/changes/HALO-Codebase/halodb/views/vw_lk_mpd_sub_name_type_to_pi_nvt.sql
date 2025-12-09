-- liquibase formatted sql
-- changeset HALODB:1764329920760 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_lk_mpd_sub_name_type_to_pi_nvt.sql
-- sqlcl_snapshot src/database/halodb/views/vw_lk_mpd_sub_name_type_to_pi_nvt.sql:null:d085cf6c10ecc8eff17e3c8e5b104aab65d932e1:create

create or replace force editionable view halodb.vw_lk_mpd_sub_name_type_to_pi_nvt (
    pk,
    substance_nvt_id,
    substance_name_type_id,
    pi_name_variation_type_id,
    description
) as
    select
        lv_numval1  as pk,
        lv_numval2  as substance_nvt_id,
        lv_numval3  as substance_name_type_id,
        lv_numval4  as pi_name_variation_type_id,
        lv_charval1 as description
    from
        halodb.gom_lv lk
    where
            lk.lv_refid = 100572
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

