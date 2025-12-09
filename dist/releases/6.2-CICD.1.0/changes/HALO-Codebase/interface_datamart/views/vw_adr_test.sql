-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329954700 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_adr_test.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_adr_test.sql:null:9c8c550068d080a76e3f4f797700e9a988f4195a:create

create or replace force editionable view interface_datamart.vw_adr_test (
    adr_test_id,
    master_id,
    revision,
    seq_num,
    f_r_1,
    f_r_2_1,
    f_r_2_1_local,
    f_r_2_2a,
    f_r_2_2b,
    f_r_2_2b_decode,
    f_r_2_2b_pt_code,
    f_r_2_2b_hlt_code,
    f_r_2_2b_hlgt_code,
    f_r_2_2b_soc_code,
    f_r_3_1,
    f_r_3_1_decode,
    f_r_3_2,
    f_r_3_3,
    f_r_3_3_decode,
    f_r_3_4,
    f_r_3_4_local,
    f_r_4,
    f_r_4_unit,
    f_r_4_unit_decode,
    f_r_5,
    f_r_5_unit,
    f_r_5_unit_decode,
    f_r_6,
    f_r_6_local,
    f_r_7,
    f_r_7_decode,
    last_modified_date,
    source_rowid
) as
    select
        src.id    as adr_test_id,
        src.master_id,
        src.revision,
        src.seq_num,
        src.f_r_1,
        src.f_r_2_1,
        src.f_r_2_1_local,   -- B5
        src.f_r_2_2a,
        src.f_r_2_2b,
        (
            select
                vw.llt_name
            from
                halodb.vw_meddra_low_level_term vw
            where
                    vw.llt_code = src.f_r_2_2b
                and vw.meddra_version = 26
                and vw.language_code = 'EN'
        )         as f_r_2_2b_decode,
        src.f_r_2_2b_soc_code,
        src.f_r_2_2b_hlgt_code,
        src.f_r_2_2b_hlt_code,
        src.f_r_2_2b_pt_code,
        src.f_r_3_1,
        (
            select
                lk.lv_charval1
            from
                halodb.vw_gom_lv lk
            where
                    lk.lv_refid = 512
                and lk.lv_numval1 = src.f_r_3_1
        )         as f_r_3_1_decode,
        src.f_r_3_2,
        src.f_r_3_3,
        (
            select
                lk.display
            from
                halodb.vw_gom_ucum_units lk
            where
                    lk.strength_unit = 1
                and lk.code = src.f_r_3_3
                and lk.labtest_unit = 1
        )         as f_r_3_3_decode,
        src.f_r_3_4,
        src.f_r_3_4_local,   -- B5
        src.f_r_4,
        src.f_r_4_unit,
        (
            select
                lk.display
            from
                halodb.vw_gom_ucum_units lk
            where
                    lk.strength_unit = 1
                and lk.code = src.f_r_4_unit
                and lk.labtest_unit = 1
        )         as f_r_4_unit_decode,
        src.f_r_5,
        src.f_r_5_unit,
        (
            select
                lk.display
            from
                halodb.vw_gom_ucum_units lk
            where
                    lk.strength_unit = 1
                and lk.code = src.f_r_5_unit
                and lk.labtest_unit = 1
        )         as f_r_5_unit_decode,
        src.f_r_6,
        src.f_r_6_local,   -- B5
        src.f_r_7,
        (
            select
                lk.lv_charval2
            from
                halodb.vw_gom_lv lk
            where
                    lk.lv_refid = 502
                and lk.lv_charval1 = src.f_r_7
        )         as f_r_7_decode,
        src.last_modified_date,
        src.rowid as source_rowid
    from
        halodb.vw_gom_e2br3_f_r src;

