-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329952236 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_adr_patient_medical_hist.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_adr_patient_medical_hist.sql:null:2add95f83c49e1bafcc6e0417fa0ca85a6bb432c:create

create or replace force editionable view interface_datamart.vw_adr_patient_medical_hist (
    adr_patient_medical_hist_id,
    master_id,
    revision,
    seq_num,
    d_7_1_r_1a,
    d_7_1_r_1b,
    d_7_1_r_1b_decode,
    d_7_1_r_1b_soc_code,
    d_7_1_r_1b_hlgt_code,
    d_7_1_r_1b_hlt_code,
    d_7_1_r_1b_pt_code,
    d_7_1_r_2,
    d_7_1_r_3,
    d_7_1_r_3_decode,
    d_7_1_r_4,
    d_7_1_r_5,
    d_7_1_r_5_local,
    d_7_1_r_locallang,
    d_7_1_r_6,
    d_7_1_r_6_decode,
    last_modified_date,
    source_rowid
) as
    select
        src.id    as adr_patient_medical_hist_id,
        src.master_id,
        src.revision,
        src.seq_num,
        src.d_7_1_r_1a,
        src.d_7_1_r_1b,
        (
            select
                vw.llt_name
            from
                halodb.vw_meddra_low_level_term vw
            where
                    vw.llt_code = src.d_7_1_r_1b
                and vw.meddra_version = 26
                and vw.language_code = 'EN'
        )         as d_7_1_r_1b_decode,
        src.d_7_1_r_1b_soc_code,
        src.d_7_1_r_1b_hlgt_code,
        src.d_7_1_r_1b_hlt_code,
        src.d_7_1_r_1b_pt_code,
        src.d_7_1_r_2,
        src.d_7_1_r_3,
        (
            select
                lk.lv_charval2
            from
                halodb.vw_gom_lv lk
            where
                    lk.lv_refid = 502
                and lk.lv_charval1 = src.d_7_1_r_3
        )         as d_7_1_r_3_decode,
        src.d_7_1_r_4,
        src.d_7_1_r_5,
        src.d_7_1_r_5_local,   -- B2: New final
        src.d_7_1_r_locallang,
        src.d_7_1_r_6,
        (
            select
                lk.lv_charval2
            from
                halodb.vw_gom_lv lk
            where
                    lk.lv_refid = 502
                and lk.lv_charval1 = src.d_7_1_r_6
        )         as d_7_1_r_6_decode,
        src.last_modified_date,
        src.rowid as source_rowid
    from
        halodb.vw_gom_e2br3_d_7_1_r src;

